import os, sys; _d = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [_d, os.path.join(_d, '..'), os.path.join(_d, '..', '..', 'attack')]
import sys,re
from parsers import ks_macro
prog,params=ks_macro(os.path.join(_d, '..', '..', 'third_party', 'ks', 'aes-gcm-128-const-intel64-20090611', 'common.pq'))
xmm={p:f'%xmm{i}' for i,p in enumerate(params)}
MN={'xor':'pxor','and':'pand','or':'por','mov':'movdqa'}
asm=[]
for op,d,srcs in prog:
    s=srcs[-1]; asm.append(f'{MN[op]} {xmm[s]}, {xmm[d]}')
mn=[a.split()[0] for a in asm]
