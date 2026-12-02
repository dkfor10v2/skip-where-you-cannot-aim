# Statistics of Sections IV and V-A (Table I, Table V) from the instruction-level SDDT, uniform pi.
import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import sys, numpy as np, collections
from circuits import gmul
from stats import fwht
t = np.load(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack', 'template_ss16.npz'))
P, T, ins = t['P'], t['T'], [str(s) for s in t['instr']]
M = len(P); D = P.mean(0)
H = lambda p: -(p[p > 0] * np.log2(p[p > 0])).sum()
HW = np.array([bin(v).count('1') for v in range(256)])
typ = [s.split()[0].split('.')[0].upper() for s in ins]
print('M =', M, dict(collections.Counter(typ)))
for k in ('AND', 'EOR', 'LDR', 'STR'):
    print(f'  mean Pr[Delta=0] {k}: {np.mean([P[j, 0] for j in range(M) if typ[j] == k]):.3f}')
for g, idx in enumerate((np.arange(0, 48), np.arange(48, 97), np.arange(97, M))):   # three consecutive groups of 48, 49, 48 instructions
    d = P[idx].mean(0); nz = d[1:] / d[1:].sum()
    print(f'  group {g + 1}: mean HW of nonzero {nz @ HW[1:]:.2f}, HW-1 fraction {nz[HW[1:] == 1].sum():.2f}')
nz = D[1:] / D[1:].sum()
print(f'D(0) = {D[0]:.3f}; mean HW of nonzero {nz @ HW[1:]:.2f} (uniform {HW[1:].mean():.2f}); HW-1 fraction {nz[HW[1:] == 1].sum():.3f}; H(D) = {H(D):.2f} bits; support {int((D > 0).sum())}')
# MixColumns
print(f'Pr[column of Delta = 0] = {np.mean(P[:, 0] ** 4):.3f}')
u1 = T.reshape(256, 256).sum(1)                       # marginal of one byte of u
print(f'Pr[u_r = 0] = {u1[0]:.3f}; H(u_r) = {H(u1):.2f} bits; H(D_MC^(2)) = {H(T):.2f} bits')
# H(D_MC^(4)) by Monte Carlo over the mixture (Delta is a bijective image of u)
from stats import h4_mc
H4, H4se = h4_mc(P); p0col = np.mean(P[:, 0] ** 4)
nzH4 = (H4 - (-p0col * np.log2(p0col))) / (1 - p0col) + np.log2(1 - p0col)  # entropy of the nonzero part
print(f'H(D_MC^(4)) = {H4:.2f} bits (Monte Carlo, s.e. {H4se:.3f})')
# support of D_MC^(4): union over instructions of (support of SDDT row)^4
masks = [sum(1 << j for j in range(M) if P[j, v] > 0) for v in range(256)]
ab = collections.Counter(masks[a] & masks[b] for a in range(256) for b in range(256))
items = list(ab.items()); cnt = sum(ca * cb for ma, ca in items for mb, cb in items if ma & mb)
print(f'admissible column differences: {cnt / 2 ** 32:.3f}')
# information per injection (Table I): KL divergence from uniform, injections with all guessed bytes zero discounted
def info(p, n):  # p: distribution over 2^n values with p[0] the all-zero probability
    q = p[1:] / p[1:].sum(); q = q[q > 0]
    return (1 - p[0]) * np.sum(q * np.log2(q * (2 ** n - 1)))
print(f'info per injection: 1 byte {info(u1, 8):.2f}, 2 bytes {info(T, 16):.2f}, 4 bytes {(1 - p0col) * (np.log2(2 ** 32 - 1) - nzH4):.1f} bits')
