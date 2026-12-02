# Instruction-level SDDT of the ninth-round S-box block of SS16 (Section IV, Section VI-A):
# assemble the 145-instruction block, replace one instruction at a time by a NOP of the same size, run it in Unicorn
# on all 256 inputs of the bitsliced lanes, and record the S-box outputs for 16 random register/stack contexts.
import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import sys, numpy as np
from uc_armblock import build, sddt
from circuits import SBOX
from ss16_locate import block
code, ins = build([t for _, t, _, _ in block], 'ss16')
F, outregs, comp = sddt(code, ins, [f'r{i}' for i in range(4, 12)], SBOX)
pure = np.array([(F[j] == F[j][0]).all() for j in range(len(ins))])
P = np.array([np.bincount((SBOX[None, :] ^ F[j]).ravel(), minlength=256) / F[j].size for j in range(len(ins))])
from stats import pair_template
T = pair_template(P)
np.savez(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), 'build', 'template_ss16.npz'), F=F.astype(np.uint8), pure=pure, P=P, T=T,
         instr=np.array([t for _, t, _, _ in block]))
print(len(ins), 'instructions; outputs in', outregs, 'complemented', comp, '; context-free', int(pure.sum()))
