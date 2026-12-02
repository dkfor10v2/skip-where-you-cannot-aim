"""ChipWhisperer-Husky + CW308 STM32F415 helpers (ChipWhisperer 5.7+ Python API).
   Lines marked VERIFY depend on the installed ChipWhisperer version; check them against the Husky documentation."""
import inspect
import time

import chipwhisperer as cw


def _attempt_cleanup(cleanup_errors, callback):
    try:
        callback()
    except BaseException as error:
        cleanup_errors.append(error)


def _attempt_cleanup_method(
    cleanup_errors,
    owner,
    method_name,
    *,
    missing_ok=False,
):
    try:
        callback = getattr(owner, method_name)
    except AttributeError as error:
        if missing_ok:
            try:
                inspect.getattr_static(owner, method_name)
            except AttributeError:
                return
            except BaseException as static_error:
                cleanup_errors.append(static_error)
                return
        cleanup_errors.append(error)
    except BaseException as error:
        cleanup_errors.append(error)
    else:
        _attempt_cleanup(cleanup_errors, callback)


def _annotate_cleanup_errors(primary_error, cleanup_errors):
    if not cleanup_errors:
        return

    try:
        existing_errors = tuple(
            getattr(primary_error, "cleanup_errors", ())
        )
    except BaseException:
        existing_errors = ()

    try:
        primary_error.cleanup_errors = existing_errors + tuple(cleanup_errors)
    except BaseException:
        pass

    for cleanup_error in cleanup_errors:
        try:
            primary_error.add_note(
                "cleanup failed: "
                f"{type(cleanup_error).__name__}: {cleanup_error}"
            )
        except BaseException:
            pass


def _cleanup_cause_errors(primary_error):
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


def _raise_with_cleanup_errors(
    primary_error,
    primary_traceback,
    cleanup_errors,
):
    _annotate_cleanup_errors(primary_error, cleanup_errors)
    all_cleanup_errors = (
        _cleanup_cause_errors(primary_error) + tuple(cleanup_errors)
    )
    raise primary_error.with_traceback(primary_traceback) from BaseExceptionGroup(
        "cleanup errors",
        all_cleanup_errors,
    )


def connect(fw_hex=None):
    scope = cw.scope()
    target = None
    try:
        scope.glitch_disable()
        target = cw.target(scope, cw.targets.SimpleSerial)
        scope.default_setup()
        if fw_hex:
            cw.program_target(scope, cw.programmers.STM32FProgrammer, fw_hex)
    except BaseException as primary_error:
        primary_traceback = primary_error.__traceback__
        cleanup_errors = []
        _attempt_cleanup_method(
            cleanup_errors,
            scope,
            "glitch_disable",
        )
        if target is not None:
            _attempt_cleanup_method(
                cleanup_errors,
                target,
                "dis",
                missing_ok=True,
            )
        _attempt_cleanup_method(cleanup_errors, scope, "dis")
        if cleanup_errors:
            _raise_with_cleanup_errors(
                primary_error,
                primary_traceback,
                cleanup_errors,
            )
        raise
    return scope, target
def setup_clock_glitch(scope):
    scope.cglitch_setup(default_setup=False)
    scope.clock.pll.update_fpga_vco(600e6)
    scope.glitch.arm_timing = "after_scope"
    scope.glitch.num_glitches = 1
    scope.glitch.repeat = 1
def reset_glitch_fsm(scope):
    scope.glitch.state = 0
    state = scope.glitch.state
    if state != "idle":
        raise RuntimeError(f"glitch FSM reset failed: {state}")
def set_glitch(scope, ext_offset, offset, width, repeat=1):
    scope.glitch.ext_offset = ext_offset; scope.glitch.offset = offset; scope.glitch.width = width; scope.glitch.repeat = repeat
def use_gpio_trigger(scope):
    scope.trigger.module = 'basic'; scope.trigger.triggers = 'tio4'
def use_sad_trigger(scope, reference, threshold):
    """Waveform-matching trigger on the ninth-round pattern (needed with random delays between rounds).
       reference: samples exported by locate_rounds.py (sad_reference); threshold: SAD threshold.   VERIFY all lines."""
    scope.SAD.reference = reference
    scope.SAD.threshold = threshold
    scope.trigger.module = 'SAD'
def reset_target(scope):
    scope.io.nrst = 'low'; time.sleep(0.05); scope.io.nrst = 'high_z'; time.sleep(0.05)
def encrypt(target, blk, timeout=200):
    target.simpleserial_write('p', bytes(blk)); r = target.simpleserial_read('r', 16, timeout=timeout)
    return None if r is None else bytes(r)


def encrypt_checked(target, blk, timeout=200):
    target.simpleserial_write('p', bytes(blk))
    response = target.simpleserial_read_witherrors(
        'r',
        16,
        timeout=timeout,
        glitch_timeout=timeout,
        ack=True,
    )
    payload = response.get('payload')
    ack = response.get('rv')
    valid = (
        response.get('valid') is True
        and payload is not None
        and len(payload) == 16
        and ack == 0
    )
    raw = response.get('full_response', b'')
    if isinstance(raw, str):
        raw = raw.encode('latin-1')
    else:
        raw = bytes(raw or b'')
    return {
        'payload': bytes(payload) if valid else None,
        'valid': valid,
        'raw_hex': raw.hex(),
        'ack': ack,
    }


def set_key(target, key):
    target.simpleserial_write('k', bytes(key))
    ack = target.simpleserial_wait_ack()
    if ack != 0:
        raise RuntimeError(f"set-key failed: ack={ack!r}")


def set_delay_seed(target, seed):
    value = int(seed)
    if not 1 <= value <= 0xFFFFFFFF:
        raise ValueError("delay seed must be in 1..2^32-1")
    target.simpleserial_write('s', value.to_bytes(4, 'little'))
    ack = target.simpleserial_wait_ack()
    if ack != 0:
        raise RuntimeError(f"delay seed command failed: ack={ack!r}")
