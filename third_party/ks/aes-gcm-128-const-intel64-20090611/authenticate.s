
# qhasm: int64 arg1

# qhasm: int64 arg2

# qhasm: int64 arg3

# qhasm: input arg1

# qhasm: input arg2

# qhasm: input arg3

# qhasm: int64 ctx

# qhasm: int64 outp

# qhasm: int64 len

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

# qhasm: stack64 r11_stack

# qhasm: stack64 r12_stack

# qhasm: stack64 r13_stack

# qhasm: stack64 r14_stack

# qhasm: stack64 r15_stack

# qhasm: stack64 rbx_stack

# qhasm: stack64 rbp_stack

# qhasm: int64 consttable

# qhasm: int6464 tag

# qhasm: int6464 tmp0

# qhasm: int6464 tmp1

# qhasm: int6464 newtag

# qhasm: int6464 outblock

# qhasm: int6464 zero

# qhasm: stack128 block_stack

# qhasm: int64 blockp

# qhasm: int64 blockp_sav

# qhasm: enter authenticate
.text
.p2align 5
.globl _authenticate
.globl authenticate
_authenticate:
authenticate:
mov %rsp,%r11
and $31,%r11
add $96,%r11
sub %r11,%rsp

# qhasm: r11_stack = r11_caller
# asm 1: movq <r11_caller=int64#9,>r11_stack=stack64#1
# asm 2: movq <r11_caller=%r11,>r11_stack=32(%rsp)
movq %r11,32(%rsp)

# qhasm: r12_stack = r12_caller
# asm 1: movq <r12_caller=int64#10,>r12_stack=stack64#2
# asm 2: movq <r12_caller=%r12,>r12_stack=40(%rsp)
movq %r12,40(%rsp)

# qhasm: r13_stack = r13_caller
# asm 1: movq <r13_caller=int64#11,>r13_stack=stack64#3
# asm 2: movq <r13_caller=%r13,>r13_stack=48(%rsp)
movq %r13,48(%rsp)

# qhasm: r14_stack = r14_caller
# asm 1: movq <r14_caller=int64#12,>r14_stack=stack64#4
# asm 2: movq <r14_caller=%r14,>r14_stack=56(%rsp)
movq %r14,56(%rsp)

# qhasm: r15_stack = r15_caller
# asm 1: movq <r15_caller=int64#13,>r15_stack=stack64#5
# asm 2: movq <r15_caller=%r15,>r15_stack=64(%rsp)
movq %r15,64(%rsp)

# qhasm: rbx_stack = rbx_caller
# asm 1: movq <rbx_caller=int64#14,>rbx_stack=stack64#6
# asm 2: movq <rbx_caller=%rbx,>rbx_stack=72(%rsp)
movq %rbx,72(%rsp)

# qhasm: rbp_stack = rbp_caller
# asm 1: movq <rbp_caller=int64#15,>rbp_stack=stack64#7
# asm 2: movq <rbp_caller=%rbp,>rbp_stack=80(%rsp)
movq %rbp,80(%rsp)

# qhasm: ctx = arg1
# asm 1: mov  <arg1=int64#1,>ctx=int64#5
# asm 2: mov  <arg1=%rdi,>ctx=%r8
mov  %rdi,%r8

# qhasm: outp = arg2
# asm 1: mov  <arg2=int64#2,>outp=int64#2
# asm 2: mov  <arg2=%rsi,>outp=%rsi
mov  %rsi,%rsi

# qhasm: len = arg3
# asm 1: mov  <arg3=int64#3,>len=int64#4
# asm 2: mov  <arg3=%rdx,>len=%rcx
mov  %rdx,%rcx

# qhasm: tag = *(int128 *)(ctx + 1424)
# asm 1: movdqa 1424(<ctx=int64#5),>tag=int6464#1
# asm 2: movdqa 1424(<ctx=%r8),>tag=%xmm0
movdqa 1424(%r8),%xmm0

# qhasm: consttable = ctx + 1456
# asm 1: lea  1456(<ctx=int64#5),>consttable=int64#3
# asm 2: lea  1456(<ctx=%r8),>consttable=%rdx
lea  1456(%r8),%rdx

# qhasm: mul_loop:
._mul_loop:

# qhasm: unsigned<? len -= 16
# asm 1: sub  $16,<len=int64#4
# asm 2: sub  $16,<len=%rcx
sub  $16,%rcx
# comment:fp stack unchanged by jump

# qhasm: goto auth_partial if unsigned<
jb ._auth_partial

# qhasm: newtag ^= newtag
# asm 1: pxor  <newtag=int6464#2,<newtag=int6464#2
# asm 2: pxor  <newtag=%xmm1,<newtag=%xmm1
pxor  %xmm1,%xmm1

# qhasm: outblock = *(int128 *)(outp + 0)
# asm 1: movdqa 0(<outp=int64#2),>outblock=int6464#4
# asm 2: movdqa 0(<outp=%rsi),>outblock=%xmm3
movdqa 0(%rsi),%xmm3

# qhasm: shuffle bytes of outblock by REVERS
# asm 1: pshufb REVERS,<outblock=int6464#4
# asm 2: pshufb REVERS,<outblock=%xmm3
pshufb REVERS,%xmm3

# qhasm: tag ^= outblock
# asm 1: pxor  <outblock=int6464#4,<tag=int6464#1
# asm 2: pxor  <outblock=%xmm3,<tag=%xmm0
pxor  %xmm3,%xmm0

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM00
# asm 1: pand  BM00,<tmp0=int6464#4
# asm 2: pand  BM00,<tmp0=%xmm3
pand  BM00,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM00)q~0:0
# asm 1: pcmpeqd BM00,<tmp0=int6464#4
# asm 2: pcmpeqd BM00,<tmp0=%xmm3
pcmpeqd BM00,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM01
# asm 1: pand  BM01,<tmp0=int6464#4
# asm 2: pand  BM01,<tmp0=%xmm3
pand  BM01,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM01)q~0:0
# asm 1: pcmpeqd BM01,<tmp0=int6464#4
# asm 2: pcmpeqd BM01,<tmp0=%xmm3
pcmpeqd BM01,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM02
# asm 1: pand  BM02,<tmp0=int6464#4
# asm 2: pand  BM02,<tmp0=%xmm3
pand  BM02,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM02)q~0:0
# asm 1: pcmpeqd BM02,<tmp0=int6464#4
# asm 2: pcmpeqd BM02,<tmp0=%xmm3
pcmpeqd BM02,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM03
# asm 1: pand  BM03,<tmp0=int6464#4
# asm 2: pand  BM03,<tmp0=%xmm3
pand  BM03,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM03)q~0:0
# asm 1: pcmpeqd BM03,<tmp0=int6464#4
# asm 2: pcmpeqd BM03,<tmp0=%xmm3
pcmpeqd BM03,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM04
# asm 1: pand  BM04,<tmp0=int6464#4
# asm 2: pand  BM04,<tmp0=%xmm3
pand  BM04,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM04)q~0:0
# asm 1: pcmpeqd BM04,<tmp0=int6464#4
# asm 2: pcmpeqd BM04,<tmp0=%xmm3
pcmpeqd BM04,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM05
# asm 1: pand  BM05,<tmp0=int6464#4
# asm 2: pand  BM05,<tmp0=%xmm3
pand  BM05,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM05)q~0:0
# asm 1: pcmpeqd BM05,<tmp0=int6464#4
# asm 2: pcmpeqd BM05,<tmp0=%xmm3
pcmpeqd BM05,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM06
# asm 1: pand  BM06,<tmp0=int6464#4
# asm 2: pand  BM06,<tmp0=%xmm3
pand  BM06,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM06)q~0:0
# asm 1: pcmpeqd BM06,<tmp0=int6464#4
# asm 2: pcmpeqd BM06,<tmp0=%xmm3
pcmpeqd BM06,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM07
# asm 1: pand  BM07,<tmp0=int6464#4
# asm 2: pand  BM07,<tmp0=%xmm3
pand  BM07,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM07)q~0:0
# asm 1: pcmpeqd BM07,<tmp0=int6464#4
# asm 2: pcmpeqd BM07,<tmp0=%xmm3
pcmpeqd BM07,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM08
# asm 1: pand  BM08,<tmp0=int6464#4
# asm 2: pand  BM08,<tmp0=%xmm3
pand  BM08,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM08)q~0:0
# asm 1: pcmpeqd BM08,<tmp0=int6464#4
# asm 2: pcmpeqd BM08,<tmp0=%xmm3
pcmpeqd BM08,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM09
# asm 1: pand  BM09,<tmp0=int6464#4
# asm 2: pand  BM09,<tmp0=%xmm3
pand  BM09,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM09)q~0:0
# asm 1: pcmpeqd BM09,<tmp0=int6464#4
# asm 2: pcmpeqd BM09,<tmp0=%xmm3
pcmpeqd BM09,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM10
# asm 1: pand  BM10,<tmp0=int6464#4
# asm 2: pand  BM10,<tmp0=%xmm3
pand  BM10,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM10)q~0:0
# asm 1: pcmpeqd BM10,<tmp0=int6464#4
# asm 2: pcmpeqd BM10,<tmp0=%xmm3
pcmpeqd BM10,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM11
# asm 1: pand  BM11,<tmp0=int6464#4
# asm 2: pand  BM11,<tmp0=%xmm3
pand  BM11,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM11)q~0:0
# asm 1: pcmpeqd BM11,<tmp0=int6464#4
# asm 2: pcmpeqd BM11,<tmp0=%xmm3
pcmpeqd BM11,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM12
# asm 1: pand  BM12,<tmp0=int6464#4
# asm 2: pand  BM12,<tmp0=%xmm3
pand  BM12,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM12)q~0:0
# asm 1: pcmpeqd BM12,<tmp0=int6464#4
# asm 2: pcmpeqd BM12,<tmp0=%xmm3
pcmpeqd BM12,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM13
# asm 1: pand  BM13,<tmp0=int6464#4
# asm 2: pand  BM13,<tmp0=%xmm3
pand  BM13,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM13)q~0:0
# asm 1: pcmpeqd BM13,<tmp0=int6464#4
# asm 2: pcmpeqd BM13,<tmp0=%xmm3
pcmpeqd BM13,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM14
# asm 1: pand  BM14,<tmp0=int6464#4
# asm 2: pand  BM14,<tmp0=%xmm3
pand  BM14,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM14)q~0:0
# asm 1: pcmpeqd BM14,<tmp0=int6464#4
# asm 2: pcmpeqd BM14,<tmp0=%xmm3
pcmpeqd BM14,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM15
# asm 1: pand  BM15,<tmp0=int6464#4
# asm 2: pand  BM15,<tmp0=%xmm3
pand  BM15,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM15)q~0:0
# asm 1: pcmpeqd BM15,<tmp0=int6464#4
# asm 2: pcmpeqd BM15,<tmp0=%xmm3
pcmpeqd BM15,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM16
# asm 1: pand  BM16,<tmp0=int6464#4
# asm 2: pand  BM16,<tmp0=%xmm3
pand  BM16,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM16)q~0:0
# asm 1: pcmpeqd BM16,<tmp0=int6464#4
# asm 2: pcmpeqd BM16,<tmp0=%xmm3
pcmpeqd BM16,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM17
# asm 1: pand  BM17,<tmp0=int6464#4
# asm 2: pand  BM17,<tmp0=%xmm3
pand  BM17,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM17)q~0:0
# asm 1: pcmpeqd BM17,<tmp0=int6464#4
# asm 2: pcmpeqd BM17,<tmp0=%xmm3
pcmpeqd BM17,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM18
# asm 1: pand  BM18,<tmp0=int6464#4
# asm 2: pand  BM18,<tmp0=%xmm3
pand  BM18,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM18)q~0:0
# asm 1: pcmpeqd BM18,<tmp0=int6464#4
# asm 2: pcmpeqd BM18,<tmp0=%xmm3
pcmpeqd BM18,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM19
# asm 1: pand  BM19,<tmp0=int6464#4
# asm 2: pand  BM19,<tmp0=%xmm3
pand  BM19,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM19)q~0:0
# asm 1: pcmpeqd BM19,<tmp0=int6464#4
# asm 2: pcmpeqd BM19,<tmp0=%xmm3
pcmpeqd BM19,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM20
# asm 1: pand  BM20,<tmp0=int6464#4
# asm 2: pand  BM20,<tmp0=%xmm3
pand  BM20,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM20)q~0:0
# asm 1: pcmpeqd BM20,<tmp0=int6464#4
# asm 2: pcmpeqd BM20,<tmp0=%xmm3
pcmpeqd BM20,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM21
# asm 1: pand  BM21,<tmp0=int6464#4
# asm 2: pand  BM21,<tmp0=%xmm3
pand  BM21,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM21)q~0:0
# asm 1: pcmpeqd BM21,<tmp0=int6464#4
# asm 2: pcmpeqd BM21,<tmp0=%xmm3
pcmpeqd BM21,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM22
# asm 1: pand  BM22,<tmp0=int6464#4
# asm 2: pand  BM22,<tmp0=%xmm3
pand  BM22,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM22)q~0:0
# asm 1: pcmpeqd BM22,<tmp0=int6464#4
# asm 2: pcmpeqd BM22,<tmp0=%xmm3
pcmpeqd BM22,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM23
# asm 1: pand  BM23,<tmp0=int6464#4
# asm 2: pand  BM23,<tmp0=%xmm3
pand  BM23,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM23)q~0:0
# asm 1: pcmpeqd BM23,<tmp0=int6464#4
# asm 2: pcmpeqd BM23,<tmp0=%xmm3
pcmpeqd BM23,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM24
# asm 1: pand  BM24,<tmp0=int6464#4
# asm 2: pand  BM24,<tmp0=%xmm3
pand  BM24,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM24)q~0:0
# asm 1: pcmpeqd BM24,<tmp0=int6464#4
# asm 2: pcmpeqd BM24,<tmp0=%xmm3
pcmpeqd BM24,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM25
# asm 1: pand  BM25,<tmp0=int6464#4
# asm 2: pand  BM25,<tmp0=%xmm3
pand  BM25,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM25)q~0:0
# asm 1: pcmpeqd BM25,<tmp0=int6464#4
# asm 2: pcmpeqd BM25,<tmp0=%xmm3
pcmpeqd BM25,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM26
# asm 1: pand  BM26,<tmp0=int6464#4
# asm 2: pand  BM26,<tmp0=%xmm3
pand  BM26,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM26)q~0:0
# asm 1: pcmpeqd BM26,<tmp0=int6464#4
# asm 2: pcmpeqd BM26,<tmp0=%xmm3
pcmpeqd BM26,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM27
# asm 1: pand  BM27,<tmp0=int6464#4
# asm 2: pand  BM27,<tmp0=%xmm3
pand  BM27,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM27)q~0:0
# asm 1: pcmpeqd BM27,<tmp0=int6464#4
# asm 2: pcmpeqd BM27,<tmp0=%xmm3
pcmpeqd BM27,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM28
# asm 1: pand  BM28,<tmp0=int6464#4
# asm 2: pand  BM28,<tmp0=%xmm3
pand  BM28,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM28)q~0:0
# asm 1: pcmpeqd BM28,<tmp0=int6464#4
# asm 2: pcmpeqd BM28,<tmp0=%xmm3
pcmpeqd BM28,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM29
# asm 1: pand  BM29,<tmp0=int6464#4
# asm 2: pand  BM29,<tmp0=%xmm3
pand  BM29,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM29)q~0:0
# asm 1: pcmpeqd BM29,<tmp0=int6464#4
# asm 2: pcmpeqd BM29,<tmp0=%xmm3
pcmpeqd BM29,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

# qhasm:   tmp0 = tag 
# asm 1: movdqa <tag=int6464#1,>tmp0=int6464#4
# asm 2: movdqa <tag=%xmm0,>tmp0=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   tmp0 &= BM30
# asm 1: pand  BM30,<tmp0=int6464#4
# asm 2: pand  BM30,<tmp0=%xmm3
pand  BM30,%xmm3

# qhasm:   int32323232 tmp0 = (tmp0 == BM30)q~0:0
# asm 1: pcmpeqd BM30,<tmp0=int6464#4
# asm 2: pcmpeqd BM30,<tmp0=%xmm3
pcmpeqd BM30,%xmm3

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xff
# asm 1: pshufd $0xff,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xff,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xff,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm4
pand 0(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0xaa,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0xaa,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm4
pand 512(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#4,>tmp1=int6464#5
# asm 2: pshufd $0x55,<tmp0=%xmm3,>tmp1=%xmm4
pshufd $0x55,%xmm3,%xmm4

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#5
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm4
pand 1024(%rdx),%xmm4

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#5,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm4,<newtag=%xmm1
pxor  %xmm4,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#4,>tmp1=int6464#4
# asm 2: pshufd $0x00,<tmp0=%xmm3,>tmp1=%xmm3
pshufd $0x00,%xmm3,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm3
pand 1536(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm: consttable += 16
# asm 1: add  $16,<consttable=int64#3
# asm 2: add  $16,<consttable=%rdx
add  $16,%rdx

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
# asm 1: pshufd $0xff,<tmp0=int6464#1,>tmp1=int6464#4
# asm 2: pshufd $0xff,<tmp0=%xmm0,>tmp1=%xmm3
pshufd $0xff,%xmm0,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 0)
# asm 1: pand 0(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 0(<consttable=%rdx),<tmp1=%xmm3
pand 0(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0xaa
# asm 1: pshufd $0xaa,<tmp0=int6464#1,>tmp1=int6464#4
# asm 2: pshufd $0xaa,<tmp0=%xmm0,>tmp1=%xmm3
pshufd $0xaa,%xmm0,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 512)
# asm 1: pand 512(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 512(<consttable=%rdx),<tmp1=%xmm3
pand 512(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x55
# asm 1: pshufd $0x55,<tmp0=int6464#1,>tmp1=int6464#4
# asm 2: pshufd $0x55,<tmp0=%xmm0,>tmp1=%xmm3
pshufd $0x55,%xmm0,%xmm3

# qhasm:   tmp1 &= *(int128 *) (consttable + 1024)
# asm 1: pand 1024(<consttable=int64#3),<tmp1=int6464#4
# asm 2: pand 1024(<consttable=%rdx),<tmp1=%xmm3
pand 1024(%rdx),%xmm3

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#4,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm3,<newtag=%xmm1
pxor  %xmm3,%xmm1

# qhasm:   tmp1 = shuffle dwords of tmp0 by 0x00
# asm 1: pshufd $0x00,<tmp0=int6464#1,>tmp1=int6464#1
# asm 2: pshufd $0x00,<tmp0=%xmm0,>tmp1=%xmm0
pshufd $0x00,%xmm0,%xmm0

# qhasm:   tmp1 &= *(int128 *) (consttable + 1536)
# asm 1: pand 1536(<consttable=int64#3),<tmp1=int6464#1
# asm 2: pand 1536(<consttable=%rdx),<tmp1=%xmm0
pand 1536(%rdx),%xmm0

# qhasm:   newtag ^= tmp1
# asm 1: pxor  <tmp1=int6464#1,<newtag=int6464#2
# asm 2: pxor  <tmp1=%xmm0,<newtag=%xmm1
pxor  %xmm0,%xmm1

# qhasm: tag = newtag
# asm 1: movdqa <newtag=int6464#2,>tag=int6464#1
# asm 2: movdqa <newtag=%xmm1,>tag=%xmm0
movdqa %xmm1,%xmm0

# qhasm: outp += 16
# asm 1: add  $16,<outp=int64#2
# asm 2: add  $16,<outp=%rsi
add  $16,%rsi

# qhasm: consttable -= 496
# asm 1: sub  $496,<consttable=int64#3
# asm 2: sub  $496,<consttable=%rdx
sub  $496,%rdx
# comment:fp stack unchanged by jump

# qhasm: goto mul_loop
jmp ._mul_loop

# qhasm: auth_partial:
._auth_partial:

# qhasm: len += 16
# asm 1: add  $16,<len=int64#4
# asm 2: add  $16,<len=%rcx
add  $16,%rcx

# qhasm: =? len - 0
# asm 1: cmp  $0,<len=int64#4
# asm 2: cmp  $0,<len=%rcx
cmp  $0,%rcx
# comment:fp stack unchanged by jump

# qhasm: goto auth_end if =
je ._auth_end

# qhasm: blockp = &block_stack
# asm 1: leaq <block_stack=stack128#1,>blockp=int64#1
# asm 2: leaq <block_stack=0(%rsp),>blockp=%rdi
leaq 0(%rsp),%rdi

# qhasm: blockp_sav = blockp
# asm 1: mov  <blockp=int64#1,>blockp_sav=int64#6
# asm 2: mov  <blockp=%rdi,>blockp_sav=%r9
mov  %rdi,%r9

# qhasm: zero ^= zero
# asm 1: pxor  <zero=int6464#3,<zero=int6464#3
# asm 2: pxor  <zero=%xmm2,<zero=%xmm2
pxor  %xmm2,%xmm2

# qhasm: *(int128 *)(blockp + 0) = zero
# asm 1: movdqa <zero=int6464#3,0(<blockp=int64#1)
# asm 2: movdqa <zero=%xmm2,0(<blockp=%rdi)
movdqa %xmm2,0(%rdi)

# qhasm: while(len){ *blockp++ = *outp++; --len }
rep movsb

# qhasm: outp = blockp_sav
# asm 1: mov  <blockp_sav=int64#6,>outp=int64#2
# asm 2: mov  <blockp_sav=%r9,>outp=%rsi
mov  %r9,%rsi

# qhasm: len = 16
# asm 1: mov  $16,>len=int64#4
# asm 2: mov  $16,>len=%rcx
mov  $16,%rcx
# comment:fp stack unchanged by jump

# qhasm: goto mul_loop
jmp ._mul_loop

# qhasm: auth_end:
._auth_end:

# qhasm: *(int128 *)(ctx + 1424) = tag
# asm 1: movdqa <tag=int6464#1,1424(<ctx=int64#5)
# asm 2: movdqa <tag=%xmm0,1424(<ctx=%r8)
movdqa %xmm0,1424(%r8)

# qhasm: r11_caller = r11_stack
# asm 1: movq <r11_stack=stack64#1,>r11_caller=int64#9
# asm 2: movq <r11_stack=32(%rsp),>r11_caller=%r11
movq 32(%rsp),%r11

# qhasm: r12_caller = r12_stack
# asm 1: movq <r12_stack=stack64#2,>r12_caller=int64#10
# asm 2: movq <r12_stack=40(%rsp),>r12_caller=%r12
movq 40(%rsp),%r12

# qhasm: r13_caller = r13_stack
# asm 1: movq <r13_stack=stack64#3,>r13_caller=int64#11
# asm 2: movq <r13_stack=48(%rsp),>r13_caller=%r13
movq 48(%rsp),%r13

# qhasm: r14_caller = r14_stack
# asm 1: movq <r14_stack=stack64#4,>r14_caller=int64#12
# asm 2: movq <r14_stack=56(%rsp),>r14_caller=%r14
movq 56(%rsp),%r14

# qhasm: r15_caller = r15_stack
# asm 1: movq <r15_stack=stack64#5,>r15_caller=int64#13
# asm 2: movq <r15_stack=64(%rsp),>r15_caller=%r15
movq 64(%rsp),%r15

# qhasm: rbx_caller = rbx_stack
# asm 1: movq <rbx_stack=stack64#6,>rbx_caller=int64#14
# asm 2: movq <rbx_stack=72(%rsp),>rbx_caller=%rbx
movq 72(%rsp),%rbx

# qhasm: rbp_caller = rbp_stack
# asm 1: movq <rbp_stack=stack64#7,>rbp_caller=int64#15
# asm 2: movq <rbp_stack=80(%rsp),>rbp_caller=%rbp
movq 80(%rsp),%rbp

# qhasm: leave
add %r11,%rsp
mov %rdi,%rax
mov %rsi,%rdx
ret
