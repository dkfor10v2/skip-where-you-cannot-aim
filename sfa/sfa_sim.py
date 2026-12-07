"""SFA (faulty ciphertexts only, SEI) under the unknown-index skip model, reduced key guess:
two of the four K10 bytes of a column are guessed (2^16 candidates), the other two are fixed to the correct value.
Reports the rank of the correct candidate as the number of faulty ciphertexts grows.
   usage: python3 sfa_sim.py TRIALS N1,N2,... SEED      (e.g. 15 1000,1500,2000,3000 21)"""
import os, sys, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); ATT = os.path.join(HERE, '..', 'attack')
d = np.load(os.path.join(ATT, 'template_ss16.npz')); F = d['F'].astype(np.int64); M = F.shape[0]
trials = int(sys.argv[1]); Ns = [int(v) for v in sys.argv[2].split(',')]
def xt(a): return ((a << 1) ^ (0x1b if a & 0x80 else 0)) & 0xff
def gm(a, b):
    r = 0
    while b:
        if b & 1: r ^= a
        a = xt(a); b >>= 1
    return r
MUL = np.array([[gm(a, b) for a in range(256)] for b in range(16)], dtype=np.int64)
sys.path.insert(0, ATT); from circuits import SBOX
S = np.array(SBOX, dtype=np.int64)
assert len(set(S.tolist())) == 256
SI = np.argsort(S)
MCm = [[2, 3, 1, 1], [1, 2, 3, 1], [1, 1, 2, 3], [3, 1, 1, 2]]; IMC = [[14, 11, 13, 9], [9, 14, 11, 13], [13, 9, 14, 11], [11, 13, 9, 14]]
rng = np.random.default_rng(int(sys.argv[3]))
cand = np.arange(1 << 16); g0, g1 = cand >> 8, cand & 0xff
res = {N: [] for N in Ns}
for t in range(trials):
    k = rng.integers(0, 256, 4); k9 = rng.integers(0, 256, 4); Nmax = max(Ns)
    J = rng.integers(0, M, Nmax); X = rng.integers(0, 256, (Nmax, 4))
    Y = np.stack([F[J, b, X[:, b]] for b in range(4)], 1)          # faulty S-box outputs (one diagonal)
    W = np.zeros_like(Y)
    for r in range(4):
        for c in range(4): W[:, r] ^= MUL[MCm[r][c], Y[:, c]]
    W ^= k9; C = S[W] ^ k                                            # faulty ciphertext bytes of the column
    hist = np.zeros((4, 1 << 16, 256), dtype=np.int64); done = 0
    w2 = SI[C[:, 2] ^ k[2]]; w3 = SI[C[:, 3] ^ k[3]]
    for N in sorted(Ns):
        for lo in range(done, N, 32):
            hi = min(lo + 32, N)
            w0 = SI[C[lo:hi, 0][:, None] ^ g0[None]]; w1 = SI[C[lo:hi, 1][:, None] ^ g1[None]]
            for r in range(4):
                z = MUL[IMC[r][0], w0] ^ MUL[IMC[r][1], w1] ^ (MUL[IMC[r][2], w2[lo:hi]] ^ MUL[IMC[r][3], w3[lo:hi]])[:, None]
                hist[r] += np.bincount((cand[None] * 256 + z).ravel(), minlength=(1 << 24)).reshape(1 << 16, 256)
        done = N
        p = hist / N; sei = ((p - 1 / 256) ** 2).sum(2).sum(0)
        true = (k[0] << 8) | k[1]
        res[N].append(int((sei > sei[true]).sum()) + 1)
    print('trial', t, {N: res[N][-1] for N in Ns}, flush=True)
for N in Ns:
    r = np.array(res[N]); print('N=%5d  rank-1 rate %.2f  median rank %d' % (N, np.mean(r == 1), np.median(r)))
