import numpy as np
from circuits import gmul
_mul=np.array([[gmul(a,b) for b in range(256)] for a in range(16)])
def MC(v,m=((2,3,1,1),(1,2,3,1),(1,1,2,3),(3,1,1,2))):
    out=np.zeros_like(v)
    for r in range(4):
        acc=0
        for c in range(4): acc=acc^_mul[m[r][c]][v[...,c]]
        out[...,r]=acc
    return out
def MCinv(v): return MC(v,((14,11,13,9),(9,14,11,13),(13,9,14,11),(11,13,9,14)))
