"""Figures of the success rate over the number of ciphertext pairs: simulation (Fig. 2, Sec. VI) and device (Fig. 5, Sec. VII).
   usage: python3 plot_success.py [outdir]   -> fig_success_sim.pdf, fig_success_device.pdf"""
import os, sys, csv, glob, json, collections
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
HERE = os.path.dirname(os.path.abspath(__file__)); out = sys.argv[1] if len(sys.argv) > 1 else '.'
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8, 'axes.linewidth': 0.6, 'xtick.major.width': 0.6, 'ytick.major.width': 0.6})
BLUE, ORANGE, AQUA, INK, GRID = '#257de0', '#f47230', '#00b894', '#333333', '#e6e6e6'
def style(ax, ticks):
    ax.set_xscale('log'); ax.set_xticks(ticks); ax.set_xticklabels([str(t) for t in ticks]); ax.minorticks_off()
    ax.set_ylim(-3, 103); ax.set_yticks(range(0, 101, 20)); ax.grid(True, color=GRID, lw=0.5); ax.set_axisbelow(True)
    for s in ('top', 'right'): ax.spines[s].set_visible(False)
# simulation: uniform pi, 100 trials per N
R = collections.defaultdict(list)
for f in glob.glob(os.path.join(HERE, 'simulation', 'results', 'uniform_*.jsonl')):
    for l in open(f): r = json.loads(l); R[r['N']].append(r)
Ns = sorted(R)
col = [100 * sum(c for r in R[N] for c in r['cols']) / (4 * len(R[N])) for N in Ns]
mas = [100 * sum(r['master'] for r in R[N]) / len(R[N]) for N in Ns]
fig, ax = plt.subplots(figsize=(3.5, 1.8))
ax.plot(Ns, col, color=ORANGE, lw=1.5, marker='s', ms=4, label='Column key')
ax.plot(Ns, mas, color=BLUE, lw=1.5, marker='o', ms=4, label='Master key')
style(ax, Ns); ax.set_xlabel('Ciphertext pairs $N$'); ax.set_ylabel('Success rate (%)')
ax.legend(frameon=False, loc='lower right'); fig.tight_layout(pad=0.3); fig.savefig(os.path.join(out, 'fig_success_sim.pdf'))
# device: eps = 1e-4, 100 attempts per N
rows = {r['configuration']: [int(r[k]) for k in r if k != 'configuration'] for r in csv.DictReader(open(os.path.join(HERE, 'experiment', 'data', 'success_eps1e-4.csv')))}
N = [4, 5, 6, 8, 10, 20, 30]
fig, axs = plt.subplots(1, 2, figsize=(3.5, 1.9), sharey=True)
for ax, form, title in zip(axs, ('between', 'inside'), ('Delays between rounds', 'Delays inside S-box layer')):
    ax.plot(N, rows['none'], color=INK, lw=1.2, ls='--', marker='x', ms=4, label='No delays')
    for b, c, m in ((6, BLUE, 'o'), (7, ORANGE, 's'), (8, AQUA, '^')):
        ax.plot(N, rows[f'{form}-db{b}'], color=c, lw=1.5, marker=m, ms=3.5, label=f'$b={b}$')
    style(ax, N); ax.set_title(title, fontsize=8); ax.set_xlabel('Ciphertext pairs $N$'); ax.tick_params(axis='x', labelsize=7)
axs[0].set_ylabel('Success rate (%)')
h, l = axs[0].get_legend_handles_labels()
fig.legend(h, l, ncol=4, frameon=False, loc='lower center', fontsize=7, handlelength=2.2, columnspacing=1.0)
fig.tight_layout(pad=0.3, rect=(0, 0.1, 1, 1)); fig.savefig(os.path.join(out, 'fig_success_device.pdf'))
