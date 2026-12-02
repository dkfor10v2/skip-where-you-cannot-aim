import numpy as np
from circuits import SBOX,INV,gmul
from mc import MC,MCinv
RCON=[0x01,0x02,0x04,0x08,0x10,0x20,0x40,0x80,0x1b,0x36]
def expand(key):
    w=[list(key[4*i:4*i+4]) for i in range(4)]
    for i in range(4,44):
        t=list(w[i-1])
        if i%4==0: t=[SBOX[b] for b in t[1:]+t[:1]]; t[0]^=RCON[i//4-1]
        w.append([w[i-4][j]^t[j] for j in range(4)])
    return [np.array(sum(w[4*r:4*r+4],[]),dtype=np.int64) for r in range(11)]
def k9_from_k10(k10):
    w=[list(k10[4*i:4*i+4]) for i in range(4)]          # words 40..43
    w39=[w[3][j]^w[2][j] for j in range(4)]; w38=[w[2][j]^w[1][j] for j in range(4)]; w37=[w[1][j]^w[0][j] for j in range(4)]
    t=[SBOX[b] for b in w39[1:]+w39[:1]]; t[0]^=RCON[9]
    w36=[w[0][j]^t[j] for j in range(4)]
    return np.array(w36+w37+w38+w39,dtype=np.int64)
SRIDX=np.array([4*((c+r)%4)+r for c in range(4) for r in range(4)])   # new[4c+r]=old[SRIDX]
SRINV=np.argsort(SRIDX)
def SR(s): return s[...,SRIDX]
def SRi(s): return s[...,SRINV]
def MCs(s): return np.concatenate([MC(s[...,4*c:4*c+4]) for c in range(4)],-1)
def MCsi(s): return np.concatenate([MCinv(s[...,4*c:4*c+4]) for c in range(4)],-1)
def encrypt(pt,rk,fault9=None):
    s=pt^rk[0]
    for r in range(1,11):
        y=SBOX[s] if not (r==9 and fault9 is not None) else fault9(s)
        s=SR(y)
        if r<10: s=MCs(s)
        s=s^rk[r]
    return s
if __name__=='__main__':
    key=np.arange(16); pt=np.array([0x00,0x11,0x22,0x33,0x44,0x55,0x66,0x77,0x88,0x99,0xaa,0xbb,0xcc,0xdd,0xee,0xff])
    rk=expand(key); ct=encrypt(pt,rk)
    print('FIPS-197 C.1:',bytes(ct.astype(np.uint8)).hex(),'expected 69c4e0d86a7b0430d8cdb78070b4c55a')
    print('k9_from_k10 ok:',bool((k9_from_k10(rk[10])==rk[9]).all()))
