"""Template mismatch (Sec. VIII, Knowledge of the code): each injection skips one instruction of an S-box circuit
   drawn at random per encryption from a set of circuits, while the attack always uses the template of the SS16 circuit.
   usage: python3 simulation/template_mismatch.py N TRIALS SEED CIRCUITS
          CIRCUITS: comma list of ss16, sbox_115_renamed, sbox_d16c
   The faulty S-box tables F_<name>.pkl of the other circuits are made by sddt/impl_compare/run_sched.py
   (run inside sddt/impl_compare); set FDIR to use another directory.
   Paper (six pairs, 100 trials):  N=6 TRIALS=100 SEED=206 sbox_115_renamed -> 83%;  SEED=306 sbox_d16c -> 86%
   Results: simulation/results/template_mismatch.jsonl (one JSON line per trial)."""
import os, sys, json, pickle, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); REPO = os.environ.get('REPO', os.path.join(HERE, '..'))
sys.path.insert(0, os.path.join(REPO, 'attack'))
import core
from aes import expand, encrypt
N, TRIALS, SEED = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); names = sys.argv[4].split(',')
FS = []
for n in names:
    if n == 'ss16': FS.append(np.load(os.path.join(REPO, 'attack', 'template_ss16.npz'))['F'].astype(np.int64))
    else: FS.append(np.asarray(pickle.load(open(os.path.join(os.environ.get('FDIR', os.path.join(REPO, 'sddt', 'impl_compare')), f'F_{n}.pkl'), 'rb'))[0]).astype(np.int64))
rng = np.random.default_rng(SEED); eps = 1e-4
def inject(rk, pt):
    F = FS[rng.integers(len(FS))]; i = rng.integers(F.shape[0]); ctx = rng.integers(0, F.shape[1], 16)
    return encrypt(pt, rk), encrypt(pt, rk, fault9=lambda s: F[i, ctx, s])
for trial in range(TRIALS):
    key = rng.integers(0, 256, 16); rk = expand(key); data = [inject(rk, rng.integers(0, 256, 16)) for _ in range(N)]
    cols, guess = [], np.zeros(16, np.int64)
    for j in range(4):
        k = tuple(int(v) for v in rk[10][core.COL[j]]); g = core.column_attack([(C[core.COL[j]], Cf[core.COL[j]]) for C, Cf in data], eps=eps)
        cols.append(g == k)
        if g: guess[core.COL[j]] = g
    print(json.dumps(dict(N=N, seed=SEED, t=trial, circuits=names, cols=[bool(c) for c in cols],
                          master=bool(all(cols) and (core.master_from_k10(guess) == key).all()))), flush=True)
