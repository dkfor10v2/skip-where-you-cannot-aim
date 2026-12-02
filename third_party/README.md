# Third-party code

Included unmodified under their own licenses.

| Directory | Code | Source | License |
|---|---|---|---|
| `ss16/` | Schwabe–Stoffelen bitsliced AES-128-CTR for Cortex-M3/M4, `aes128ctrbs/aes_128_ctr_bs.s` (SHA-256 `9dc8763e5e6f94fdaa3c8d9362a287e59108fef40918725b192469f81eced89b`) | `aes-armcortexm`, commit `bed6379` | CC0 1.0 (`ss16/LICENSE`) |
| `ctaes/` | ctaes, `ctaes.c`, `ctaes.h` | `bitcoin-core/ctaes`, commit `3b10b89b` | MIT (`ctaes/COPYING`) |
| `ks/` | Käsper–Schwabe bitsliced AES-GCM for x86-64 | `aes-gcm-128-const-intel64-20090611` | public domain (file headers) |

`sddt/impl_compare/sched_sbox_115_renamed.s` and `sched_sbox_d16c.s` are the 115-gate and depth-16 S-box circuits of
`aes-armcortexm` (`sbox_115.txt`, `sbox_d16.txt`), scheduled for Cortex-M with its scheduler (CC0 1.0).
For the firmware, copy `ss16/aes_128_ctr_bs.s` to `experiment/firmware/`.
