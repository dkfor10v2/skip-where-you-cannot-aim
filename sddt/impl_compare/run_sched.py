import os, sys; _d = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [_d, os.path.join(_d, '..'), os.path.join(_d, '..', '..', 'attack')]
import sys,pickle,numpy as np,time; 
from uc_armblock import build,sddt; from circuits import SBOX
name=sys.argv[1]
lines=[l.split('//')[0].strip() for l in open(f'sched_{name}.s') if l.split('//')[0].strip()]
code,ins=build(lines,name); t=time.time()
F,outregs,comp=sddt(code,ins,[f'r{i}' for i in range(4,12)],SBOX)
pure=np.array([(F[j]==F[j][0]).all() for j in range(len(ins))])
pickle.dump((F,pure,ins),open(f'F_{name}.pkl','wb'))
print(name,len(ins),'instr, outputs',outregs,'complemented',comp,'pure',int(pure.sum()),'crash',int((F<0).any(axis=(1,2)).sum()),f'{time.time()-t:.0f}s')
