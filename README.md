# Skip Where You Cannot Aim — analysis code

Code and data for the paper *Skip Where You Cannot Aim: Key Recovery on Bitsliced AES under Unknown Instruction-Skip Faults*
(Dongwoo Kang, DongHyeon Kim, HeeSeok Kim).

The attack recovers the AES-128 master key from pairs of correct and faulty ciphertexts when a single instruction of the
ninth-round S-box layer of a bitsliced implementation is skipped, without knowing which one.

## Layout

| Directory | Contents | Paper |
|---|---|---|
| `attack/` | Key recovery (`core.py`: two-byte scores, cycle score T, candidate list, rescoring J, inverse key schedule), AES reference, and the instruction-level SDDT of the target (`template_ss16.npz`) | Sec. V |
| `sddt/` | Instruction-level SDDT by binary emulation (Unicorn, one instruction replaced by a NOP), validation against the full implementation, distribution statistics, Fig. 1, full SDDT (Fig. 7) | Sec. IV, VI-A, App. A–B |
| `sddt/impl_compare/` | SDDTs of other bitsliced S-box codes | Sec. VI-D (Table III) |
| `simulation/` | Key-recovery simulation and its results, including the template-mismatch check | Sec. VI (Fig. 2, Table II), Sec. VII-F, Sec. VIII |
| `sfa/` | Comparison with a statistical fault attack on faulty ciphertexts only (information per ciphertext and a reduced-key simulation) | Sec. V-A |
| `plot_success.py` | Figures of the success rate over the number of ciphertext pairs | Fig. 2, Fig. 6 |
| `experiment/` | Firmware with random delays, capture scripts for ChipWhisperer-Husky, device records, and their evaluation | Sec. VII (Fig. 3–6) |

## Requirements

Python 3.10+ with `numpy`, `scipy`, `matplotlib`, `unicorn==2.1.4`; `arm-none-eabi` GCC 13.2 and binutils;
GNU `as` for x86-64 (Käsper–Schwabe code only). The capture scripts additionally need `chipwhisperer` (6.0) and `pycryptodome`.

```
pip install -r requirements.txt
```

The analyzed third-party implementations are included in `third_party/` under their own licenses (`third_party/README.md`).

## Reproducing the results

**Instruction-level SDDT and validation (Sec. IV, VI-A, App. B).**
```
sh sddt/build_ss16.sh                 # assembles third_party/ss16/aes_128_ctr_bs.s for Cortex-M4
python3 sddt/build_sddt_ss16.py       # -> sddt/build/template_ss16.npz (identical to attack/template_ss16.npz)
python3 sddt/validate_ss16.py         # 127/127 context-free instructions exact, context-dependent outputs in support, NIST CTR vector
```

**Distribution statistics (Sec. IV, Table I, Table V) and Fig. 1.**
```
python3 sddt/section4_stats.py
python3 sddt/plot_fig_D.py fig_D_ss16_log.pdf
python3 sddt/plot_fig_sddt.py fig_sddt_ss16.pdf   # Fig. 7 (App. A), the full instruction-level SDDT
python3 plot_success.py .             # Fig. 2 (simulation) and Fig. 6 (device) success rates
```
H(D_MC^(4)) and the four-byte information are Monte-Carlo estimates (3·10^6 samples, standard error about 0.005 bits).

**Other implementations (Table III).** Run inside `sddt/impl_compare/`:
```
python3 run_sched.py sbox_115_renamed; python3 run_sched.py sbox_d16c     # circuits scheduled with the SS16 scheduler
sh build_ctaes.sh; python3 uc_ctaes.py                                     # ctaes SubBytes, GCC 13.2 -O2
python3 uc_ks.py                                                           # Käsper–Schwabe, x86-64 GNU as
python3 ../stats.py ss16 ../../attack/template_ss16.npz                    # likewise for F_<name>.pkl
```

**Simulation (Fig. 2, Table II; Sec. VII-F).** `simulation/results/` holds the trials reported in the paper.
```
python3 simulation/tables.py                         # prints the data of Fig. 2, Table II, and the fixed-instruction comparison
sh simulation/run_all.sh                             # re-runs all trials with the same seeds (1-2 hours on two cores)
python3 simulation/simulate.py 6 10 1 --eps 1e-4     # N=6 injections, 10 trials, seed 1
```

**Template mismatch (Sec. VIII, Knowledge of the code).** Skips in the 115-gate and depth-16 circuits, attacked with the
SS16 template; `simulation/results/template_mismatch.jsonl` holds the 2 x 100 trials reported in the paper. First create
`F_sbox_115_renamed.pkl` and `F_sbox_d16c.pkl` with `run_sched.py` inside `sddt/impl_compare/` (see Table III below).
```
python3 simulation/template_mismatch.py 6 100 206 sbox_115_renamed   # 83% master-key success
python3 simulation/template_mismatch.py 6 100 306 sbox_d16c          # 86%
```

**Statistical fault attack on faulty ciphertexts only (Sec. V-A).** `sfa/results/` holds the 30 trials reported in the paper
(seeds 21 and 22, 15 trials each; about 15 minutes per seed on one core, 0.6 GB of memory per process).
```
python3 sfa/sfa_info.py                               # bits per faulty ciphertext: one byte, one column, device instruction
python3 sfa/sfa_sim.py 15 1000,1500,2000,3000 21      # SEI over a column with two of its four K10 bytes guessed
```

**Device experiment (Sec. VII, Fig. 5–6).** `experiment/data/records/` holds every injection of the experiment
(key, counter block, correct and faulty ciphertext, glitch parameters).
```
python3 experiment/analysis/device_eval.py --classes              # fault classes, skipped instructions, data of Fig. 6
python3 experiment/analysis/device_eval.py --cells none --N 8     # a single entry
python3 experiment/analysis/out_of_model.py                       # Sec. VII-E: pairs outside the fault model (output in out_of_model_results.txt)
python3 experiment/figures/plot_out_of_model.py .                 # Fig. 5: share of faults outside the fault model and keys recovered from each part
```
`experiment/figures/plot_alignment.py` draws Fig. 4 (delays between rounds, b = 8) from the aligned trace windows in
`experiment/figures/alignment_windows_between-db8.npz`; given the full profiling traces as a second argument, it
recomputes these windows from the round starts in `experiment/data/localization-per-trace.csv`.

## Device experiment setup

Target: STM32F415 on ChipWhisperer CW308 (UFO), 7.37 MHz; ChipWhisperer-Husky for clock glitches (`clock_xor`) and power
measurement. The firmware (`experiment/firmware/`) wraps `AES_128_encrypt_ctr` of SS16 in SimpleSerial and raises the
trigger around it; copy `third_party/ss16/aes_128_ctr_bs.s` next to it and build it inside the ChipWhisperer firmware tree with
```
make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE                         # no delays
make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE DELAY=between DELAY_BITS=6
make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE DELAY=inside  DELAY_BITS=6
```
`between` inserts one random delay before the S-box layer of rounds 2–10, `inside` eight delays within every S-box layer;
each delay runs a four-cycle loop 0 to 2^DELAY_BITS − 1 times.

Capture (`experiment/capture/`):
```
python3 profile_traces.py fw.hex traces.npy --n 200 --samples 16000
python3 locate_rounds.py traces.npy --detect-count 10 --target-round 9 --per-trace --fig rounds.pdf
python3 collect_faults.py fw.hex out.jsonl --mode attack --ext 2777 --offset 8 --width 32 --keys-file keys.txt \
        --per-key 100 --trigger gpio --variant none --adc-mul 4 --reset-policy always
```
`--detect-count 10 --target-round 9` keeps the tenth round as a boundary so that the ninth placement is the ninth round.
Glitch parameters used in the paper (`ext_offset` in target cycles from the trigger; `offset`, `width` in Husky units):

| Configuration | ext_offset | offset | width |
|---|---|---|---|
| no delays | 2777 | 8 | 32 |
| between, b = 6 / 7 / 8 | 4105 / 5132 / 7177 | 6 / 10 / 10 | 32 / 28 / 32 |
| inside, b = 6 / 7 / 8 | 13733 / 22174 / 39077 | 8 / 8 / 8 | 28 / 32 / 28 |

The key is used only to evaluate the experiment (fault classes and success); the attack itself uses ciphertext pairs only.

## License

Code: MIT (`LICENSE`). Data in `experiment/data/`, `simulation/results/`, and `attack/template_ss16.npz`: CC BY 4.0
(`LICENSE-DATA`). Third-party code in `third_party/`: see `third_party/README.md`.
