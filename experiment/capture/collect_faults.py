"""Collect correct/faulty ciphertext pairs.  Each injection: random counter block, one clean encryption (correct C)
   and one glitched encryption of the same block (faulty C').  One JSON line per injection.
   sweep : python3 collect_faults.py fw.hex out.jsonl --mode sweep --ext 1200:1400 --offsets -20:20:2 --widths 4:20:4 --per 20
   attack: python3 collect_faults.py fw.hex out.jsonl --mode attack --ext 1290 --offset 10 --width 12 --keys 20 --per-key 40
   --trigger gpio|sad (sad needs --sad rounds.json --sad-threshold T) ; --variant none|between|inside (label only)"""
from contextlib import ExitStack
import argparse
import hashlib
import json
from pathlib import Path
import platform
import time

import numpy as np
from Crypto.Cipher import AES

import hw


def nonnegative_int(value):
    try:
        parsed = int(value)
    except (TypeError, ValueError) as error:
        raise argparse.ArgumentTypeError(
            "must be a nonnegative integer"
        ) from error
    if parsed < 0:
        raise argparse.ArgumentTypeError("must be a nonnegative integer")
    return parsed


def positive_int(value):
    parsed = nonnegative_int(value)
    if parsed < 1:
        raise argparse.ArgumentTypeError("must be a positive integer")
    return parsed


def sha256(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest().upper()


def build_parser():
    parser = argparse.ArgumentParser()
    parser.add_argument("fw")
    parser.add_argument("out")
    parser.add_argument("--mode", choices=("sweep", "attack"), default="attack")
    parser.add_argument("--ext")
    parser.add_argument("--offsets", default="0:1:1")
    parser.add_argument("--widths", default="10:11:1")
    parser.add_argument("--per", type=int, default=20)
    parser.add_argument("--offset", type=int)
    parser.add_argument("--width", type=int)
    parser.add_argument("--keys", type=int, default=20)
    parser.add_argument("--per-key", type=int, default=40)
    parser.add_argument(
        "--keys-file",
        help=(
            "JSON file containing a keys array, or a text file with one "
            "16-byte hex key per line; attack mode uses these keys in order"
        ),
    )
    parser.add_argument("--trigger", choices=("gpio", "sad"), default="gpio")
    parser.add_argument("--sad")
    parser.add_argument("--sad-threshold", type=int)
    parser.add_argument(
        "--variant", choices=("none", "between", "inside"), default="none"
    )
    parser.add_argument(
        "--save-traces",
        type=int,
        default=0,
        help=(
            "also record N power samples of every glitched encryption "
            "(optional)"
        ),
    )
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--gain", type=float, default=30.0)
    parser.add_argument("--adc-mul", type=int, choices=(4, 8), default=4)
    parser.add_argument("--decimate", type=positive_int, default=1)
    parser.add_argument("--adc-phase-raw", type=int, default=0)
    parser.add_argument(
        "--disable-lo-gain-error",
        action="store_true",
        help=(
            "disable Husky's advisory low-dynamic-range notification; ADC "
            "clipping and all other error notifications remain enabled"
        ),
    )
    parser.add_argument("--repeat", type=positive_int, default=1)
    parser.add_argument(
        "--arm-settle",
        type=float,
        default=0.005,
        help="seconds to wait after scope.arm() before issuing the target command",
    )
    parser.add_argument(
        "--delay-seed-policy",
        choices=("off", "per-pair"),
        default="off",
        help=(
            "firmware delay PRNG seeding policy; per-pair applies one "
            "independent nonzero seed before each clean/faulty pair"
        ),
    )
    parser.add_argument(
        "--max-consecutive-no-response",
        type=nonnegative_int,
        default=0,
        help=(
            "stop after this many consecutive invalid faulty responses; "
            "0 disables automatic stopping"
        ),
    )
    parser.add_argument(
        "--reset-policy",
        choices=("on-fault", "always"),
        default="on-fault",
        help=(
            "target reset policy between pairs; always prevents hidden "
            "state from carrying into the next clean encryption"
        ),
    )
    return parser


def integer_range(spec):
    lo, hi, step = (int(value) for value in spec.split(":"))
    return list(range(lo, hi, step))


def load_attack_keys(path, expected_count):
    with open(path, encoding="utf-8") as handle:
        if str(path).lower().endswith(".json"):
            document = json.load(handle)
            values = document.get("keys") if isinstance(document, dict) else None
            if not isinstance(values, list):
                raise ValueError("JSON --keys-file must contain a keys array")
        else:
            values = [line.strip() for line in handle if line.strip()]
    keys = []
    for index, value in enumerate(values):
        if not isinstance(value, str):
            raise ValueError(f"keys[{index}] must be a hexadecimal string")
        try:
            key = bytes.fromhex(value)
        except ValueError as error:
            raise ValueError(f"keys[{index}] is not valid hexadecimal") from error
        if len(key) != 16:
            raise ValueError(f"keys[{index}] must encode exactly 16 bytes")
        keys.append(np.frombuffer(key, dtype=np.uint8).copy())
    if len(keys) != expected_count:
        raise ValueError(
            f"--keys-file contains {len(keys)} keys, expected --keys={expected_count}"
        )
    key_hex = [bytes(key).hex() for key in keys]
    if len(set(key_hex)) != len(key_hex):
        raise ValueError("--keys-file keys must be distinct")
    return keys


def attempt_cleanup(cleanup_errors, callback, *args):
    try:
        callback(*args)
    except BaseException as error:
        cleanup_errors.append(error)


def annotate_cleanup_errors(primary_error, new_errors):
    if not new_errors:
        return

    try:
        existing_errors = tuple(
            getattr(primary_error, "cleanup_errors", ())
        )
    except BaseException:
        existing_errors = ()

    try:
        primary_error.cleanup_errors = existing_errors + tuple(new_errors)
    except BaseException:
        pass

    for cleanup_error in new_errors:
        try:
            primary_error.add_note(
                "cleanup failed: "
                f"{type(cleanup_error).__name__}: {cleanup_error}"
            )
        except BaseException:
            pass


def cleanup_cause_errors(primary_error):
    try:
        cause = primary_error.__cause__
    except BaseException:
        return ()
    if (
        isinstance(cause, BaseExceptionGroup)
        and cause.message == "cleanup errors"
    ):
        return tuple(cause.exceptions)
    return ()


def raise_with_cleanup_errors(
    primary_error,
    primary_traceback,
    new_errors,
):
    annotate_cleanup_errors(primary_error, new_errors)
    all_cleanup_errors = (
        cleanup_cause_errors(primary_error) + tuple(new_errors)
    )
    raise primary_error.with_traceback(primary_traceback) from BaseExceptionGroup(
        "cleanup errors",
        all_cleanup_errors,
    )


def open_with_cleanup(stack, path, mode, cleanup_errors):
    handle = open(path, mode)
    stack.callback(attempt_cleanup, cleanup_errors, handle.close)
    return handle


def load_sad_reference(path):
    handle = open(path)
    primary_error = None
    primary_traceback = None
    sad_reference = None
    try:
        sad_reference = json.load(handle)["sad_reference"]
    except BaseException as error:
        primary_error = error
        primary_traceback = error.__traceback__

    close_errors = []
    attempt_cleanup(close_errors, handle.close)
    if primary_error is not None:
        if close_errors:
            raise_with_cleanup_errors(
                primary_error,
                primary_traceback,
                close_errors,
            )
        raise primary_error.with_traceback(primary_traceback)
    if close_errors:
        raise close_errors[0]
    return sad_reference


def main(argv=None):
    args = build_parser().parse_args(argv)
    if not -31 <= args.adc_phase_raw <= 31:
        raise ValueError("--adc-phase-raw must be in Husky's [-31, 31] range")
    if args.arm_settle < 0:
        raise ValueError("--arm-settle must be non-negative")
    rng = np.random.default_rng(args.seed)
    delay_rng = np.random.default_rng(
        np.random.SeedSequence([args.seed, 0x53533136])
    )
    if args.keys_file is not None and args.mode != "attack":
        raise ValueError("--keys-file is only valid in attack mode")
    fixed_attack_keys = (
        None
        if args.keys_file is None
        else load_attack_keys(args.keys_file, args.keys)
    )

    output_path = Path(args.out)
    trace_path = Path(args.out + ".traces.f32")
    summary_path = Path(args.out + ".summary.json")
    existing_paths = [
        path for path in (output_path, trace_path, summary_path) if path.exists()
    ]
    if existing_paths:
        raise FileExistsError(
            "fresh output required: "
            + ", ".join(str(path) for path in existing_paths)
        )

    scope, target = hw.connect(args.fw)
    cleanup_errors = []
    try:
        with ExitStack() as stack:
            stack.callback(attempt_cleanup, cleanup_errors, scope.dis)
            stack.callback(attempt_cleanup, cleanup_errors, target.dis)
            stack.callback(
                attempt_cleanup, cleanup_errors, scope.glitch_disable
            )
            stack.callback(
                attempt_cleanup,
                cleanup_errors,
                hw.reset_glitch_fsm,
                scope,
            )

            hw.setup_clock_glitch(scope)
            scope.clock.adc_mul = args.adc_mul
            scope.clock.adc_phase_raw = args.adc_phase_raw
            time.sleep(0.05)
            if not getattr(scope.clock, "adc_locked", True):
                raise RuntimeError(
                    f"ADC unlocked at raw phase {args.adc_phase_raw}"
                )
            scope.adc.bits_per_sample = 12
            scope.adc.decimate = args.decimate
            scope.adc.lo_gain_errors_disabled = bool(
                args.disable_lo_gain_error
            )
            scope.adc.clip_errors_disabled = False
            if hasattr(scope, "gain"):
                scope.gain.db = args.gain
            scope.adc.errors = 0
            if args.trigger == "sad":
                sad_reference = load_sad_reference(args.sad)
                hw.use_sad_trigger(
                    scope, sad_reference, args.sad_threshold
                )
            else:
                hw.use_gpio_trigger(scope)

            # Programming plus cglitch_setup can leave the freshly started
            # target in a transient UART state.  Establish one clean session
            # boundary before the first key command; per-pair reset behavior
            # remains controlled by --reset-policy below.
            hw.reset_target(scope)

            output_file = open_with_cleanup(
                stack, output_path, "x", cleanup_errors
            )
            trace_file = None
            if args.save_traces:
                trace_file = open_with_cleanup(
                    stack, trace_path, "xb", cleanup_errors
                )
                scope.adc.samples = args.save_traces

            current_trace_index = [0]
            consecutive_no_response = [0]
            attempt_count = [0]

            def one(key, ext, off, wid):
                attempt_count[0] += 1
                block = rng.integers(0, 256, 16).astype(np.uint8)
                pair_delay_seed = None
                if args.delay_seed_policy == "per-pair":
                    pair_delay_seed = int(
                        delay_rng.integers(
                            1,
                            0x100000000,
                            dtype=np.uint64,
                        )
                    )
                    hw.set_delay_seed(target, pair_delay_seed)
                correct_response = hw.encrypt_checked(target, block)
                correct = correct_response["payload"]
                expected = AES.new(bytes(key), AES.MODE_ECB).encrypt(
                    bytes(block)
                )
                clean_mismatch = (
                    correct is not None and correct != expected
                )
                faulty = None
                faulty_response = {
                    "payload": None,
                    "valid": False,
                    "raw_hex": "",
                    "ack": None,
                }
                capture_timeout = None
                actual_num_glitches = None
                trig_count = None
                adc_errors = None
                primary_error = None
                primary_traceback = None
                attempt_cleanup_errors = []
                arm_attempted = False

                def record_attempt_error(error):
                    nonlocal primary_error, primary_traceback
                    if primary_error is None:
                        primary_error = error
                        primary_traceback = error.__traceback__
                    else:
                        attempt_cleanup_errors.append(error)

                if not clean_mismatch:
                    if args.repeat == 1:
                        hw.set_glitch(scope, ext, off, wid)
                    else:
                        hw.set_glitch(scope, ext, off, wid, args.repeat)
                    arm_attempted = True
                    try:
                        scope.adc.errors = False
                        scope.arm()
                        if args.arm_settle:
                            time.sleep(args.arm_settle)
                    except BaseException as error:
                        record_attempt_error(error)
                    if primary_error is None:
                        try:
                            faulty_response = hw.encrypt_checked(
                                target, block
                            )
                            faulty = faulty_response["payload"]
                        except BaseException as error:
                            record_attempt_error(error)
                    if arm_attempted:
                        try:
                            capture_timeout = bool(scope.capture())
                        except BaseException as error:
                            record_attempt_error(error)
                        else:
                            adc_errors = scope.adc.errors
                            if not capture_timeout:
                                trig_count = int(scope.adc.trig_count)
                            try:
                                actual_num_glitches = int(
                                    scope.glitch.actual_num_glitches
                                )
                            except BaseException as error:
                                record_attempt_error(error)
                        try:
                            hw.reset_glitch_fsm(scope)
                        except BaseException as error:
                            record_attempt_error(error)

                if primary_error is not None:
                    if attempt_cleanup_errors:
                        raise_with_cleanup_errors(
                            primary_error,
                            primary_traceback,
                            attempt_cleanup_errors,
                        )
                    raise primary_error.with_traceback(primary_traceback)

                trace_index = None
                if (
                    not clean_mismatch
                    and trace_file is not None
                    and not capture_timeout
                    and not adc_errors
                ):
                    trace = np.asarray(
                        scope.get_last_trace(), dtype=np.float32
                    ).reshape(-1)
                    if trace.size != args.save_traces:
                        raise RuntimeError(
                            f"expected {args.save_traces} samples, "
                            f"got {trace.size}"
                        )
                    trace_file.write(trace.tobytes())
                    trace_file.flush()
                    trace_index = current_trace_index[0]
                    current_trace_index[0] += 1
                if clean_mismatch:
                    reset_reason = "clean_mismatch"
                elif correct is None:
                    reset_reason = "invalid_clean"
                elif faulty is None:
                    reset_reason = "invalid_faulty"
                elif faulty != correct:
                    reset_reason = "responding_fault"
                else:
                    reset_reason = None
                output_file.write(
                    json.dumps(
                        dict(
                            key=bytes(key).hex(),
                            ctr_block=bytes(block).hex(),
                            correct=(
                                None if correct is None else correct.hex()
                            ),
                            correct_valid=correct_response["valid"],
                            correct_raw_hex=correct_response["raw_hex"],
                            correct_ack=correct_response["ack"],
                            faulty=(
                                None if faulty is None else faulty.hex()
                            ),
                            faulty_valid=faulty_response["valid"],
                            faulty_raw_hex=faulty_response["raw_hex"],
                            faulty_ack=faulty_response["ack"],
                            ext_offset=ext,
                            glitch_offset=off,
                            width=wid,
                            trigger=args.trigger,
                            variant=args.variant,
                            trace_idx=trace_index,
                            trace_len=args.save_traces or None,
                            adc_mul=int(scope.clock.adc_mul),
                            decimate=int(scope.adc.decimate),
                            capture_timeout=capture_timeout,
                            actual_num_glitches=actual_num_glitches,
                            trig_count=trig_count,
                            adc_errors=adc_errors,
                            delay_seed_policy=args.delay_seed_policy,
                            pair_delay_seed=pair_delay_seed,
                            reset_reason=reset_reason,
                            reset_policy=args.reset_policy,
                        )
                    )
                    + "\n"
                )
                output_file.flush()
                if (
                    args.reset_policy == "always"
                    or reset_reason is not None
                ):
                    hw.reset_target(scope)
                    hw.set_key(target, key)
                if clean_mismatch:
                    raise RuntimeError(
                        "clean AES mismatch: "
                        f"expected={expected.hex()} actual={correct.hex()}"
                    )
                if adc_errors:
                    raise RuntimeError(f"ADC error during capture: {adc_errors}")
                if faulty is None:
                    consecutive_no_response[0] += 1
                else:
                    consecutive_no_response[0] = 0
                if (
                    args.max_consecutive_no_response
                    and consecutive_no_response[0]
                    >= args.max_consecutive_no_response
                ):
                    raise RuntimeError(
                        "stopping acquisition after "
                        f"{consecutive_no_response[0]} consecutive "
                        "no-response records "
                        "(threshold="
                        f"{args.max_consecutive_no_response})"
                    )

            if args.mode == "sweep":
                key = rng.integers(0, 256, 16).astype(np.uint8)
                hw.set_key(target, key)
                ext_range = [int(value) for value in args.ext.split(":")]
                if len(ext_range) == 2:
                    ext_values = range(ext_range[0], ext_range[1])
                elif len(ext_range) == 3:
                    ext_values = range(*ext_range)
                else:
                    raise ValueError("--ext sweep range must be start:stop[:step]")
                for ext in ext_values:
                    for off in integer_range(args.offsets):
                        for wid in integer_range(args.widths):
                            for _ in range(args.per):
                                one(key, ext, off, wid)
            else:
                if fixed_attack_keys is None:
                    for _ in range(args.keys):
                        key = rng.integers(0, 256, 16).astype(np.uint8)
                        hw.set_key(target, key)
                        for _ in range(args.per_key):
                            one(key, int(args.ext), args.offset, args.width)
                else:
                    for key in fixed_attack_keys:
                        hw.set_key(target, key)
                        for _ in range(args.per_key):
                            one(key, int(args.ext), args.offset, args.width)
            summary = {
                "schema": "SS16_ORIGINAL_FAULT_CAPTURE_V1",
                "mode": args.mode,
                "variant": args.variant,
                "attempted": attempt_count[0],
                "traces_saved": current_trace_index[0],
                "firmware_path": str(Path(args.fw).resolve()),
                "firmware_sha256": (
                    sha256(args.fw) if Path(args.fw).is_file() else None
                ),
                "output_path": str(output_path),
                "output_sha256": sha256(output_path),
                "trace_path": str(trace_path) if args.save_traces else None,
                "trace_sha256": sha256(trace_path) if args.save_traces else None,
                "trace_len": args.save_traces or None,
                "gain_db_requested": args.gain,
                "gain_db_actual": float(
                    getattr(getattr(scope, "gain", None), "db", args.gain)
                ),
                "adc_mul": int(scope.clock.adc_mul),
                "adc_phase_raw": int(scope.clock.adc_phase_raw),
                "stored_samples_per_target_cycle": (
                    int(scope.clock.adc_mul) / int(scope.adc.decimate)
                ),
                "adc_freq_hz": (
                    None
                    if not hasattr(scope.clock, "adc_freq")
                    else float(scope.clock.adc_freq)
                ),
                "decimate": int(scope.adc.decimate),
                "bits_per_sample": int(scope.adc.bits_per_sample),
                "adc_errors": str(scope.adc.errors),
                "adc_first_error": str(
                    getattr(scope.adc, "first_error", False)
                ),
                "lo_gain_errors_disabled": bool(
                    scope.adc.lo_gain_errors_disabled
                ),
                "clip_errors_disabled": bool(
                    scope.adc.clip_errors_disabled
                ),
                "repeat": args.repeat,
                "arm_settle_seconds": args.arm_settle,
                "seed": args.seed,
                "keys_file": (
                    None
                    if args.keys_file is None
                    else str(Path(args.keys_file).resolve())
                ),
                "keys_file_sha256": (
                    None if args.keys_file is None else sha256(args.keys_file)
                ),
                "delay_seed_policy": args.delay_seed_policy,
                "reset_policy": args.reset_policy,
                "chipwhisperer_version": getattr(
                    getattr(hw, "cw", None), "__version__", None
                ),
                "python_version": platform.python_version(),
            }
            with summary_path.open("x", encoding="utf-8") as summary_file:
                json.dump(summary, summary_file, indent=2, allow_nan=False)
                summary_file.write("\n")
    except BaseException as body_error:
        if cleanup_errors:
            raise_with_cleanup_errors(
                body_error,
                body_error.__traceback__,
                cleanup_errors,
            )
        raise

    if cleanup_errors:
        raise BaseExceptionGroup("cleanup failed", cleanup_errors)


if __name__ == "__main__":
    main()
