"""Information per faulty ciphertext for a statistical fault attack (faulty ciphertexts only) under the
   unknown-index skip model, SS16, uniform pi: the distribution of the faulty S-box output S_J(x).
   usage: python3 sfa_info.py"""
import os, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
d = np.load(os.path.join(HERE, '..', 'attack', 'template_ss16.npz')); F = d['F'].astype(np.int64); M = F.shape[0]
pi = np.full(M, 1 / M)
# P_j,b(y) = #{x : S_j(x) = y} / 256, per lane b
Pjb = np.zeros((M, 16, 256))
for j in range(M):
    for b in range(16):
        Pjb[j, b] = np.bincount(F[j, b], minlength=256) / 256
Pj = Pjb.mean(1)                       # lane-averaged
P1 = pi @ Pj
kl = lambda p: float(np.sum(p[p > 0] * np.log2(p[p > 0] * 256)))
cap = lambda p: float(np.sum((p - 1 / 256) ** 2) * 256)
print('fraction of skips that keep S_j a permutation: %.3f' % np.mean([(Pj[j] > 0).all() and np.allclose(Pj[j], 1/256) for j in range(M)]))
print('single byte: KL(P1||U) = %.4f bits, capacity = %.4f, H = %.3f bits' % (kl(P1), cap(P1), -np.sum(P1[P1>0]*np.log2(P1[P1>0]))))
# joint of 4 bytes (shared J), shifts known: MC estimate of KL = 32 - H
rng = np.random.default_rng(1); n = 400000
J = rng.integers(0, M, n); X = rng.integers(0, 256, (n, 4))
Y = np.stack([F[J, b, X[:, b]] for b in range(4)], 1)
lp = np.zeros(n)
pjy = np.stack([Pjb[:, b, Y[:, b]] for b in range(4)], 0)  # (4, M, n)
p = (pi[:, None] * pjy.prod(0)).sum(0)
H = -np.mean(np.log2(p)); se = np.std(np.log2(p)) / np.sqrt(n)
print('four bytes (one column), shifts known: KL = %.3f +- %.3f bits per faulty ciphertext' % (32 - H, se))
# independent-bytes sum for comparison
print('sum of four single-byte KL = %.3f bits' % (4 * kl(P1)))
# skip observed on the device (str r3, [sp, #8])
j = [i for i, s in enumerate(d['instr']) if 'str' in s and 'sp, #8]' in s][0]
print('device instruction %d (%s): single-byte KL = %.4f bits, capacity = %.4f' % (j, d['instr'][j], kl(Pj[j]), cap(Pj[j])))
