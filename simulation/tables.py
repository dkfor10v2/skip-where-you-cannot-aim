"""Print the data of Fig. 2, Table II, and the fixed-instruction comparison of Section VII-F from simulation results.
   usage: python3 tables.py [results_dir]"""
import sys, os, glob, json, collections
d = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), 'results')
def load(pattern):
    R = collections.defaultdict(list)
    for f in glob.glob(os.path.join(d, pattern)):
        for l in open(f): r = json.loads(l); R[r['N']].append(r)
    return dict(sorted(R.items()))
U = load('uniform_*.jsonl')
pct = lambda v: 100 * sum(v) / len(v)
r1 = lambda x: f'{int(10 * x + 0.5 + 1e-9) / 10:5.1f}'   # round half up
print('Fig. 2 (uniform pi):  N | column key % | master key % | trials')
for N, v in U.items():
    print(f'  {N:2d} | {r1(pct([c for r in v for c in r["cols"]]))} | {sum(r["master"] for r in v):3d} | {len(v)}')
print('Table II (column success %):  N | T only | T, shared bytes corrected | T then J')
for N, v in U.items():
    if N in (4, 6, 10):
        print(f'  {N:2d} | {r1(pct([a["tonly"] for r in v for a in r["ab"]]))} | {r1(pct([a["corr"] for r in v for a in r["ab"]]))} | {r1(pct([c for r in v for c in r["cols"]]))}')
I = load('instr32_*.jsonl')
if I:
    print('Section VII-F (every injection skips instruction 32):  N | master key % | trials')
    for N, v in I.items(): print(f'  {N:2d} | {r1(pct([r["master"] for r in v]))} | {len(v)}')
