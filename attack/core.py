"""Key recovery of Section V: two-byte scores S_r, cycle score T, candidate list, rescoring J, inverse key schedule.
   Used both by the simulation (Section VI) and on device data (Section VII). No plaintext is used."""
import os, numpy as np
from circuits import SBOX, INV
from mc import MCinv
import combo as A
_t = np.load(os.path.join(os.path.dirname(__file__), 'template_ss16.npz'))
P = _t['P']; M = len(P); T = _t['T'].reshape(256, 256); assert (T > 0).all()
LT0 = np.log(T); K = np.arange(256)
COL = [[4 * ((j - r) % 4) + r for r in range(4)] for j in range(4)]
def column_attack(pairs, L=1 << 16, eps=1e-4):
    """pairs: (C, C') restricted to the four ciphertext bytes of one column. eps: weight of the uniform component mixed
       into both templates (Section V-A; the paper uses 1e-4). Returns the column of K10 or None (tie or no list)."""
    LT = LT0 if eps == 0 else np.log((1 - eps) * T + eps / 65536)
    S = [np.zeros((256, 256)) for _ in range(4)]
    for c, cp in pairs:
        U = [INV[c[r] ^ K] ^ INV[cp[r] ^ K] for r in range(4)]
        for p in range(4): S[p] += LT[U[p][:, None], U[(p + 1) % 4][None, :]]
    best = -np.inf
    for k0 in range(256):
        m = np.max(S[0][k0][:, None] + S[1], axis=0); best = max(best, np.max(m[:, None] + S[2] + S[3][:, k0][None, :]))
    cand = None
    for step in (1e-9, 2, 4, 8, 12, 16, 20, 24, 28, 32, 40):
        c2 = A.list_cycle(S, best - step, L)
        if c2 is None: break
        cand = c2
    if not cand: return None
    keys = np.array(cand); J = np.zeros(len(keys))
    with np.errstate(divide='ignore'):
        for c, cp in pairs:
            if (c == cp).all(): continue
            v = MCinv(INV[c[None] ^ keys] ^ INV[cp[None] ^ keys]); p = np.zeros(len(keys))
            for ch in np.array_split(np.arange(M), 5): p += np.prod(P[ch][:, v], axis=2).sum(0)
            J += np.log((1 - eps) * p / M + eps * 2.0 ** -32)
    if not np.isfinite(J.max()): return None
    top = np.flatnonzero(J >= J.max() - 1e-9)
    return tuple(int(v) for v in keys[top[0]]) if len(top) == 1 else None
def master_from_k10(k10):
    RC = [0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1b, 0x36]; k = [int(v) for v in k10]
    for r in range(10, 0, -1):
        w = [k[4 * i:4 * i + 4] for i in range(4)]
        w3 = [w[3][t] ^ w[2][t] for t in range(4)]; w2 = [w[2][t] ^ w[1][t] for t in range(4)]; w1 = [w[1][t] ^ w[0][t] for t in range(4)]
        g = [int(SBOX[b]) for b in w3[1:] + w3[:1]]; g[0] ^= RC[r - 1]; w0 = [w[0][t] ^ g[t] for t in range(4)]
        k = w0 + w1 + w2 + w3
    return np.array(k)
def recover_master(pairs16, eps=1e-4):
    """pairs16: list of (C, C') as 16-byte numpy arrays. Returns the master key or None. No plaintext is used."""
    k10 = np.zeros(16, np.int64)
    for j in range(4):
        g = column_attack([(C[COL[j]], Cf[COL[j]]) for C, Cf in pairs16], eps=eps)
        if g is None: return None
        k10[COL[j]] = g
    return master_from_k10(k10)
