"""Fig. 1: distribution D of the S-box output difference under uniform pi (log scale), and its data as CSV.
   usage: python3 plot_fig_D.py [out.pdf]"""
import os, sys, numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
HERE = os.path.dirname(os.path.abspath(__file__))
P = np.load(os.path.join(HERE, '..', 'attack', 'template_ss16.npz'))['P']; D = P.mean(0)
HW = np.array([bin(v).count('1') for v in range(256)]); out = sys.argv[1] if len(sys.argv) > 1 else 'fig_D_ss16_log.pdf'
np.savetxt(os.path.splitext(out)[0] + '.csv', np.c_[np.arange(256), D, HW], delimiter=',', header='delta,D,hamming_weight', comments='', fmt=['%d', '%.8e', '%d'])
plt.rcParams.update({'font.family': 'STIXGeneral', 'mathtext.fontset': 'stix', 'font.size': 8})
fig, ax = plt.subplots(figsize=(3.5, 1.9)); x = np.arange(256)
ax.bar(x[HW != 1], D[HW != 1], width=1.0, color='#34495e', label='other')
ax.bar(x[HW == 1], D[HW == 1], width=1.0, color='#c0392b', label='HW = 1')
ax.axhline(1 / 256, ls='--', lw=0.7, color='gray'); ax.text(228, 1 / 256 * 1.4, 'uniform (1/256)', ha='right', va='bottom', fontsize=6, color='gray', bbox=dict(fc='white', ec='none', pad=0.5))
ax.set_yscale('log'); ax.set_ylim(1e-5, 1); ax.set_xlim(-1, 256)
tk = list(range(0, 256, 32)) + [255]; ax.set_xticks(tk); ax.set_xticklabels([f'0x{v:02X}' for v in tk], fontsize=6)
ax.set_xlabel(r'Output difference $\delta$'); ax.set_ylabel(r'$D(\delta)$')
h, l = ax.get_legend_handles_labels(); ax.legend(h[::-1], l[::-1], ncol=2, fontsize=6, loc='upper center', frameon=False)
fig.tight_layout(pad=0.3); fig.savefig(out)
