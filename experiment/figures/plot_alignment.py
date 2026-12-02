"""Fig.: traces of the between-rounds delay configuration (b = 6) aligned at the trigger and at a detected round,
   and the spread of the detected round start. Heatmaps reuse the rasters of the original figure; the histogram is
   recomputed from localization-per-trace.csv."""
import os, sys, csv, numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from PIL import Image
HERE = os.path.dirname(os.path.abspath(__file__)); D = HERE; CSV = os.path.join(HERE, "..", "data", "localization-per-trace.csv"); out = sys.argv[1] if len(sys.argv) > 1 else "fig_delay_alignment.pdf"
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8, 'axes.linewidth': 0.6})
ext = (-638, 1914, 100, 0)                                   # 0.5 and 1.5 round widths (1276 samples) around the start
rows = [r for r in csv.DictReader(open(CSV)) if r['cell'] == 'between-db6' and int(r['trace_index']) < 100 and r['finite_location'] == 'True']
st = np.array([int(r['round9_start_stored_sample']) for r in rows]); off = st - np.median(st)
fig, axs = plt.subplots(3, 1, figsize=(3.5, 3.3), gridspec_kw=dict(height_ratios=[1, 1, 0.9]))
for ax, i, t, xl in ((axs[0], 0, '(a) Aligned at the trigger', 'Sample relative to the median detected round start'),
                     (axs[1], 1, '(b) Aligned at a detected round start', 'Sample relative to the detected round start')):
    ax.imshow(np.asarray(Image.open(os.path.join(D, ('alignment_trigger_between-db6.png', 'alignment_round_between-db6.png')[i]))), extent=ext, aspect='auto', interpolation='bilinear')
    ax.axvline(0, color='#f47230', lw=0.8); ax.set_title(t, fontsize=8, pad=3); ax.set_ylabel('Trace')
    ax.set_yticks([0, 50, 100]); ax.set_xlabel(xl, labelpad=1)
axs[2].hist(off / 4, bins=24, color='#34495e', edgecolor='white', linewidth=0.4)
axs[2].set_title('(c) Detected round start relative to its median', fontsize=8, pad=3)
axs[2].set_xlabel('Target cycles', labelpad=1); axs[2].set_ylabel('Traces')
for s in ('top', 'right'): axs[2].spines[s].set_visible(False)
fig.tight_layout(pad=0.3, h_pad=0.6); fig.savefig(out)
print('traces', len(off), 'std (cycles) %.0f' % (off.std() / 4), 'range', off.min() / 4, off.max() / 4)
