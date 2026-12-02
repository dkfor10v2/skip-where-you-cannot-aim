import os, sys; _d = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [_d, os.path.join(_d, '..'), os.path.join(_d, '..', '..', 'attack')]
import sys,subprocess,numpy as np,pickle
from unicorn import *; from unicorn.arm_const import *; import unicorn.arm_const as AC
from circuits import SBOX
BASE=0x10000; RAM=0x20000000; RET=0x1000
code=open('ctaes.bin','rb').read()
sym={l.split()[2]:int(l.split()[0],16) for l in subprocess.run(['arm-none-eabi-nm','ctaes.elf'],capture_output=True,text=True).stdout.splitlines() if len(l.split())==3}
F0=sym['SubBytes']; REGS=[getattr(AC,f'UC_ARM_REG_R{i}') for i in range(13)]+[UC_ARM_REG_LR]
def run(c,xs,ctx,trace=None):
    uc=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS); uc.mem_map(0,0x10000); uc.mem_map(BASE,0x10000); uc.mem_map(RAM,0x10000)
    uc.mem_write(BASE,c); uc.mem_write(RAM,ctx['stack'])
    st=np.zeros(8,np.uint16)
    for l,x in enumerate(xs):
        for k in range(8): st[k]|=((int(x)>>k)&1)<<l
    uc.mem_write(RAM+0x100,st.tobytes())
    for r,v in zip(REGS,ctx['regs']): uc.reg_write(r,int(v))
    uc.reg_write(UC_ARM_REG_R0,RAM+0x100); uc.reg_write(UC_ARM_REG_R1,0); uc.reg_write(UC_ARM_REG_SP,RAM+0x8000); uc.reg_write(UC_ARM_REG_LR,RET|1)
    if trace is not None: uc.hook_add(UC_HOOK_CODE,lambda u,a,s,d: trace.append((a-BASE,s)))
    uc.emu_start(F0|1,RET,count=100000)
    o=np.frombuffer(bytes(uc.mem_read(RAM+0x100,16)),np.uint16)
    return np.array([sum(((int(o[k])>>l)&1)<<k for k in range(8)) for l in range(len(xs))])
rng=np.random.default_rng(1); R=16
ctxs=[{'regs':rng.integers(0,2**32,14),'stack':bytes(rng.integers(0,256,0x10000).astype(np.uint8))} for _ in range(R)]
X=np.arange(256); batches=[X[i:i+16] for i in range(0,256,16)]
tr=[]; y=run(code,batches[1],ctxs[0],tr)
assert (np.concatenate([run(code,b,ctxs[0]) for b in batches])==SBOX).all(), 'fault-free ctaes SubBytes != AES S-box'
raw=subprocess.run(['arm-none-eabi-objdump','-d','--no-show-raw-insn','ctaes.elf'],capture_output=True,text=True).stdout.splitlines()
dis={}
for l in raw:
    p=l.split('\t')
    if len(p)>=2 and p[0].strip().endswith(':') and p[0].strip()[:-1].strip()!='' and all(ch in '0123456789abcdef' for ch in p[0].strip()[:-1]):
        dis[int(p[0].strip()[:-1],16)-BASE]=(p[1].strip(), p[2].split('@')[0].strip() if len(p)>2 else '')
seq=[(a,s,dis[a][0],dis[a][1]) for a,s in tr]
assert len({a for a,*_ in seq})==len(seq), 'an instruction executed more than once'
def frame(m,o): return m.startswith('stmdb') or m.startswith('ldmia') or m.startswith('push') or m.startswith('pop') or ((m.startswith('sub') or m.startswith('add')) and o.startswith('sp, #'))
body=[(a,s,m+' '+o) for a,s,m,o in seq if not frame(m,o)]
print('excluded frame instructions:',[m+' '+o for a,s,m,o in seq if frame(m,o)])
F=np.zeros((len(body),R,256),np.int64)
for j,(a,s,txt) in enumerate(body):
    c=bytearray(code); c[a:a+s]=bytes.fromhex('00bf') if s==2 else bytes.fromhex('aff30080')
    for r,ctx in enumerate(ctxs):
        try: F[j,r]=np.concatenate([run(bytes(c),b,ctx) for b in batches])
        except UcError: F[j,r]=-1
pure=np.array([(F[j]==F[j][0]).all() for j in range(len(body))])
pickle.dump((F,pure,body),open('F_ctaes.pkl','wb'))
import collections
print('executed instructions',len(seq),'-> analysed (prologue/epilogue excluded)',len(body),' pure',int(pure.sum()),' crash',int((F<0).any(axis=(1,2)).sum()))
print(collections.Counter(t[2].split()[0].split('.')[0] for t in body).most_common())
print('crashing:',[body[j][2] for j in range(len(body)) if (F[j]<0).any()])
