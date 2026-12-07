"""Section VII: fault classes, measured pi, and the success rates of Fig. 5 from the device records.
   For each key, the first 30 faulty ciphertexts (C' != C) in collection order form its pool; for each N, 100 attempts
   (key = trial mod 20) run the attack on N ciphertexts drawn from the pool without replacement. At N = 30 the five
   attempts of a key use the same pool. Seeds follow the original evaluation, so the rates match Fig. 5 exactly.
   usage: python3 device_eval.py [--cells none,between-db6,...] [--N 4,5,6,8,10,20,30] [--eps 1e-4] [--classes]"""
import os, sys, json, argparse, collections, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', '..', 'attack')); sys.path.insert(0, HERE)
from core import recover_master
CELLS = ['none', 'between-db6', 'between-db7', 'between-db8', 'inside-db6', 'inside-db7', 'inside-db8']   # index = seed coordinate
POOL, TRIALS = 30, 100
ap = argparse.ArgumentParser(); ap.add_argument('--data', default=os.path.join(HERE, '..', 'data'))
ap.add_argument('--cells', default=','.join(CELLS)); ap.add_argument('--N', default='4,5,6,8,10,20,30'); ap.add_argument('--eps', default='1e-4')
ap.add_argument('--classes', action='store_true', help='also classify every faulty ciphertext with the known key (evaluation only)'); a = ap.parse_args()
keys = [l.strip().lower() for l in open(os.path.join(a.data, 'keys.txt')) if l.strip()]
def hexarr(h): return np.frombuffer(bytes.fromhex(h), np.uint8).astype(np.int64)
for cell in a.cells.split(','):
    recs = [json.loads(l) for l in open(os.path.join(a.data, 'records', cell + '.jsonl'))]
    pools = {k: [] for k in keys}
    for r in recs:
        if r.get('faulty') is None or r.get('correct') is None or r['faulty'] == r['correct']: continue
        if len(pools[r['key']]) < POOL: pools[r['key']].append((hexarr(r['correct']), hexarr(r['faulty'])))
    assert all(len(p) == POOL for p in pools.values()), 'fewer than 30 faulty ciphertexts for some key'
    print(f'{cell}: {len(recs)} injections')
    if a.classes:
        from identify_skip import classify
        cls = collections.Counter(); cand = collections.Counter()
        for r in recs:
            c, js = classify(r); cls[c] += 1
            for j in js: cand[j] += 1 / len(js)
        faults = cls['single'] + cls['ambiguous'] + cls['out_of_model']
        print(f'  classes {dict(cls)}; explained by a single skip: {100 * (faults - cls["out_of_model"]) / faults:.1f}% of {faults} faulty ciphertexts;'
              f' instructions involved: {len(cand)}; most frequent {[(j, round(v)) for j, v in cand.most_common(3)]}')
    for eps in [float(x) for x in a.eps.split(',')]:
        row = []
        for N in [int(x) for x in a.N.split(',')]:
            rng = np.random.default_rng(np.random.SeedSequence([20261127, CELLS.index(cell), int(eps * 1e8), N])); ok = 0
            for t in range(TRIALS):
                key = keys[t % len(keys)]; idx = rng.choice(POOL, N, replace=False)
                mk = recover_master([pools[key][int(i)] for i in idx], eps=eps)
                ok += mk is not None and bytes(mk.astype(np.uint8)).hex() == key
            row.append(f'N={N}: {ok}%'); print(f'  eps={eps:g} N={N}: {ok}%', flush=True)
