"""Appendix figure: the full instruction-level SDDT of the target (145 skipped instructions x 256 output
   differences), as probabilities SDDT[j][delta]/2^8 on a log scale; zero entries are left white.
   Rows of context-dependent instructions are averaged over random contexts.
   usage: python3 plot_fig_sddt.py [out.pdf]"""
import os, sys, numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.colors import LogNorm
HERE = os.path.dirname(os.path.abspath(__file__))
P = np.load(os.path.join(HERE, '..', 'attack', 'template_ss16.npz'))['P']
out = sys.argv[1] if len(sys.argv) > 1 else 'fig_sddt_ss16.pdf'
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8})
from matplotlib.colors import ListedColormap
cmap = ListedColormap(plt.get_cmap('Blues')(np.linspace(0.3, 1.0, 256))); cmap.set_bad('white')
fig, ax = plt.subplots(figsize=(3.5, 2.5))
im = ax.imshow(np.ma.masked_equal(P, 0), aspect='auto', interpolation='nearest', cmap=cmap,
               norm=LogNorm(vmin=P[P > 0].min(), vmax=1), extent=(-0.5, 255.5, P.shape[0] + 0.5, 0.5))
tk = list(range(0, 256, 32)) + [255]; ax.set_xticks(tk); ax.set_xticklabels([f'0x{v:02X}' for v in tk], fontsize=6)
ax.set_yticks([1, 25, 50, 75, 100, 125, 145]); ax.tick_params(axis='y', labelsize=6)
ax.set_xlabel(r'Output difference $\delta$'); ax.set_ylabel(r'Skipped instruction $j$')
cb = fig.colorbar(im, ax=ax, pad=0.02, fraction=0.05); cb.ax.tick_params(labelsize=6)
cb.set_label(r'$\mathrm{SDDT}[j][\delta]/2^8$', fontsize=7)
fig.tight_layout(pad=0.3); fig.savefig(out)
print('nonzero entries: %.1f%%, min nonzero %.2e' % (100 * (P > 0).mean(), P[P > 0].min()))
