import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import sys, numpy as np, pickle
from uc_ss16 import ctr, keysched
from ss16_locate import block
from aes import expand, encrypt, SRi, MCsi
from circuits import SBOX, INV
_t=np.load(sys.argv[1] if len(sys.argv)>1 else os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','attack','template_ss16.npz')); F,pure=_t['F'].astype(np.int64),_t['pure']
NOP={2:bytes.fromhex('00bf'),4:bytes.fromhex('aff30080')}
def r9_sbox_in(blk,rk):
    s=np.array(list(blk))^rk[0]
    for r in range(1,9):
        from aes import SR,MCs
        s=MCs(SR(SBOX[s]))^rk[r]
    return s                                     # input of round-9 SubBytes
def y9_from_ct(C,rk):
    return SRi(MCsi(INV[SRi(np.array(list(C))^rk[10])]^rk[9]))
rng=np.random.default_rng(2026); runs=[]
for t in range(4):
    key=bytes(rng.integers(0,256,16).astype(np.uint8)); nonce=bytes(rng.integers(0,256,12).astype(np.uint8)); c0=int(rng.integers(0,2**32))
    rkb=keysched(key); rk=expand(np.array(list(key)))
    b1=c0.to_bytes(4,'little')+nonce; b2=(int.from_bytes(b1,'big')+1).to_bytes(16,'big')
    runs.append((key,nonce,c0,rkb,rk,[r9_sbox_in(b1,rk),r9_sbox_in(b2,rk)]))
exact=0; ctx_in_support=0; ctx_total=0; mism=[]
for j,(ln,ins,off,sz) in enumerate(block):
    ok=True
    for key,nonce,c0,rkb,rk,xs in runs:
        out=ctr(key,nonce,c0,bytes(32),patch=[(off,NOP[sz])],rk=rkb)
        for b,x in enumerate(xs):
            yobs=y9_from_ct(out[16*b:16*b+16],rk)
            if pure[j]:
                if not (yobs==F[j,0,x]).all(): ok=False
            else:
                ctx_total+=16; ctx_in_support+=int(sum((F[j,:,x[q]]==yobs[q]).any() for q in range(16)))
    if pure[j]: exact+=ok
    if pure[j] and not ok: mism.append((j,ins))
print(f'context-free instructions: {exact}/{int(pure.sum())} match the model exactly on all 8 blocks x 16 S-boxes')
print(f'context-dependent instructions: {ctx_in_support}/{ctx_total} observed S-box outputs lie in the template support')
print('mismatches:',mism[:5])
# NIST SP 800-38A, F.5.1 (CTR-AES128.Encrypt), first block; SS16 stores the 32-bit counter in the first four bytes (little endian)
k=bytes.fromhex('2b7e151628aed2a6abf7158809cf4f3c'); cb=bytes.fromhex('f0f1f2f3f4f5f6f7f8f9fafbfcfdfeff')
o=ctr(k,cb[4:],int.from_bytes(cb[:4],'little'),bytes.fromhex('6bc1bee22e409f96e93d7e117393172a'))
print('NIST SP 800-38A CTR test vector:', 'pass' if o.hex()=='874d6191b620e3261bef6864990db6ce' else 'FAIL')
