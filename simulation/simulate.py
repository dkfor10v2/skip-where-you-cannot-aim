"""Simulation of Section VI (Fig. 2, Table II) and of the fixed-instruction check in Section VII-F.
   Each injection skips one instruction of the ninth-round S-box block (uniform pi, or a fixed instruction with --instr),
   with random register/stack contexts for the context-dependent instructions; each trial uses a fresh random key.
   usage: python3 simulate.py N TRIALS SEED [--eps 1e-4] [--instr J]  > results.jsonl
   Output per trial: master-key success, per-column success of Algorithm 1, and per-column success of the cycle score T
   alone and of T with the shared bytes corrected (Table II), both as 'unique maximum over all 2^32 candidates'."""
import os, sys, json, argparse, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import core
import combo
from aes import expand, encrypt
from circuits import INV
ap = argparse.ArgumentParser(); ap.add_argument('N', type=int); ap.add_argument('trials', type=int); ap.add_argument('seed', type=int)
ap.add_argument('--eps', type=float, default=1e-4); ap.add_argument('--instr', type=int, default=None); a = ap.parse_args()
t = np.load(os.path.join(os.path.dirname(core.__file__), 'template_ss16.npz')); F = t['F'].astype(np.int64); M, R = F.shape[:2]
Te = (1 - a.eps) * core.T + a.eps / 65536; LT = np.log(Te); L1 = np.log(Te.sum(1))
def inject(rng, rk, pt):
    i = rng.integers(M) if a.instr is None else a.instr; ctx = rng.integers(0, R, 16)
    return encrypt(pt, rk), encrypt(pt, rk, fault9=lambda s: F[i, ctx, s])
def ablation(pairs, k):
    """T only / T with each byte's one-byte marginal subtracted once: is the correct key the unique maximum?"""
    S = [np.zeros((256, 256)) for _ in range(4)]; U_all = []
    for c, cp in pairs:
        U = [INV[c[r] ^ core.K] ^ INV[cp[r] ^ core.K] for r in range(4)]; U_all.append(U)
        for p in range(4): S[p] += LT[U[p][:, None], U[(p + 1) % 4][None, :]]
    tonly = combo.count_cycle(S, sum(S[r][k[r], k[(r + 1) % 4]] for r in range(4))) == 1
    Mr = [sum(L1[U[r]] for U in U_all) for r in range(4)]; Sc = [S[r] - Mr[r][:, None] for r in range(4)]
    corr = combo.count_cycle(Sc, sum(Sc[r][k[r], k[(r + 1) % 4]] for r in range(4))) == 1
    return dict(tonly=bool(tonly), corr=bool(corr))
rng = np.random.default_rng(a.seed)
for trial in range(a.trials):
    key = rng.integers(0, 256, 16); rk = expand(key); data = [inject(rng, rk, rng.integers(0, 256, 16)) for _ in range(a.N)]
    cols, ab, guess = [], [], np.zeros(16, np.int64)
    for j in range(4):
        k = [int(v) for v in rk[10][core.COL[j]]]; pairs = [(C[core.COL[j]], Cf[core.COL[j]]) for C, Cf in data]
        g = core.column_attack(pairs, eps=a.eps); cols.append(g == tuple(k)); ab.append(ablation(pairs, k))
        if g: guess[core.COL[j]] = g
    print(json.dumps(dict(N=a.N, seed=a.seed, t=trial, eps=a.eps, instr=a.instr, cols=[bool(c) for c in cols], ab=ab,
                          master=bool(all(cols) and (core.master_from_k10(guess) == key).all()))), flush=True)
