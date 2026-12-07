"""Section VII-E (evaluation only, uses the known key): contribution of pairs outside the single-skip model.
   For each key, the pool of Section VII-A (first 30 faulty ciphertexts) is split into pairs explained by a single skip
   in the ninth-round S-box block (classes single/ambiguous of identify_skip.py) and the others; the attack
   (eps = 1e-4) is run on each part separately. Also reports, over all out-of-model faulty ciphertexts of a cell, the
   share that leaves at least one byte of the ninth-round S-box output unchanged.
   usage: python3 out_of_model.py [--cells between-db6,...]"""
import os, sys, json, argparse, collections, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); ATT = os.path.join(HERE, '..', '..', 'attack'); sys.path.insert(0, ATT); sys.path.insert(0, HERE)
from identify_skip import classify, round9_input
from core import recover_master
from aes import expand, SRi, MCsi
from circuits import SBOX, INV
ap = argparse.ArgumentParser(); ap.add_argument('--data', default=os.path.join(HERE, '..', 'data'))
ap.add_argument('--cells', default='between-db6,between-db7,between-db8,inside-db6,inside-db7,inside-db8'); a = ap.parse_args()
keys = [l.strip().lower() for l in open(os.path.join(a.data, 'keys.txt')) if l.strip()]
hx = lambda h: np.frombuffer(bytes.fromhex(h), np.uint8).astype(np.int64)
def recovered(rs, k):
    if not rs: return False
    mk = recover_master([(hx(r['correct']), hx(r['faulty'])) for r in rs], eps=1e-4)
    return mk is not None and bytes(mk.astype(np.uint8)).hex() == k
for cell in a.cells.split(','):
    recs = [json.loads(l) for l in open(os.path.join(a.data, 'records', cell + '.jsonl'))]
    pools = {k: [] for k in keys}; n_oom = n_zero = 0
    for r in recs:
        c, _ = classify(r)
        if c == 'out_of_model':
            rk = expand(hx(r['key'])); x = round9_input(hx(r['ctr_block']), rk)
            d = SRi(MCsi(INV[SRi(hx(r['faulty']) ^ rk[10])] ^ rk[9])) ^ SBOX[x]
            n_oom += 1; n_zero += bool((d == 0).any())
        if r.get('faulty') is None or r.get('correct') is None or r['faulty'] == r['correct']: continue
        if len(pools[r['key']]) < 30: pools[r['key']].append((r, c))
    nin, ok_in, ok_out = [], 0, 0
    for k in keys:
        inm = [r for r, c in pools[k] if c != 'out_of_model']; out = [r for r, c in pools[k] if c == 'out_of_model']
        nin.append(len(inm)); ok_in += recovered(inm, k); ok_out += recovered(out, k)
    print(f'{cell}: in-model pairs per pool {np.mean(nin):.1f} (min {min(nin)}, max {max(nin)}); keys recovered from in-model pairs only '
          f'{ok_in}/20, from out-of-model pairs only {ok_out}/20; out-of-model faulty ciphertexts with an unchanged byte of the '
          f'ninth-round S-box output {100 * n_zero / n_oom:.0f}% of {n_oom}', flush=True)
