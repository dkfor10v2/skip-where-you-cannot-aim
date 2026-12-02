import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
BUILD = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'build')
import numpy as np, subprocess, re
from unicorn import *; from unicorn.arm_const import *
BASE=0x10000; RAM=0x20000000; RET=0x00001000
code=open(os.path.join(BUILD, 'ss16.bin'),'rb').read()
sym={l.split()[2]:int(l.split()[0],16) for l in subprocess.run(['arm-none-eabi-nm',os.path.join(BUILD, 'ss16.elf')],capture_output=True,text=True).stdout.splitlines() if len(l.split())==3}
def new_uc(patch=None):
    uc=Uc(UC_ARCH_ARM, UC_MODE_THUMB|UC_MODE_MCLASS)
    uc.mem_map(0x0,0x1000*16); uc.mem_map(BASE,0x10000); uc.mem_map(RAM,0x40000)
    c=bytearray(code)
    if patch:
        for off,b in patch: c[off:off+len(b)]=b
    uc.mem_write(BASE,bytes(c)); return uc
def call(uc,fn,args):
    for r,a in zip([UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3],args): uc.reg_write(r,a)
    uc.reg_write(UC_ARM_REG_SP,RAM+0x3f000); uc.reg_write(UC_ARM_REG_LR,RET|1)
    uc.emu_start(sym[fn]|1, RET, count=5_000_000)
def keysched(key):
    uc=new_uc(); uc.mem_write(RAM+0x100,bytes(key)); call(uc,'AES_128_keyschedule',[RAM+0x100,RAM+0x200+16]); return uc.mem_read(RAM+0x200+16,2*11*16)
def ctr(key,nonce,ctr0,inp,patch=None,rk=None):
    rk=keysched(key) if rk is None else rk
    uc=new_uc(patch); p=RAM+0x200
    uc.mem_write(p,int(ctr0).to_bytes(4,'little')+bytes(nonce)+bytes(rk))
    uc.mem_write(RAM+0x1000,bytes(inp)); call(uc,'AES_128_encrypt_ctr',[p,RAM+0x1000,RAM+0x2000,len(inp)])
    return bytes(uc.mem_read(RAM+0x2000,len(inp)))
