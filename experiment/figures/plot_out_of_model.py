"""Figure of faults outside the fault model on the device (Sec. VII-C/D).
   (a) share of faulty ciphertexts explained by a single skip in the ninth-round S-box layer, per configuration;
   (b) keys recovered (of 20) from the pairs that follow the fault model only and from the other pairs only.
   Evaluation only: uses the known key (identify_skip.py) and the output of out_of_model.py.
   usage: python3 plot_out_of_model.py [outdir]   -> fig_out_of_model.pdf"""
import os, sys, re, json, collections, importlib.util
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
HERE = os.path.dirname(os.path.abspath(__file__)); EXP = os.path.join(HERE, '..'); out = sys.argv[1] if len(sys.argv) > 1 else '.'
spec = importlib.util.spec_from_file_location('ids', os.path.join(EXP, 'analysis', 'identify_skip.py'))
ids = importlib.util.module_from_spec(spec); spec.loader.exec_module(ids)
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8, 'axes.linewidth': 0.6,
                     'xtick.major.width': 0.6, 'ytick.major.width': 0.6})
BLUE, ORANGE, INK, GRID = '#257de0', '#f47230', '#333333', '#e6e6e6'
CONFIGS = ['none'] + [f'{f}-db{b}' for f in ('between', 'inside') for b in (6, 7, 8)]

share = {}
for cfg in CONFIGS:
    c = collections.Counter(ids.classify(json.loads(l))[0] for l in open(os.path.join(EXP, 'data', 'records', cfg + '.jsonl')))
    faulty = c['single'] + c['ambiguous'] + c['out_of_model']
    share[cfg] = 100 * (c['single'] + c['ambiguous']) / faulty
keys = {}
for l in open(os.path.join(EXP, 'analysis', 'out_of_model_results.txt')):
    m = re.match(r'(\S+): .*in-model pairs only (\d+)/20, from out-of-model pairs only (\d+)/20', l)
    if m: keys[m.group(1)] = (int(m.group(2)), int(m.group(3)))

def xlabels(ax, cfgs):
    ax.set_xticks(range(len(cfgs)))
    ax.set_xticklabels(['none' if c == 'none' else f"$b={c[-1]}$" for c in cfgs], fontsize=7)
    for name, lo, hi in (('Between rounds', 'between-db6', 'between-db8'), ('Inside S-box layer', 'inside-db6', 'inside-db8')):
        a, b = cfgs.index(lo), cfgs.index(hi)
        ax.annotate(name, xy=((a + b) / 2, 0), xycoords=('data', 'axes fraction'), xytext=(0, -19), textcoords='offset points',
                    ha='center', va='top', fontsize=7)

fig, axs = plt.subplots(2, 1, figsize=(3.5, 3.1), gridspec_kw=dict(hspace=0.95))
ax = axs[0]; x = range(len(CONFIGS)); s = [share[c] for c in CONFIGS]
ax.bar(x, s, width=0.62, color=BLUE, label='Single skip in the R9 S-box layer')
ax.bar(x, [100 - v for v in s], bottom=s, width=0.62, color=ORANGE, label='Outside the fault model')
for i, v in enumerate(s): ax.text(i, v + 2 if v < 80 else v - 2, (f'{v:.1f}' if v < 10 else f'{v:.0f}'), ha='center', va='bottom' if v < 80 else 'top',
                                  fontsize=6.5, color='white' if v >= 80 else INK)
ax.set_ylim(0, 100); ax.set_ylabel('Faulty ciphertexts (%)'); ax.set_title('(a) Fault effects', fontsize=8, pad=3)
ax.grid(True, axis='y', color=GRID, lw=0.5); ax.set_axisbelow(True); xlabels(ax, CONFIGS)
ax.legend(loc='upper center', bbox_to_anchor=(0.5, 1.42), ncol=2, frameon=False, fontsize=7, handlelength=1.2, columnspacing=1.2)

ax = axs[1]; D = CONFIGS[1:]; w = 0.36
a_ = [keys[c][0] for c in D]; b_ = [keys[c][1] for c in D]
ax.bar([i - w / 2 for i in range(len(D))], a_, width=w, color=BLUE, label='Pairs following the fault model only')
ax.bar([i + w / 2 for i in range(len(D))], b_, width=w, color=ORANGE, label='Other pairs only')
for i, (u, v) in enumerate(zip(a_, b_)):
    ax.text(i - w / 2, u + 0.4, str(u), ha='center', va='bottom', fontsize=6.5, color=INK)
    ax.text(i + w / 2, v + 0.4, str(v), ha='center', va='bottom', fontsize=6.5, color=INK)
ax.set_ylim(0, 23); ax.set_yticks(range(0, 21, 5)); ax.set_ylabel('Keys recovered (of 20)')
ax.set_title('(b) Key recovery from each part of the 30 pairs', fontsize=8, pad=3)
ax.grid(True, axis='y', color=GRID, lw=0.5); ax.set_axisbelow(True); xlabels(ax, D)
ax.legend(loc='upper center', bbox_to_anchor=(0.5, 1.42), ncol=2, frameon=False, fontsize=7, handlelength=1.2, columnspacing=1.2)
for a in axs:
    for sp in ('top', 'right'): a.spines[sp].set_visible(False)
fig.savefig(os.path.join(out, 'fig_out_of_model.pdf'), bbox_inches='tight'); fig.savefig(os.path.join(out, 'fig_out_of_model.png'), dpi=200, bbox_inches='tight')
print({c: round(share[c], 1) for c in CONFIGS}, keys)
