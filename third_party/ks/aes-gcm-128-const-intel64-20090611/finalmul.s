
# qhasm: int64 ctx

# qhasm: int64 mac

# qhasm: int64 ey0

# qhasm: input ctx

# qhasm: input mac

# qhasm: input ey0

# qhasm: int64 consttable

# qhasm: int64 len

# qhasm: int6464 tag

# qhasm: int6464 newtag

# qhasm: int6464 tmp0

# qhasm: int6464 tmp1

# qhasm: int64 r11_caller

# qhasm: int64 r12_caller

# qhasm: int64 r13_caller

# qhasm: int64 r14_caller

# qhasm: int64 r15_caller

# qhasm: int64 rbx_caller

# qhasm: int64 rbp_caller

# qhasm: caller r11_caller

# qhasm: caller r12_caller

# qhasm: caller r13_caller

# qhasm: caller r14_caller

# qhasm: caller r15_caller

# qhasm: caller rbx_caller

# qhasm: caller rbp_caller

# qhasm: enter finalmul
.text
.p2align 5
.globl _finalmul
.globl finalmul
_finalmul:
finalmul:
mov %rsp,%r11
and $31,%r11
add $0,%r11
sub %r11,%rsp

# qhasm: consttable = ctx + 1456
# asm 1: lea  1456(<ctx=int64#1),>consttable=int64#4
# asm 2: lea  1456(<ctx=%rdi),>consttable=%rcx
lea  1456(%rdi),%rcx

# qhasm: len = *(uint64 *)(ctx + 1440)
# asm 1: movq   1440(<ctx=int64#1),>len=int64#5
# asm 2: movq   1440(<ctx=%rdi),>len=%r8
movq   1440(%rdi),%r8

# qhasm: len -= 16
# asm 1: sub  $16,<len=int64#5
# asm 2: sub  $16,<len=%r8
sub  $16,%r8

# qhasm: len <<= 3
# asm 1: shl  $3,<len=int64#5
# asm 2: shl  $3,<len=%r8
shl  $3,%r8

# qhasm: tag = len
# asm 1: movd <len=int64#5,>tag=int6464#1
# asm 2: movd <len=%r8,>tag=%xmm0
movd %r8,%xmm0

# qhasm: tag ^= *(int128 *)(ctx + 1424)
# asm 1: pxor 1424(<ctx=int64#1),<tag=int6464#1
# asm 2: pxor 1424(<ctx=%rdi),<tag=%xmm0
pxor 1424(%rdi),%xmm0

# qhasm: newtag ^= newtag
# asm 1: pxor  <newtag=int6464#2,<newtag=int6464#2
# asm 2: pxor  <newtag=%xmm1,<newtag=%xmm1
pxor  %xmm1,%xmm1

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM00
# asm 1: pand  BM00,<tmp0=int6464#3
# asm 2: pand  BM00,<tmp0=%xmm2
pand  BM00,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM00)q~0:0
# asm 1: pcmpeqd BM00,<tmp0=int6464#3
# asm 2: pcmpeqd BM00,<tmp0=%xmm2
pcmpeqd BM00,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM01
# asm 1: pand  BM01,<tmp0=int6464#3
# asm 2: pand  BM01,<tmp0=%xmm2
pand  BM01,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM01)q~0:0
# asm 1: pcmpeqd BM01,<tmp0=int6464#3
# asm 2: pcmpeqd BM01,<tmp0=%xmm2
pcmpeqd BM01,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM02
# asm 1: pand  BM02,<tmp0=int6464#3
# asm 2: pand  BM02,<tmp0=%xmm2
pand  BM02,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM02)q~0:0
# asm 1: pcmpeqd BM02,<tmp0=int6464#3
# asm 2: pcmpeqd BM02,<tmp0=%xmm2
pcmpeqd BM02,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM03
# asm 1: pand  BM03,<tmp0=int6464#3
# asm 2: pand  BM03,<tmp0=%xmm2
pand  BM03,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM03)q~0:0
# asm 1: pcmpeqd BM03,<tmp0=int6464#3
# asm 2: pcmpeqd BM03,<tmp0=%xmm2
pcmpeqd BM03,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM04
# asm 1: pand  BM04,<tmp0=int6464#3
# asm 2: pand  BM04,<tmp0=%xmm2
pand  BM04,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM04)q~0:0
# asm 1: pcmpeqd BM04,<tmp0=int6464#3
# asm 2: pcmpeqd BM04,<tmp0=%xmm2
pcmpeqd BM04,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM05
# asm 1: pand  BM05,<tmp0=int6464#3
# asm 2: pand  BM05,<tmp0=%xmm2
pand  BM05,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM05)q~0:0
# asm 1: pcmpeqd BM05,<tmp0=int6464#3
# asm 2: pcmpeqd BM05,<tmp0=%xmm2
pcmpeqd BM05,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM06
# asm 1: pand  BM06,<tmp0=int6464#3
# asm 2: pand  BM06,<tmp0=%xmm2
pand  BM06,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM06)q~0:0
# asm 1: pcmpeqd BM06,<tmp0=int6464#3
# asm 2: pcmpeqd BM06,<tmp0=%xmm2
pcmpeqd BM06,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM07
# asm 1: pand  BM07,<tmp0=int6464#3
# asm 2: pand  BM07,<tmp0=%xmm2
pand  BM07,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM07)q~0:0
# asm 1: pcmpeqd BM07,<tmp0=int6464#3
# asm 2: pcmpeqd BM07,<tmp0=%xmm2
pcmpeqd BM07,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM08
# asm 1: pand  BM08,<tmp0=int6464#3
# asm 2: pand  BM08,<tmp0=%xmm2
pand  BM08,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM08)q~0:0
# asm 1: pcmpeqd BM08,<tmp0=int6464#3
# asm 2: pcmpeqd BM08,<tmp0=%xmm2
pcmpeqd BM08,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM09
# asm 1: pand  BM09,<tmp0=int6464#3
# asm 2: pand  BM09,<tmp0=%xmm2
pand  BM09,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM09)q~0:0
# asm 1: pcmpeqd BM09,<tmp0=int6464#3
# asm 2: pcmpeqd BM09,<tmp0=%xmm2
pcmpeqd BM09,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM10
# asm 1: pand  BM10,<tmp0=int6464#3
# asm 2: pand  BM10,<tmp0=%xmm2
pand  BM10,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM10)q~0:0
# asm 1: pcmpeqd BM10,<tmp0=int6464#3
# asm 2: pcmpeqd BM10,<tmp0=%xmm2
pcmpeqd BM10,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM11
# asm 1: pand  BM11,<tmp0=int6464#3
# asm 2: pand  BM11,<tmp0=%xmm2
pand  BM11,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM11)q~0:0
# asm 1: pcmpeqd BM11,<tmp0=int6464#3
# asm 2: pcmpeqd BM11,<tmp0=%xmm2
pcmpeqd BM11,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM12
# asm 1: pand  BM12,<tmp0=int6464#3
# asm 2: pand  BM12,<tmp0=%xmm2
pand  BM12,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM12)q~0:0
# asm 1: pcmpeqd BM12,<tmp0=int6464#3
# asm 2: pcmpeqd BM12,<tmp0=%xmm2
pcmpeqd BM12,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM13
# asm 1: pand  BM13,<tmp0=int6464#3
# asm 2: pand  BM13,<tmp0=%xmm2
pand  BM13,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM13)q~0:0
# asm 1: pcmpeqd BM13,<tmp0=int6464#3
# asm 2: pcmpeqd BM13,<tmp0=%xmm2
pcmpeqd BM13,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM14
# asm 1: pand  BM14,<tmp0=int6464#3
# asm 2: pand  BM14,<tmp0=%xmm2
pand  BM14,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM14)q~0:0
# asm 1: pcmpeqd BM14,<tmp0=int6464#3
# asm 2: pcmpeqd BM14,<tmp0=%xmm2
pcmpeqd BM14,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM15
# asm 1: pand  BM15,<tmp0=int6464#3
# asm 2: pand  BM15,<tmp0=%xmm2
pand  BM15,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM15)q~0:0
# asm 1: pcmpeqd BM15,<tmp0=int6464#3
# asm 2: pcmpeqd BM15,<tmp0=%xmm2
pcmpeqd BM15,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM16
# asm 1: pand  BM16,<tmp0=int6464#3
# asm 2: pand  BM16,<tmp0=%xmm2
pand  BM16,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM16)q~0:0
# asm 1: pcmpeqd BM16,<tmp0=int6464#3
# asm 2: pcmpeqd BM16,<tmp0=%xmm2
pcmpeqd BM16,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM17
# asm 1: pand  BM17,<tmp0=int6464#3
# asm 2: pand  BM17,<tmp0=%xmm2
pand  BM17,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM17)q~0:0
# asm 1: pcmpeqd BM17,<tmp0=int6464#3
# asm 2: pcmpeqd BM17,<tmp0=%xmm2
pcmpeqd BM17,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM18
# asm 1: pand  BM18,<tmp0=int6464#3
# asm 2: pand  BM18,<tmp0=%xmm2
pand  BM18,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM18)q~0:0
# asm 1: pcmpeqd BM18,<tmp0=int6464#3
# asm 2: pcmpeqd BM18,<tmp0=%xmm2
pcmpeqd BM18,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM19
# asm 1: pand  BM19,<tmp0=int6464#3
# asm 2: pand  BM19,<tmp0=%xmm2
pand  BM19,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM19)q~0:0
# asm 1: pcmpeqd BM19,<tmp0=int6464#3
# asm 2: pcmpeqd BM19,<tmp0=%xmm2
pcmpeqd BM19,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM20
# asm 1: pand  BM20,<tmp0=int6464#3
# asm 2: pand  BM20,<tmp0=%xmm2
pand  BM20,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM20)q~0:0
# asm 1: pcmpeqd BM20,<tmp0=int6464#3
# asm 2: pcmpeqd BM20,<tmp0=%xmm2
pcmpeqd BM20,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM21
# asm 1: pand  BM21,<tmp0=int6464#3
# asm 2: pand  BM21,<tmp0=%xmm2
pand  BM21,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM21)q~0:0
# asm 1: pcmpeqd BM21,<tmp0=int6464#3
# asm 2: pcmpeqd BM21,<tmp0=%xmm2
pcmpeqd BM21,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM22
# asm 1: pand  BM22,<tmp0=int6464#3
# asm 2: pand  BM22,<tmp0=%xmm2
pand  BM22,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM22)q~0:0
# asm 1: pcmpeqd BM22,<tmp0=int6464#3
# asm 2: pcmpeqd BM22,<tmp0=%xmm2
pcmpeqd BM22,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM23
# asm 1: pand  BM23,<tmp0=int6464#3
# asm 2: pand  BM23,<tmp0=%xmm2
pand  BM23,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM23)q~0:0
# asm 1: pcmpeqd BM23,<tmp0=int6464#3
# asm 2: pcmpeqd BM23,<tmp0=%xmm2
pcmpeqd BM23,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM24
# asm 1: pand  BM24,<tmp0=int6464#3
# asm 2: pand  BM24,<tmp0=%xmm2
pand  BM24,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM24)q~0:0
# asm 1: pcmpeqd BM24,<tmp0=int6464#3
# asm 2: pcmpeqd BM24,<tmp0=%xmm2
pcmpeqd BM24,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM25
# asm 1: pand  BM25,<tmp0=int6464#3
# asm 2: pand  BM25,<tmp0=%xmm2
pand  BM25,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM25)q~0:0
# asm 1: pcmpeqd BM25,<tmp0=int6464#3
# asm 2: pcmpeqd BM25,<tmp0=%xmm2
pcmpeqd BM25,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM26
# asm 1: pand  BM26,<tmp0=int6464#3
# asm 2: pand  BM26,<tmp0=%xmm2
pand  BM26,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM26)q~0:0
# asm 1: pcmpeqd BM26,<tmp0=int6464#3
# asm 2: pcmpeqd BM26,<tmp0=%xmm2
pcmpeqd BM26,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM27
# asm 1: pand  BM27,<tmp0=int6464#3
# asm 2: pand  BM27,<tmp0=%xmm2
pand  BM27,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM27)q~0:0
# asm 1: pcmpeqd BM27,<tmp0=int6464#3
# asm 2: pcmpeqd BM27,<tmp0=%xmm2
pcmpeqd BM27,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM28
# asm 1: pand  BM28,<tmp0=int6464#3
# asm 2: pand  BM28,<tmp0=%xmm2
pand  BM28,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM28)q~0:0
# asm 1: pcmpeqd BM28,<tmp0=int6464#3
# asm 2: pcmpeqd BM28,<tmp0=%xmm2
pcmpeqd BM28,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM29
# asm 1: pand  BM29,<tmp0=int6464#3
# asm 2: pand  BM29,<tmp0=%xmm2
pand  BM29,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM29)q~0:0
# asm 1: pcmpeqd BM29,<tmp0=int6464#3
# asm 2: pcmpeqd BM29,<tmp0=%xmm2
pcmpeqd BM29,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#3
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   tmp0 &= BM30
# asm 1: pand  BM30,<tmp0=int6464#3
# asm 2: pand  BM30,<tmp0=%xmm2
pand  BM30,%xmm2

# qhasm:   int32323232 tmp0 = (tmp0 == BM30)q~0:0
# asm 1: pcmpeqd BM30,<tmp0=int6464#3
# asm 2: pcmpeqd BM30,<tmp0=%xmm2
pcmpeqd BM30,%xmm2

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xff,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm3
pand 0(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0xaa,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm3
pand 512(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#3,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm2,>tmp1=%xmm3
pshufd $0x55,%xmm2,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm3
pand 1024(%rcx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#3,>tmp1=int6464#3
# asm 2: pshufd $0x00,<tmp0=%xmm2,>tmp1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm2
pand 1536(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#4
# asm 2: add  $16,<consttable=%rcx
add  $16,%rcx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#1
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm0
movdqa %xmm0,%xmm0

# qhasm:   tmp0 &= BM31
# asm 1: pand  BM31,<tmp0=int6464#1
# asm 2: pand  BM31,<tmp0=%xmm0
pand  BM31,%xmm0

# qhasm:   int32323232 tmp0 = (tmp0 == BM31)q~0:0
# asm 1: pcmpeqd BM31,<tmp0=int6464#1
# asm 2: pcmpeqd BM31,<tmp0=%xmm0
pcmpeqd BM31,%xmm0

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#1,>tmp1=int6464#3
# asm 2: pshufd $0xff,<tmp0=%xmm0,>tmp1=%xmm2
pshufd $0xff,%xmm0,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 0(<consttable=%rcx),<tmp1=%xmm2
pand 0(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#1,>tmp1=int6464#3
# asm 2: pshufd $0xaa,<tmp0=%xmm0,>tmp1=%xmm2
pshufd $0xaa,%xmm0,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 512(<consttable=%rcx),<tmp1=%xmm2
pand 512(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#1,>tmp1=int6464#3
# asm 2: pshufd $0x55,<tmp0=%xmm0,>tmp1=%xmm2
pshufd $0x55,%xmm0,%xmm2

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#4),<tmp1=int6464#3
# asm 2: pand 1024(<consttable=%rcx),<tmp1=%xmm2
pand 1024(%rcx),%xmm2

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#3,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm2,<newtag=%xmm1
pxor  %xmm2,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#1,>tmp1=int6464#1
# asm 2: pshufd $0x00,<tmp0=%xmm0,>tmp1=%xmm0
pshufd $0x00,%xmm0,%xmm0

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#4),<tmp1=int6464#1
# asm 2: pand 1536(<consttable=%rcx),<tmp1=%xmm0
pand 1536(%rcx),%xmm0

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#1,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm0,<newtag=%xmm1
pxor  %xmm0,%xmm1

# qhasm: shuffle bytes of newtag by REVERS
# asm 1: pshufb REVERS,<newtag=int6464#2
# asm 2: pshufb REVERS,<newtag=%xmm1
pshufb REVERS,%xmm1

# qhasm: newtag ^= *(int128 *)(ey0 + 0)
# asm 1: pxor 0(<ey0=int64#3),<newtag=int6464#2
# asm 2: pxor 0(<ey0=%rdx),<newtag=%xmm1
pxor 0(%rdx),%xmm1

# qhasm: *(int128 *)(mac + 0) = newtag
# asm 1: movdqa <newtag=int6464#2,0(<mac=int64#2)
# asm 2: movdqa <newtag=%xmm1,0(<mac=%rsi)
movdqa %xmm1,0(%rsi)

# qhasm: leave
add %r11,%rsp
mov %rdi,%rax
mov %rsi,%rdx
ret
