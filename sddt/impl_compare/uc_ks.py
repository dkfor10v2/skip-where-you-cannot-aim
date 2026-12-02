import os, sys; _d = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [_d, os.path.join(_d, '..'), os.path.join(_d, '..', '..', 'attack')]
import sys,re,subprocess,tempfile,numpy as np,pickle; 
from unicorn import *; from unicorn.x86_const import *; import unicorn.x86_const as XC
from ks_build import asm,mn,params; from circuits import SBOX
txt=open(os.path.join(_d, '..', '..', 'third_party', 'ks', 'aes-gcm-128-const-intel64-20090611', 'process_bytes.s')).read().split('\n')
ins=[l.strip() for l in txt if re.match(r'\s*\w+\s',l) and not l.strip().startswith('#') and not l.strip().startswith('.')]
mm=[i.split()[0] for i in ins]
hits=[k for k in range(len(mm)-len(mn)) if mm[k:k+len(mn)]==mn]
seg=ins[hits[8]:hits[8]+len(mn)]                      # 9th S-box occurrence = round 9
# live-in registers of the segment, mapped to b0..b7 through the first use in our expanded macro sequence
def regs(a): return re.findall(r'%xmm\d+',a)
ren={}
for a,b in zip(asm,seg):
    for x,y in zip(regs(a),regs(b)): ren.setdefault(x,y)
inmap=[ren[f'%xmm{i}'] for i in range(8)]            # distributed register holding b_i at the segment start
d=tempfile.mkdtemp(); open(f'{d}/a.s','w').write('.text\n'+'\n'.join(seg)+'\n')
subprocess.run(['as','--64','-al='+f'{d}/a.lst','-o',f'{d}/a.o',f'{d}/a.s'],check=True,capture_output=True)
subprocess.run(['objcopy','-O','binary','-j','.text',f'{d}/a.o',f'{d}/a.bin'],check=True)
code=open(f'{d}/a.bin','rb').read()
offs=[]
for l in open(f'{d}/a.lst'):
    m=re.match(r'\s*(\d+)\s+([0-9a-f]{4})\s+([0-9A-F]+)\s+(\S.*)',l)
    if m and int(m.group(1))>1: offs.append((int(m.group(2),16),len(m.group(3))//2,m.group(4)))
assert len(offs)==len(seg)
offs=[(o,(offs[k+1][0] if k+1<len(offs) else len(code))-o,t) for k,(o,_,t) in enumerate(offs)]
XR=[getattr(XC,f'UC_X86_REG_XMM{i}') for i in range(16)]
BASE=0x10000
def run(c,xs,ctx,order):
    uc=Uc(UC_ARCH_X86,UC_MODE_64); uc.mem_map(BASE,0x10000); uc.mem_write(BASE,c)
    for i in range(16): uc.reg_write(XR[i],int(ctx[i]))
    for k,rn in enumerate(inmap):
        bit=k if order=='lsb' else 7-k
        uc.reg_write(XR[int(rn[4:])],sum(((int(x)>>bit)&1)<<l for l,x in enumerate(xs)))
    uc.emu_start(BASE,BASE+len(c))
    return [uc.reg_read(XR[i]) for i in range(16)]
rng=np.random.default_rng(1); R=16; ctxs=[[int(rng.integers(0,2**63))<<65|int(rng.integers(0,2**63)) for _ in range(16)] for _ in range(R)]
X=np.arange(256); batches=[X[:128],X[128:]]
def outs(c,ctx,order):
    res=np.zeros((16,256),np.int64)
    for b in batches:
        o=run(c,b,ctx,order)
        for i in range(16):
            for l,x in enumerate(b): res[i,x]=(o[i]>>l)&1
    return res
for order in ('lsb','msb'):
    res=outs(code,ctxs[0],order); mp=[]
    for bit in range(8):
        tgt=(SBOX>>(7-bit))&1; h=[(i,0) for i in range(16) if (res[i]==tgt).all()]+[(i,1) for i in range(16) if (res[i]==1-tgt).all()]
        if not h: break
        mp.append(h[0])
    if len(mp)==8: break
assert len(mp)==8,'calibration failed'
F=np.zeros((len(offs),R,256),np.int64)
for j,(o,s,t) in enumerate(offs):
    c=bytearray(code); c[o:o+s]=b'\x90'*s
    for r,ctx in enumerate(ctxs):
        res=outs(bytes(c),ctx,order); F[j,r]=sum((res[i]^cm)<<(7-bit) for bit,(i,cm) in enumerate(mp))
pure=np.array([(F[j]==F[j][0]).all() for j in range(len(offs))])
pickle.dump((F,pure,offs),open('F_ks.pkl','wb'))
import collections
print('KS round-9 S-box:',len(offs),'instructions',collections.Counter(t.split()[0] for _,_,t in offs),' bit order',order,' complemented',[c for _,c in mp],' pure',int(pure.sum()))
