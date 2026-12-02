"""Evaluation only (uses the known key and counter block): identify which instruction of the ninth-round S-box block
   each injection skipped, by comparing the observed S-box output difference with the instruction-level SDDT.
   Classes: no_effect (C' == C), single (exactly one instruction explains all 16 bytes), ambiguous (several),
   out_of_model (none: e.g. multiple skips, a skip outside the S-box layer, or a fault in another round).
   usage: python3 identify_skip.py captures.jsonl [--by ext_offset] [--out pi.json] [--fig pi.pdf]"""
import sys, json, argparse, collections, numpy as np, os
ATTACK = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'attack'); sys.path.insert(0, ATTACK)
from aes import expand, encrypt, SR, SRi, MCs, MCsi
from circuits import SBOX, INV
t = np.load(os.path.join(ATTACK, 'template_ss16.npz')); F = t['F'].astype(np.int64); M = F.shape[0]
def round9_input(blk, rk):
    s = blk ^ rk[0]
    for r in range(1, 9): s = MCs(SR(SBOX[s])) ^ rk[r]
    return s
def classify(r):
    """Returns (class, candidate instructions) for one capture record (needs the key: evaluation only)."""
    if r.get('faulty') is None: return 'no_response', []
    if r['faulty'] == r['correct']: return 'no_effect', []
    key = np.frombuffer(bytes.fromhex(r['key']), np.uint8).astype(np.int64); rk = expand(key)
    blk = np.frombuffer(bytes.fromhex(r['ctr_block']), np.uint8).astype(np.int64)
    x = round9_input(blk, rk); Cf = np.frombuffer(bytes.fromhex(r['faulty']), np.uint8).astype(np.int64)
    y = SRi(MCsi(INV[SRi(Cf ^ rk[10])] ^ rk[9]))
    cand = [j for j in range(M) if all((F[j, :, x[b]] == y[b]).any() for b in range(16))]
    return ('single' if len(cand) == 1 else 'ambiguous' if cand else 'out_of_model'), cand
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('captures'); ap.add_argument('--by', default='ext_offset'); ap.add_argument('--out', default='pi.json'); ap.add_argument('--fig', default=None); a = ap.parse_args()
    cls = collections.defaultdict(collections.Counter); hist = collections.defaultdict(lambda: np.zeros(M)); total = collections.Counter()
    for l in open(a.captures):
        r = json.loads(l); g = r.get(a.by); total[g] += 1; c, cand = classify(r); cls[g][c] += 1
        if c == 'single': hist[g][cand[0]] += 1
        elif c == 'ambiguous': hist[g][cand] += 1.0 / len(cand)
    out = {str(g): {'injections': total[g], **cls[g], 'pi': (hist[g] / max(hist[g].sum(), 1)).round(5).tolist()} for g in sorted(total, key=lambda v: (v is None, v))}
    json.dump(out, open(a.out, 'w'), indent=1)
    for g in sorted(total, key=lambda v: (v is None, v)): print(a.by, g, dict(cls[g]))
    if a.fig:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        tot = sum(hist.values()); tot = tot / max(tot.sum(), 1)
        fig, ax = plt.subplots(figsize=(3.5, 1.8)); ax.bar(np.arange(M), tot, width=1.0, color='#34495e')
        ax.axhline(1 / M, ls='--', lw=0.6, color='gray'); ax.set_xlabel('Instruction index $j$'); ax.set_ylabel(r'$\pi_j$'); fig.tight_layout(pad=0.3); fig.savefig(a.fig)

