"""Fig. 4: profiling traces with delays between rounds (b = 8), aligned at the trigger and at the round start found in
   each trace by the method of TBW21, and the spread of the detected start.
   usage: python3 plot_alignment.py [out.pdf]                       (from alignment_windows_between-db8.npz)
          python3 plot_alignment.py out.pdf traces-between-db8.npy  (recompute the windows from the full traces)"""
import os, sys, csv, numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
HERE = os.path.dirname(os.path.abspath(__file__)); CELL = 'between-db8'
WIN = os.path.join(HERE, f'alignment_windows_{CELL}.npz'); LOC = os.path.join(HERE, '..', 'data', 'localization-per-trace.csv')
SPC, W = 4, 1276                                    # stored samples per target cycle; round width in stored samples
lo, hi = -W // 2, 3 * W // 2
out = sys.argv[1] if len(sys.argv) > 1 else 'fig_delay_alignment.pdf'
if len(sys.argv) > 2:                               # traces 0-99 with their detected round start (TBW21)
    X = np.load(sys.argv[2], mmap_mode='r', allow_pickle=False)
    rows = sorted((r for r in csv.DictReader(open(LOC)) if r['cell'] == CELL and r['finite_location'] == 'True'
                   and int(r['trace_index']) < 100), key=lambda r: int(r['trace_index']))
    idx = np.array([int(r['trace_index']) for r in rows]); st = np.array([int(r['round9_start_stored_sample']) for r in rows])
    med = int(np.median(st))
    A = np.array([X[i, med + lo:med + hi] for i in idx], np.float32); B = np.array([X[i, s + lo:s + hi] for i, s in zip(idx, st)], np.float32)
    np.savez_compressed(WIN, trigger_aligned=A, round_aligned=B, round_start=st, trace_index=idx)
d = np.load(WIN); A, B, st = d['trigger_aligned'].astype(float), d['round_aligned'].astype(float), d['round_start']
def norm(M):    # one value per target cycle (peak of its four samples), then per-trace z-score
    M = M[:, :M.shape[1] // SPC * SPC].reshape(len(M), -1, SPC).max(2)
    return np.clip((M - M.mean(1, keepdims=True)) / M.std(1, keepdims=True), -2.5, 2.5)
def score(M): m = M.mean(0); return float(np.mean([np.corrcoef(r, m)[0, 1] for r in M]))
print('alignment score: trigger %.3f, detected round %.3f; std of the detected start %.0f cycles' % (score(A), score(B), st.std() / SPC))
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8, 'axes.linewidth': 0.6})
fig, axs = plt.subplots(3, 1, figsize=(3.5, 3.4), gridspec_kw=dict(height_ratios=[1, 1, 0.9]))
for ax, M, t, xl in ((axs[0], A, '(a) Aligned at the trigger', 'Cycles relative to the median detected round start'),
                     (axs[1], B, '(b) Aligned at the detected round start', 'Cycles relative to the detected round start')):
    ax.imshow(norm(M), extent=(lo / SPC, hi / SPC, len(M), 0), aspect='auto', interpolation='none', cmap='viridis', rasterized=True)
    ax.axvline(0, color='#f47230', lw=0.8); ax.set_title(t, fontsize=8, pad=3); ax.set_ylabel('Trace')
    ax.set_yticks([0, 50, 100]); ax.set_xlabel(xl, labelpad=1)
axs[2].hist((st - np.median(st)) / SPC, bins=24, color='#34495e', edgecolor='white', linewidth=0.4)
axs[2].set_title('(c) Detected round start relative to its median', fontsize=8, pad=3)
axs[2].set_xlabel('Target cycles', labelpad=1); axs[2].set_ylabel('Traces')
for s in ('top', 'right'): axs[2].spines[s].set_visible(False)
fig.tight_layout(pad=0.3, h_pad=0.6); fig.savefig(out, dpi=600)
