# Third-party code (not included)

| Code | Source | Place at |
|---|---|---|
| Schwabe–Stoffelen bitsliced AES-128-CTR for Cortex-M3/M4 | `aes-armcortexm`, commit `bed6379`, file `aes128ctrbs/aes_128_ctr_bs.s` (SHA-256 `9dc8763e5e6f94fdaa3c8d9362a287e59108fef40918725b192469f81eced89b`) | `third_party/ss16/aes_128_ctr_bs.s`, and `experiment/firmware/aes_128_ctr_bs.s` for the firmware |
| ctaes | `bitcoin-core/ctaes`, commit `3b10b89b`, files `ctaes.c`, `ctaes.h` | `third_party/ctaes/` |
| Käsper–Schwabe bitsliced AES-GCM for x86-64 | `aes-gcm-128-const-intel64-20090611` | `sddt/impl_compare/ks/aes-gcm-128-const-intel64-20090611/` |

`sddt/impl_compare/sched_sbox_115_renamed.s` and `sched_sbox_d16c.s` are the 115-gate and depth-16 S-box circuits
distributed with `aes-armcortexm`, scheduled for Cortex-M with its scheduler.
