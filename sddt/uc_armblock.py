# Assemble an ARM (Thumb-2) instruction block, run it in Unicorn, and compute its instruction-level SDDT by NOP-patching
import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
import subprocess, re, numpy as np, os, tempfile
from unicorn import *; from unicorn.arm_const import *; import unicorn.arm_const as AC
NOP={2:bytes.fromhex('00bf'),4:bytes.fromhex('aff30080')}
REG={f'r{i}':getattr(AC,f'UC_ARM_REG_R{i}') for i in range(13)}; REG['r14']=UC_ARM_REG_LR
BASE=0x10000; RAM=0x20000000
def build(lines,tag):
    src='.syntax unified\n.thumb\n.text\n.global f\nf:\n'+'\n'.join(lines)+'\n'
    d=tempfile.mkdtemp(); open(f'{d}/a.s','w').write(src)
    subprocess.run(['arm-none-eabi-as','-mcpu=cortex-m4','-mthumb',f'-al={d}/a.lst','-o',f'{d}/a.o',f'{d}/a.s'],check=True,capture_output=True)
    subprocess.run(['arm-none-eabi-objcopy','-O','binary','-j','.text',f'{d}/a.o',f'{d}/a.bin'],check=True)
    code=open(f'{d}/a.bin','rb').read(); ins=[]
    for l in open(f'{d}/a.lst'):
        m=re.match(r'\s*(\d+)\s+([0-9a-f]{4})\s+([0-9A-F]+)\s+(.*)',l)
        if m and int(m.group(1))>5: ins.append((int(m.group(2),16),len(m.group(3))//2,m.group(4).split('//')[0].strip()))
    return code,ins
def run(code,regs_in,ctx):
    uc=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS); uc.mem_map(BASE,0x10000); uc.mem_map(RAM,0x10000)
    uc.mem_write(BASE,code); uc.mem_write(RAM,ctx['stack'])
    for r,v in ctx['regs'].items(): uc.reg_write(REG[r],int(v))
    for r,v in regs_in.items(): uc.reg_write(REG[r],int(v))
    uc.reg_write(UC_ARM_REG_SP,RAM+0x8000); uc.emu_start(BASE|1,BASE+len(code))
    return {r:uc.reg_read(REG[r]) for r in REG}
def lanes_to_regs(xs,inregs,msb_first=True):
    out={}
    for k,r in enumerate(inregs):
        b=7-k if msb_first else k; out[r]=sum(((int(x)>>b)&1)<<l for l,x in enumerate(xs))
    return out
def sddt(code,ins,inregs,SBOX,R=16,seed=1,lanes=32):
    rng=np.random.default_rng(seed)
    ctxs=[{'regs':{r:int(rng.integers(0,2**32)) for r in REG if r not in inregs},'stack':bytes(rng.integers(0,256,0x10000).astype(np.uint8))} for _ in range(R)]
    X=np.arange(256); batches=[X[i:i+lanes] for i in range(0,256,lanes)]
    def outbits(c,ctx):
        res=np.zeros((len(REG),256),np.int64); names=list(REG)
        for b in batches:
            o=run(c,lanes_to_regs(b,inregs),ctx)
            for k,r in enumerate(names):
                for l,x in enumerate(b): res[k,x]=(o[r]>>l)&1
        return names,res
    # calibrate: find for each S-box output bit the register (and complement) that holds it
    names,res=outbits(code,ctxs[0]); mp=[]
    for bit in range(8):
        tgt=(SBOX>>(7-bit))&1; hit=[(k,0) for k in range(len(names)) if (res[k]==tgt).all()]+[(k,1) for k in range(len(names)) if (res[k]==1-tgt).all()]
        assert len(hit)>=1,('output bit not found',bit); mp.append(hit[0])
    def assemble(res): return sum((res[k]^c)<<(7-bit) for bit,(k,c) in enumerate(mp))
    F=np.zeros((len(ins),R,256),np.int64)
    for j,(off,sz,txt) in enumerate(ins):
        c=bytearray(code); c[off:off+sz]=NOP[sz]
        for r,ctx in enumerate(ctxs):
            try: F[j,r]=assemble(outbits(bytes(c),ctx)[1])
            except UcError: F[j,r]=-1
    return F,[names[k] for k,_ in mp],[c for _,c in mp]
