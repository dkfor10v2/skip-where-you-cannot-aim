import numpy as np
# ---------- AES S-box from first principles (GF(2^8) inverse + affine) ----------
def gmul(a,b):
    r=0
    while b:
        if b&1: r^=a
        a<<=1
        if a&0x100: a^=0x11B
        b>>=1
    return r
def ginv(a):
    if a==0: return 0
    for b in range(1,256):
        if gmul(a,b)==1: return b
SBOX=[]
for x in range(256):
    b=ginv(x); s=0x63
    for i in range(8):
        bit=((b>>i)^(b>>((i+4)%8))^(b>>((i+5)%8))^(b>>((i+6)%8))^(b>>((i+7)%8)))&1
        s^=bit<<i
    SBOX.append(s)
SBOX=np.array(SBOX,dtype=np.int64)
INV=np.zeros(256,dtype=np.int64); INV[SBOX]=np.arange(256)

# ---------- Boyar-Peralta depth-16 circuit (recalled; verified below against SBOX) ----------
BP_TXT="""
T1=U0^U3;T2=U0^U5;T3=U0^U6;T4=U3^U5;T5=U4^U6;T6=T1^T5;T7=U1^U2;T8=U7^T6;T9=U7^T7;T10=T6^T7
T11=U1^U5;T12=U2^U5;T13=T3^T4;T14=T6^T11;T15=T5^T11;T16=T5^T12;T17=T9^T16;T18=U3^U7;T19=T7^T18;T20=T1^T19
T21=U6^U7;T22=T7^T21;T23=T2^T22;T24=T2^T10;T25=T20^T17;T26=T3^T16;T27=T1^T12
M1=T13&T6;M2=T23&T8;M3=T14^M1;M4=T19&U7;M5=M4^M1;M6=T3&T16;M7=T22&T9;M8=T26^M6;M9=T20&T17;M10=M9^M6
M11=T1&T15;M12=T4&T27;M13=M12^M11;M14=T2&T10;M15=M14^M11;M16=M3^M2;M17=M5^T24;M18=M8^M7;M19=M10^M15;M20=M16^M13
M21=M17^M15;M22=M18^M13;M23=M19^T25;M24=M22^M23;M25=M22&M20;M26=M21^M25;M27=M20^M21;M28=M23^M25;M29=M28&M27;M30=M26&M24
M31=M20&M23;M32=M27&M31;M33=M27^M25;M34=M21&M22;M35=M24&M34;M36=M24^M25;M37=M21^M29;M38=M32^M33;M39=M23^M30;M40=M35^M36
M41=M38^M40;M42=M37^M39;M43=M37^M38;M44=M39^M40;M45=M42^M41;M46=M44&T6;M47=M40&T8;M48=M39&U7;M49=M43&T16;M50=M38&T9
M51=M37&T17;M52=M42&T15;M53=M45&T27;M54=M41&T10;M55=M44&T13;M56=M40&T23;M57=M39&T19;M58=M43&T3;M59=M38&T22;M60=M37&T20
M61=M42&T1;M62=M45&T4;M63=M41&T2
L0=M61^M62;L1=M50^M56;L2=M46^M48;L3=M47^M55;L4=M54^M58;L5=M49^M61;L6=M62^L5;L7=M46^L3;L8=M51^M59;L9=M52^M53
L10=M53^L4;L11=M60^L2;L12=M48^M51;L13=M50^L0;L14=M52^M61;L15=M55^L1;L16=M56^L0;L17=M57^L1;L18=M58^L8;L19=M63^L4
L20=L0^L1;L21=L1^L7;L22=L3^L12;L23=L18^L2;L24=L15^L9;L25=L6^L10;L26=L7^L9;L27=L8^L10;L28=L11^L14;L29=L11^L17
S0=L6^L24;S1=L16~L26;S2=L19~L28;S3=L6^L21;S4=L20^L22;S5=L25^L29;S6=L13~L27;S7=L6~L23
"""
def parse(txt):
    gates=[]
    for st in txt.replace('\n',';').split(';'):
        st=st.strip()
        if not st: continue
        d,e=st.split('=')
        for op in ['^','&','~']:
            if op in e:
                a,b=e.split(op); gates.append((d,op,a,b)); break
    return gates
BP=parse(BP_TXT)

FULL=(1<<256)-1
def input_vars(nbits=8):
    # U0 = MSB of x ; each var is a 256-bit bitset over inputs x
    v={}
    for k in range(8):
        bit=7-k; m=0
        for x in range(256):
            if (x>>bit)&1: m|=1<<x
        v[f'U{k}']=m
    return v
def run(gates, outs, skip=None, mode='a'):
    v=input_vars()
    for idx,(d,op,a,b) in enumerate(gates):
        if idx==skip:
            if mode=='a': v[d]=v[a] if a in v else 0
            elif mode=='b': v[d]=v[b] if b in v else 0
            elif mode=='keep': v[d]=v.get(d,0)
            continue
        A=v[a] if a in v else 0; B=v[b] if b in v else 0
        if op=='^': r=A^B
        elif op=='&': r=A&B
        elif op=='~': r=(A^B)^FULL
        elif op=='|': r=A|B
        v[d]=r
    res=np.zeros(256,dtype=np.int64)
    for k,o in enumerate(outs):
        m=v[o]; bit=7-k
        for x in range(256):
            if (m>>x)&1: res[x]|=1<<bit
    return res
BP_OUT=[f'S{k}' for k in range(8)]
