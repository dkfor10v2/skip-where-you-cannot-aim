
# qhasm: int64 action

# qhasm: int64 c

# qhasm: int64 inp

# qhasm: int64 outp

# qhasm: int64 len

# qhasm: input action

# qhasm: input c

# qhasm: input inp

# qhasm: input outp

# qhasm: input len

# qhasm: int64 lensav

# qhasm: int64 tmp

# qhasm: int6464 xmm0

# qhasm: int6464 xmm1

# qhasm: int6464 xmm2

# qhasm: int6464 xmm3

# qhasm: int6464 xmm4

# qhasm: int6464 xmm5

# qhasm: int6464 xmm6

# qhasm: int6464 xmm7

# qhasm: int6464 xmm8

# qhasm: int6464 xmm9

# qhasm: int6464 xmm10

# qhasm: int6464 xmm11

# qhasm: int6464 xmm12

# qhasm: int6464 xmm13

# qhasm: int6464 xmm14

# qhasm: int6464 xmm15

# qhasm: int6464 t

# qhasm: stack1024 bl

# qhasm: int64 blp

# qhasm: int64 b

# qhasm: enter process_bytes
.text
.p2align 5
.globl _process_bytes
.globl process_bytes
_process_bytes:
process_bytes:
mov %rsp,%r11
and $31,%r11
add $128,%r11
sub %r11,%rsp

# qhasm: tmp = *(uint64 *)(c + 1440)
# asm 1: movq   1440(<c=int64#2),>tmp=int64#6
# asm 2: movq   1440(<c=%rsi),>tmp=%r9
movq   1440(%rsi),%r9

# qhasm: tmp += len
# asm 1: add  <len=int64#5,<tmp=int64#6
# asm 2: add  <len=%r8,<tmp=%r9
add  %r8,%r9

# qhasm: *(uint64 *)(c + 1440) = tmp
# asm 1: movq   <tmp=int64#6,1440(<c=int64#2)
# asm 2: movq   <tmp=%r9,1440(<c=%rsi)
movq   %r9,1440(%rsi)

# qhasm: enc_block:
._enc_block:

# qhasm: xmm0 = *(int128 *) (c + 1408)
# asm 1: movdqa 1408(<c=int64#2),>xmm0=int6464#1
# asm 2: movdqa 1408(<c=%rsi),>xmm0=%xmm0
movdqa 1408(%rsi),%xmm0

# qhasm: xmm1 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm1=int6464#2
# asm 2: movdqa <xmm0=%xmm0,>xmm1=%xmm1
movdqa %xmm0,%xmm1

# qhasm: shuffle bytes of xmm1 by SWAP32
# asm 1: pshufb SWAP32,<xmm1=int6464#2
# asm 2: pshufb SWAP32,<xmm1=%xmm1
pshufb SWAP32,%xmm1

# qhasm: xmm2 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm2=int6464#3
# asm 2: movdqa <xmm1=%xmm1,>xmm2=%xmm2
movdqa %xmm1,%xmm2

# qhasm: xmm3 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm3=int6464#4
# asm 2: movdqa <xmm1=%xmm1,>xmm3=%xmm3
movdqa %xmm1,%xmm3

# qhasm: xmm4 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm4=int6464#5
# asm 2: movdqa <xmm1=%xmm1,>xmm4=%xmm4
movdqa %xmm1,%xmm4

# qhasm: xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm5=int6464#6
# asm 2: movdqa <xmm1=%xmm1,>xmm5=%xmm5
movdqa %xmm1,%xmm5

# qhasm: xmm6 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm6=int6464#7
# asm 2: movdqa <xmm1=%xmm1,>xmm6=%xmm6
movdqa %xmm1,%xmm6

# qhasm: xmm7 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm7=int6464#8
# asm 2: movdqa <xmm1=%xmm1,>xmm7=%xmm7
movdqa %xmm1,%xmm7

# qhasm: int32323232 xmm1 += RCTRINC1
# asm 1: paddd  RCTRINC1,<xmm1=int6464#2
# asm 2: paddd  RCTRINC1,<xmm1=%xmm1
paddd  RCTRINC1,%xmm1

# qhasm: int32323232 xmm2 += RCTRINC2
# asm 1: paddd  RCTRINC2,<xmm2=int6464#3
# asm 2: paddd  RCTRINC2,<xmm2=%xmm2
paddd  RCTRINC2,%xmm2

# qhasm: int32323232 xmm3 += RCTRINC3
# asm 1: paddd  RCTRINC3,<xmm3=int6464#4
# asm 2: paddd  RCTRINC3,<xmm3=%xmm3
paddd  RCTRINC3,%xmm3

# qhasm: int32323232 xmm4 += RCTRINC4
# asm 1: paddd  RCTRINC4,<xmm4=int6464#5
# asm 2: paddd  RCTRINC4,<xmm4=%xmm4
paddd  RCTRINC4,%xmm4

# qhasm: int32323232 xmm5 += RCTRINC5
# asm 1: paddd  RCTRINC5,<xmm5=int6464#6
# asm 2: paddd  RCTRINC5,<xmm5=%xmm5
paddd  RCTRINC5,%xmm5

# qhasm: int32323232 xmm6 += RCTRINC6
# asm 1: paddd  RCTRINC6,<xmm6=int6464#7
# asm 2: paddd  RCTRINC6,<xmm6=%xmm6
paddd  RCTRINC6,%xmm6

# qhasm: int32323232 xmm7 += RCTRINC7
# asm 1: paddd  RCTRINC7,<xmm7=int6464#8
# asm 2: paddd  RCTRINC7,<xmm7=%xmm7
paddd  RCTRINC7,%xmm7

# qhasm: shuffle bytes of xmm0 by M0
# asm 1: pshufb M0,<xmm0=int6464#1
# asm 2: pshufb M0,<xmm0=%xmm0
pshufb M0,%xmm0

# qhasm: shuffle bytes of xmm1 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm1=int6464#2
# asm 2: pshufb M0SWAP,<xmm1=%xmm1
pshufb M0SWAP,%xmm1

# qhasm: shuffle bytes of xmm2 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm2=int6464#3
# asm 2: pshufb M0SWAP,<xmm2=%xmm2
pshufb M0SWAP,%xmm2

# qhasm: shuffle bytes of xmm3 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm3=int6464#4
# asm 2: pshufb M0SWAP,<xmm3=%xmm3
pshufb M0SWAP,%xmm3

# qhasm: shuffle bytes of xmm4 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm4=int6464#5
# asm 2: pshufb M0SWAP,<xmm4=%xmm4
pshufb M0SWAP,%xmm4

# qhasm: shuffle bytes of xmm5 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm5=int6464#6
# asm 2: pshufb M0SWAP,<xmm5=%xmm5
pshufb M0SWAP,%xmm5

# qhasm: shuffle bytes of xmm6 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm6=int6464#7
# asm 2: pshufb M0SWAP,<xmm6=%xmm6
pshufb M0SWAP,%xmm6

# qhasm: shuffle bytes of xmm7 by M0SWAP
# asm 1: pshufb M0SWAP,<xmm7=int6464#8
# asm 2: pshufb M0SWAP,<xmm7=%xmm7
pshufb M0SWAP,%xmm7

# qhasm:     xmm8 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm8=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm8=%xmm8
movdqa %xmm6,%xmm8

# qhasm:     uint6464 xmm8 >>= 1
# asm 1: psrlq $1,<xmm8=int6464#9
# asm 2: psrlq $1,<xmm8=%xmm8
psrlq $1,%xmm8

# qhasm:     xmm8 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm8=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<xmm8=%xmm8
pxor  %xmm7,%xmm8

# qhasm:     xmm8 &= BS0
# asm 1: pand  BS0,<xmm8=int6464#9
# asm 2: pand  BS0,<xmm8=%xmm8
pand  BS0,%xmm8

# qhasm:     xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:     uint6464 xmm8 <<= 1
# asm 1: psllq $1,<xmm8=int6464#9
# asm 2: psllq $1,<xmm8=%xmm8
psllq $1,%xmm8

# qhasm:     xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:     xmm8 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm8=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>xmm8=%xmm8
movdqa %xmm4,%xmm8

# qhasm:     uint6464 xmm8 >>= 1
# asm 1: psrlq $1,<xmm8=int6464#9
# asm 2: psrlq $1,<xmm8=%xmm8
psrlq $1,%xmm8

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm8 &= BS0
# asm 1: pand  BS0,<xmm8=int6464#9
# asm 2: pand  BS0,<xmm8=%xmm8
pand  BS0,%xmm8

# qhasm:     xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:     uint6464 xmm8 <<= 1
# asm 1: psllq $1,<xmm8=int6464#9
# asm 2: psllq $1,<xmm8=%xmm8
psllq $1,%xmm8

# qhasm:     xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:     xmm8 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm8=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>xmm8=%xmm8
movdqa %xmm2,%xmm8

# qhasm:     uint6464 xmm8 >>= 1
# asm 1: psrlq $1,<xmm8=int6464#9
# asm 2: psrlq $1,<xmm8=%xmm8
psrlq $1,%xmm8

# qhasm:     xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm8
pxor  %xmm3,%xmm8

# qhasm:     xmm8 &= BS0
# asm 1: pand  BS0,<xmm8=int6464#9
# asm 2: pand  BS0,<xmm8=%xmm8
pand  BS0,%xmm8

# qhasm:     xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:     uint6464 xmm8 <<= 1
# asm 1: psllq $1,<xmm8=int6464#9
# asm 2: psllq $1,<xmm8=%xmm8
psllq $1,%xmm8

# qhasm:     xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:     xmm8 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm8=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>xmm8=%xmm8
movdqa %xmm0,%xmm8

# qhasm:     uint6464 xmm8 >>= 1
# asm 1: psrlq $1,<xmm8=int6464#9
# asm 2: psrlq $1,<xmm8=%xmm8
psrlq $1,%xmm8

# qhasm:     xmm8 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm8=int6464#9
# asm 2: pxor  <xmm1=%xmm1,<xmm8=%xmm8
pxor  %xmm1,%xmm8

# qhasm:     xmm8 &= BS0
# asm 1: pand  BS0,<xmm8=int6464#9
# asm 2: pand  BS0,<xmm8=%xmm8
pand  BS0,%xmm8

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     uint6464 xmm8 <<= 1
# asm 1: psllq $1,<xmm8=int6464#9
# asm 2: psllq $1,<xmm8=%xmm8
psllq $1,%xmm8

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm8
movdqa %xmm5,%xmm8

# qhasm:     uint6464 xmm8 >>= 2
# asm 1: psrlq $2,<xmm8=int6464#9
# asm 2: psrlq $2,<xmm8=%xmm8
psrlq $2,%xmm8

# qhasm:     xmm8 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm8=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<xmm8=%xmm8
pxor  %xmm7,%xmm8

# qhasm:     xmm8 &= BS1
# asm 1: pand  BS1,<xmm8=int6464#9
# asm 2: pand  BS1,<xmm8=%xmm8
pand  BS1,%xmm8

# qhasm:     xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:     uint6464 xmm8 <<= 2
# asm 1: psllq $2,<xmm8=int6464#9
# asm 2: psllq $2,<xmm8=%xmm8
psllq $2,%xmm8

# qhasm:     xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:     xmm8 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm8=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>xmm8=%xmm8
movdqa %xmm4,%xmm8

# qhasm:     uint6464 xmm8 >>= 2
# asm 1: psrlq $2,<xmm8=int6464#9
# asm 2: psrlq $2,<xmm8=%xmm8
psrlq $2,%xmm8

# qhasm:     xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm8
pxor  %xmm6,%xmm8

# qhasm:     xmm8 &= BS1
# asm 1: pand  BS1,<xmm8=int6464#9
# asm 2: pand  BS1,<xmm8=%xmm8
pand  BS1,%xmm8

# qhasm:     xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:     uint6464 xmm8 <<= 2
# asm 1: psllq $2,<xmm8=int6464#9
# asm 2: psllq $2,<xmm8=%xmm8
psllq $2,%xmm8

# qhasm:     xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:     xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#9
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm8
movdqa %xmm1,%xmm8

# qhasm:     uint6464 xmm8 >>= 2
# asm 1: psrlq $2,<xmm8=int6464#9
# asm 2: psrlq $2,<xmm8=%xmm8
psrlq $2,%xmm8

# qhasm:     xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm8
pxor  %xmm3,%xmm8

# qhasm:     xmm8 &= BS1
# asm 1: pand  BS1,<xmm8=int6464#9
# asm 2: pand  BS1,<xmm8=%xmm8
pand  BS1,%xmm8

# qhasm:     xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:     uint6464 xmm8 <<= 2
# asm 1: psllq $2,<xmm8=int6464#9
# asm 2: psllq $2,<xmm8=%xmm8
psllq $2,%xmm8

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm8 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm8=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>xmm8=%xmm8
movdqa %xmm0,%xmm8

# qhasm:     uint6464 xmm8 >>= 2
# asm 1: psrlq $2,<xmm8=int6464#9
# asm 2: psrlq $2,<xmm8=%xmm8
psrlq $2,%xmm8

# qhasm:     xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm8
pxor  %xmm2,%xmm8

# qhasm:     xmm8 &= BS1
# asm 1: pand  BS1,<xmm8=int6464#9
# asm 2: pand  BS1,<xmm8=%xmm8
pand  BS1,%xmm8

# qhasm:     xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:     uint6464 xmm8 <<= 2
# asm 1: psllq $2,<xmm8=int6464#9
# asm 2: psllq $2,<xmm8=%xmm8
psllq $2,%xmm8

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm8 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm8=int6464#9
# asm 2: movdqa <xmm3=%xmm3,>xmm8=%xmm8
movdqa %xmm3,%xmm8

# qhasm:     uint6464 xmm8 >>= 4
# asm 1: psrlq $4,<xmm8=int6464#9
# asm 2: psrlq $4,<xmm8=%xmm8
psrlq $4,%xmm8

# qhasm:     xmm8 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm8=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<xmm8=%xmm8
pxor  %xmm7,%xmm8

# qhasm:     xmm8 &= BS2
# asm 1: pand  BS2,<xmm8=int6464#9
# asm 2: pand  BS2,<xmm8=%xmm8
pand  BS2,%xmm8

# qhasm:     xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:     uint6464 xmm8 <<= 4
# asm 1: psllq $4,<xmm8=int6464#9
# asm 2: psllq $4,<xmm8=%xmm8
psllq $4,%xmm8

# qhasm:     xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:     xmm8 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm8=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>xmm8=%xmm8
movdqa %xmm2,%xmm8

# qhasm:     uint6464 xmm8 >>= 4
# asm 1: psrlq $4,<xmm8=int6464#9
# asm 2: psrlq $4,<xmm8=%xmm8
psrlq $4,%xmm8

# qhasm:     xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm8
pxor  %xmm6,%xmm8

# qhasm:     xmm8 &= BS2
# asm 1: pand  BS2,<xmm8=int6464#9
# asm 2: pand  BS2,<xmm8=%xmm8
pand  BS2,%xmm8

# qhasm:     xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:     uint6464 xmm8 <<= 4
# asm 1: psllq $4,<xmm8=int6464#9
# asm 2: psllq $4,<xmm8=%xmm8
psllq $4,%xmm8

# qhasm:     xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:     xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#9
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm8
movdqa %xmm1,%xmm8

# qhasm:     uint6464 xmm8 >>= 4
# asm 1: psrlq $4,<xmm8=int6464#9
# asm 2: psrlq $4,<xmm8=%xmm8
psrlq $4,%xmm8

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm8 &= BS2
# asm 1: pand  BS2,<xmm8=int6464#9
# asm 2: pand  BS2,<xmm8=%xmm8
pand  BS2,%xmm8

# qhasm:     xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:     uint6464 xmm8 <<= 4
# asm 1: psllq $4,<xmm8=int6464#9
# asm 2: psllq $4,<xmm8=%xmm8
psllq $4,%xmm8

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm8 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm8=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>xmm8=%xmm8
movdqa %xmm0,%xmm8

# qhasm:     uint6464 xmm8 >>= 4
# asm 1: psrlq $4,<xmm8=int6464#9
# asm 2: psrlq $4,<xmm8=%xmm8
psrlq $4,%xmm8

# qhasm:     xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm8
pxor  %xmm4,%xmm8

# qhasm:     xmm8 &= BS2
# asm 1: pand  BS2,<xmm8=int6464#9
# asm 2: pand  BS2,<xmm8=%xmm8
pand  BS2,%xmm8

# qhasm:     xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:     uint6464 xmm8 <<= 4
# asm 1: psllq $4,<xmm8=int6464#9
# asm 2: psllq $4,<xmm8=%xmm8
psllq $4,%xmm8

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm0 ^= *(int128 *)(c + 0)
# asm 1: pxor 0(<c=int64#2),<xmm0=int6464#1
# asm 2: pxor 0(<c=%rsi),<xmm0=%xmm0
pxor 0(%rsi),%xmm0

# qhasm:     shuffle bytes of xmm0 by SR
# asm 1: pshufb SR,<xmm0=int6464#1
# asm 2: pshufb SR,<xmm0=%xmm0
pshufb SR,%xmm0

# qhasm:     xmm1 ^= *(int128 *)(c + 16)
# asm 1: pxor 16(<c=int64#2),<xmm1=int6464#2
# asm 2: pxor 16(<c=%rsi),<xmm1=%xmm1
pxor 16(%rsi),%xmm1

# qhasm:     shuffle bytes of xmm1 by SR
# asm 1: pshufb SR,<xmm1=int6464#2
# asm 2: pshufb SR,<xmm1=%xmm1
pshufb SR,%xmm1

# qhasm:     xmm2 ^= *(int128 *)(c + 32)
# asm 1: pxor 32(<c=int64#2),<xmm2=int6464#3
# asm 2: pxor 32(<c=%rsi),<xmm2=%xmm2
pxor 32(%rsi),%xmm2

# qhasm:     shuffle bytes of xmm2 by SR
# asm 1: pshufb SR,<xmm2=int6464#3
# asm 2: pshufb SR,<xmm2=%xmm2
pshufb SR,%xmm2

# qhasm:     xmm3 ^= *(int128 *)(c + 48)
# asm 1: pxor 48(<c=int64#2),<xmm3=int6464#4
# asm 2: pxor 48(<c=%rsi),<xmm3=%xmm3
pxor 48(%rsi),%xmm3

# qhasm:     shuffle bytes of xmm3 by SR
# asm 1: pshufb SR,<xmm3=int6464#4
# asm 2: pshufb SR,<xmm3=%xmm3
pshufb SR,%xmm3

# qhasm:     xmm4 ^= *(int128 *)(c + 64)
# asm 1: pxor 64(<c=int64#2),<xmm4=int6464#5
# asm 2: pxor 64(<c=%rsi),<xmm4=%xmm4
pxor 64(%rsi),%xmm4

# qhasm:     shuffle bytes of xmm4 by SR
# asm 1: pshufb SR,<xmm4=int6464#5
# asm 2: pshufb SR,<xmm4=%xmm4
pshufb SR,%xmm4

# qhasm:     xmm5 ^= *(int128 *)(c + 80)
# asm 1: pxor 80(<c=int64#2),<xmm5=int6464#6
# asm 2: pxor 80(<c=%rsi),<xmm5=%xmm5
pxor 80(%rsi),%xmm5

# qhasm:     shuffle bytes of xmm5 by SR
# asm 1: pshufb SR,<xmm5=int6464#6
# asm 2: pshufb SR,<xmm5=%xmm5
pshufb SR,%xmm5

# qhasm:     xmm6 ^= *(int128 *)(c + 96)
# asm 1: pxor 96(<c=int64#2),<xmm6=int6464#7
# asm 2: pxor 96(<c=%rsi),<xmm6=%xmm6
pxor 96(%rsi),%xmm6

# qhasm:     shuffle bytes of xmm6 by SR
# asm 1: pshufb SR,<xmm6=int6464#7
# asm 2: pshufb SR,<xmm6=%xmm6
pshufb SR,%xmm6

# qhasm:     xmm7 ^= *(int128 *)(c + 112)
# asm 1: pxor 112(<c=int64#2),<xmm7=int6464#8
# asm 2: pxor 112(<c=%rsi),<xmm7=%xmm7
pxor 112(%rsi),%xmm7

# qhasm:     shuffle bytes of xmm7 by SR
# asm 1: pshufb SR,<xmm7=int6464#8
# asm 2: pshufb SR,<xmm7=%xmm7
pshufb SR,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:     xmm8 = shuffle dwords of xmm0 by 0x93
# asm 1: pshufd $0x93,<xmm0=int6464#1,>xmm8=int6464#9
# asm 2: pshufd $0x93,<xmm0=%xmm0,>xmm8=%xmm8
pshufd $0x93,%xmm0,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm1 by 0x93
# asm 1: pshufd $0x93,<xmm1=int6464#2,>xmm9=int6464#10
# asm 2: pshufd $0x93,<xmm1=%xmm1,>xmm9=%xmm9
pshufd $0x93,%xmm1,%xmm9

# qhasm:     xmm10 = shuffle dwords of xmm4 by 0x93
# asm 1: pshufd $0x93,<xmm4=int6464#5,>xmm10=int6464#11
# asm 2: pshufd $0x93,<xmm4=%xmm4,>xmm10=%xmm10
pshufd $0x93,%xmm4,%xmm10

# qhasm:     xmm11 = shuffle dwords of xmm6 by 0x93
# asm 1: pshufd $0x93,<xmm6=int6464#7,>xmm11=int6464#12
# asm 2: pshufd $0x93,<xmm6=%xmm6,>xmm11=%xmm11
pshufd $0x93,%xmm6,%xmm11

# qhasm:     xmm12 = shuffle dwords of xmm3 by 0x93
# asm 1: pshufd $0x93,<xmm3=int6464#4,>xmm12=int6464#13
# asm 2: pshufd $0x93,<xmm3=%xmm3,>xmm12=%xmm12
pshufd $0x93,%xmm3,%xmm12

# qhasm:     xmm13 = shuffle dwords of xmm7 by 0x93
# asm 1: pshufd $0x93,<xmm7=int6464#8,>xmm13=int6464#14
# asm 2: pshufd $0x93,<xmm7=%xmm7,>xmm13=%xmm13
pshufd $0x93,%xmm7,%xmm13

# qhasm:     xmm14 = shuffle dwords of xmm2 by 0x93
# asm 1: pshufd $0x93,<xmm2=int6464#3,>xmm14=int6464#15
# asm 2: pshufd $0x93,<xmm2=%xmm2,>xmm14=%xmm14
pshufd $0x93,%xmm2,%xmm14

# qhasm:     xmm15 = shuffle dwords of xmm5 by 0x93
# asm 1: pshufd $0x93,<xmm5=int6464#6,>xmm15=int6464#16
# asm 2: pshufd $0x93,<xmm5=%xmm5,>xmm15=%xmm15
pshufd $0x93,%xmm5,%xmm15

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:     xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm10 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:     xmm9 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm9=int6464#10
# asm 2: pxor  <xmm5=%xmm5,<xmm9=%xmm9
pxor  %xmm5,%xmm9

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#13
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm12
pxor  %xmm6,%xmm12

# qhasm:     xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#14
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm13
pxor  %xmm3,%xmm13

# qhasm:     xmm11 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm11=int6464#12
# asm 2: pxor  <xmm5=%xmm5,<xmm11=%xmm11
pxor  %xmm5,%xmm11

# qhasm:     xmm14 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm14=int6464#15
# asm 2: pxor  <xmm7=%xmm7,<xmm14=%xmm14
pxor  %xmm7,%xmm14

# qhasm:     xmm15 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: pxor  <xmm2=%xmm2,<xmm15=%xmm15
pxor  %xmm2,%xmm15

# qhasm:     xmm12 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm12=int6464#13
# asm 2: pxor  <xmm5=%xmm5,<xmm12=%xmm12
pxor  %xmm5,%xmm12

# qhasm:     xmm0 = shuffle dwords of xmm0 by 0x4E
# asm 1: pshufd $0x4E,<xmm0=int6464#1,>xmm0=int6464#1
# asm 2: pshufd $0x4E,<xmm0=%xmm0,>xmm0=%xmm0
pshufd $0x4E,%xmm0,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm1 by 0x4E
# asm 1: pshufd $0x4E,<xmm1=int6464#2,>xmm1=int6464#2
# asm 2: pshufd $0x4E,<xmm1=%xmm1,>xmm1=%xmm1
pshufd $0x4E,%xmm1,%xmm1

# qhasm:     xmm4 = shuffle dwords of xmm4 by 0x4E
# asm 1: pshufd $0x4E,<xmm4=int6464#5,>xmm4=int6464#5
# asm 2: pshufd $0x4E,<xmm4=%xmm4,>xmm4=%xmm4
pshufd $0x4E,%xmm4,%xmm4

# qhasm:     xmm6 = shuffle dwords of xmm6 by 0x4E
# asm 1: pshufd $0x4E,<xmm6=int6464#7,>xmm6=int6464#7
# asm 2: pshufd $0x4E,<xmm6=%xmm6,>xmm6=%xmm6
pshufd $0x4E,%xmm6,%xmm6

# qhasm:     xmm3 = shuffle dwords of xmm3 by 0x4E
# asm 1: pshufd $0x4E,<xmm3=int6464#4,>xmm3=int6464#4
# asm 2: pshufd $0x4E,<xmm3=%xmm3,>xmm3=%xmm3
pshufd $0x4E,%xmm3,%xmm3

# qhasm:     xmm7 = shuffle dwords of xmm7 by 0x4E
# asm 1: pshufd $0x4E,<xmm7=int6464#8,>xmm7=int6464#8
# asm 2: pshufd $0x4E,<xmm7=%xmm7,>xmm7=%xmm7
pshufd $0x4E,%xmm7,%xmm7

# qhasm:     xmm2 = shuffle dwords of xmm2 by 0x4E
# asm 1: pshufd $0x4E,<xmm2=int6464#3,>xmm2=int6464#3
# asm 2: pshufd $0x4E,<xmm2=%xmm2,>xmm2=%xmm2
pshufd $0x4E,%xmm2,%xmm2

# qhasm:     xmm5 = shuffle dwords of xmm5 by 0x4E
# asm 1: pshufd $0x4E,<xmm5=int6464#6,>xmm5=int6464#6
# asm 2: pshufd $0x4E,<xmm5=%xmm5,>xmm5=%xmm5
pshufd $0x4E,%xmm5,%xmm5

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm10
pxor  %xmm4,%xmm10

# qhasm:     xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm11
pxor  %xmm6,%xmm11

# qhasm:     xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#13
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm12
pxor  %xmm3,%xmm12

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm14 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm14=int6464#15
# asm 2: pxor  <xmm2=%xmm2,<xmm14=%xmm14
pxor  %xmm2,%xmm14

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm8 ^= *(int128 *)(c + 128)
# asm 1: pxor 128(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 128(<c=%rsi),<xmm8=%xmm8
pxor 128(%rsi),%xmm8

# qhasm:     shuffle bytes of xmm8 by SR
# asm 1: pshufb SR,<xmm8=int6464#9
# asm 2: pshufb SR,<xmm8=%xmm8
pshufb SR,%xmm8

# qhasm:     xmm9 ^= *(int128 *)(c + 144)
# asm 1: pxor 144(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 144(<c=%rsi),<xmm9=%xmm9
pxor 144(%rsi),%xmm9

# qhasm:     shuffle bytes of xmm9 by SR
# asm 1: pshufb SR,<xmm9=int6464#10
# asm 2: pshufb SR,<xmm9=%xmm9
pshufb SR,%xmm9

# qhasm:     xmm10 ^= *(int128 *)(c + 160)
# asm 1: pxor 160(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 160(<c=%rsi),<xmm10=%xmm10
pxor 160(%rsi),%xmm10

# qhasm:     shuffle bytes of xmm10 by SR
# asm 1: pshufb SR,<xmm10=int6464#11
# asm 2: pshufb SR,<xmm10=%xmm10
pshufb SR,%xmm10

# qhasm:     xmm11 ^= *(int128 *)(c + 176)
# asm 1: pxor 176(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 176(<c=%rsi),<xmm11=%xmm11
pxor 176(%rsi),%xmm11

# qhasm:     shuffle bytes of xmm11 by SR
# asm 1: pshufb SR,<xmm11=int6464#12
# asm 2: pshufb SR,<xmm11=%xmm11
pshufb SR,%xmm11

# qhasm:     xmm12 ^= *(int128 *)(c + 192)
# asm 1: pxor 192(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 192(<c=%rsi),<xmm12=%xmm12
pxor 192(%rsi),%xmm12

# qhasm:     shuffle bytes of xmm12 by SR
# asm 1: pshufb SR,<xmm12=int6464#13
# asm 2: pshufb SR,<xmm12=%xmm12
pshufb SR,%xmm12

# qhasm:     xmm13 ^= *(int128 *)(c + 208)
# asm 1: pxor 208(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 208(<c=%rsi),<xmm13=%xmm13
pxor 208(%rsi),%xmm13

# qhasm:     shuffle bytes of xmm13 by SR
# asm 1: pshufb SR,<xmm13=int6464#14
# asm 2: pshufb SR,<xmm13=%xmm13
pshufb SR,%xmm13

# qhasm:     xmm14 ^= *(int128 *)(c + 224)
# asm 1: pxor 224(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 224(<c=%rsi),<xmm14=%xmm14
pxor 224(%rsi),%xmm14

# qhasm:     shuffle bytes of xmm14 by SR
# asm 1: pshufb SR,<xmm14=int6464#15
# asm 2: pshufb SR,<xmm14=%xmm14
pshufb SR,%xmm14

# qhasm:     xmm15 ^= *(int128 *)(c + 240)
# asm 1: pxor 240(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 240(<c=%rsi),<xmm15=%xmm15
pxor 240(%rsi),%xmm15

# qhasm:     shuffle bytes of xmm15 by SR
# asm 1: pshufb SR,<xmm15=int6464#16
# asm 2: pshufb SR,<xmm15=%xmm15
pshufb SR,%xmm15

# qhasm:       xmm13 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm13=int6464#14
# asm 2: pxor  <xmm14=%xmm14,<xmm13=%xmm13
pxor  %xmm14,%xmm13

# qhasm:       xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm9,<xmm10=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm13=int6464#14
# asm 2: pxor  <xmm8=%xmm8,<xmm13=%xmm13
pxor  %xmm8,%xmm13

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm14=int6464#15
# asm 2: pxor  <xmm10=%xmm10,<xmm14=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm11=int6464#12
# asm 2: pxor  <xmm8=%xmm8,<xmm11=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#12
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm11
pxor  %xmm15,%xmm11

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm11=int6464#12
# asm 2: pxor  <xmm12=%xmm12,<xmm11=%xmm11
pxor  %xmm12,%xmm11

# qhasm:       xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm15=int6464#16
# asm 2: pxor  <xmm13=%xmm13,<xmm15=%xmm15
pxor  %xmm13,%xmm15

# qhasm:       xmm11 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm11=int6464#12
# asm 2: pxor  <xmm9=%xmm9,<xmm11=%xmm11
pxor  %xmm9,%xmm11

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm10=int6464#11
# asm 2: pxor  <xmm15=%xmm15,<xmm10=%xmm10
pxor  %xmm15,%xmm10

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm3 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm3=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm3=%xmm0
movdqa %xmm15,%xmm0

# qhasm:       xmm2 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm2=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm2=%xmm1
movdqa %xmm9,%xmm1

# qhasm:       xmm1 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm1=int6464#3
# asm 2: movdqa <xmm13=%xmm13,>xmm1=%xmm2
movdqa %xmm13,%xmm2

# qhasm:       xmm5 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm5=int6464#4
# asm 2: movdqa <xmm10=%xmm10,>xmm5=%xmm3
movdqa %xmm10,%xmm3

# qhasm:       xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#5
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm4
movdqa %xmm14,%xmm4

# qhasm:       xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm0
pxor  %xmm12,%xmm0

# qhasm:       xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm1
pxor  %xmm10,%xmm1

# qhasm:       xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm1=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm1=%xmm2
pxor  %xmm11,%xmm2

# qhasm:       xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm5=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm5=%xmm3
pxor  %xmm12,%xmm3

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       xmm6 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm6=int6464#6
# asm 2: movdqa <xmm3=%xmm0,>xmm6=%xmm5
movdqa %xmm0,%xmm5

# qhasm:       xmm0 = xmm2
# asm 1: movdqa <xmm2=int6464#2,>xmm0=int6464#7
# asm 2: movdqa <xmm2=%xmm1,>xmm0=%xmm6
movdqa %xmm1,%xmm6

# qhasm:       xmm7 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm3=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       xmm2 |= xmm1
# asm 1: por   <xmm1=int6464#3,<xmm2=int6464#2
# asm 2: por   <xmm1=%xmm2,<xmm2=%xmm1
por   %xmm2,%xmm1

# qhasm:       xmm3 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm3=int6464#1
# asm 2: por   <xmm4=%xmm4,<xmm3=%xmm0
por   %xmm4,%xmm0

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm6 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm6=int6464#6
# asm 2: pand  <xmm4=%xmm4,<xmm6=%xmm5
pand  %xmm4,%xmm5

# qhasm:       xmm0 &= xmm1
# asm 1: pand  <xmm1=int6464#3,<xmm0=int6464#7
# asm 2: pand  <xmm1=%xmm2,<xmm0=%xmm6
pand  %xmm2,%xmm6

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm7 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pand  <xmm4=%xmm4,<xmm7=%xmm7
pand  %xmm4,%xmm7

# qhasm:       xmm4 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm4=int6464#3
# asm 2: movdqa <xmm11=%xmm11,>xmm4=%xmm2
movdqa %xmm11,%xmm2

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#3,<xmm5=int6464#4
# asm 2: pand  <xmm4=%xmm2,<xmm5=%xmm3
pand  %xmm2,%xmm3

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm3=int6464#1
# asm 2: pxor  <xmm5=%xmm3,<xmm3=%xmm0
pxor  %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm5 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm5=int6464#3
# asm 2: movdqa <xmm15=%xmm15,>xmm5=%xmm2
movdqa %xmm15,%xmm2

# qhasm:       xmm5 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm5=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm5=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm4 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm4=int6464#4
# asm 2: movdqa <xmm13=%xmm13,>xmm4=%xmm3
movdqa %xmm13,%xmm3

# qhasm:       xmm1 = xmm5
# asm 1: movdqa <xmm5=int6464#3,>xmm1=int6464#5
# asm 2: movdqa <xmm5=%xmm2,>xmm1=%xmm4
movdqa %xmm2,%xmm4

# qhasm:       xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm3
pxor  %xmm14,%xmm3

# qhasm:       xmm1 |= xmm4
# asm 1: por   <xmm4=int6464#4,<xmm1=int6464#5
# asm 2: por   <xmm4=%xmm3,<xmm1=%xmm4
por   %xmm3,%xmm4

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#4,<xmm5=int6464#3
# asm 2: pand  <xmm4=%xmm3,<xmm5=%xmm2
pand  %xmm3,%xmm2

# qhasm:       xmm0 ^= xmm5
# asm 1: pxor  <xmm5=int6464#3,<xmm0=int6464#7
# asm 2: pxor  <xmm5=%xmm2,<xmm0=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#1
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm2=int6464#2
# asm 2: pxor  <xmm6=%xmm5,<xmm2=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm0=int6464#7
# asm 2: pxor  <xmm6=%xmm5,<xmm0=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm4=int6464#3
# asm 2: movdqa <xmm10=%xmm10,>xmm4=%xmm2
movdqa %xmm10,%xmm2

# qhasm:       xmm5 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm5=int6464#4
# asm 2: movdqa <xmm12=%xmm12,>xmm5=%xmm3
movdqa %xmm12,%xmm3

# qhasm:       xmm6 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm6=int6464#6
# asm 2: movdqa <xmm9=%xmm9,>xmm6=%xmm5
movdqa %xmm9,%xmm5

# qhasm:       xmm7 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm7=int6464#8
# asm 2: movdqa <xmm15=%xmm15,>xmm7=%xmm7
movdqa %xmm15,%xmm7

# qhasm:       xmm4 &= xmm11
# asm 1: pand  <xmm11=int6464#12,<xmm4=int6464#3
# asm 2: pand  <xmm11=%xmm11,<xmm4=%xmm2
pand  %xmm11,%xmm2

# qhasm:       xmm5 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm5=int6464#4
# asm 2: pand  <xmm8=%xmm8,<xmm5=%xmm3
pand  %xmm8,%xmm3

# qhasm:       xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#14,<xmm6=int6464#6
# asm 2: pand  <xmm13=%xmm13,<xmm6=%xmm5
pand  %xmm13,%xmm5

# qhasm:       xmm7 |= xmm14
# asm 1: por   <xmm14=int6464#15,<xmm7=int6464#8
# asm 2: por   <xmm14=%xmm14,<xmm7=%xmm7
por   %xmm14,%xmm7

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm3=int6464#1
# asm 2: pxor  <xmm4=%xmm2,<xmm3=%xmm0
pxor  %xmm2,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm0 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm0=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm0=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm4=int6464#3
# asm 2: movdqa <xmm3=%xmm0,>xmm4=%xmm2
movdqa %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm4=int6464#3
# asm 2: pxor  <xmm2=%xmm1,<xmm4=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm3 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm3=int6464#1
# asm 2: pand  <xmm1=%xmm4,<xmm3=%xmm0
pand  %xmm4,%xmm0

# qhasm:       xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#7,>xmm6=int6464#4
# asm 2: movdqa <xmm0=%xmm6,>xmm6=%xmm3
movdqa %xmm6,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm3=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm7 = xmm4
# asm 1: movdqa <xmm4=int6464#3,>xmm7=int6464#6
# asm 2: movdqa <xmm4=%xmm2,>xmm7=%xmm5
movdqa %xmm2,%xmm5

# qhasm:       xmm7 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm7=int6464#6
# asm 2: pand  <xmm6=%xmm3,<xmm7=%xmm5
pand  %xmm3,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm7=int6464#6
# asm 2: pxor  <xmm2=%xmm1,<xmm7=%xmm5
pxor  %xmm1,%xmm5

# qhasm:       xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#5,>xmm5=int6464#8
# asm 2: movdqa <xmm1=%xmm4,>xmm5=%xmm7
movdqa %xmm4,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm3=int6464#1
# asm 2: pxor  <xmm2=%xmm1,<xmm3=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm5 &= xmm3
# asm 1: pand  <xmm3=int6464#1,<xmm5=int6464#8
# asm 2: pand  <xmm3=%xmm0,<xmm5=%xmm7
pand  %xmm0,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm5=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm2 = xmm6
# asm 1: movdqa <xmm6=int6464#4,>xmm2=int6464#1
# asm 2: movdqa <xmm6=%xmm3,>xmm2=%xmm0
movdqa %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm2=int6464#1
# asm 2: pxor  <xmm5=%xmm7,<xmm2=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 &= xmm0
# asm 1: pand  <xmm0=int6464#7,<xmm2=int6464#1
# asm 2: pand  <xmm0=%xmm6,<xmm2=%xmm0
pand  %xmm6,%xmm0

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm1=int6464#5
# asm 2: pxor  <xmm2=%xmm0,<xmm1=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm2=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm6=int6464#4
# asm 2: pand  <xmm7=%xmm5,<xmm6=%xmm3
pand  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm6=int6464#4
# asm 2: pxor  <xmm4=%xmm2,<xmm6=%xmm3
pxor  %xmm2,%xmm3

# qhasm:         xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm0
movdqa %xmm14,%xmm0

# qhasm:         xmm0 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm0=int6464#2
# asm 2: movdqa <xmm13=%xmm13,>xmm0=%xmm1
movdqa %xmm13,%xmm1

# qhasm:           xmm2 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm2=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm2=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm14,<xmm2=%xmm2
pand  %xmm14,%xmm2

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm14 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm14=int6464#15
# asm 2: pand  <xmm6=%xmm3,<xmm14=%xmm14
pand  %xmm3,%xmm14

# qhasm:           xmm13 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm13=int6464#14
# asm 2: pand  <xmm7=%xmm5,<xmm13=%xmm13
pand  %xmm5,%xmm13

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#14
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm13
pxor  %xmm2,%xmm13

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#2
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm1
pxor  %xmm11,%xmm1

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pand  <xmm8=%xmm8,<xmm2=%xmm2
pand  %xmm8,%xmm2

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm8=int6464#9
# asm 2: pand  <xmm1=%xmm4,<xmm8=%xmm8
pand  %xmm4,%xmm8

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm11=int6464#12
# asm 2: pand  <xmm5=%xmm7,<xmm11=%xmm11
pand  %xmm7,%xmm11

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm11
pxor  %xmm2,%xmm11

# qhasm:         xmm14 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm4=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm1,<xmm13=%xmm13
pxor  %xmm1,%xmm13

# qhasm:         xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm1,<xmm11=%xmm11
pxor  %xmm1,%xmm11

# qhasm:         xmm4 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm4=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm4=%xmm0
movdqa %xmm15,%xmm0

# qhasm:         xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm1
movdqa %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm0
pxor  %xmm12,%xmm0

# qhasm:         xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm1
pxor  %xmm10,%xmm1

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm12=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm12 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm12=int6464#13
# asm 2: pand  <xmm1=%xmm4,<xmm12=%xmm12
pand  %xmm4,%xmm12

# qhasm:           xmm10 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm10=int6464#11
# asm 2: pand  <xmm5=%xmm7,<xmm10=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm10
pxor  %xmm2,%xmm10

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm15
# asm 1: pand  <xmm15=int6464#16,<xmm3=int6464#3
# asm 2: pand  <xmm15=%xmm15,<xmm3=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm15 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm15=int6464#16
# asm 2: pand  <xmm6=%xmm3,<xmm15=%xmm15
pand  %xmm3,%xmm15

# qhasm:           xmm9 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm9=int6464#10
# asm 2: pand  <xmm7=%xmm5,<xmm9=%xmm9
pand  %xmm5,%xmm9

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm9=int6464#10
# asm 2: pxor  <xmm3=%xmm2,<xmm9=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm4=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm4=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:         xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:         xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm8,<xmm15=%xmm15
pxor  %xmm8,%xmm15

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm9=int6464#10
# asm 2: pxor  <xmm14=%xmm14,<xmm9=%xmm9
pxor  %xmm14,%xmm9

# qhasm:       xmm12 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm12=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm12=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm14 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm14=int6464#15
# asm 2: pxor  <xmm8=%xmm8,<xmm14=%xmm14
pxor  %xmm8,%xmm14

# qhasm:       xmm8 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm8=int6464#9
# asm 2: pxor  <xmm9=%xmm9,<xmm8=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm13 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm13=int6464#14
# asm 2: pxor  <xmm10=%xmm10,<xmm13=%xmm13
pxor  %xmm10,%xmm13

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm11=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm11=int6464#12
# asm 2: pxor  <xmm13=%xmm13,<xmm11=%xmm11
pxor  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:     xmm0 = shuffle dwords of xmm8 by 0x93
# asm 1: pshufd $0x93,<xmm8=int6464#9,>xmm0=int6464#1
# asm 2: pshufd $0x93,<xmm8=%xmm8,>xmm0=%xmm0
pshufd $0x93,%xmm8,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm9 by 0x93
# asm 1: pshufd $0x93,<xmm9=int6464#10,>xmm1=int6464#2
# asm 2: pshufd $0x93,<xmm9=%xmm9,>xmm1=%xmm1
pshufd $0x93,%xmm9,%xmm1

# qhasm:     xmm2 = shuffle dwords of xmm12 by 0x93
# asm 1: pshufd $0x93,<xmm12=int6464#13,>xmm2=int6464#3
# asm 2: pshufd $0x93,<xmm12=%xmm12,>xmm2=%xmm2
pshufd $0x93,%xmm12,%xmm2

# qhasm:     xmm3 = shuffle dwords of xmm14 by 0x93
# asm 1: pshufd $0x93,<xmm14=int6464#15,>xmm3=int6464#4
# asm 2: pshufd $0x93,<xmm14=%xmm14,>xmm3=%xmm3
pshufd $0x93,%xmm14,%xmm3

# qhasm:     xmm4 = shuffle dwords of xmm11 by 0x93
# asm 1: pshufd $0x93,<xmm11=int6464#12,>xmm4=int6464#5
# asm 2: pshufd $0x93,<xmm11=%xmm11,>xmm4=%xmm4
pshufd $0x93,%xmm11,%xmm4

# qhasm:     xmm5 = shuffle dwords of xmm15 by 0x93
# asm 1: pshufd $0x93,<xmm15=int6464#16,>xmm5=int6464#6
# asm 2: pshufd $0x93,<xmm15=%xmm15,>xmm5=%xmm5
pshufd $0x93,%xmm15,%xmm5

# qhasm:     xmm6 = shuffle dwords of xmm10 by 0x93
# asm 1: pshufd $0x93,<xmm10=int6464#11,>xmm6=int6464#7
# asm 2: pshufd $0x93,<xmm10=%xmm10,>xmm6=%xmm6
pshufd $0x93,%xmm10,%xmm6

# qhasm:     xmm7 = shuffle dwords of xmm13 by 0x93
# asm 1: pshufd $0x93,<xmm13=int6464#14,>xmm7=int6464#8
# asm 2: pshufd $0x93,<xmm13=%xmm13,>xmm7=%xmm7
pshufd $0x93,%xmm13,%xmm7

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#13
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm12
pxor  %xmm2,%xmm12

# qhasm:     xmm14 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm14=int6464#15
# asm 2: pxor  <xmm3=%xmm3,<xmm14=%xmm14
pxor  %xmm3,%xmm14

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm10
pxor  %xmm6,%xmm10

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm2 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:     xmm1 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm1=int6464#2
# asm 2: pxor  <xmm13=%xmm13,<xmm1=%xmm1
pxor  %xmm13,%xmm1

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:     xmm5 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm5=int6464#6
# asm 2: pxor  <xmm11=%xmm11,<xmm5=%xmm5
pxor  %xmm11,%xmm5

# qhasm:     xmm3 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm3=int6464#4
# asm 2: pxor  <xmm13=%xmm13,<xmm3=%xmm3
pxor  %xmm13,%xmm3

# qhasm:     xmm6 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm6=int6464#7
# asm 2: pxor  <xmm15=%xmm15,<xmm6=%xmm6
pxor  %xmm15,%xmm6

# qhasm:     xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:     xmm4 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm4=int6464#5
# asm 2: pxor  <xmm13=%xmm13,<xmm4=%xmm4
pxor  %xmm13,%xmm4

# qhasm:     xmm8 = shuffle dwords of xmm8 by 0x4E
# asm 1: pshufd $0x4E,<xmm8=int6464#9,>xmm8=int6464#9
# asm 2: pshufd $0x4E,<xmm8=%xmm8,>xmm8=%xmm8
pshufd $0x4E,%xmm8,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm9 by 0x4E
# asm 1: pshufd $0x4E,<xmm9=int6464#10,>xmm9=int6464#10
# asm 2: pshufd $0x4E,<xmm9=%xmm9,>xmm9=%xmm9
pshufd $0x4E,%xmm9,%xmm9

# qhasm:     xmm12 = shuffle dwords of xmm12 by 0x4E
# asm 1: pshufd $0x4E,<xmm12=int6464#13,>xmm12=int6464#13
# asm 2: pshufd $0x4E,<xmm12=%xmm12,>xmm12=%xmm12
pshufd $0x4E,%xmm12,%xmm12

# qhasm:     xmm14 = shuffle dwords of xmm14 by 0x4E
# asm 1: pshufd $0x4E,<xmm14=int6464#15,>xmm14=int6464#15
# asm 2: pshufd $0x4E,<xmm14=%xmm14,>xmm14=%xmm14
pshufd $0x4E,%xmm14,%xmm14

# qhasm:     xmm11 = shuffle dwords of xmm11 by 0x4E
# asm 1: pshufd $0x4E,<xmm11=int6464#12,>xmm11=int6464#12
# asm 2: pshufd $0x4E,<xmm11=%xmm11,>xmm11=%xmm11
pshufd $0x4E,%xmm11,%xmm11

# qhasm:     xmm15 = shuffle dwords of xmm15 by 0x4E
# asm 1: pshufd $0x4E,<xmm15=int6464#16,>xmm15=int6464#16
# asm 2: pshufd $0x4E,<xmm15=%xmm15,>xmm15=%xmm15
pshufd $0x4E,%xmm15,%xmm15

# qhasm:     xmm10 = shuffle dwords of xmm10 by 0x4E
# asm 1: pshufd $0x4E,<xmm10=int6464#11,>xmm10=int6464#11
# asm 2: pshufd $0x4E,<xmm10=%xmm10,>xmm10=%xmm10
pshufd $0x4E,%xmm10,%xmm10

# qhasm:     xmm13 = shuffle dwords of xmm13 by 0x4E
# asm 1: pshufd $0x4E,<xmm13=int6464#14,>xmm13=int6464#14
# asm 2: pshufd $0x4E,<xmm13=%xmm13,>xmm13=%xmm13
pshufd $0x4E,%xmm13,%xmm13

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:     xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:     xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm0 ^= *(int128 *)(c + 256)
# asm 1: pxor 256(<c=int64#2),<xmm0=int6464#1
# asm 2: pxor 256(<c=%rsi),<xmm0=%xmm0
pxor 256(%rsi),%xmm0

# qhasm:     shuffle bytes of xmm0 by SR
# asm 1: pshufb SR,<xmm0=int6464#1
# asm 2: pshufb SR,<xmm0=%xmm0
pshufb SR,%xmm0

# qhasm:     xmm1 ^= *(int128 *)(c + 272)
# asm 1: pxor 272(<c=int64#2),<xmm1=int6464#2
# asm 2: pxor 272(<c=%rsi),<xmm1=%xmm1
pxor 272(%rsi),%xmm1

# qhasm:     shuffle bytes of xmm1 by SR
# asm 1: pshufb SR,<xmm1=int6464#2
# asm 2: pshufb SR,<xmm1=%xmm1
pshufb SR,%xmm1

# qhasm:     xmm2 ^= *(int128 *)(c + 288)
# asm 1: pxor 288(<c=int64#2),<xmm2=int6464#3
# asm 2: pxor 288(<c=%rsi),<xmm2=%xmm2
pxor 288(%rsi),%xmm2

# qhasm:     shuffle bytes of xmm2 by SR
# asm 1: pshufb SR,<xmm2=int6464#3
# asm 2: pshufb SR,<xmm2=%xmm2
pshufb SR,%xmm2

# qhasm:     xmm3 ^= *(int128 *)(c + 304)
# asm 1: pxor 304(<c=int64#2),<xmm3=int6464#4
# asm 2: pxor 304(<c=%rsi),<xmm3=%xmm3
pxor 304(%rsi),%xmm3

# qhasm:     shuffle bytes of xmm3 by SR
# asm 1: pshufb SR,<xmm3=int6464#4
# asm 2: pshufb SR,<xmm3=%xmm3
pshufb SR,%xmm3

# qhasm:     xmm4 ^= *(int128 *)(c + 320)
# asm 1: pxor 320(<c=int64#2),<xmm4=int6464#5
# asm 2: pxor 320(<c=%rsi),<xmm4=%xmm4
pxor 320(%rsi),%xmm4

# qhasm:     shuffle bytes of xmm4 by SR
# asm 1: pshufb SR,<xmm4=int6464#5
# asm 2: pshufb SR,<xmm4=%xmm4
pshufb SR,%xmm4

# qhasm:     xmm5 ^= *(int128 *)(c + 336)
# asm 1: pxor 336(<c=int64#2),<xmm5=int6464#6
# asm 2: pxor 336(<c=%rsi),<xmm5=%xmm5
pxor 336(%rsi),%xmm5

# qhasm:     shuffle bytes of xmm5 by SR
# asm 1: pshufb SR,<xmm5=int6464#6
# asm 2: pshufb SR,<xmm5=%xmm5
pshufb SR,%xmm5

# qhasm:     xmm6 ^= *(int128 *)(c + 352)
# asm 1: pxor 352(<c=int64#2),<xmm6=int6464#7
# asm 2: pxor 352(<c=%rsi),<xmm6=%xmm6
pxor 352(%rsi),%xmm6

# qhasm:     shuffle bytes of xmm6 by SR
# asm 1: pshufb SR,<xmm6=int6464#7
# asm 2: pshufb SR,<xmm6=%xmm6
pshufb SR,%xmm6

# qhasm:     xmm7 ^= *(int128 *)(c + 368)
# asm 1: pxor 368(<c=int64#2),<xmm7=int6464#8
# asm 2: pxor 368(<c=%rsi),<xmm7=%xmm7
pxor 368(%rsi),%xmm7

# qhasm:     shuffle bytes of xmm7 by SR
# asm 1: pshufb SR,<xmm7=int6464#8
# asm 2: pshufb SR,<xmm7=%xmm7
pshufb SR,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:     xmm8 = shuffle dwords of xmm0 by 0x93
# asm 1: pshufd $0x93,<xmm0=int6464#1,>xmm8=int6464#9
# asm 2: pshufd $0x93,<xmm0=%xmm0,>xmm8=%xmm8
pshufd $0x93,%xmm0,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm1 by 0x93
# asm 1: pshufd $0x93,<xmm1=int6464#2,>xmm9=int6464#10
# asm 2: pshufd $0x93,<xmm1=%xmm1,>xmm9=%xmm9
pshufd $0x93,%xmm1,%xmm9

# qhasm:     xmm10 = shuffle dwords of xmm4 by 0x93
# asm 1: pshufd $0x93,<xmm4=int6464#5,>xmm10=int6464#11
# asm 2: pshufd $0x93,<xmm4=%xmm4,>xmm10=%xmm10
pshufd $0x93,%xmm4,%xmm10

# qhasm:     xmm11 = shuffle dwords of xmm6 by 0x93
# asm 1: pshufd $0x93,<xmm6=int6464#7,>xmm11=int6464#12
# asm 2: pshufd $0x93,<xmm6=%xmm6,>xmm11=%xmm11
pshufd $0x93,%xmm6,%xmm11

# qhasm:     xmm12 = shuffle dwords of xmm3 by 0x93
# asm 1: pshufd $0x93,<xmm3=int6464#4,>xmm12=int6464#13
# asm 2: pshufd $0x93,<xmm3=%xmm3,>xmm12=%xmm12
pshufd $0x93,%xmm3,%xmm12

# qhasm:     xmm13 = shuffle dwords of xmm7 by 0x93
# asm 1: pshufd $0x93,<xmm7=int6464#8,>xmm13=int6464#14
# asm 2: pshufd $0x93,<xmm7=%xmm7,>xmm13=%xmm13
pshufd $0x93,%xmm7,%xmm13

# qhasm:     xmm14 = shuffle dwords of xmm2 by 0x93
# asm 1: pshufd $0x93,<xmm2=int6464#3,>xmm14=int6464#15
# asm 2: pshufd $0x93,<xmm2=%xmm2,>xmm14=%xmm14
pshufd $0x93,%xmm2,%xmm14

# qhasm:     xmm15 = shuffle dwords of xmm5 by 0x93
# asm 1: pshufd $0x93,<xmm5=int6464#6,>xmm15=int6464#16
# asm 2: pshufd $0x93,<xmm5=%xmm5,>xmm15=%xmm15
pshufd $0x93,%xmm5,%xmm15

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:     xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm10 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:     xmm9 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm9=int6464#10
# asm 2: pxor  <xmm5=%xmm5,<xmm9=%xmm9
pxor  %xmm5,%xmm9

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#13
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm12
pxor  %xmm6,%xmm12

# qhasm:     xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#14
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm13
pxor  %xmm3,%xmm13

# qhasm:     xmm11 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm11=int6464#12
# asm 2: pxor  <xmm5=%xmm5,<xmm11=%xmm11
pxor  %xmm5,%xmm11

# qhasm:     xmm14 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm14=int6464#15
# asm 2: pxor  <xmm7=%xmm7,<xmm14=%xmm14
pxor  %xmm7,%xmm14

# qhasm:     xmm15 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: pxor  <xmm2=%xmm2,<xmm15=%xmm15
pxor  %xmm2,%xmm15

# qhasm:     xmm12 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm12=int6464#13
# asm 2: pxor  <xmm5=%xmm5,<xmm12=%xmm12
pxor  %xmm5,%xmm12

# qhasm:     xmm0 = shuffle dwords of xmm0 by 0x4E
# asm 1: pshufd $0x4E,<xmm0=int6464#1,>xmm0=int6464#1
# asm 2: pshufd $0x4E,<xmm0=%xmm0,>xmm0=%xmm0
pshufd $0x4E,%xmm0,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm1 by 0x4E
# asm 1: pshufd $0x4E,<xmm1=int6464#2,>xmm1=int6464#2
# asm 2: pshufd $0x4E,<xmm1=%xmm1,>xmm1=%xmm1
pshufd $0x4E,%xmm1,%xmm1

# qhasm:     xmm4 = shuffle dwords of xmm4 by 0x4E
# asm 1: pshufd $0x4E,<xmm4=int6464#5,>xmm4=int6464#5
# asm 2: pshufd $0x4E,<xmm4=%xmm4,>xmm4=%xmm4
pshufd $0x4E,%xmm4,%xmm4

# qhasm:     xmm6 = shuffle dwords of xmm6 by 0x4E
# asm 1: pshufd $0x4E,<xmm6=int6464#7,>xmm6=int6464#7
# asm 2: pshufd $0x4E,<xmm6=%xmm6,>xmm6=%xmm6
pshufd $0x4E,%xmm6,%xmm6

# qhasm:     xmm3 = shuffle dwords of xmm3 by 0x4E
# asm 1: pshufd $0x4E,<xmm3=int6464#4,>xmm3=int6464#4
# asm 2: pshufd $0x4E,<xmm3=%xmm3,>xmm3=%xmm3
pshufd $0x4E,%xmm3,%xmm3

# qhasm:     xmm7 = shuffle dwords of xmm7 by 0x4E
# asm 1: pshufd $0x4E,<xmm7=int6464#8,>xmm7=int6464#8
# asm 2: pshufd $0x4E,<xmm7=%xmm7,>xmm7=%xmm7
pshufd $0x4E,%xmm7,%xmm7

# qhasm:     xmm2 = shuffle dwords of xmm2 by 0x4E
# asm 1: pshufd $0x4E,<xmm2=int6464#3,>xmm2=int6464#3
# asm 2: pshufd $0x4E,<xmm2=%xmm2,>xmm2=%xmm2
pshufd $0x4E,%xmm2,%xmm2

# qhasm:     xmm5 = shuffle dwords of xmm5 by 0x4E
# asm 1: pshufd $0x4E,<xmm5=int6464#6,>xmm5=int6464#6
# asm 2: pshufd $0x4E,<xmm5=%xmm5,>xmm5=%xmm5
pshufd $0x4E,%xmm5,%xmm5

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm10
pxor  %xmm4,%xmm10

# qhasm:     xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm11
pxor  %xmm6,%xmm11

# qhasm:     xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#13
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm12
pxor  %xmm3,%xmm12

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm14 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm14=int6464#15
# asm 2: pxor  <xmm2=%xmm2,<xmm14=%xmm14
pxor  %xmm2,%xmm14

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm8 ^= *(int128 *)(c + 384)
# asm 1: pxor 384(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 384(<c=%rsi),<xmm8=%xmm8
pxor 384(%rsi),%xmm8

# qhasm:     shuffle bytes of xmm8 by SR
# asm 1: pshufb SR,<xmm8=int6464#9
# asm 2: pshufb SR,<xmm8=%xmm8
pshufb SR,%xmm8

# qhasm:     xmm9 ^= *(int128 *)(c + 400)
# asm 1: pxor 400(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 400(<c=%rsi),<xmm9=%xmm9
pxor 400(%rsi),%xmm9

# qhasm:     shuffle bytes of xmm9 by SR
# asm 1: pshufb SR,<xmm9=int6464#10
# asm 2: pshufb SR,<xmm9=%xmm9
pshufb SR,%xmm9

# qhasm:     xmm10 ^= *(int128 *)(c + 416)
# asm 1: pxor 416(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 416(<c=%rsi),<xmm10=%xmm10
pxor 416(%rsi),%xmm10

# qhasm:     shuffle bytes of xmm10 by SR
# asm 1: pshufb SR,<xmm10=int6464#11
# asm 2: pshufb SR,<xmm10=%xmm10
pshufb SR,%xmm10

# qhasm:     xmm11 ^= *(int128 *)(c + 432)
# asm 1: pxor 432(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 432(<c=%rsi),<xmm11=%xmm11
pxor 432(%rsi),%xmm11

# qhasm:     shuffle bytes of xmm11 by SR
# asm 1: pshufb SR,<xmm11=int6464#12
# asm 2: pshufb SR,<xmm11=%xmm11
pshufb SR,%xmm11

# qhasm:     xmm12 ^= *(int128 *)(c + 448)
# asm 1: pxor 448(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 448(<c=%rsi),<xmm12=%xmm12
pxor 448(%rsi),%xmm12

# qhasm:     shuffle bytes of xmm12 by SR
# asm 1: pshufb SR,<xmm12=int6464#13
# asm 2: pshufb SR,<xmm12=%xmm12
pshufb SR,%xmm12

# qhasm:     xmm13 ^= *(int128 *)(c + 464)
# asm 1: pxor 464(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 464(<c=%rsi),<xmm13=%xmm13
pxor 464(%rsi),%xmm13

# qhasm:     shuffle bytes of xmm13 by SR
# asm 1: pshufb SR,<xmm13=int6464#14
# asm 2: pshufb SR,<xmm13=%xmm13
pshufb SR,%xmm13

# qhasm:     xmm14 ^= *(int128 *)(c + 480)
# asm 1: pxor 480(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 480(<c=%rsi),<xmm14=%xmm14
pxor 480(%rsi),%xmm14

# qhasm:     shuffle bytes of xmm14 by SR
# asm 1: pshufb SR,<xmm14=int6464#15
# asm 2: pshufb SR,<xmm14=%xmm14
pshufb SR,%xmm14

# qhasm:     xmm15 ^= *(int128 *)(c + 496)
# asm 1: pxor 496(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 496(<c=%rsi),<xmm15=%xmm15
pxor 496(%rsi),%xmm15

# qhasm:     shuffle bytes of xmm15 by SR
# asm 1: pshufb SR,<xmm15=int6464#16
# asm 2: pshufb SR,<xmm15=%xmm15
pshufb SR,%xmm15

# qhasm:       xmm13 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm13=int6464#14
# asm 2: pxor  <xmm14=%xmm14,<xmm13=%xmm13
pxor  %xmm14,%xmm13

# qhasm:       xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm9,<xmm10=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm13=int6464#14
# asm 2: pxor  <xmm8=%xmm8,<xmm13=%xmm13
pxor  %xmm8,%xmm13

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm14=int6464#15
# asm 2: pxor  <xmm10=%xmm10,<xmm14=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm11=int6464#12
# asm 2: pxor  <xmm8=%xmm8,<xmm11=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#12
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm11
pxor  %xmm15,%xmm11

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm11=int6464#12
# asm 2: pxor  <xmm12=%xmm12,<xmm11=%xmm11
pxor  %xmm12,%xmm11

# qhasm:       xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm15=int6464#16
# asm 2: pxor  <xmm13=%xmm13,<xmm15=%xmm15
pxor  %xmm13,%xmm15

# qhasm:       xmm11 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm11=int6464#12
# asm 2: pxor  <xmm9=%xmm9,<xmm11=%xmm11
pxor  %xmm9,%xmm11

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm10=int6464#11
# asm 2: pxor  <xmm15=%xmm15,<xmm10=%xmm10
pxor  %xmm15,%xmm10

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm3 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm3=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm3=%xmm0
movdqa %xmm15,%xmm0

# qhasm:       xmm2 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm2=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm2=%xmm1
movdqa %xmm9,%xmm1

# qhasm:       xmm1 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm1=int6464#3
# asm 2: movdqa <xmm13=%xmm13,>xmm1=%xmm2
movdqa %xmm13,%xmm2

# qhasm:       xmm5 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm5=int6464#4
# asm 2: movdqa <xmm10=%xmm10,>xmm5=%xmm3
movdqa %xmm10,%xmm3

# qhasm:       xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#5
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm4
movdqa %xmm14,%xmm4

# qhasm:       xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm0
pxor  %xmm12,%xmm0

# qhasm:       xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm1
pxor  %xmm10,%xmm1

# qhasm:       xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm1=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm1=%xmm2
pxor  %xmm11,%xmm2

# qhasm:       xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm5=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm5=%xmm3
pxor  %xmm12,%xmm3

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       xmm6 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm6=int6464#6
# asm 2: movdqa <xmm3=%xmm0,>xmm6=%xmm5
movdqa %xmm0,%xmm5

# qhasm:       xmm0 = xmm2
# asm 1: movdqa <xmm2=int6464#2,>xmm0=int6464#7
# asm 2: movdqa <xmm2=%xmm1,>xmm0=%xmm6
movdqa %xmm1,%xmm6

# qhasm:       xmm7 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm3=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       xmm2 |= xmm1
# asm 1: por   <xmm1=int6464#3,<xmm2=int6464#2
# asm 2: por   <xmm1=%xmm2,<xmm2=%xmm1
por   %xmm2,%xmm1

# qhasm:       xmm3 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm3=int6464#1
# asm 2: por   <xmm4=%xmm4,<xmm3=%xmm0
por   %xmm4,%xmm0

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm6 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm6=int6464#6
# asm 2: pand  <xmm4=%xmm4,<xmm6=%xmm5
pand  %xmm4,%xmm5

# qhasm:       xmm0 &= xmm1
# asm 1: pand  <xmm1=int6464#3,<xmm0=int6464#7
# asm 2: pand  <xmm1=%xmm2,<xmm0=%xmm6
pand  %xmm2,%xmm6

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm7 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pand  <xmm4=%xmm4,<xmm7=%xmm7
pand  %xmm4,%xmm7

# qhasm:       xmm4 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm4=int6464#3
# asm 2: movdqa <xmm11=%xmm11,>xmm4=%xmm2
movdqa %xmm11,%xmm2

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#3,<xmm5=int6464#4
# asm 2: pand  <xmm4=%xmm2,<xmm5=%xmm3
pand  %xmm2,%xmm3

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm3=int6464#1
# asm 2: pxor  <xmm5=%xmm3,<xmm3=%xmm0
pxor  %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm5 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm5=int6464#3
# asm 2: movdqa <xmm15=%xmm15,>xmm5=%xmm2
movdqa %xmm15,%xmm2

# qhasm:       xmm5 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm5=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm5=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm4 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm4=int6464#4
# asm 2: movdqa <xmm13=%xmm13,>xmm4=%xmm3
movdqa %xmm13,%xmm3

# qhasm:       xmm1 = xmm5
# asm 1: movdqa <xmm5=int6464#3,>xmm1=int6464#5
# asm 2: movdqa <xmm5=%xmm2,>xmm1=%xmm4
movdqa %xmm2,%xmm4

# qhasm:       xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm3
pxor  %xmm14,%xmm3

# qhasm:       xmm1 |= xmm4
# asm 1: por   <xmm4=int6464#4,<xmm1=int6464#5
# asm 2: por   <xmm4=%xmm3,<xmm1=%xmm4
por   %xmm3,%xmm4

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#4,<xmm5=int6464#3
# asm 2: pand  <xmm4=%xmm3,<xmm5=%xmm2
pand  %xmm3,%xmm2

# qhasm:       xmm0 ^= xmm5
# asm 1: pxor  <xmm5=int6464#3,<xmm0=int6464#7
# asm 2: pxor  <xmm5=%xmm2,<xmm0=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#1
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm2=int6464#2
# asm 2: pxor  <xmm6=%xmm5,<xmm2=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm0=int6464#7
# asm 2: pxor  <xmm6=%xmm5,<xmm0=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm4=int6464#3
# asm 2: movdqa <xmm10=%xmm10,>xmm4=%xmm2
movdqa %xmm10,%xmm2

# qhasm:       xmm5 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm5=int6464#4
# asm 2: movdqa <xmm12=%xmm12,>xmm5=%xmm3
movdqa %xmm12,%xmm3

# qhasm:       xmm6 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm6=int6464#6
# asm 2: movdqa <xmm9=%xmm9,>xmm6=%xmm5
movdqa %xmm9,%xmm5

# qhasm:       xmm7 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm7=int6464#8
# asm 2: movdqa <xmm15=%xmm15,>xmm7=%xmm7
movdqa %xmm15,%xmm7

# qhasm:       xmm4 &= xmm11
# asm 1: pand  <xmm11=int6464#12,<xmm4=int6464#3
# asm 2: pand  <xmm11=%xmm11,<xmm4=%xmm2
pand  %xmm11,%xmm2

# qhasm:       xmm5 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm5=int6464#4
# asm 2: pand  <xmm8=%xmm8,<xmm5=%xmm3
pand  %xmm8,%xmm3

# qhasm:       xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#14,<xmm6=int6464#6
# asm 2: pand  <xmm13=%xmm13,<xmm6=%xmm5
pand  %xmm13,%xmm5

# qhasm:       xmm7 |= xmm14
# asm 1: por   <xmm14=int6464#15,<xmm7=int6464#8
# asm 2: por   <xmm14=%xmm14,<xmm7=%xmm7
por   %xmm14,%xmm7

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm3=int6464#1
# asm 2: pxor  <xmm4=%xmm2,<xmm3=%xmm0
pxor  %xmm2,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm0 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm0=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm0=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm4=int6464#3
# asm 2: movdqa <xmm3=%xmm0,>xmm4=%xmm2
movdqa %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm4=int6464#3
# asm 2: pxor  <xmm2=%xmm1,<xmm4=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm3 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm3=int6464#1
# asm 2: pand  <xmm1=%xmm4,<xmm3=%xmm0
pand  %xmm4,%xmm0

# qhasm:       xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#7,>xmm6=int6464#4
# asm 2: movdqa <xmm0=%xmm6,>xmm6=%xmm3
movdqa %xmm6,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm3=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm7 = xmm4
# asm 1: movdqa <xmm4=int6464#3,>xmm7=int6464#6
# asm 2: movdqa <xmm4=%xmm2,>xmm7=%xmm5
movdqa %xmm2,%xmm5

# qhasm:       xmm7 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm7=int6464#6
# asm 2: pand  <xmm6=%xmm3,<xmm7=%xmm5
pand  %xmm3,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm7=int6464#6
# asm 2: pxor  <xmm2=%xmm1,<xmm7=%xmm5
pxor  %xmm1,%xmm5

# qhasm:       xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#5,>xmm5=int6464#8
# asm 2: movdqa <xmm1=%xmm4,>xmm5=%xmm7
movdqa %xmm4,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm3=int6464#1
# asm 2: pxor  <xmm2=%xmm1,<xmm3=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm5 &= xmm3
# asm 1: pand  <xmm3=int6464#1,<xmm5=int6464#8
# asm 2: pand  <xmm3=%xmm0,<xmm5=%xmm7
pand  %xmm0,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm5=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm2 = xmm6
# asm 1: movdqa <xmm6=int6464#4,>xmm2=int6464#1
# asm 2: movdqa <xmm6=%xmm3,>xmm2=%xmm0
movdqa %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm2=int6464#1
# asm 2: pxor  <xmm5=%xmm7,<xmm2=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 &= xmm0
# asm 1: pand  <xmm0=int6464#7,<xmm2=int6464#1
# asm 2: pand  <xmm0=%xmm6,<xmm2=%xmm0
pand  %xmm6,%xmm0

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm1=int6464#5
# asm 2: pxor  <xmm2=%xmm0,<xmm1=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm2=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm6=int6464#4
# asm 2: pand  <xmm7=%xmm5,<xmm6=%xmm3
pand  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm6=int6464#4
# asm 2: pxor  <xmm4=%xmm2,<xmm6=%xmm3
pxor  %xmm2,%xmm3

# qhasm:         xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm0
movdqa %xmm14,%xmm0

# qhasm:         xmm0 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm0=int6464#2
# asm 2: movdqa <xmm13=%xmm13,>xmm0=%xmm1
movdqa %xmm13,%xmm1

# qhasm:           xmm2 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm2=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm2=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm14,<xmm2=%xmm2
pand  %xmm14,%xmm2

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm14 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm14=int6464#15
# asm 2: pand  <xmm6=%xmm3,<xmm14=%xmm14
pand  %xmm3,%xmm14

# qhasm:           xmm13 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm13=int6464#14
# asm 2: pand  <xmm7=%xmm5,<xmm13=%xmm13
pand  %xmm5,%xmm13

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#14
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm13
pxor  %xmm2,%xmm13

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#2
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm1
pxor  %xmm11,%xmm1

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pand  <xmm8=%xmm8,<xmm2=%xmm2
pand  %xmm8,%xmm2

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm8=int6464#9
# asm 2: pand  <xmm1=%xmm4,<xmm8=%xmm8
pand  %xmm4,%xmm8

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm11=int6464#12
# asm 2: pand  <xmm5=%xmm7,<xmm11=%xmm11
pand  %xmm7,%xmm11

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm11
pxor  %xmm2,%xmm11

# qhasm:         xmm14 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm4=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm1,<xmm13=%xmm13
pxor  %xmm1,%xmm13

# qhasm:         xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm1,<xmm11=%xmm11
pxor  %xmm1,%xmm11

# qhasm:         xmm4 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm4=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm4=%xmm0
movdqa %xmm15,%xmm0

# qhasm:         xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm1
movdqa %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm0
pxor  %xmm12,%xmm0

# qhasm:         xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm1
pxor  %xmm10,%xmm1

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm12=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm12 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm12=int6464#13
# asm 2: pand  <xmm1=%xmm4,<xmm12=%xmm12
pand  %xmm4,%xmm12

# qhasm:           xmm10 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm10=int6464#11
# asm 2: pand  <xmm5=%xmm7,<xmm10=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm10
pxor  %xmm2,%xmm10

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm15
# asm 1: pand  <xmm15=int6464#16,<xmm3=int6464#3
# asm 2: pand  <xmm15=%xmm15,<xmm3=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm15 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm15=int6464#16
# asm 2: pand  <xmm6=%xmm3,<xmm15=%xmm15
pand  %xmm3,%xmm15

# qhasm:           xmm9 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm9=int6464#10
# asm 2: pand  <xmm7=%xmm5,<xmm9=%xmm9
pand  %xmm5,%xmm9

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm9=int6464#10
# asm 2: pxor  <xmm3=%xmm2,<xmm9=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm4=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm4=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:         xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:         xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm8,<xmm15=%xmm15
pxor  %xmm8,%xmm15

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm9=int6464#10
# asm 2: pxor  <xmm14=%xmm14,<xmm9=%xmm9
pxor  %xmm14,%xmm9

# qhasm:       xmm12 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm12=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm12=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm14 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm14=int6464#15
# asm 2: pxor  <xmm8=%xmm8,<xmm14=%xmm14
pxor  %xmm8,%xmm14

# qhasm:       xmm8 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm8=int6464#9
# asm 2: pxor  <xmm9=%xmm9,<xmm8=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm13 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm13=int6464#14
# asm 2: pxor  <xmm10=%xmm10,<xmm13=%xmm13
pxor  %xmm10,%xmm13

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm11=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm11=int6464#12
# asm 2: pxor  <xmm13=%xmm13,<xmm11=%xmm11
pxor  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:     xmm0 = shuffle dwords of xmm8 by 0x93
# asm 1: pshufd $0x93,<xmm8=int6464#9,>xmm0=int6464#1
# asm 2: pshufd $0x93,<xmm8=%xmm8,>xmm0=%xmm0
pshufd $0x93,%xmm8,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm9 by 0x93
# asm 1: pshufd $0x93,<xmm9=int6464#10,>xmm1=int6464#2
# asm 2: pshufd $0x93,<xmm9=%xmm9,>xmm1=%xmm1
pshufd $0x93,%xmm9,%xmm1

# qhasm:     xmm2 = shuffle dwords of xmm12 by 0x93
# asm 1: pshufd $0x93,<xmm12=int6464#13,>xmm2=int6464#3
# asm 2: pshufd $0x93,<xmm12=%xmm12,>xmm2=%xmm2
pshufd $0x93,%xmm12,%xmm2

# qhasm:     xmm3 = shuffle dwords of xmm14 by 0x93
# asm 1: pshufd $0x93,<xmm14=int6464#15,>xmm3=int6464#4
# asm 2: pshufd $0x93,<xmm14=%xmm14,>xmm3=%xmm3
pshufd $0x93,%xmm14,%xmm3

# qhasm:     xmm4 = shuffle dwords of xmm11 by 0x93
# asm 1: pshufd $0x93,<xmm11=int6464#12,>xmm4=int6464#5
# asm 2: pshufd $0x93,<xmm11=%xmm11,>xmm4=%xmm4
pshufd $0x93,%xmm11,%xmm4

# qhasm:     xmm5 = shuffle dwords of xmm15 by 0x93
# asm 1: pshufd $0x93,<xmm15=int6464#16,>xmm5=int6464#6
# asm 2: pshufd $0x93,<xmm15=%xmm15,>xmm5=%xmm5
pshufd $0x93,%xmm15,%xmm5

# qhasm:     xmm6 = shuffle dwords of xmm10 by 0x93
# asm 1: pshufd $0x93,<xmm10=int6464#11,>xmm6=int6464#7
# asm 2: pshufd $0x93,<xmm10=%xmm10,>xmm6=%xmm6
pshufd $0x93,%xmm10,%xmm6

# qhasm:     xmm7 = shuffle dwords of xmm13 by 0x93
# asm 1: pshufd $0x93,<xmm13=int6464#14,>xmm7=int6464#8
# asm 2: pshufd $0x93,<xmm13=%xmm13,>xmm7=%xmm7
pshufd $0x93,%xmm13,%xmm7

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#13
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm12
pxor  %xmm2,%xmm12

# qhasm:     xmm14 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm14=int6464#15
# asm 2: pxor  <xmm3=%xmm3,<xmm14=%xmm14
pxor  %xmm3,%xmm14

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm10
pxor  %xmm6,%xmm10

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm2 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:     xmm1 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm1=int6464#2
# asm 2: pxor  <xmm13=%xmm13,<xmm1=%xmm1
pxor  %xmm13,%xmm1

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:     xmm5 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm5=int6464#6
# asm 2: pxor  <xmm11=%xmm11,<xmm5=%xmm5
pxor  %xmm11,%xmm5

# qhasm:     xmm3 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm3=int6464#4
# asm 2: pxor  <xmm13=%xmm13,<xmm3=%xmm3
pxor  %xmm13,%xmm3

# qhasm:     xmm6 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm6=int6464#7
# asm 2: pxor  <xmm15=%xmm15,<xmm6=%xmm6
pxor  %xmm15,%xmm6

# qhasm:     xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:     xmm4 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm4=int6464#5
# asm 2: pxor  <xmm13=%xmm13,<xmm4=%xmm4
pxor  %xmm13,%xmm4

# qhasm:     xmm8 = shuffle dwords of xmm8 by 0x4E
# asm 1: pshufd $0x4E,<xmm8=int6464#9,>xmm8=int6464#9
# asm 2: pshufd $0x4E,<xmm8=%xmm8,>xmm8=%xmm8
pshufd $0x4E,%xmm8,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm9 by 0x4E
# asm 1: pshufd $0x4E,<xmm9=int6464#10,>xmm9=int6464#10
# asm 2: pshufd $0x4E,<xmm9=%xmm9,>xmm9=%xmm9
pshufd $0x4E,%xmm9,%xmm9

# qhasm:     xmm12 = shuffle dwords of xmm12 by 0x4E
# asm 1: pshufd $0x4E,<xmm12=int6464#13,>xmm12=int6464#13
# asm 2: pshufd $0x4E,<xmm12=%xmm12,>xmm12=%xmm12
pshufd $0x4E,%xmm12,%xmm12

# qhasm:     xmm14 = shuffle dwords of xmm14 by 0x4E
# asm 1: pshufd $0x4E,<xmm14=int6464#15,>xmm14=int6464#15
# asm 2: pshufd $0x4E,<xmm14=%xmm14,>xmm14=%xmm14
pshufd $0x4E,%xmm14,%xmm14

# qhasm:     xmm11 = shuffle dwords of xmm11 by 0x4E
# asm 1: pshufd $0x4E,<xmm11=int6464#12,>xmm11=int6464#12
# asm 2: pshufd $0x4E,<xmm11=%xmm11,>xmm11=%xmm11
pshufd $0x4E,%xmm11,%xmm11

# qhasm:     xmm15 = shuffle dwords of xmm15 by 0x4E
# asm 1: pshufd $0x4E,<xmm15=int6464#16,>xmm15=int6464#16
# asm 2: pshufd $0x4E,<xmm15=%xmm15,>xmm15=%xmm15
pshufd $0x4E,%xmm15,%xmm15

# qhasm:     xmm10 = shuffle dwords of xmm10 by 0x4E
# asm 1: pshufd $0x4E,<xmm10=int6464#11,>xmm10=int6464#11
# asm 2: pshufd $0x4E,<xmm10=%xmm10,>xmm10=%xmm10
pshufd $0x4E,%xmm10,%xmm10

# qhasm:     xmm13 = shuffle dwords of xmm13 by 0x4E
# asm 1: pshufd $0x4E,<xmm13=int6464#14,>xmm13=int6464#14
# asm 2: pshufd $0x4E,<xmm13=%xmm13,>xmm13=%xmm13
pshufd $0x4E,%xmm13,%xmm13

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:     xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:     xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm0 ^= *(int128 *)(c + 512)
# asm 1: pxor 512(<c=int64#2),<xmm0=int6464#1
# asm 2: pxor 512(<c=%rsi),<xmm0=%xmm0
pxor 512(%rsi),%xmm0

# qhasm:     shuffle bytes of xmm0 by SR
# asm 1: pshufb SR,<xmm0=int6464#1
# asm 2: pshufb SR,<xmm0=%xmm0
pshufb SR,%xmm0

# qhasm:     xmm1 ^= *(int128 *)(c + 528)
# asm 1: pxor 528(<c=int64#2),<xmm1=int6464#2
# asm 2: pxor 528(<c=%rsi),<xmm1=%xmm1
pxor 528(%rsi),%xmm1

# qhasm:     shuffle bytes of xmm1 by SR
# asm 1: pshufb SR,<xmm1=int6464#2
# asm 2: pshufb SR,<xmm1=%xmm1
pshufb SR,%xmm1

# qhasm:     xmm2 ^= *(int128 *)(c + 544)
# asm 1: pxor 544(<c=int64#2),<xmm2=int6464#3
# asm 2: pxor 544(<c=%rsi),<xmm2=%xmm2
pxor 544(%rsi),%xmm2

# qhasm:     shuffle bytes of xmm2 by SR
# asm 1: pshufb SR,<xmm2=int6464#3
# asm 2: pshufb SR,<xmm2=%xmm2
pshufb SR,%xmm2

# qhasm:     xmm3 ^= *(int128 *)(c + 560)
# asm 1: pxor 560(<c=int64#2),<xmm3=int6464#4
# asm 2: pxor 560(<c=%rsi),<xmm3=%xmm3
pxor 560(%rsi),%xmm3

# qhasm:     shuffle bytes of xmm3 by SR
# asm 1: pshufb SR,<xmm3=int6464#4
# asm 2: pshufb SR,<xmm3=%xmm3
pshufb SR,%xmm3

# qhasm:     xmm4 ^= *(int128 *)(c + 576)
# asm 1: pxor 576(<c=int64#2),<xmm4=int6464#5
# asm 2: pxor 576(<c=%rsi),<xmm4=%xmm4
pxor 576(%rsi),%xmm4

# qhasm:     shuffle bytes of xmm4 by SR
# asm 1: pshufb SR,<xmm4=int6464#5
# asm 2: pshufb SR,<xmm4=%xmm4
pshufb SR,%xmm4

# qhasm:     xmm5 ^= *(int128 *)(c + 592)
# asm 1: pxor 592(<c=int64#2),<xmm5=int6464#6
# asm 2: pxor 592(<c=%rsi),<xmm5=%xmm5
pxor 592(%rsi),%xmm5

# qhasm:     shuffle bytes of xmm5 by SR
# asm 1: pshufb SR,<xmm5=int6464#6
# asm 2: pshufb SR,<xmm5=%xmm5
pshufb SR,%xmm5

# qhasm:     xmm6 ^= *(int128 *)(c + 608)
# asm 1: pxor 608(<c=int64#2),<xmm6=int6464#7
# asm 2: pxor 608(<c=%rsi),<xmm6=%xmm6
pxor 608(%rsi),%xmm6

# qhasm:     shuffle bytes of xmm6 by SR
# asm 1: pshufb SR,<xmm6=int6464#7
# asm 2: pshufb SR,<xmm6=%xmm6
pshufb SR,%xmm6

# qhasm:     xmm7 ^= *(int128 *)(c + 624)
# asm 1: pxor 624(<c=int64#2),<xmm7=int6464#8
# asm 2: pxor 624(<c=%rsi),<xmm7=%xmm7
pxor 624(%rsi),%xmm7

# qhasm:     shuffle bytes of xmm7 by SR
# asm 1: pshufb SR,<xmm7=int6464#8
# asm 2: pshufb SR,<xmm7=%xmm7
pshufb SR,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:     xmm8 = shuffle dwords of xmm0 by 0x93
# asm 1: pshufd $0x93,<xmm0=int6464#1,>xmm8=int6464#9
# asm 2: pshufd $0x93,<xmm0=%xmm0,>xmm8=%xmm8
pshufd $0x93,%xmm0,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm1 by 0x93
# asm 1: pshufd $0x93,<xmm1=int6464#2,>xmm9=int6464#10
# asm 2: pshufd $0x93,<xmm1=%xmm1,>xmm9=%xmm9
pshufd $0x93,%xmm1,%xmm9

# qhasm:     xmm10 = shuffle dwords of xmm4 by 0x93
# asm 1: pshufd $0x93,<xmm4=int6464#5,>xmm10=int6464#11
# asm 2: pshufd $0x93,<xmm4=%xmm4,>xmm10=%xmm10
pshufd $0x93,%xmm4,%xmm10

# qhasm:     xmm11 = shuffle dwords of xmm6 by 0x93
# asm 1: pshufd $0x93,<xmm6=int6464#7,>xmm11=int6464#12
# asm 2: pshufd $0x93,<xmm6=%xmm6,>xmm11=%xmm11
pshufd $0x93,%xmm6,%xmm11

# qhasm:     xmm12 = shuffle dwords of xmm3 by 0x93
# asm 1: pshufd $0x93,<xmm3=int6464#4,>xmm12=int6464#13
# asm 2: pshufd $0x93,<xmm3=%xmm3,>xmm12=%xmm12
pshufd $0x93,%xmm3,%xmm12

# qhasm:     xmm13 = shuffle dwords of xmm7 by 0x93
# asm 1: pshufd $0x93,<xmm7=int6464#8,>xmm13=int6464#14
# asm 2: pshufd $0x93,<xmm7=%xmm7,>xmm13=%xmm13
pshufd $0x93,%xmm7,%xmm13

# qhasm:     xmm14 = shuffle dwords of xmm2 by 0x93
# asm 1: pshufd $0x93,<xmm2=int6464#3,>xmm14=int6464#15
# asm 2: pshufd $0x93,<xmm2=%xmm2,>xmm14=%xmm14
pshufd $0x93,%xmm2,%xmm14

# qhasm:     xmm15 = shuffle dwords of xmm5 by 0x93
# asm 1: pshufd $0x93,<xmm5=int6464#6,>xmm15=int6464#16
# asm 2: pshufd $0x93,<xmm5=%xmm5,>xmm15=%xmm15
pshufd $0x93,%xmm5,%xmm15

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:     xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm10 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:     xmm9 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm9=int6464#10
# asm 2: pxor  <xmm5=%xmm5,<xmm9=%xmm9
pxor  %xmm5,%xmm9

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#13
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm12
pxor  %xmm6,%xmm12

# qhasm:     xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#14
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm13
pxor  %xmm3,%xmm13

# qhasm:     xmm11 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm11=int6464#12
# asm 2: pxor  <xmm5=%xmm5,<xmm11=%xmm11
pxor  %xmm5,%xmm11

# qhasm:     xmm14 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm14=int6464#15
# asm 2: pxor  <xmm7=%xmm7,<xmm14=%xmm14
pxor  %xmm7,%xmm14

# qhasm:     xmm15 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: pxor  <xmm2=%xmm2,<xmm15=%xmm15
pxor  %xmm2,%xmm15

# qhasm:     xmm12 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm12=int6464#13
# asm 2: pxor  <xmm5=%xmm5,<xmm12=%xmm12
pxor  %xmm5,%xmm12

# qhasm:     xmm0 = shuffle dwords of xmm0 by 0x4E
# asm 1: pshufd $0x4E,<xmm0=int6464#1,>xmm0=int6464#1
# asm 2: pshufd $0x4E,<xmm0=%xmm0,>xmm0=%xmm0
pshufd $0x4E,%xmm0,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm1 by 0x4E
# asm 1: pshufd $0x4E,<xmm1=int6464#2,>xmm1=int6464#2
# asm 2: pshufd $0x4E,<xmm1=%xmm1,>xmm1=%xmm1
pshufd $0x4E,%xmm1,%xmm1

# qhasm:     xmm4 = shuffle dwords of xmm4 by 0x4E
# asm 1: pshufd $0x4E,<xmm4=int6464#5,>xmm4=int6464#5
# asm 2: pshufd $0x4E,<xmm4=%xmm4,>xmm4=%xmm4
pshufd $0x4E,%xmm4,%xmm4

# qhasm:     xmm6 = shuffle dwords of xmm6 by 0x4E
# asm 1: pshufd $0x4E,<xmm6=int6464#7,>xmm6=int6464#7
# asm 2: pshufd $0x4E,<xmm6=%xmm6,>xmm6=%xmm6
pshufd $0x4E,%xmm6,%xmm6

# qhasm:     xmm3 = shuffle dwords of xmm3 by 0x4E
# asm 1: pshufd $0x4E,<xmm3=int6464#4,>xmm3=int6464#4
# asm 2: pshufd $0x4E,<xmm3=%xmm3,>xmm3=%xmm3
pshufd $0x4E,%xmm3,%xmm3

# qhasm:     xmm7 = shuffle dwords of xmm7 by 0x4E
# asm 1: pshufd $0x4E,<xmm7=int6464#8,>xmm7=int6464#8
# asm 2: pshufd $0x4E,<xmm7=%xmm7,>xmm7=%xmm7
pshufd $0x4E,%xmm7,%xmm7

# qhasm:     xmm2 = shuffle dwords of xmm2 by 0x4E
# asm 1: pshufd $0x4E,<xmm2=int6464#3,>xmm2=int6464#3
# asm 2: pshufd $0x4E,<xmm2=%xmm2,>xmm2=%xmm2
pshufd $0x4E,%xmm2,%xmm2

# qhasm:     xmm5 = shuffle dwords of xmm5 by 0x4E
# asm 1: pshufd $0x4E,<xmm5=int6464#6,>xmm5=int6464#6
# asm 2: pshufd $0x4E,<xmm5=%xmm5,>xmm5=%xmm5
pshufd $0x4E,%xmm5,%xmm5

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm10
pxor  %xmm4,%xmm10

# qhasm:     xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm11
pxor  %xmm6,%xmm11

# qhasm:     xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#13
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm12
pxor  %xmm3,%xmm12

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm14 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm14=int6464#15
# asm 2: pxor  <xmm2=%xmm2,<xmm14=%xmm14
pxor  %xmm2,%xmm14

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm8 ^= *(int128 *)(c + 640)
# asm 1: pxor 640(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 640(<c=%rsi),<xmm8=%xmm8
pxor 640(%rsi),%xmm8

# qhasm:     shuffle bytes of xmm8 by SR
# asm 1: pshufb SR,<xmm8=int6464#9
# asm 2: pshufb SR,<xmm8=%xmm8
pshufb SR,%xmm8

# qhasm:     xmm9 ^= *(int128 *)(c + 656)
# asm 1: pxor 656(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 656(<c=%rsi),<xmm9=%xmm9
pxor 656(%rsi),%xmm9

# qhasm:     shuffle bytes of xmm9 by SR
# asm 1: pshufb SR,<xmm9=int6464#10
# asm 2: pshufb SR,<xmm9=%xmm9
pshufb SR,%xmm9

# qhasm:     xmm10 ^= *(int128 *)(c + 672)
# asm 1: pxor 672(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 672(<c=%rsi),<xmm10=%xmm10
pxor 672(%rsi),%xmm10

# qhasm:     shuffle bytes of xmm10 by SR
# asm 1: pshufb SR,<xmm10=int6464#11
# asm 2: pshufb SR,<xmm10=%xmm10
pshufb SR,%xmm10

# qhasm:     xmm11 ^= *(int128 *)(c + 688)
# asm 1: pxor 688(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 688(<c=%rsi),<xmm11=%xmm11
pxor 688(%rsi),%xmm11

# qhasm:     shuffle bytes of xmm11 by SR
# asm 1: pshufb SR,<xmm11=int6464#12
# asm 2: pshufb SR,<xmm11=%xmm11
pshufb SR,%xmm11

# qhasm:     xmm12 ^= *(int128 *)(c + 704)
# asm 1: pxor 704(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 704(<c=%rsi),<xmm12=%xmm12
pxor 704(%rsi),%xmm12

# qhasm:     shuffle bytes of xmm12 by SR
# asm 1: pshufb SR,<xmm12=int6464#13
# asm 2: pshufb SR,<xmm12=%xmm12
pshufb SR,%xmm12

# qhasm:     xmm13 ^= *(int128 *)(c + 720)
# asm 1: pxor 720(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 720(<c=%rsi),<xmm13=%xmm13
pxor 720(%rsi),%xmm13

# qhasm:     shuffle bytes of xmm13 by SR
# asm 1: pshufb SR,<xmm13=int6464#14
# asm 2: pshufb SR,<xmm13=%xmm13
pshufb SR,%xmm13

# qhasm:     xmm14 ^= *(int128 *)(c + 736)
# asm 1: pxor 736(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 736(<c=%rsi),<xmm14=%xmm14
pxor 736(%rsi),%xmm14

# qhasm:     shuffle bytes of xmm14 by SR
# asm 1: pshufb SR,<xmm14=int6464#15
# asm 2: pshufb SR,<xmm14=%xmm14
pshufb SR,%xmm14

# qhasm:     xmm15 ^= *(int128 *)(c + 752)
# asm 1: pxor 752(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 752(<c=%rsi),<xmm15=%xmm15
pxor 752(%rsi),%xmm15

# qhasm:     shuffle bytes of xmm15 by SR
# asm 1: pshufb SR,<xmm15=int6464#16
# asm 2: pshufb SR,<xmm15=%xmm15
pshufb SR,%xmm15

# qhasm:       xmm13 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm13=int6464#14
# asm 2: pxor  <xmm14=%xmm14,<xmm13=%xmm13
pxor  %xmm14,%xmm13

# qhasm:       xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm9,<xmm10=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm13=int6464#14
# asm 2: pxor  <xmm8=%xmm8,<xmm13=%xmm13
pxor  %xmm8,%xmm13

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm14=int6464#15
# asm 2: pxor  <xmm10=%xmm10,<xmm14=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm11=int6464#12
# asm 2: pxor  <xmm8=%xmm8,<xmm11=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#12
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm11
pxor  %xmm15,%xmm11

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm11=int6464#12
# asm 2: pxor  <xmm12=%xmm12,<xmm11=%xmm11
pxor  %xmm12,%xmm11

# qhasm:       xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm15=int6464#16
# asm 2: pxor  <xmm13=%xmm13,<xmm15=%xmm15
pxor  %xmm13,%xmm15

# qhasm:       xmm11 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm11=int6464#12
# asm 2: pxor  <xmm9=%xmm9,<xmm11=%xmm11
pxor  %xmm9,%xmm11

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm10=int6464#11
# asm 2: pxor  <xmm15=%xmm15,<xmm10=%xmm10
pxor  %xmm15,%xmm10

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm3 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm3=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm3=%xmm0
movdqa %xmm15,%xmm0

# qhasm:       xmm2 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm2=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm2=%xmm1
movdqa %xmm9,%xmm1

# qhasm:       xmm1 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm1=int6464#3
# asm 2: movdqa <xmm13=%xmm13,>xmm1=%xmm2
movdqa %xmm13,%xmm2

# qhasm:       xmm5 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm5=int6464#4
# asm 2: movdqa <xmm10=%xmm10,>xmm5=%xmm3
movdqa %xmm10,%xmm3

# qhasm:       xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#5
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm4
movdqa %xmm14,%xmm4

# qhasm:       xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm0
pxor  %xmm12,%xmm0

# qhasm:       xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm1
pxor  %xmm10,%xmm1

# qhasm:       xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm1=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm1=%xmm2
pxor  %xmm11,%xmm2

# qhasm:       xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm5=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm5=%xmm3
pxor  %xmm12,%xmm3

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       xmm6 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm6=int6464#6
# asm 2: movdqa <xmm3=%xmm0,>xmm6=%xmm5
movdqa %xmm0,%xmm5

# qhasm:       xmm0 = xmm2
# asm 1: movdqa <xmm2=int6464#2,>xmm0=int6464#7
# asm 2: movdqa <xmm2=%xmm1,>xmm0=%xmm6
movdqa %xmm1,%xmm6

# qhasm:       xmm7 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm3=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       xmm2 |= xmm1
# asm 1: por   <xmm1=int6464#3,<xmm2=int6464#2
# asm 2: por   <xmm1=%xmm2,<xmm2=%xmm1
por   %xmm2,%xmm1

# qhasm:       xmm3 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm3=int6464#1
# asm 2: por   <xmm4=%xmm4,<xmm3=%xmm0
por   %xmm4,%xmm0

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm6 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm6=int6464#6
# asm 2: pand  <xmm4=%xmm4,<xmm6=%xmm5
pand  %xmm4,%xmm5

# qhasm:       xmm0 &= xmm1
# asm 1: pand  <xmm1=int6464#3,<xmm0=int6464#7
# asm 2: pand  <xmm1=%xmm2,<xmm0=%xmm6
pand  %xmm2,%xmm6

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm7 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pand  <xmm4=%xmm4,<xmm7=%xmm7
pand  %xmm4,%xmm7

# qhasm:       xmm4 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm4=int6464#3
# asm 2: movdqa <xmm11=%xmm11,>xmm4=%xmm2
movdqa %xmm11,%xmm2

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#3,<xmm5=int6464#4
# asm 2: pand  <xmm4=%xmm2,<xmm5=%xmm3
pand  %xmm2,%xmm3

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm3=int6464#1
# asm 2: pxor  <xmm5=%xmm3,<xmm3=%xmm0
pxor  %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm5 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm5=int6464#3
# asm 2: movdqa <xmm15=%xmm15,>xmm5=%xmm2
movdqa %xmm15,%xmm2

# qhasm:       xmm5 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm5=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm5=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm4 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm4=int6464#4
# asm 2: movdqa <xmm13=%xmm13,>xmm4=%xmm3
movdqa %xmm13,%xmm3

# qhasm:       xmm1 = xmm5
# asm 1: movdqa <xmm5=int6464#3,>xmm1=int6464#5
# asm 2: movdqa <xmm5=%xmm2,>xmm1=%xmm4
movdqa %xmm2,%xmm4

# qhasm:       xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm3
pxor  %xmm14,%xmm3

# qhasm:       xmm1 |= xmm4
# asm 1: por   <xmm4=int6464#4,<xmm1=int6464#5
# asm 2: por   <xmm4=%xmm3,<xmm1=%xmm4
por   %xmm3,%xmm4

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#4,<xmm5=int6464#3
# asm 2: pand  <xmm4=%xmm3,<xmm5=%xmm2
pand  %xmm3,%xmm2

# qhasm:       xmm0 ^= xmm5
# asm 1: pxor  <xmm5=int6464#3,<xmm0=int6464#7
# asm 2: pxor  <xmm5=%xmm2,<xmm0=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#1
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm2=int6464#2
# asm 2: pxor  <xmm6=%xmm5,<xmm2=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm0=int6464#7
# asm 2: pxor  <xmm6=%xmm5,<xmm0=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm4=int6464#3
# asm 2: movdqa <xmm10=%xmm10,>xmm4=%xmm2
movdqa %xmm10,%xmm2

# qhasm:       xmm5 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm5=int6464#4
# asm 2: movdqa <xmm12=%xmm12,>xmm5=%xmm3
movdqa %xmm12,%xmm3

# qhasm:       xmm6 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm6=int6464#6
# asm 2: movdqa <xmm9=%xmm9,>xmm6=%xmm5
movdqa %xmm9,%xmm5

# qhasm:       xmm7 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm7=int6464#8
# asm 2: movdqa <xmm15=%xmm15,>xmm7=%xmm7
movdqa %xmm15,%xmm7

# qhasm:       xmm4 &= xmm11
# asm 1: pand  <xmm11=int6464#12,<xmm4=int6464#3
# asm 2: pand  <xmm11=%xmm11,<xmm4=%xmm2
pand  %xmm11,%xmm2

# qhasm:       xmm5 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm5=int6464#4
# asm 2: pand  <xmm8=%xmm8,<xmm5=%xmm3
pand  %xmm8,%xmm3

# qhasm:       xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#14,<xmm6=int6464#6
# asm 2: pand  <xmm13=%xmm13,<xmm6=%xmm5
pand  %xmm13,%xmm5

# qhasm:       xmm7 |= xmm14
# asm 1: por   <xmm14=int6464#15,<xmm7=int6464#8
# asm 2: por   <xmm14=%xmm14,<xmm7=%xmm7
por   %xmm14,%xmm7

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm3=int6464#1
# asm 2: pxor  <xmm4=%xmm2,<xmm3=%xmm0
pxor  %xmm2,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm0 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm0=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm0=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm4=int6464#3
# asm 2: movdqa <xmm3=%xmm0,>xmm4=%xmm2
movdqa %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm4=int6464#3
# asm 2: pxor  <xmm2=%xmm1,<xmm4=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm3 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm3=int6464#1
# asm 2: pand  <xmm1=%xmm4,<xmm3=%xmm0
pand  %xmm4,%xmm0

# qhasm:       xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#7,>xmm6=int6464#4
# asm 2: movdqa <xmm0=%xmm6,>xmm6=%xmm3
movdqa %xmm6,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm3=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm7 = xmm4
# asm 1: movdqa <xmm4=int6464#3,>xmm7=int6464#6
# asm 2: movdqa <xmm4=%xmm2,>xmm7=%xmm5
movdqa %xmm2,%xmm5

# qhasm:       xmm7 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm7=int6464#6
# asm 2: pand  <xmm6=%xmm3,<xmm7=%xmm5
pand  %xmm3,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm7=int6464#6
# asm 2: pxor  <xmm2=%xmm1,<xmm7=%xmm5
pxor  %xmm1,%xmm5

# qhasm:       xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#5,>xmm5=int6464#8
# asm 2: movdqa <xmm1=%xmm4,>xmm5=%xmm7
movdqa %xmm4,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm3=int6464#1
# asm 2: pxor  <xmm2=%xmm1,<xmm3=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm5 &= xmm3
# asm 1: pand  <xmm3=int6464#1,<xmm5=int6464#8
# asm 2: pand  <xmm3=%xmm0,<xmm5=%xmm7
pand  %xmm0,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm5=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm2 = xmm6
# asm 1: movdqa <xmm6=int6464#4,>xmm2=int6464#1
# asm 2: movdqa <xmm6=%xmm3,>xmm2=%xmm0
movdqa %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm2=int6464#1
# asm 2: pxor  <xmm5=%xmm7,<xmm2=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 &= xmm0
# asm 1: pand  <xmm0=int6464#7,<xmm2=int6464#1
# asm 2: pand  <xmm0=%xmm6,<xmm2=%xmm0
pand  %xmm6,%xmm0

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm1=int6464#5
# asm 2: pxor  <xmm2=%xmm0,<xmm1=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm2=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm6=int6464#4
# asm 2: pand  <xmm7=%xmm5,<xmm6=%xmm3
pand  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm6=int6464#4
# asm 2: pxor  <xmm4=%xmm2,<xmm6=%xmm3
pxor  %xmm2,%xmm3

# qhasm:         xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm0
movdqa %xmm14,%xmm0

# qhasm:         xmm0 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm0=int6464#2
# asm 2: movdqa <xmm13=%xmm13,>xmm0=%xmm1
movdqa %xmm13,%xmm1

# qhasm:           xmm2 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm2=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm2=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm14,<xmm2=%xmm2
pand  %xmm14,%xmm2

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm14 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm14=int6464#15
# asm 2: pand  <xmm6=%xmm3,<xmm14=%xmm14
pand  %xmm3,%xmm14

# qhasm:           xmm13 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm13=int6464#14
# asm 2: pand  <xmm7=%xmm5,<xmm13=%xmm13
pand  %xmm5,%xmm13

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#14
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm13
pxor  %xmm2,%xmm13

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#2
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm1
pxor  %xmm11,%xmm1

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pand  <xmm8=%xmm8,<xmm2=%xmm2
pand  %xmm8,%xmm2

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm8=int6464#9
# asm 2: pand  <xmm1=%xmm4,<xmm8=%xmm8
pand  %xmm4,%xmm8

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm11=int6464#12
# asm 2: pand  <xmm5=%xmm7,<xmm11=%xmm11
pand  %xmm7,%xmm11

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm11
pxor  %xmm2,%xmm11

# qhasm:         xmm14 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm4=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm1,<xmm13=%xmm13
pxor  %xmm1,%xmm13

# qhasm:         xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm1,<xmm11=%xmm11
pxor  %xmm1,%xmm11

# qhasm:         xmm4 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm4=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm4=%xmm0
movdqa %xmm15,%xmm0

# qhasm:         xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm1
movdqa %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm0
pxor  %xmm12,%xmm0

# qhasm:         xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm1
pxor  %xmm10,%xmm1

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm12=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm12 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm12=int6464#13
# asm 2: pand  <xmm1=%xmm4,<xmm12=%xmm12
pand  %xmm4,%xmm12

# qhasm:           xmm10 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm10=int6464#11
# asm 2: pand  <xmm5=%xmm7,<xmm10=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm10
pxor  %xmm2,%xmm10

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm15
# asm 1: pand  <xmm15=int6464#16,<xmm3=int6464#3
# asm 2: pand  <xmm15=%xmm15,<xmm3=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm15 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm15=int6464#16
# asm 2: pand  <xmm6=%xmm3,<xmm15=%xmm15
pand  %xmm3,%xmm15

# qhasm:           xmm9 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm9=int6464#10
# asm 2: pand  <xmm7=%xmm5,<xmm9=%xmm9
pand  %xmm5,%xmm9

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm9=int6464#10
# asm 2: pxor  <xmm3=%xmm2,<xmm9=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm4=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm4=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:         xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:         xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm8,<xmm15=%xmm15
pxor  %xmm8,%xmm15

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm9=int6464#10
# asm 2: pxor  <xmm14=%xmm14,<xmm9=%xmm9
pxor  %xmm14,%xmm9

# qhasm:       xmm12 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm12=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm12=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm14 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm14=int6464#15
# asm 2: pxor  <xmm8=%xmm8,<xmm14=%xmm14
pxor  %xmm8,%xmm14

# qhasm:       xmm8 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm8=int6464#9
# asm 2: pxor  <xmm9=%xmm9,<xmm8=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm13 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm13=int6464#14
# asm 2: pxor  <xmm10=%xmm10,<xmm13=%xmm13
pxor  %xmm10,%xmm13

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm11=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm11=int6464#12
# asm 2: pxor  <xmm13=%xmm13,<xmm11=%xmm11
pxor  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:     xmm0 = shuffle dwords of xmm8 by 0x93
# asm 1: pshufd $0x93,<xmm8=int6464#9,>xmm0=int6464#1
# asm 2: pshufd $0x93,<xmm8=%xmm8,>xmm0=%xmm0
pshufd $0x93,%xmm8,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm9 by 0x93
# asm 1: pshufd $0x93,<xmm9=int6464#10,>xmm1=int6464#2
# asm 2: pshufd $0x93,<xmm9=%xmm9,>xmm1=%xmm1
pshufd $0x93,%xmm9,%xmm1

# qhasm:     xmm2 = shuffle dwords of xmm12 by 0x93
# asm 1: pshufd $0x93,<xmm12=int6464#13,>xmm2=int6464#3
# asm 2: pshufd $0x93,<xmm12=%xmm12,>xmm2=%xmm2
pshufd $0x93,%xmm12,%xmm2

# qhasm:     xmm3 = shuffle dwords of xmm14 by 0x93
# asm 1: pshufd $0x93,<xmm14=int6464#15,>xmm3=int6464#4
# asm 2: pshufd $0x93,<xmm14=%xmm14,>xmm3=%xmm3
pshufd $0x93,%xmm14,%xmm3

# qhasm:     xmm4 = shuffle dwords of xmm11 by 0x93
# asm 1: pshufd $0x93,<xmm11=int6464#12,>xmm4=int6464#5
# asm 2: pshufd $0x93,<xmm11=%xmm11,>xmm4=%xmm4
pshufd $0x93,%xmm11,%xmm4

# qhasm:     xmm5 = shuffle dwords of xmm15 by 0x93
# asm 1: pshufd $0x93,<xmm15=int6464#16,>xmm5=int6464#6
# asm 2: pshufd $0x93,<xmm15=%xmm15,>xmm5=%xmm5
pshufd $0x93,%xmm15,%xmm5

# qhasm:     xmm6 = shuffle dwords of xmm10 by 0x93
# asm 1: pshufd $0x93,<xmm10=int6464#11,>xmm6=int6464#7
# asm 2: pshufd $0x93,<xmm10=%xmm10,>xmm6=%xmm6
pshufd $0x93,%xmm10,%xmm6

# qhasm:     xmm7 = shuffle dwords of xmm13 by 0x93
# asm 1: pshufd $0x93,<xmm13=int6464#14,>xmm7=int6464#8
# asm 2: pshufd $0x93,<xmm13=%xmm13,>xmm7=%xmm7
pshufd $0x93,%xmm13,%xmm7

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#13
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm12
pxor  %xmm2,%xmm12

# qhasm:     xmm14 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm14=int6464#15
# asm 2: pxor  <xmm3=%xmm3,<xmm14=%xmm14
pxor  %xmm3,%xmm14

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm10
pxor  %xmm6,%xmm10

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm2 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:     xmm1 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm1=int6464#2
# asm 2: pxor  <xmm13=%xmm13,<xmm1=%xmm1
pxor  %xmm13,%xmm1

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:     xmm5 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm5=int6464#6
# asm 2: pxor  <xmm11=%xmm11,<xmm5=%xmm5
pxor  %xmm11,%xmm5

# qhasm:     xmm3 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm3=int6464#4
# asm 2: pxor  <xmm13=%xmm13,<xmm3=%xmm3
pxor  %xmm13,%xmm3

# qhasm:     xmm6 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm6=int6464#7
# asm 2: pxor  <xmm15=%xmm15,<xmm6=%xmm6
pxor  %xmm15,%xmm6

# qhasm:     xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:     xmm4 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm4=int6464#5
# asm 2: pxor  <xmm13=%xmm13,<xmm4=%xmm4
pxor  %xmm13,%xmm4

# qhasm:     xmm8 = shuffle dwords of xmm8 by 0x4E
# asm 1: pshufd $0x4E,<xmm8=int6464#9,>xmm8=int6464#9
# asm 2: pshufd $0x4E,<xmm8=%xmm8,>xmm8=%xmm8
pshufd $0x4E,%xmm8,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm9 by 0x4E
# asm 1: pshufd $0x4E,<xmm9=int6464#10,>xmm9=int6464#10
# asm 2: pshufd $0x4E,<xmm9=%xmm9,>xmm9=%xmm9
pshufd $0x4E,%xmm9,%xmm9

# qhasm:     xmm12 = shuffle dwords of xmm12 by 0x4E
# asm 1: pshufd $0x4E,<xmm12=int6464#13,>xmm12=int6464#13
# asm 2: pshufd $0x4E,<xmm12=%xmm12,>xmm12=%xmm12
pshufd $0x4E,%xmm12,%xmm12

# qhasm:     xmm14 = shuffle dwords of xmm14 by 0x4E
# asm 1: pshufd $0x4E,<xmm14=int6464#15,>xmm14=int6464#15
# asm 2: pshufd $0x4E,<xmm14=%xmm14,>xmm14=%xmm14
pshufd $0x4E,%xmm14,%xmm14

# qhasm:     xmm11 = shuffle dwords of xmm11 by 0x4E
# asm 1: pshufd $0x4E,<xmm11=int6464#12,>xmm11=int6464#12
# asm 2: pshufd $0x4E,<xmm11=%xmm11,>xmm11=%xmm11
pshufd $0x4E,%xmm11,%xmm11

# qhasm:     xmm15 = shuffle dwords of xmm15 by 0x4E
# asm 1: pshufd $0x4E,<xmm15=int6464#16,>xmm15=int6464#16
# asm 2: pshufd $0x4E,<xmm15=%xmm15,>xmm15=%xmm15
pshufd $0x4E,%xmm15,%xmm15

# qhasm:     xmm10 = shuffle dwords of xmm10 by 0x4E
# asm 1: pshufd $0x4E,<xmm10=int6464#11,>xmm10=int6464#11
# asm 2: pshufd $0x4E,<xmm10=%xmm10,>xmm10=%xmm10
pshufd $0x4E,%xmm10,%xmm10

# qhasm:     xmm13 = shuffle dwords of xmm13 by 0x4E
# asm 1: pshufd $0x4E,<xmm13=int6464#14,>xmm13=int6464#14
# asm 2: pshufd $0x4E,<xmm13=%xmm13,>xmm13=%xmm13
pshufd $0x4E,%xmm13,%xmm13

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:     xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:     xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm0 ^= *(int128 *)(c + 768)
# asm 1: pxor 768(<c=int64#2),<xmm0=int6464#1
# asm 2: pxor 768(<c=%rsi),<xmm0=%xmm0
pxor 768(%rsi),%xmm0

# qhasm:     shuffle bytes of xmm0 by SR
# asm 1: pshufb SR,<xmm0=int6464#1
# asm 2: pshufb SR,<xmm0=%xmm0
pshufb SR,%xmm0

# qhasm:     xmm1 ^= *(int128 *)(c + 784)
# asm 1: pxor 784(<c=int64#2),<xmm1=int6464#2
# asm 2: pxor 784(<c=%rsi),<xmm1=%xmm1
pxor 784(%rsi),%xmm1

# qhasm:     shuffle bytes of xmm1 by SR
# asm 1: pshufb SR,<xmm1=int6464#2
# asm 2: pshufb SR,<xmm1=%xmm1
pshufb SR,%xmm1

# qhasm:     xmm2 ^= *(int128 *)(c + 800)
# asm 1: pxor 800(<c=int64#2),<xmm2=int6464#3
# asm 2: pxor 800(<c=%rsi),<xmm2=%xmm2
pxor 800(%rsi),%xmm2

# qhasm:     shuffle bytes of xmm2 by SR
# asm 1: pshufb SR,<xmm2=int6464#3
# asm 2: pshufb SR,<xmm2=%xmm2
pshufb SR,%xmm2

# qhasm:     xmm3 ^= *(int128 *)(c + 816)
# asm 1: pxor 816(<c=int64#2),<xmm3=int6464#4
# asm 2: pxor 816(<c=%rsi),<xmm3=%xmm3
pxor 816(%rsi),%xmm3

# qhasm:     shuffle bytes of xmm3 by SR
# asm 1: pshufb SR,<xmm3=int6464#4
# asm 2: pshufb SR,<xmm3=%xmm3
pshufb SR,%xmm3

# qhasm:     xmm4 ^= *(int128 *)(c + 832)
# asm 1: pxor 832(<c=int64#2),<xmm4=int6464#5
# asm 2: pxor 832(<c=%rsi),<xmm4=%xmm4
pxor 832(%rsi),%xmm4

# qhasm:     shuffle bytes of xmm4 by SR
# asm 1: pshufb SR,<xmm4=int6464#5
# asm 2: pshufb SR,<xmm4=%xmm4
pshufb SR,%xmm4

# qhasm:     xmm5 ^= *(int128 *)(c + 848)
# asm 1: pxor 848(<c=int64#2),<xmm5=int6464#6
# asm 2: pxor 848(<c=%rsi),<xmm5=%xmm5
pxor 848(%rsi),%xmm5

# qhasm:     shuffle bytes of xmm5 by SR
# asm 1: pshufb SR,<xmm5=int6464#6
# asm 2: pshufb SR,<xmm5=%xmm5
pshufb SR,%xmm5

# qhasm:     xmm6 ^= *(int128 *)(c + 864)
# asm 1: pxor 864(<c=int64#2),<xmm6=int6464#7
# asm 2: pxor 864(<c=%rsi),<xmm6=%xmm6
pxor 864(%rsi),%xmm6

# qhasm:     shuffle bytes of xmm6 by SR
# asm 1: pshufb SR,<xmm6=int6464#7
# asm 2: pshufb SR,<xmm6=%xmm6
pshufb SR,%xmm6

# qhasm:     xmm7 ^= *(int128 *)(c + 880)
# asm 1: pxor 880(<c=int64#2),<xmm7=int6464#8
# asm 2: pxor 880(<c=%rsi),<xmm7=%xmm7
pxor 880(%rsi),%xmm7

# qhasm:     shuffle bytes of xmm7 by SR
# asm 1: pshufb SR,<xmm7=int6464#8
# asm 2: pshufb SR,<xmm7=%xmm7
pshufb SR,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:     xmm8 = shuffle dwords of xmm0 by 0x93
# asm 1: pshufd $0x93,<xmm0=int6464#1,>xmm8=int6464#9
# asm 2: pshufd $0x93,<xmm0=%xmm0,>xmm8=%xmm8
pshufd $0x93,%xmm0,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm1 by 0x93
# asm 1: pshufd $0x93,<xmm1=int6464#2,>xmm9=int6464#10
# asm 2: pshufd $0x93,<xmm1=%xmm1,>xmm9=%xmm9
pshufd $0x93,%xmm1,%xmm9

# qhasm:     xmm10 = shuffle dwords of xmm4 by 0x93
# asm 1: pshufd $0x93,<xmm4=int6464#5,>xmm10=int6464#11
# asm 2: pshufd $0x93,<xmm4=%xmm4,>xmm10=%xmm10
pshufd $0x93,%xmm4,%xmm10

# qhasm:     xmm11 = shuffle dwords of xmm6 by 0x93
# asm 1: pshufd $0x93,<xmm6=int6464#7,>xmm11=int6464#12
# asm 2: pshufd $0x93,<xmm6=%xmm6,>xmm11=%xmm11
pshufd $0x93,%xmm6,%xmm11

# qhasm:     xmm12 = shuffle dwords of xmm3 by 0x93
# asm 1: pshufd $0x93,<xmm3=int6464#4,>xmm12=int6464#13
# asm 2: pshufd $0x93,<xmm3=%xmm3,>xmm12=%xmm12
pshufd $0x93,%xmm3,%xmm12

# qhasm:     xmm13 = shuffle dwords of xmm7 by 0x93
# asm 1: pshufd $0x93,<xmm7=int6464#8,>xmm13=int6464#14
# asm 2: pshufd $0x93,<xmm7=%xmm7,>xmm13=%xmm13
pshufd $0x93,%xmm7,%xmm13

# qhasm:     xmm14 = shuffle dwords of xmm2 by 0x93
# asm 1: pshufd $0x93,<xmm2=int6464#3,>xmm14=int6464#15
# asm 2: pshufd $0x93,<xmm2=%xmm2,>xmm14=%xmm14
pshufd $0x93,%xmm2,%xmm14

# qhasm:     xmm15 = shuffle dwords of xmm5 by 0x93
# asm 1: pshufd $0x93,<xmm5=int6464#6,>xmm15=int6464#16
# asm 2: pshufd $0x93,<xmm5=%xmm5,>xmm15=%xmm15
pshufd $0x93,%xmm5,%xmm15

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:     xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm10 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:     xmm9 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm9=int6464#10
# asm 2: pxor  <xmm5=%xmm5,<xmm9=%xmm9
pxor  %xmm5,%xmm9

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#13
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm12
pxor  %xmm6,%xmm12

# qhasm:     xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#14
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm13
pxor  %xmm3,%xmm13

# qhasm:     xmm11 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm11=int6464#12
# asm 2: pxor  <xmm5=%xmm5,<xmm11=%xmm11
pxor  %xmm5,%xmm11

# qhasm:     xmm14 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm14=int6464#15
# asm 2: pxor  <xmm7=%xmm7,<xmm14=%xmm14
pxor  %xmm7,%xmm14

# qhasm:     xmm15 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: pxor  <xmm2=%xmm2,<xmm15=%xmm15
pxor  %xmm2,%xmm15

# qhasm:     xmm12 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm12=int6464#13
# asm 2: pxor  <xmm5=%xmm5,<xmm12=%xmm12
pxor  %xmm5,%xmm12

# qhasm:     xmm0 = shuffle dwords of xmm0 by 0x4E
# asm 1: pshufd $0x4E,<xmm0=int6464#1,>xmm0=int6464#1
# asm 2: pshufd $0x4E,<xmm0=%xmm0,>xmm0=%xmm0
pshufd $0x4E,%xmm0,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm1 by 0x4E
# asm 1: pshufd $0x4E,<xmm1=int6464#2,>xmm1=int6464#2
# asm 2: pshufd $0x4E,<xmm1=%xmm1,>xmm1=%xmm1
pshufd $0x4E,%xmm1,%xmm1

# qhasm:     xmm4 = shuffle dwords of xmm4 by 0x4E
# asm 1: pshufd $0x4E,<xmm4=int6464#5,>xmm4=int6464#5
# asm 2: pshufd $0x4E,<xmm4=%xmm4,>xmm4=%xmm4
pshufd $0x4E,%xmm4,%xmm4

# qhasm:     xmm6 = shuffle dwords of xmm6 by 0x4E
# asm 1: pshufd $0x4E,<xmm6=int6464#7,>xmm6=int6464#7
# asm 2: pshufd $0x4E,<xmm6=%xmm6,>xmm6=%xmm6
pshufd $0x4E,%xmm6,%xmm6

# qhasm:     xmm3 = shuffle dwords of xmm3 by 0x4E
# asm 1: pshufd $0x4E,<xmm3=int6464#4,>xmm3=int6464#4
# asm 2: pshufd $0x4E,<xmm3=%xmm3,>xmm3=%xmm3
pshufd $0x4E,%xmm3,%xmm3

# qhasm:     xmm7 = shuffle dwords of xmm7 by 0x4E
# asm 1: pshufd $0x4E,<xmm7=int6464#8,>xmm7=int6464#8
# asm 2: pshufd $0x4E,<xmm7=%xmm7,>xmm7=%xmm7
pshufd $0x4E,%xmm7,%xmm7

# qhasm:     xmm2 = shuffle dwords of xmm2 by 0x4E
# asm 1: pshufd $0x4E,<xmm2=int6464#3,>xmm2=int6464#3
# asm 2: pshufd $0x4E,<xmm2=%xmm2,>xmm2=%xmm2
pshufd $0x4E,%xmm2,%xmm2

# qhasm:     xmm5 = shuffle dwords of xmm5 by 0x4E
# asm 1: pshufd $0x4E,<xmm5=int6464#6,>xmm5=int6464#6
# asm 2: pshufd $0x4E,<xmm5=%xmm5,>xmm5=%xmm5
pshufd $0x4E,%xmm5,%xmm5

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm10
pxor  %xmm4,%xmm10

# qhasm:     xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm11
pxor  %xmm6,%xmm11

# qhasm:     xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#13
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm12
pxor  %xmm3,%xmm12

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm14 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm14=int6464#15
# asm 2: pxor  <xmm2=%xmm2,<xmm14=%xmm14
pxor  %xmm2,%xmm14

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm8 ^= *(int128 *)(c + 896)
# asm 1: pxor 896(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 896(<c=%rsi),<xmm8=%xmm8
pxor 896(%rsi),%xmm8

# qhasm:     shuffle bytes of xmm8 by SR
# asm 1: pshufb SR,<xmm8=int6464#9
# asm 2: pshufb SR,<xmm8=%xmm8
pshufb SR,%xmm8

# qhasm:     xmm9 ^= *(int128 *)(c + 912)
# asm 1: pxor 912(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 912(<c=%rsi),<xmm9=%xmm9
pxor 912(%rsi),%xmm9

# qhasm:     shuffle bytes of xmm9 by SR
# asm 1: pshufb SR,<xmm9=int6464#10
# asm 2: pshufb SR,<xmm9=%xmm9
pshufb SR,%xmm9

# qhasm:     xmm10 ^= *(int128 *)(c + 928)
# asm 1: pxor 928(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 928(<c=%rsi),<xmm10=%xmm10
pxor 928(%rsi),%xmm10

# qhasm:     shuffle bytes of xmm10 by SR
# asm 1: pshufb SR,<xmm10=int6464#11
# asm 2: pshufb SR,<xmm10=%xmm10
pshufb SR,%xmm10

# qhasm:     xmm11 ^= *(int128 *)(c + 944)
# asm 1: pxor 944(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 944(<c=%rsi),<xmm11=%xmm11
pxor 944(%rsi),%xmm11

# qhasm:     shuffle bytes of xmm11 by SR
# asm 1: pshufb SR,<xmm11=int6464#12
# asm 2: pshufb SR,<xmm11=%xmm11
pshufb SR,%xmm11

# qhasm:     xmm12 ^= *(int128 *)(c + 960)
# asm 1: pxor 960(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 960(<c=%rsi),<xmm12=%xmm12
pxor 960(%rsi),%xmm12

# qhasm:     shuffle bytes of xmm12 by SR
# asm 1: pshufb SR,<xmm12=int6464#13
# asm 2: pshufb SR,<xmm12=%xmm12
pshufb SR,%xmm12

# qhasm:     xmm13 ^= *(int128 *)(c + 976)
# asm 1: pxor 976(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 976(<c=%rsi),<xmm13=%xmm13
pxor 976(%rsi),%xmm13

# qhasm:     shuffle bytes of xmm13 by SR
# asm 1: pshufb SR,<xmm13=int6464#14
# asm 2: pshufb SR,<xmm13=%xmm13
pshufb SR,%xmm13

# qhasm:     xmm14 ^= *(int128 *)(c + 992)
# asm 1: pxor 992(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 992(<c=%rsi),<xmm14=%xmm14
pxor 992(%rsi),%xmm14

# qhasm:     shuffle bytes of xmm14 by SR
# asm 1: pshufb SR,<xmm14=int6464#15
# asm 2: pshufb SR,<xmm14=%xmm14
pshufb SR,%xmm14

# qhasm:     xmm15 ^= *(int128 *)(c + 1008)
# asm 1: pxor 1008(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 1008(<c=%rsi),<xmm15=%xmm15
pxor 1008(%rsi),%xmm15

# qhasm:     shuffle bytes of xmm15 by SR
# asm 1: pshufb SR,<xmm15=int6464#16
# asm 2: pshufb SR,<xmm15=%xmm15
pshufb SR,%xmm15

# qhasm:       xmm13 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm13=int6464#14
# asm 2: pxor  <xmm14=%xmm14,<xmm13=%xmm13
pxor  %xmm14,%xmm13

# qhasm:       xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm9,<xmm10=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm13=int6464#14
# asm 2: pxor  <xmm8=%xmm8,<xmm13=%xmm13
pxor  %xmm8,%xmm13

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm14=int6464#15
# asm 2: pxor  <xmm10=%xmm10,<xmm14=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm11=int6464#12
# asm 2: pxor  <xmm8=%xmm8,<xmm11=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#12
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm11
pxor  %xmm15,%xmm11

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm11=int6464#12
# asm 2: pxor  <xmm12=%xmm12,<xmm11=%xmm11
pxor  %xmm12,%xmm11

# qhasm:       xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm15=int6464#16
# asm 2: pxor  <xmm13=%xmm13,<xmm15=%xmm15
pxor  %xmm13,%xmm15

# qhasm:       xmm11 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm11=int6464#12
# asm 2: pxor  <xmm9=%xmm9,<xmm11=%xmm11
pxor  %xmm9,%xmm11

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm10=int6464#11
# asm 2: pxor  <xmm15=%xmm15,<xmm10=%xmm10
pxor  %xmm15,%xmm10

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm3 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm3=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm3=%xmm0
movdqa %xmm15,%xmm0

# qhasm:       xmm2 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm2=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm2=%xmm1
movdqa %xmm9,%xmm1

# qhasm:       xmm1 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm1=int6464#3
# asm 2: movdqa <xmm13=%xmm13,>xmm1=%xmm2
movdqa %xmm13,%xmm2

# qhasm:       xmm5 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm5=int6464#4
# asm 2: movdqa <xmm10=%xmm10,>xmm5=%xmm3
movdqa %xmm10,%xmm3

# qhasm:       xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#5
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm4
movdqa %xmm14,%xmm4

# qhasm:       xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm0
pxor  %xmm12,%xmm0

# qhasm:       xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm1
pxor  %xmm10,%xmm1

# qhasm:       xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm1=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm1=%xmm2
pxor  %xmm11,%xmm2

# qhasm:       xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm5=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm5=%xmm3
pxor  %xmm12,%xmm3

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       xmm6 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm6=int6464#6
# asm 2: movdqa <xmm3=%xmm0,>xmm6=%xmm5
movdqa %xmm0,%xmm5

# qhasm:       xmm0 = xmm2
# asm 1: movdqa <xmm2=int6464#2,>xmm0=int6464#7
# asm 2: movdqa <xmm2=%xmm1,>xmm0=%xmm6
movdqa %xmm1,%xmm6

# qhasm:       xmm7 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm3=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       xmm2 |= xmm1
# asm 1: por   <xmm1=int6464#3,<xmm2=int6464#2
# asm 2: por   <xmm1=%xmm2,<xmm2=%xmm1
por   %xmm2,%xmm1

# qhasm:       xmm3 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm3=int6464#1
# asm 2: por   <xmm4=%xmm4,<xmm3=%xmm0
por   %xmm4,%xmm0

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm6 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm6=int6464#6
# asm 2: pand  <xmm4=%xmm4,<xmm6=%xmm5
pand  %xmm4,%xmm5

# qhasm:       xmm0 &= xmm1
# asm 1: pand  <xmm1=int6464#3,<xmm0=int6464#7
# asm 2: pand  <xmm1=%xmm2,<xmm0=%xmm6
pand  %xmm2,%xmm6

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm7 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pand  <xmm4=%xmm4,<xmm7=%xmm7
pand  %xmm4,%xmm7

# qhasm:       xmm4 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm4=int6464#3
# asm 2: movdqa <xmm11=%xmm11,>xmm4=%xmm2
movdqa %xmm11,%xmm2

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#3,<xmm5=int6464#4
# asm 2: pand  <xmm4=%xmm2,<xmm5=%xmm3
pand  %xmm2,%xmm3

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm3=int6464#1
# asm 2: pxor  <xmm5=%xmm3,<xmm3=%xmm0
pxor  %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm5 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm5=int6464#3
# asm 2: movdqa <xmm15=%xmm15,>xmm5=%xmm2
movdqa %xmm15,%xmm2

# qhasm:       xmm5 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm5=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm5=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm4 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm4=int6464#4
# asm 2: movdqa <xmm13=%xmm13,>xmm4=%xmm3
movdqa %xmm13,%xmm3

# qhasm:       xmm1 = xmm5
# asm 1: movdqa <xmm5=int6464#3,>xmm1=int6464#5
# asm 2: movdqa <xmm5=%xmm2,>xmm1=%xmm4
movdqa %xmm2,%xmm4

# qhasm:       xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm3
pxor  %xmm14,%xmm3

# qhasm:       xmm1 |= xmm4
# asm 1: por   <xmm4=int6464#4,<xmm1=int6464#5
# asm 2: por   <xmm4=%xmm3,<xmm1=%xmm4
por   %xmm3,%xmm4

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#4,<xmm5=int6464#3
# asm 2: pand  <xmm4=%xmm3,<xmm5=%xmm2
pand  %xmm3,%xmm2

# qhasm:       xmm0 ^= xmm5
# asm 1: pxor  <xmm5=int6464#3,<xmm0=int6464#7
# asm 2: pxor  <xmm5=%xmm2,<xmm0=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#1
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm2=int6464#2
# asm 2: pxor  <xmm6=%xmm5,<xmm2=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm0=int6464#7
# asm 2: pxor  <xmm6=%xmm5,<xmm0=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm4=int6464#3
# asm 2: movdqa <xmm10=%xmm10,>xmm4=%xmm2
movdqa %xmm10,%xmm2

# qhasm:       xmm5 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm5=int6464#4
# asm 2: movdqa <xmm12=%xmm12,>xmm5=%xmm3
movdqa %xmm12,%xmm3

# qhasm:       xmm6 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm6=int6464#6
# asm 2: movdqa <xmm9=%xmm9,>xmm6=%xmm5
movdqa %xmm9,%xmm5

# qhasm:       xmm7 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm7=int6464#8
# asm 2: movdqa <xmm15=%xmm15,>xmm7=%xmm7
movdqa %xmm15,%xmm7

# qhasm:       xmm4 &= xmm11
# asm 1: pand  <xmm11=int6464#12,<xmm4=int6464#3
# asm 2: pand  <xmm11=%xmm11,<xmm4=%xmm2
pand  %xmm11,%xmm2

# qhasm:       xmm5 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm5=int6464#4
# asm 2: pand  <xmm8=%xmm8,<xmm5=%xmm3
pand  %xmm8,%xmm3

# qhasm:       xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#14,<xmm6=int6464#6
# asm 2: pand  <xmm13=%xmm13,<xmm6=%xmm5
pand  %xmm13,%xmm5

# qhasm:       xmm7 |= xmm14
# asm 1: por   <xmm14=int6464#15,<xmm7=int6464#8
# asm 2: por   <xmm14=%xmm14,<xmm7=%xmm7
por   %xmm14,%xmm7

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm3=int6464#1
# asm 2: pxor  <xmm4=%xmm2,<xmm3=%xmm0
pxor  %xmm2,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm0 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm0=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm0=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm4=int6464#3
# asm 2: movdqa <xmm3=%xmm0,>xmm4=%xmm2
movdqa %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm4=int6464#3
# asm 2: pxor  <xmm2=%xmm1,<xmm4=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm3 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm3=int6464#1
# asm 2: pand  <xmm1=%xmm4,<xmm3=%xmm0
pand  %xmm4,%xmm0

# qhasm:       xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#7,>xmm6=int6464#4
# asm 2: movdqa <xmm0=%xmm6,>xmm6=%xmm3
movdqa %xmm6,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm3=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm7 = xmm4
# asm 1: movdqa <xmm4=int6464#3,>xmm7=int6464#6
# asm 2: movdqa <xmm4=%xmm2,>xmm7=%xmm5
movdqa %xmm2,%xmm5

# qhasm:       xmm7 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm7=int6464#6
# asm 2: pand  <xmm6=%xmm3,<xmm7=%xmm5
pand  %xmm3,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm7=int6464#6
# asm 2: pxor  <xmm2=%xmm1,<xmm7=%xmm5
pxor  %xmm1,%xmm5

# qhasm:       xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#5,>xmm5=int6464#8
# asm 2: movdqa <xmm1=%xmm4,>xmm5=%xmm7
movdqa %xmm4,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm3=int6464#1
# asm 2: pxor  <xmm2=%xmm1,<xmm3=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm5 &= xmm3
# asm 1: pand  <xmm3=int6464#1,<xmm5=int6464#8
# asm 2: pand  <xmm3=%xmm0,<xmm5=%xmm7
pand  %xmm0,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm5=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm2 = xmm6
# asm 1: movdqa <xmm6=int6464#4,>xmm2=int6464#1
# asm 2: movdqa <xmm6=%xmm3,>xmm2=%xmm0
movdqa %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm2=int6464#1
# asm 2: pxor  <xmm5=%xmm7,<xmm2=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 &= xmm0
# asm 1: pand  <xmm0=int6464#7,<xmm2=int6464#1
# asm 2: pand  <xmm0=%xmm6,<xmm2=%xmm0
pand  %xmm6,%xmm0

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm1=int6464#5
# asm 2: pxor  <xmm2=%xmm0,<xmm1=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm2=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm6=int6464#4
# asm 2: pand  <xmm7=%xmm5,<xmm6=%xmm3
pand  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm6=int6464#4
# asm 2: pxor  <xmm4=%xmm2,<xmm6=%xmm3
pxor  %xmm2,%xmm3

# qhasm:         xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm0
movdqa %xmm14,%xmm0

# qhasm:         xmm0 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm0=int6464#2
# asm 2: movdqa <xmm13=%xmm13,>xmm0=%xmm1
movdqa %xmm13,%xmm1

# qhasm:           xmm2 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm2=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm2=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm14,<xmm2=%xmm2
pand  %xmm14,%xmm2

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm14 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm14=int6464#15
# asm 2: pand  <xmm6=%xmm3,<xmm14=%xmm14
pand  %xmm3,%xmm14

# qhasm:           xmm13 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm13=int6464#14
# asm 2: pand  <xmm7=%xmm5,<xmm13=%xmm13
pand  %xmm5,%xmm13

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#14
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm13
pxor  %xmm2,%xmm13

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#2
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm1
pxor  %xmm11,%xmm1

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pand  <xmm8=%xmm8,<xmm2=%xmm2
pand  %xmm8,%xmm2

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm8=int6464#9
# asm 2: pand  <xmm1=%xmm4,<xmm8=%xmm8
pand  %xmm4,%xmm8

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm11=int6464#12
# asm 2: pand  <xmm5=%xmm7,<xmm11=%xmm11
pand  %xmm7,%xmm11

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm11
pxor  %xmm2,%xmm11

# qhasm:         xmm14 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm4=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm1,<xmm13=%xmm13
pxor  %xmm1,%xmm13

# qhasm:         xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm1,<xmm11=%xmm11
pxor  %xmm1,%xmm11

# qhasm:         xmm4 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm4=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm4=%xmm0
movdqa %xmm15,%xmm0

# qhasm:         xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm1
movdqa %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm0
pxor  %xmm12,%xmm0

# qhasm:         xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm1
pxor  %xmm10,%xmm1

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm12=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm12 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm12=int6464#13
# asm 2: pand  <xmm1=%xmm4,<xmm12=%xmm12
pand  %xmm4,%xmm12

# qhasm:           xmm10 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm10=int6464#11
# asm 2: pand  <xmm5=%xmm7,<xmm10=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm10
pxor  %xmm2,%xmm10

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm15
# asm 1: pand  <xmm15=int6464#16,<xmm3=int6464#3
# asm 2: pand  <xmm15=%xmm15,<xmm3=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm15 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm15=int6464#16
# asm 2: pand  <xmm6=%xmm3,<xmm15=%xmm15
pand  %xmm3,%xmm15

# qhasm:           xmm9 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm9=int6464#10
# asm 2: pand  <xmm7=%xmm5,<xmm9=%xmm9
pand  %xmm5,%xmm9

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm9=int6464#10
# asm 2: pxor  <xmm3=%xmm2,<xmm9=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm4=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm4=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:         xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:         xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm8,<xmm15=%xmm15
pxor  %xmm8,%xmm15

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm9=int6464#10
# asm 2: pxor  <xmm14=%xmm14,<xmm9=%xmm9
pxor  %xmm14,%xmm9

# qhasm:       xmm12 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm12=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm12=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm14 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm14=int6464#15
# asm 2: pxor  <xmm8=%xmm8,<xmm14=%xmm14
pxor  %xmm8,%xmm14

# qhasm:       xmm8 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm8=int6464#9
# asm 2: pxor  <xmm9=%xmm9,<xmm8=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm13 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm13=int6464#14
# asm 2: pxor  <xmm10=%xmm10,<xmm13=%xmm13
pxor  %xmm10,%xmm13

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm11=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm11=int6464#12
# asm 2: pxor  <xmm13=%xmm13,<xmm11=%xmm11
pxor  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:     xmm0 = shuffle dwords of xmm8 by 0x93
# asm 1: pshufd $0x93,<xmm8=int6464#9,>xmm0=int6464#1
# asm 2: pshufd $0x93,<xmm8=%xmm8,>xmm0=%xmm0
pshufd $0x93,%xmm8,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm9 by 0x93
# asm 1: pshufd $0x93,<xmm9=int6464#10,>xmm1=int6464#2
# asm 2: pshufd $0x93,<xmm9=%xmm9,>xmm1=%xmm1
pshufd $0x93,%xmm9,%xmm1

# qhasm:     xmm2 = shuffle dwords of xmm12 by 0x93
# asm 1: pshufd $0x93,<xmm12=int6464#13,>xmm2=int6464#3
# asm 2: pshufd $0x93,<xmm12=%xmm12,>xmm2=%xmm2
pshufd $0x93,%xmm12,%xmm2

# qhasm:     xmm3 = shuffle dwords of xmm14 by 0x93
# asm 1: pshufd $0x93,<xmm14=int6464#15,>xmm3=int6464#4
# asm 2: pshufd $0x93,<xmm14=%xmm14,>xmm3=%xmm3
pshufd $0x93,%xmm14,%xmm3

# qhasm:     xmm4 = shuffle dwords of xmm11 by 0x93
# asm 1: pshufd $0x93,<xmm11=int6464#12,>xmm4=int6464#5
# asm 2: pshufd $0x93,<xmm11=%xmm11,>xmm4=%xmm4
pshufd $0x93,%xmm11,%xmm4

# qhasm:     xmm5 = shuffle dwords of xmm15 by 0x93
# asm 1: pshufd $0x93,<xmm15=int6464#16,>xmm5=int6464#6
# asm 2: pshufd $0x93,<xmm15=%xmm15,>xmm5=%xmm5
pshufd $0x93,%xmm15,%xmm5

# qhasm:     xmm6 = shuffle dwords of xmm10 by 0x93
# asm 1: pshufd $0x93,<xmm10=int6464#11,>xmm6=int6464#7
# asm 2: pshufd $0x93,<xmm10=%xmm10,>xmm6=%xmm6
pshufd $0x93,%xmm10,%xmm6

# qhasm:     xmm7 = shuffle dwords of xmm13 by 0x93
# asm 1: pshufd $0x93,<xmm13=int6464#14,>xmm7=int6464#8
# asm 2: pshufd $0x93,<xmm13=%xmm13,>xmm7=%xmm7
pshufd $0x93,%xmm13,%xmm7

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#13
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm12
pxor  %xmm2,%xmm12

# qhasm:     xmm14 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm14=int6464#15
# asm 2: pxor  <xmm3=%xmm3,<xmm14=%xmm14
pxor  %xmm3,%xmm14

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm10
pxor  %xmm6,%xmm10

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:     xmm2 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:     xmm1 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm1=int6464#2
# asm 2: pxor  <xmm13=%xmm13,<xmm1=%xmm1
pxor  %xmm13,%xmm1

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:     xmm5 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm5=int6464#6
# asm 2: pxor  <xmm11=%xmm11,<xmm5=%xmm5
pxor  %xmm11,%xmm5

# qhasm:     xmm3 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm3=int6464#4
# asm 2: pxor  <xmm13=%xmm13,<xmm3=%xmm3
pxor  %xmm13,%xmm3

# qhasm:     xmm6 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm6=int6464#7
# asm 2: pxor  <xmm15=%xmm15,<xmm6=%xmm6
pxor  %xmm15,%xmm6

# qhasm:     xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:     xmm4 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm4=int6464#5
# asm 2: pxor  <xmm13=%xmm13,<xmm4=%xmm4
pxor  %xmm13,%xmm4

# qhasm:     xmm8 = shuffle dwords of xmm8 by 0x4E
# asm 1: pshufd $0x4E,<xmm8=int6464#9,>xmm8=int6464#9
# asm 2: pshufd $0x4E,<xmm8=%xmm8,>xmm8=%xmm8
pshufd $0x4E,%xmm8,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm9 by 0x4E
# asm 1: pshufd $0x4E,<xmm9=int6464#10,>xmm9=int6464#10
# asm 2: pshufd $0x4E,<xmm9=%xmm9,>xmm9=%xmm9
pshufd $0x4E,%xmm9,%xmm9

# qhasm:     xmm12 = shuffle dwords of xmm12 by 0x4E
# asm 1: pshufd $0x4E,<xmm12=int6464#13,>xmm12=int6464#13
# asm 2: pshufd $0x4E,<xmm12=%xmm12,>xmm12=%xmm12
pshufd $0x4E,%xmm12,%xmm12

# qhasm:     xmm14 = shuffle dwords of xmm14 by 0x4E
# asm 1: pshufd $0x4E,<xmm14=int6464#15,>xmm14=int6464#15
# asm 2: pshufd $0x4E,<xmm14=%xmm14,>xmm14=%xmm14
pshufd $0x4E,%xmm14,%xmm14

# qhasm:     xmm11 = shuffle dwords of xmm11 by 0x4E
# asm 1: pshufd $0x4E,<xmm11=int6464#12,>xmm11=int6464#12
# asm 2: pshufd $0x4E,<xmm11=%xmm11,>xmm11=%xmm11
pshufd $0x4E,%xmm11,%xmm11

# qhasm:     xmm15 = shuffle dwords of xmm15 by 0x4E
# asm 1: pshufd $0x4E,<xmm15=int6464#16,>xmm15=int6464#16
# asm 2: pshufd $0x4E,<xmm15=%xmm15,>xmm15=%xmm15
pshufd $0x4E,%xmm15,%xmm15

# qhasm:     xmm10 = shuffle dwords of xmm10 by 0x4E
# asm 1: pshufd $0x4E,<xmm10=int6464#11,>xmm10=int6464#11
# asm 2: pshufd $0x4E,<xmm10=%xmm10,>xmm10=%xmm10
pshufd $0x4E,%xmm10,%xmm10

# qhasm:     xmm13 = shuffle dwords of xmm13 by 0x4E
# asm 1: pshufd $0x4E,<xmm13=int6464#14,>xmm13=int6464#14
# asm 2: pshufd $0x4E,<xmm13=%xmm13,>xmm13=%xmm13
pshufd $0x4E,%xmm13,%xmm13

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:     xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:     xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm0 ^= *(int128 *)(c + 1024)
# asm 1: pxor 1024(<c=int64#2),<xmm0=int6464#1
# asm 2: pxor 1024(<c=%rsi),<xmm0=%xmm0
pxor 1024(%rsi),%xmm0

# qhasm:     shuffle bytes of xmm0 by SR
# asm 1: pshufb SR,<xmm0=int6464#1
# asm 2: pshufb SR,<xmm0=%xmm0
pshufb SR,%xmm0

# qhasm:     xmm1 ^= *(int128 *)(c + 1040)
# asm 1: pxor 1040(<c=int64#2),<xmm1=int6464#2
# asm 2: pxor 1040(<c=%rsi),<xmm1=%xmm1
pxor 1040(%rsi),%xmm1

# qhasm:     shuffle bytes of xmm1 by SR
# asm 1: pshufb SR,<xmm1=int6464#2
# asm 2: pshufb SR,<xmm1=%xmm1
pshufb SR,%xmm1

# qhasm:     xmm2 ^= *(int128 *)(c + 1056)
# asm 1: pxor 1056(<c=int64#2),<xmm2=int6464#3
# asm 2: pxor 1056(<c=%rsi),<xmm2=%xmm2
pxor 1056(%rsi),%xmm2

# qhasm:     shuffle bytes of xmm2 by SR
# asm 1: pshufb SR,<xmm2=int6464#3
# asm 2: pshufb SR,<xmm2=%xmm2
pshufb SR,%xmm2

# qhasm:     xmm3 ^= *(int128 *)(c + 1072)
# asm 1: pxor 1072(<c=int64#2),<xmm3=int6464#4
# asm 2: pxor 1072(<c=%rsi),<xmm3=%xmm3
pxor 1072(%rsi),%xmm3

# qhasm:     shuffle bytes of xmm3 by SR
# asm 1: pshufb SR,<xmm3=int6464#4
# asm 2: pshufb SR,<xmm3=%xmm3
pshufb SR,%xmm3

# qhasm:     xmm4 ^= *(int128 *)(c + 1088)
# asm 1: pxor 1088(<c=int64#2),<xmm4=int6464#5
# asm 2: pxor 1088(<c=%rsi),<xmm4=%xmm4
pxor 1088(%rsi),%xmm4

# qhasm:     shuffle bytes of xmm4 by SR
# asm 1: pshufb SR,<xmm4=int6464#5
# asm 2: pshufb SR,<xmm4=%xmm4
pshufb SR,%xmm4

# qhasm:     xmm5 ^= *(int128 *)(c + 1104)
# asm 1: pxor 1104(<c=int64#2),<xmm5=int6464#6
# asm 2: pxor 1104(<c=%rsi),<xmm5=%xmm5
pxor 1104(%rsi),%xmm5

# qhasm:     shuffle bytes of xmm5 by SR
# asm 1: pshufb SR,<xmm5=int6464#6
# asm 2: pshufb SR,<xmm5=%xmm5
pshufb SR,%xmm5

# qhasm:     xmm6 ^= *(int128 *)(c + 1120)
# asm 1: pxor 1120(<c=int64#2),<xmm6=int6464#7
# asm 2: pxor 1120(<c=%rsi),<xmm6=%xmm6
pxor 1120(%rsi),%xmm6

# qhasm:     shuffle bytes of xmm6 by SR
# asm 1: pshufb SR,<xmm6=int6464#7
# asm 2: pshufb SR,<xmm6=%xmm6
pshufb SR,%xmm6

# qhasm:     xmm7 ^= *(int128 *)(c + 1136)
# asm 1: pxor 1136(<c=int64#2),<xmm7=int6464#8
# asm 2: pxor 1136(<c=%rsi),<xmm7=%xmm7
pxor 1136(%rsi),%xmm7

# qhasm:     shuffle bytes of xmm7 by SR
# asm 1: pshufb SR,<xmm7=int6464#8
# asm 2: pshufb SR,<xmm7=%xmm7
pshufb SR,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:     xmm8 = shuffle dwords of xmm0 by 0x93
# asm 1: pshufd $0x93,<xmm0=int6464#1,>xmm8=int6464#9
# asm 2: pshufd $0x93,<xmm0=%xmm0,>xmm8=%xmm8
pshufd $0x93,%xmm0,%xmm8

# qhasm:     xmm9 = shuffle dwords of xmm1 by 0x93
# asm 1: pshufd $0x93,<xmm1=int6464#2,>xmm9=int6464#10
# asm 2: pshufd $0x93,<xmm1=%xmm1,>xmm9=%xmm9
pshufd $0x93,%xmm1,%xmm9

# qhasm:     xmm10 = shuffle dwords of xmm4 by 0x93
# asm 1: pshufd $0x93,<xmm4=int6464#5,>xmm10=int6464#11
# asm 2: pshufd $0x93,<xmm4=%xmm4,>xmm10=%xmm10
pshufd $0x93,%xmm4,%xmm10

# qhasm:     xmm11 = shuffle dwords of xmm6 by 0x93
# asm 1: pshufd $0x93,<xmm6=int6464#7,>xmm11=int6464#12
# asm 2: pshufd $0x93,<xmm6=%xmm6,>xmm11=%xmm11
pshufd $0x93,%xmm6,%xmm11

# qhasm:     xmm12 = shuffle dwords of xmm3 by 0x93
# asm 1: pshufd $0x93,<xmm3=int6464#4,>xmm12=int6464#13
# asm 2: pshufd $0x93,<xmm3=%xmm3,>xmm12=%xmm12
pshufd $0x93,%xmm3,%xmm12

# qhasm:     xmm13 = shuffle dwords of xmm7 by 0x93
# asm 1: pshufd $0x93,<xmm7=int6464#8,>xmm13=int6464#14
# asm 2: pshufd $0x93,<xmm7=%xmm7,>xmm13=%xmm13
pshufd $0x93,%xmm7,%xmm13

# qhasm:     xmm14 = shuffle dwords of xmm2 by 0x93
# asm 1: pshufd $0x93,<xmm2=int6464#3,>xmm14=int6464#15
# asm 2: pshufd $0x93,<xmm2=%xmm2,>xmm14=%xmm14
pshufd $0x93,%xmm2,%xmm14

# qhasm:     xmm15 = shuffle dwords of xmm5 by 0x93
# asm 1: pshufd $0x93,<xmm5=int6464#6,>xmm15=int6464#16
# asm 2: pshufd $0x93,<xmm5=%xmm5,>xmm15=%xmm15
pshufd $0x93,%xmm5,%xmm15

# qhasm:     xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:     xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:     xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:     xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:     xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:     xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:     xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:     xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:     xmm8 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm8=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<xmm8=%xmm8
pxor  %xmm5,%xmm8

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm10 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:     xmm9 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm9=int6464#10
# asm 2: pxor  <xmm5=%xmm5,<xmm9=%xmm9
pxor  %xmm5,%xmm9

# qhasm:     xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm11
pxor  %xmm4,%xmm11

# qhasm:     xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#13
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm12
pxor  %xmm6,%xmm12

# qhasm:     xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#14
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm13
pxor  %xmm3,%xmm13

# qhasm:     xmm11 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm11=int6464#12
# asm 2: pxor  <xmm5=%xmm5,<xmm11=%xmm11
pxor  %xmm5,%xmm11

# qhasm:     xmm14 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm14=int6464#15
# asm 2: pxor  <xmm7=%xmm7,<xmm14=%xmm14
pxor  %xmm7,%xmm14

# qhasm:     xmm15 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: pxor  <xmm2=%xmm2,<xmm15=%xmm15
pxor  %xmm2,%xmm15

# qhasm:     xmm12 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm12=int6464#13
# asm 2: pxor  <xmm5=%xmm5,<xmm12=%xmm12
pxor  %xmm5,%xmm12

# qhasm:     xmm0 = shuffle dwords of xmm0 by 0x4E
# asm 1: pshufd $0x4E,<xmm0=int6464#1,>xmm0=int6464#1
# asm 2: pshufd $0x4E,<xmm0=%xmm0,>xmm0=%xmm0
pshufd $0x4E,%xmm0,%xmm0

# qhasm:     xmm1 = shuffle dwords of xmm1 by 0x4E
# asm 1: pshufd $0x4E,<xmm1=int6464#2,>xmm1=int6464#2
# asm 2: pshufd $0x4E,<xmm1=%xmm1,>xmm1=%xmm1
pshufd $0x4E,%xmm1,%xmm1

# qhasm:     xmm4 = shuffle dwords of xmm4 by 0x4E
# asm 1: pshufd $0x4E,<xmm4=int6464#5,>xmm4=int6464#5
# asm 2: pshufd $0x4E,<xmm4=%xmm4,>xmm4=%xmm4
pshufd $0x4E,%xmm4,%xmm4

# qhasm:     xmm6 = shuffle dwords of xmm6 by 0x4E
# asm 1: pshufd $0x4E,<xmm6=int6464#7,>xmm6=int6464#7
# asm 2: pshufd $0x4E,<xmm6=%xmm6,>xmm6=%xmm6
pshufd $0x4E,%xmm6,%xmm6

# qhasm:     xmm3 = shuffle dwords of xmm3 by 0x4E
# asm 1: pshufd $0x4E,<xmm3=int6464#4,>xmm3=int6464#4
# asm 2: pshufd $0x4E,<xmm3=%xmm3,>xmm3=%xmm3
pshufd $0x4E,%xmm3,%xmm3

# qhasm:     xmm7 = shuffle dwords of xmm7 by 0x4E
# asm 1: pshufd $0x4E,<xmm7=int6464#8,>xmm7=int6464#8
# asm 2: pshufd $0x4E,<xmm7=%xmm7,>xmm7=%xmm7
pshufd $0x4E,%xmm7,%xmm7

# qhasm:     xmm2 = shuffle dwords of xmm2 by 0x4E
# asm 1: pshufd $0x4E,<xmm2=int6464#3,>xmm2=int6464#3
# asm 2: pshufd $0x4E,<xmm2=%xmm2,>xmm2=%xmm2
pshufd $0x4E,%xmm2,%xmm2

# qhasm:     xmm5 = shuffle dwords of xmm5 by 0x4E
# asm 1: pshufd $0x4E,<xmm5=int6464#6,>xmm5=int6464#6
# asm 2: pshufd $0x4E,<xmm5=%xmm5,>xmm5=%xmm5
pshufd $0x4E,%xmm5,%xmm5

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm9 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm1=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:     xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm10
pxor  %xmm4,%xmm10

# qhasm:     xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm11
pxor  %xmm6,%xmm11

# qhasm:     xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#13
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm12
pxor  %xmm3,%xmm12

# qhasm:     xmm13 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm13=int6464#14
# asm 2: pxor  <xmm7=%xmm7,<xmm13=%xmm13
pxor  %xmm7,%xmm13

# qhasm:     xmm14 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm14=int6464#15
# asm 2: pxor  <xmm2=%xmm2,<xmm14=%xmm14
pxor  %xmm2,%xmm14

# qhasm:     xmm15 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm15=int6464#16
# asm 2: pxor  <xmm5=%xmm5,<xmm15=%xmm15
pxor  %xmm5,%xmm15

# qhasm:     xmm8 ^= *(int128 *)(c + 1152)
# asm 1: pxor 1152(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 1152(<c=%rsi),<xmm8=%xmm8
pxor 1152(%rsi),%xmm8

# qhasm:     shuffle bytes of xmm8 by SRM0
# asm 1: pshufb SRM0,<xmm8=int6464#9
# asm 2: pshufb SRM0,<xmm8=%xmm8
pshufb SRM0,%xmm8

# qhasm:     xmm9 ^= *(int128 *)(c + 1168)
# asm 1: pxor 1168(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 1168(<c=%rsi),<xmm9=%xmm9
pxor 1168(%rsi),%xmm9

# qhasm:     shuffle bytes of xmm9 by SRM0
# asm 1: pshufb SRM0,<xmm9=int6464#10
# asm 2: pshufb SRM0,<xmm9=%xmm9
pshufb SRM0,%xmm9

# qhasm:     xmm10 ^= *(int128 *)(c + 1184)
# asm 1: pxor 1184(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 1184(<c=%rsi),<xmm10=%xmm10
pxor 1184(%rsi),%xmm10

# qhasm:     shuffle bytes of xmm10 by SRM0
# asm 1: pshufb SRM0,<xmm10=int6464#11
# asm 2: pshufb SRM0,<xmm10=%xmm10
pshufb SRM0,%xmm10

# qhasm:     xmm11 ^= *(int128 *)(c + 1200)
# asm 1: pxor 1200(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 1200(<c=%rsi),<xmm11=%xmm11
pxor 1200(%rsi),%xmm11

# qhasm:     shuffle bytes of xmm11 by SRM0
# asm 1: pshufb SRM0,<xmm11=int6464#12
# asm 2: pshufb SRM0,<xmm11=%xmm11
pshufb SRM0,%xmm11

# qhasm:     xmm12 ^= *(int128 *)(c + 1216)
# asm 1: pxor 1216(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 1216(<c=%rsi),<xmm12=%xmm12
pxor 1216(%rsi),%xmm12

# qhasm:     shuffle bytes of xmm12 by SRM0
# asm 1: pshufb SRM0,<xmm12=int6464#13
# asm 2: pshufb SRM0,<xmm12=%xmm12
pshufb SRM0,%xmm12

# qhasm:     xmm13 ^= *(int128 *)(c + 1232)
# asm 1: pxor 1232(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 1232(<c=%rsi),<xmm13=%xmm13
pxor 1232(%rsi),%xmm13

# qhasm:     shuffle bytes of xmm13 by SRM0
# asm 1: pshufb SRM0,<xmm13=int6464#14
# asm 2: pshufb SRM0,<xmm13=%xmm13
pshufb SRM0,%xmm13

# qhasm:     xmm14 ^= *(int128 *)(c + 1248)
# asm 1: pxor 1248(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 1248(<c=%rsi),<xmm14=%xmm14
pxor 1248(%rsi),%xmm14

# qhasm:     shuffle bytes of xmm14 by SRM0
# asm 1: pshufb SRM0,<xmm14=int6464#15
# asm 2: pshufb SRM0,<xmm14=%xmm14
pshufb SRM0,%xmm14

# qhasm:     xmm15 ^= *(int128 *)(c + 1264)
# asm 1: pxor 1264(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 1264(<c=%rsi),<xmm15=%xmm15
pxor 1264(%rsi),%xmm15

# qhasm:     shuffle bytes of xmm15 by SRM0
# asm 1: pshufb SRM0,<xmm15=int6464#16
# asm 2: pshufb SRM0,<xmm15=%xmm15
pshufb SRM0,%xmm15

# qhasm:       xmm13 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm13=int6464#14
# asm 2: pxor  <xmm14=%xmm14,<xmm13=%xmm13
pxor  %xmm14,%xmm13

# qhasm:       xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm9,<xmm10=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm13=int6464#14
# asm 2: pxor  <xmm8=%xmm8,<xmm13=%xmm13
pxor  %xmm8,%xmm13

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm14=int6464#15
# asm 2: pxor  <xmm10=%xmm10,<xmm14=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm11=int6464#12
# asm 2: pxor  <xmm8=%xmm8,<xmm11=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#12
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm11
pxor  %xmm15,%xmm11

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm11=int6464#12
# asm 2: pxor  <xmm12=%xmm12,<xmm11=%xmm11
pxor  %xmm12,%xmm11

# qhasm:       xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm15=int6464#16
# asm 2: pxor  <xmm13=%xmm13,<xmm15=%xmm15
pxor  %xmm13,%xmm15

# qhasm:       xmm11 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm11=int6464#12
# asm 2: pxor  <xmm9=%xmm9,<xmm11=%xmm11
pxor  %xmm9,%xmm11

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm10=int6464#11
# asm 2: pxor  <xmm15=%xmm15,<xmm10=%xmm10
pxor  %xmm15,%xmm10

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm3 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm3=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm3=%xmm0
movdqa %xmm15,%xmm0

# qhasm:       xmm2 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm2=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm2=%xmm1
movdqa %xmm9,%xmm1

# qhasm:       xmm1 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm1=int6464#3
# asm 2: movdqa <xmm13=%xmm13,>xmm1=%xmm2
movdqa %xmm13,%xmm2

# qhasm:       xmm5 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm5=int6464#4
# asm 2: movdqa <xmm10=%xmm10,>xmm5=%xmm3
movdqa %xmm10,%xmm3

# qhasm:       xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#5
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm4
movdqa %xmm14,%xmm4

# qhasm:       xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm0
pxor  %xmm12,%xmm0

# qhasm:       xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm1
pxor  %xmm10,%xmm1

# qhasm:       xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm1=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm1=%xmm2
pxor  %xmm11,%xmm2

# qhasm:       xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm5=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm5=%xmm3
pxor  %xmm12,%xmm3

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       xmm6 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm6=int6464#6
# asm 2: movdqa <xmm3=%xmm0,>xmm6=%xmm5
movdqa %xmm0,%xmm5

# qhasm:       xmm0 = xmm2
# asm 1: movdqa <xmm2=int6464#2,>xmm0=int6464#7
# asm 2: movdqa <xmm2=%xmm1,>xmm0=%xmm6
movdqa %xmm1,%xmm6

# qhasm:       xmm7 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm3=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       xmm2 |= xmm1
# asm 1: por   <xmm1=int6464#3,<xmm2=int6464#2
# asm 2: por   <xmm1=%xmm2,<xmm2=%xmm1
por   %xmm2,%xmm1

# qhasm:       xmm3 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm3=int6464#1
# asm 2: por   <xmm4=%xmm4,<xmm3=%xmm0
por   %xmm4,%xmm0

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm6 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm6=int6464#6
# asm 2: pand  <xmm4=%xmm4,<xmm6=%xmm5
pand  %xmm4,%xmm5

# qhasm:       xmm0 &= xmm1
# asm 1: pand  <xmm1=int6464#3,<xmm0=int6464#7
# asm 2: pand  <xmm1=%xmm2,<xmm0=%xmm6
pand  %xmm2,%xmm6

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm7 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pand  <xmm4=%xmm4,<xmm7=%xmm7
pand  %xmm4,%xmm7

# qhasm:       xmm4 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm4=int6464#3
# asm 2: movdqa <xmm11=%xmm11,>xmm4=%xmm2
movdqa %xmm11,%xmm2

# qhasm:       xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#3
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#3,<xmm5=int6464#4
# asm 2: pand  <xmm4=%xmm2,<xmm5=%xmm3
pand  %xmm2,%xmm3

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm3=int6464#1
# asm 2: pxor  <xmm5=%xmm3,<xmm3=%xmm0
pxor  %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm5 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm5=int6464#3
# asm 2: movdqa <xmm15=%xmm15,>xmm5=%xmm2
movdqa %xmm15,%xmm2

# qhasm:       xmm5 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm5=int6464#3
# asm 2: pxor  <xmm9=%xmm9,<xmm5=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm4 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm4=int6464#4
# asm 2: movdqa <xmm13=%xmm13,>xmm4=%xmm3
movdqa %xmm13,%xmm3

# qhasm:       xmm1 = xmm5
# asm 1: movdqa <xmm5=int6464#3,>xmm1=int6464#5
# asm 2: movdqa <xmm5=%xmm2,>xmm1=%xmm4
movdqa %xmm2,%xmm4

# qhasm:       xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm3
pxor  %xmm14,%xmm3

# qhasm:       xmm1 |= xmm4
# asm 1: por   <xmm4=int6464#4,<xmm1=int6464#5
# asm 2: por   <xmm4=%xmm3,<xmm1=%xmm4
por   %xmm3,%xmm4

# qhasm:       xmm5 &= xmm4
# asm 1: pand  <xmm4=int6464#4,<xmm5=int6464#3
# asm 2: pand  <xmm4=%xmm3,<xmm5=%xmm2
pand  %xmm3,%xmm2

# qhasm:       xmm0 ^= xmm5
# asm 1: pxor  <xmm5=int6464#3,<xmm0=int6464#7
# asm 2: pxor  <xmm5=%xmm2,<xmm0=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#1
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm2=int6464#2
# asm 2: pxor  <xmm6=%xmm5,<xmm2=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm0=int6464#7
# asm 2: pxor  <xmm6=%xmm5,<xmm0=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm4=int6464#3
# asm 2: movdqa <xmm10=%xmm10,>xmm4=%xmm2
movdqa %xmm10,%xmm2

# qhasm:       xmm5 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm5=int6464#4
# asm 2: movdqa <xmm12=%xmm12,>xmm5=%xmm3
movdqa %xmm12,%xmm3

# qhasm:       xmm6 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm6=int6464#6
# asm 2: movdqa <xmm9=%xmm9,>xmm6=%xmm5
movdqa %xmm9,%xmm5

# qhasm:       xmm7 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm7=int6464#8
# asm 2: movdqa <xmm15=%xmm15,>xmm7=%xmm7
movdqa %xmm15,%xmm7

# qhasm:       xmm4 &= xmm11
# asm 1: pand  <xmm11=int6464#12,<xmm4=int6464#3
# asm 2: pand  <xmm11=%xmm11,<xmm4=%xmm2
pand  %xmm11,%xmm2

# qhasm:       xmm5 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm5=int6464#4
# asm 2: pand  <xmm8=%xmm8,<xmm5=%xmm3
pand  %xmm8,%xmm3

# qhasm:       xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#14,<xmm6=int6464#6
# asm 2: pand  <xmm13=%xmm13,<xmm6=%xmm5
pand  %xmm13,%xmm5

# qhasm:       xmm7 |= xmm14
# asm 1: por   <xmm14=int6464#15,<xmm7=int6464#8
# asm 2: por   <xmm14=%xmm14,<xmm7=%xmm7
por   %xmm14,%xmm7

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm3=int6464#1
# asm 2: pxor  <xmm4=%xmm2,<xmm3=%xmm0
pxor  %xmm2,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#4,<xmm2=int6464#2
# asm 2: pxor  <xmm5=%xmm3,<xmm2=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#6,<xmm1=int6464#5
# asm 2: pxor  <xmm6=%xmm5,<xmm1=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm0 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm0=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm0=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 = xmm3
# asm 1: movdqa <xmm3=int6464#1,>xmm4=int6464#3
# asm 2: movdqa <xmm3=%xmm0,>xmm4=%xmm2
movdqa %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm4=int6464#3
# asm 2: pxor  <xmm2=%xmm1,<xmm4=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm3 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm3=int6464#1
# asm 2: pand  <xmm1=%xmm4,<xmm3=%xmm0
pand  %xmm4,%xmm0

# qhasm:       xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#7,>xmm6=int6464#4
# asm 2: movdqa <xmm0=%xmm6,>xmm6=%xmm3
movdqa %xmm6,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm3=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm7 = xmm4
# asm 1: movdqa <xmm4=int6464#3,>xmm7=int6464#6
# asm 2: movdqa <xmm4=%xmm2,>xmm7=%xmm5
movdqa %xmm2,%xmm5

# qhasm:       xmm7 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm7=int6464#6
# asm 2: pand  <xmm6=%xmm3,<xmm7=%xmm5
pand  %xmm3,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm7=int6464#6
# asm 2: pxor  <xmm2=%xmm1,<xmm7=%xmm5
pxor  %xmm1,%xmm5

# qhasm:       xmm5 = xmm1
# asm 1: movdqa <xmm1=int6464#5,>xmm5=int6464#8
# asm 2: movdqa <xmm1=%xmm4,>xmm5=%xmm7
movdqa %xmm4,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#2,<xmm3=int6464#1
# asm 2: pxor  <xmm2=%xmm1,<xmm3=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm5 &= xmm3
# asm 1: pand  <xmm3=int6464#1,<xmm5=int6464#8
# asm 2: pand  <xmm3=%xmm0,<xmm5=%xmm7
pand  %xmm0,%xmm7

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#7,<xmm5=int6464#8
# asm 2: pxor  <xmm0=%xmm6,<xmm5=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm1=int6464#5
# asm 2: pxor  <xmm5=%xmm7,<xmm1=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm2 = xmm6
# asm 1: movdqa <xmm6=int6464#4,>xmm2=int6464#1
# asm 2: movdqa <xmm6=%xmm3,>xmm2=%xmm0
movdqa %xmm3,%xmm0

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm2=int6464#1
# asm 2: pxor  <xmm5=%xmm7,<xmm2=%xmm0
pxor  %xmm7,%xmm0

# qhasm:       xmm2 &= xmm0
# asm 1: pand  <xmm0=int6464#7,<xmm2=int6464#1
# asm 2: pand  <xmm0=%xmm6,<xmm2=%xmm0
pand  %xmm6,%xmm0

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm1=int6464#5
# asm 2: pxor  <xmm2=%xmm0,<xmm1=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#1,<xmm6=int6464#4
# asm 2: pxor  <xmm2=%xmm0,<xmm6=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm6=int6464#4
# asm 2: pand  <xmm7=%xmm5,<xmm6=%xmm3
pand  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#3,<xmm6=int6464#4
# asm 2: pxor  <xmm4=%xmm2,<xmm6=%xmm3
pxor  %xmm2,%xmm3

# qhasm:         xmm4 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm4=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm4=%xmm0
movdqa %xmm14,%xmm0

# qhasm:         xmm0 = xmm13
# asm 1: movdqa <xmm13=int6464#14,>xmm0=int6464#2
# asm 2: movdqa <xmm13=%xmm13,>xmm0=%xmm1
movdqa %xmm13,%xmm1

# qhasm:           xmm2 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm2=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm2=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm14,<xmm2=%xmm2
pand  %xmm14,%xmm2

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm14 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm14=int6464#15
# asm 2: pand  <xmm6=%xmm3,<xmm14=%xmm14
pand  %xmm3,%xmm14

# qhasm:           xmm13 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm13=int6464#14
# asm 2: pand  <xmm7=%xmm5,<xmm13=%xmm13
pand  %xmm5,%xmm13

# qhasm:           xmm14 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm14=int6464#15
# asm 2: pxor  <xmm13=%xmm13,<xmm14=%xmm14
pxor  %xmm13,%xmm14

# qhasm:           xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#14
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm13
pxor  %xmm2,%xmm13

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm4=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm4=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#2
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm1
pxor  %xmm11,%xmm1

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm8
# asm 1: pand  <xmm8=int6464#9,<xmm2=int6464#3
# asm 2: pand  <xmm8=%xmm8,<xmm2=%xmm2
pand  %xmm8,%xmm2

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm8=int6464#9
# asm 2: pand  <xmm1=%xmm4,<xmm8=%xmm8
pand  %xmm4,%xmm8

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm11=int6464#12
# asm 2: pand  <xmm5=%xmm7,<xmm11=%xmm11
pand  %xmm7,%xmm11

# qhasm:           xmm8 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm8=int6464#9
# asm 2: pxor  <xmm11=%xmm11,<xmm8=%xmm8
pxor  %xmm11,%xmm8

# qhasm:           xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm11
pxor  %xmm2,%xmm11

# qhasm:         xmm14 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm4=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm4=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm1,<xmm13=%xmm13
pxor  %xmm1,%xmm13

# qhasm:         xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm1,<xmm11=%xmm11
pxor  %xmm1,%xmm11

# qhasm:         xmm4 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm4=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm4=%xmm0
movdqa %xmm15,%xmm0

# qhasm:         xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#2
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm1
movdqa %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm0
pxor  %xmm12,%xmm0

# qhasm:         xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#2
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm1
pxor  %xmm10,%xmm1

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm4
# asm 1: pand  <xmm4=int6464#1,<xmm3=int6464#3
# asm 2: pand  <xmm4=%xmm0,<xmm3=%xmm2
pand  %xmm0,%xmm2

# qhasm:           xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm4=int6464#1
# asm 2: pxor  <xmm0=%xmm1,<xmm4=%xmm0
pxor  %xmm1,%xmm0

# qhasm:           xmm4 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm4=int6464#1
# asm 2: pand  <xmm6=%xmm3,<xmm4=%xmm0
pand  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm0=int6464#2
# asm 2: pand  <xmm7=%xmm5,<xmm0=%xmm1
pand  %xmm5,%xmm1

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm0=int6464#2
# asm 2: pxor  <xmm4=%xmm0,<xmm0=%xmm1
pxor  %xmm0,%xmm1

# qhasm:           xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm4=int6464#1
# asm 2: pxor  <xmm3=%xmm2,<xmm4=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 = xmm5
# asm 1: movdqa <xmm5=int6464#8,>xmm2=int6464#3
# asm 2: movdqa <xmm5=%xmm7,>xmm2=%xmm2
movdqa %xmm7,%xmm2

# qhasm:           xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:           xmm2 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm12=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm12 &= xmm1
# asm 1: pand  <xmm1=int6464#5,<xmm12=int6464#13
# asm 2: pand  <xmm1=%xmm4,<xmm12=%xmm12
pand  %xmm4,%xmm12

# qhasm:           xmm10 &= xmm5
# asm 1: pand  <xmm5=int6464#8,<xmm10=int6464#11
# asm 2: pand  <xmm5=%xmm7,<xmm10=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm10=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:           xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm10
pxor  %xmm2,%xmm10

# qhasm:         xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#8,<xmm7=int6464#6
# asm 2: pxor  <xmm5=%xmm7,<xmm7=%xmm5
pxor  %xmm7,%xmm5

# qhasm:         xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#5,<xmm6=int6464#4
# asm 2: pxor  <xmm1=%xmm4,<xmm6=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 = xmm7
# asm 1: movdqa <xmm7=int6464#6,>xmm3=int6464#3
# asm 2: movdqa <xmm7=%xmm5,>xmm3=%xmm2
movdqa %xmm5,%xmm2

# qhasm:           xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#4,<xmm3=int6464#3
# asm 2: pxor  <xmm6=%xmm3,<xmm3=%xmm2
pxor  %xmm3,%xmm2

# qhasm:           xmm3 &= xmm15
# asm 1: pand  <xmm15=int6464#16,<xmm3=int6464#3
# asm 2: pand  <xmm15=%xmm15,<xmm3=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm15 &= xmm6
# asm 1: pand  <xmm6=int6464#4,<xmm15=int6464#16
# asm 2: pand  <xmm6=%xmm3,<xmm15=%xmm15
pand  %xmm3,%xmm15

# qhasm:           xmm9 &= xmm7
# asm 1: pand  <xmm7=int6464#6,<xmm9=int6464#10
# asm 2: pand  <xmm7=%xmm5,<xmm9=%xmm9
pand  %xmm5,%xmm9

# qhasm:           xmm15 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm15=int6464#16
# asm 2: pxor  <xmm9=%xmm9,<xmm15=%xmm15
pxor  %xmm9,%xmm15

# qhasm:           xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#3,<xmm9=int6464#10
# asm 2: pxor  <xmm3=%xmm2,<xmm9=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm4=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm4=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:         xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm1,<xmm9=%xmm9
pxor  %xmm1,%xmm9

# qhasm:         xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#2,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm1,<xmm10=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm8,<xmm15=%xmm15
pxor  %xmm8,%xmm15

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm9=int6464#10
# asm 2: pxor  <xmm14=%xmm14,<xmm9=%xmm9
pxor  %xmm14,%xmm9

# qhasm:       xmm12 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm12=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm12=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm14 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm14=int6464#15
# asm 2: pxor  <xmm8=%xmm8,<xmm14=%xmm14
pxor  %xmm8,%xmm14

# qhasm:       xmm8 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm8=int6464#9
# asm 2: pxor  <xmm9=%xmm9,<xmm8=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm9=int6464#10
# asm 2: pxor  <xmm13=%xmm13,<xmm9=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm13 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm13=int6464#14
# asm 2: pxor  <xmm10=%xmm10,<xmm13=%xmm13
pxor  %xmm10,%xmm13

# qhasm:       xmm12 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm12=int6464#13
# asm 2: pxor  <xmm13=%xmm13,<xmm12=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm10 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm11=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm11=int6464#12
# asm 2: pxor  <xmm13=%xmm13,<xmm11=%xmm11
pxor  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm14=int6464#15
# asm 2: pxor  <xmm11=%xmm11,<xmm14=%xmm14
pxor  %xmm11,%xmm14

# qhasm:   xmm8 ^= *(int128 *)(c + 1280)
# asm 1: pxor 1280(<c=int64#2),<xmm8=int6464#9
# asm 2: pxor 1280(<c=%rsi),<xmm8=%xmm8
pxor 1280(%rsi),%xmm8

# qhasm:   xmm9 ^= *(int128 *)(c + 1296)
# asm 1: pxor 1296(<c=int64#2),<xmm9=int6464#10
# asm 2: pxor 1296(<c=%rsi),<xmm9=%xmm9
pxor 1296(%rsi),%xmm9

# qhasm:   xmm12 ^= *(int128 *)(c + 1312)
# asm 1: pxor 1312(<c=int64#2),<xmm12=int6464#13
# asm 2: pxor 1312(<c=%rsi),<xmm12=%xmm12
pxor 1312(%rsi),%xmm12

# qhasm:   xmm14 ^= *(int128 *)(c + 1328)
# asm 1: pxor 1328(<c=int64#2),<xmm14=int6464#15
# asm 2: pxor 1328(<c=%rsi),<xmm14=%xmm14
pxor 1328(%rsi),%xmm14

# qhasm:   xmm11 ^= *(int128 *)(c + 1344)
# asm 1: pxor 1344(<c=int64#2),<xmm11=int6464#12
# asm 2: pxor 1344(<c=%rsi),<xmm11=%xmm11
pxor 1344(%rsi),%xmm11

# qhasm:   xmm15 ^= *(int128 *)(c + 1360)
# asm 1: pxor 1360(<c=int64#2),<xmm15=int6464#16
# asm 2: pxor 1360(<c=%rsi),<xmm15=%xmm15
pxor 1360(%rsi),%xmm15

# qhasm:   xmm10 ^= *(int128 *)(c + 1376)
# asm 1: pxor 1376(<c=int64#2),<xmm10=int6464#11
# asm 2: pxor 1376(<c=%rsi),<xmm10=%xmm10
pxor 1376(%rsi),%xmm10

# qhasm:   xmm13 ^= *(int128 *)(c + 1392)
# asm 1: pxor 1392(<c=int64#2),<xmm13=int6464#14
# asm 2: pxor 1392(<c=%rsi),<xmm13=%xmm13
pxor 1392(%rsi),%xmm13

# qhasm:     xmm0 = xmm10
# asm 1: movdqa <xmm10=int6464#11,>xmm0=int6464#1
# asm 2: movdqa <xmm10=%xmm10,>xmm0=%xmm0
movdqa %xmm10,%xmm0

# qhasm:     uint6464 xmm0 >>= 1
# asm 1: psrlq $1,<xmm0=int6464#1
# asm 2: psrlq $1,<xmm0=%xmm0
psrlq $1,%xmm0

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm0 &= BS0
# asm 1: pand  BS0,<xmm0=int6464#1
# asm 2: pand  BS0,<xmm0=%xmm0
pand  BS0,%xmm0

# qhasm:     xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm0,<xmm13=%xmm13
pxor  %xmm0,%xmm13

# qhasm:     uint6464 xmm0 <<= 1
# asm 1: psllq $1,<xmm0=int6464#1
# asm 2: psllq $1,<xmm0=%xmm0
psllq $1,%xmm0

# qhasm:     xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm10=%xmm10
pxor  %xmm0,%xmm10

# qhasm:     xmm0 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm0=int6464#1
# asm 2: movdqa <xmm11=%xmm11,>xmm0=%xmm0
movdqa %xmm11,%xmm0

# qhasm:     uint6464 xmm0 >>= 1
# asm 1: psrlq $1,<xmm0=int6464#1
# asm 2: psrlq $1,<xmm0=%xmm0
psrlq $1,%xmm0

# qhasm:     xmm0 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm0=int6464#1
# asm 2: pxor  <xmm15=%xmm15,<xmm0=%xmm0
pxor  %xmm15,%xmm0

# qhasm:     xmm0 &= BS0
# asm 1: pand  BS0,<xmm0=int6464#1
# asm 2: pand  BS0,<xmm0=%xmm0
pand  BS0,%xmm0

# qhasm:     xmm15 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm0=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:     uint6464 xmm0 <<= 1
# asm 1: psllq $1,<xmm0=int6464#1
# asm 2: psllq $1,<xmm0=%xmm0
psllq $1,%xmm0

# qhasm:     xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm0,<xmm11=%xmm11
pxor  %xmm0,%xmm11

# qhasm:     xmm0 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm0=int6464#1
# asm 2: movdqa <xmm12=%xmm12,>xmm0=%xmm0
movdqa %xmm12,%xmm0

# qhasm:     uint6464 xmm0 >>= 1
# asm 1: psrlq $1,<xmm0=int6464#1
# asm 2: psrlq $1,<xmm0=%xmm0
psrlq $1,%xmm0

# qhasm:     xmm0 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm0=int6464#1
# asm 2: pxor  <xmm14=%xmm14,<xmm0=%xmm0
pxor  %xmm14,%xmm0

# qhasm:     xmm0 &= BS0
# asm 1: pand  BS0,<xmm0=int6464#1
# asm 2: pand  BS0,<xmm0=%xmm0
pand  BS0,%xmm0

# qhasm:     xmm14 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm0=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:     uint6464 xmm0 <<= 1
# asm 1: psllq $1,<xmm0=int6464#1
# asm 2: psllq $1,<xmm0=%xmm0
psllq $1,%xmm0

# qhasm:     xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:     xmm0 = xmm8
# asm 1: movdqa <xmm8=int6464#9,>xmm0=int6464#1
# asm 2: movdqa <xmm8=%xmm8,>xmm0=%xmm0
movdqa %xmm8,%xmm0

# qhasm:     uint6464 xmm0 >>= 1
# asm 1: psrlq $1,<xmm0=int6464#1
# asm 2: psrlq $1,<xmm0=%xmm0
psrlq $1,%xmm0

# qhasm:     xmm0 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm0=int6464#1
# asm 2: pxor  <xmm9=%xmm9,<xmm0=%xmm0
pxor  %xmm9,%xmm0

# qhasm:     xmm0 &= BS0
# asm 1: pand  BS0,<xmm0=int6464#1
# asm 2: pand  BS0,<xmm0=%xmm0
pand  BS0,%xmm0

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     uint6464 xmm0 <<= 1
# asm 1: psllq $1,<xmm0=int6464#1
# asm 2: psllq $1,<xmm0=%xmm0
psllq $1,%xmm0

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm0 = xmm15
# asm 1: movdqa <xmm15=int6464#16,>xmm0=int6464#1
# asm 2: movdqa <xmm15=%xmm15,>xmm0=%xmm0
movdqa %xmm15,%xmm0

# qhasm:     uint6464 xmm0 >>= 2
# asm 1: psrlq $2,<xmm0=int6464#1
# asm 2: psrlq $2,<xmm0=%xmm0
psrlq $2,%xmm0

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm0 &= BS1
# asm 1: pand  BS1,<xmm0=int6464#1
# asm 2: pand  BS1,<xmm0=%xmm0
pand  BS1,%xmm0

# qhasm:     xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm0,<xmm13=%xmm13
pxor  %xmm0,%xmm13

# qhasm:     uint6464 xmm0 <<= 2
# asm 1: psllq $2,<xmm0=int6464#1
# asm 2: psllq $2,<xmm0=%xmm0
psllq $2,%xmm0

# qhasm:     xmm15 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm0=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:     xmm0 = xmm11
# asm 1: movdqa <xmm11=int6464#12,>xmm0=int6464#1
# asm 2: movdqa <xmm11=%xmm11,>xmm0=%xmm0
movdqa %xmm11,%xmm0

# qhasm:     uint6464 xmm0 >>= 2
# asm 1: psrlq $2,<xmm0=int6464#1
# asm 2: psrlq $2,<xmm0=%xmm0
psrlq $2,%xmm0

# qhasm:     xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#1
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm0
pxor  %xmm10,%xmm0

# qhasm:     xmm0 &= BS1
# asm 1: pand  BS1,<xmm0=int6464#1
# asm 2: pand  BS1,<xmm0=%xmm0
pand  BS1,%xmm0

# qhasm:     xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm10=%xmm10
pxor  %xmm0,%xmm10

# qhasm:     uint6464 xmm0 <<= 2
# asm 1: psllq $2,<xmm0=int6464#1
# asm 2: psllq $2,<xmm0=%xmm0
psllq $2,%xmm0

# qhasm:     xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm0,<xmm11=%xmm11
pxor  %xmm0,%xmm11

# qhasm:     xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#1
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm0
movdqa %xmm9,%xmm0

# qhasm:     uint6464 xmm0 >>= 2
# asm 1: psrlq $2,<xmm0=int6464#1
# asm 2: psrlq $2,<xmm0=%xmm0
psrlq $2,%xmm0

# qhasm:     xmm0 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm0=int6464#1
# asm 2: pxor  <xmm14=%xmm14,<xmm0=%xmm0
pxor  %xmm14,%xmm0

# qhasm:     xmm0 &= BS1
# asm 1: pand  BS1,<xmm0=int6464#1
# asm 2: pand  BS1,<xmm0=%xmm0
pand  BS1,%xmm0

# qhasm:     xmm14 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm0=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:     uint6464 xmm0 <<= 2
# asm 1: psllq $2,<xmm0=int6464#1
# asm 2: psllq $2,<xmm0=%xmm0
psllq $2,%xmm0

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm0 = xmm8
# asm 1: movdqa <xmm8=int6464#9,>xmm0=int6464#1
# asm 2: movdqa <xmm8=%xmm8,>xmm0=%xmm0
movdqa %xmm8,%xmm0

# qhasm:     uint6464 xmm0 >>= 2
# asm 1: psrlq $2,<xmm0=int6464#1
# asm 2: psrlq $2,<xmm0=%xmm0
psrlq $2,%xmm0

# qhasm:     xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm12,<xmm0=%xmm0
pxor  %xmm12,%xmm0

# qhasm:     xmm0 &= BS1
# asm 1: pand  BS1,<xmm0=int6464#1
# asm 2: pand  BS1,<xmm0=%xmm0
pand  BS1,%xmm0

# qhasm:     xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:     uint6464 xmm0 <<= 2
# asm 1: psllq $2,<xmm0=int6464#1
# asm 2: psllq $2,<xmm0=%xmm0
psllq $2,%xmm0

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm:     xmm0 = xmm14
# asm 1: movdqa <xmm14=int6464#15,>xmm0=int6464#1
# asm 2: movdqa <xmm14=%xmm14,>xmm0=%xmm0
movdqa %xmm14,%xmm0

# qhasm:     uint6464 xmm0 >>= 4
# asm 1: psrlq $4,<xmm0=int6464#1
# asm 2: psrlq $4,<xmm0=%xmm0
psrlq $4,%xmm0

# qhasm:     xmm0 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm0=int6464#1
# asm 2: pxor  <xmm13=%xmm13,<xmm0=%xmm0
pxor  %xmm13,%xmm0

# qhasm:     xmm0 &= BS2
# asm 1: pand  BS2,<xmm0=int6464#1
# asm 2: pand  BS2,<xmm0=%xmm0
pand  BS2,%xmm0

# qhasm:     xmm13 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm13=int6464#14
# asm 2: pxor  <xmm0=%xmm0,<xmm13=%xmm13
pxor  %xmm0,%xmm13

# qhasm:     uint6464 xmm0 <<= 4
# asm 1: psllq $4,<xmm0=int6464#1
# asm 2: psllq $4,<xmm0=%xmm0
psllq $4,%xmm0

# qhasm:     xmm14 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm14=int6464#15
# asm 2: pxor  <xmm0=%xmm0,<xmm14=%xmm14
pxor  %xmm0,%xmm14

# qhasm:     xmm0 = xmm12
# asm 1: movdqa <xmm12=int6464#13,>xmm0=int6464#1
# asm 2: movdqa <xmm12=%xmm12,>xmm0=%xmm0
movdqa %xmm12,%xmm0

# qhasm:     uint6464 xmm0 >>= 4
# asm 1: psrlq $4,<xmm0=int6464#1
# asm 2: psrlq $4,<xmm0=%xmm0
psrlq $4,%xmm0

# qhasm:     xmm0 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm0=int6464#1
# asm 2: pxor  <xmm10=%xmm10,<xmm0=%xmm0
pxor  %xmm10,%xmm0

# qhasm:     xmm0 &= BS2
# asm 1: pand  BS2,<xmm0=int6464#1
# asm 2: pand  BS2,<xmm0=%xmm0
pand  BS2,%xmm0

# qhasm:     xmm10 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm10=%xmm10
pxor  %xmm0,%xmm10

# qhasm:     uint6464 xmm0 <<= 4
# asm 1: psllq $4,<xmm0=int6464#1
# asm 2: psllq $4,<xmm0=%xmm0
psllq $4,%xmm0

# qhasm:     xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:     xmm0 = xmm9
# asm 1: movdqa <xmm9=int6464#10,>xmm0=int6464#1
# asm 2: movdqa <xmm9=%xmm9,>xmm0=%xmm0
movdqa %xmm9,%xmm0

# qhasm:     uint6464 xmm0 >>= 4
# asm 1: psrlq $4,<xmm0=int6464#1
# asm 2: psrlq $4,<xmm0=%xmm0
psrlq $4,%xmm0

# qhasm:     xmm0 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm0=int6464#1
# asm 2: pxor  <xmm15=%xmm15,<xmm0=%xmm0
pxor  %xmm15,%xmm0

# qhasm:     xmm0 &= BS2
# asm 1: pand  BS2,<xmm0=int6464#1
# asm 2: pand  BS2,<xmm0=%xmm0
pand  BS2,%xmm0

# qhasm:     xmm15 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm15=int6464#16
# asm 2: pxor  <xmm0=%xmm0,<xmm15=%xmm15
pxor  %xmm0,%xmm15

# qhasm:     uint6464 xmm0 <<= 4
# asm 1: psllq $4,<xmm0=int6464#1
# asm 2: psllq $4,<xmm0=%xmm0
psllq $4,%xmm0

# qhasm:     xmm9 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm9=int6464#10
# asm 2: pxor  <xmm0=%xmm0,<xmm9=%xmm9
pxor  %xmm0,%xmm9

# qhasm:     xmm0 = xmm8
# asm 1: movdqa <xmm8=int6464#9,>xmm0=int6464#1
# asm 2: movdqa <xmm8=%xmm8,>xmm0=%xmm0
movdqa %xmm8,%xmm0

# qhasm:     uint6464 xmm0 >>= 4
# asm 1: psrlq $4,<xmm0=int6464#1
# asm 2: psrlq $4,<xmm0=%xmm0
psrlq $4,%xmm0

# qhasm:     xmm0 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm0=int6464#1
# asm 2: pxor  <xmm11=%xmm11,<xmm0=%xmm0
pxor  %xmm11,%xmm0

# qhasm:     xmm0 &= BS2
# asm 1: pand  BS2,<xmm0=int6464#1
# asm 2: pand  BS2,<xmm0=%xmm0
pand  BS2,%xmm0

# qhasm:     xmm11 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm11=int6464#12
# asm 2: pxor  <xmm0=%xmm0,<xmm11=%xmm11
pxor  %xmm0,%xmm11

# qhasm:     uint6464 xmm0 <<= 4
# asm 1: psllq $4,<xmm0=int6464#1
# asm 2: psllq $4,<xmm0=%xmm0
psllq $4,%xmm0

# qhasm:     xmm8 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm8=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm8=%xmm8
pxor  %xmm0,%xmm8

# qhasm: unsigned<? =? len-128
# asm 1: cmp  $128,<len=int64#5
# asm 2: cmp  $128,<len=%r8
cmp  $128,%r8
# comment:fp stack unchanged by jump

# qhasm: goto partial if unsigned<
jb ._partial
# comment:fp stack unchanged by jump

# qhasm: goto full if =
je ._full

# qhasm: tmp = *(uint32 *)(c + 1420)
# asm 1: movl   1420(<c=int64#2),>tmp=int64#1d
# asm 2: movl   1420(<c=%rsi),>tmp=%edi
movl   1420(%rsi),%edi

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#1d
# asm 2: bswap <tmp=%edi
bswap %edi

# qhasm: tmp += 8
# asm 1: add  $8,<tmp=int64#1
# asm 2: add  $8,<tmp=%rdi
add  $8,%rdi

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#1d
# asm 2: bswap <tmp=%edi
bswap %edi

# qhasm: *(uint32 *)(c + 1420) = tmp
# asm 1: movl   <tmp=int64#1d,1420(<c=int64#2)
# asm 2: movl   <tmp=%edi,1420(<c=%rsi)
movl   %edi,1420(%rsi)

# qhasm: xmm8 ^= *(int128 *)(inp + 0)
# asm 1: pxor 0(<inp=int64#3),<xmm8=int6464#9
# asm 2: pxor 0(<inp=%rdx),<xmm8=%xmm8
pxor 0(%rdx),%xmm8

# qhasm: xmm9 ^= *(int128 *)(inp + 16)
# asm 1: pxor 16(<inp=int64#3),<xmm9=int6464#10
# asm 2: pxor 16(<inp=%rdx),<xmm9=%xmm9
pxor 16(%rdx),%xmm9

# qhasm: xmm12 ^= *(int128 *)(inp + 32)
# asm 1: pxor 32(<inp=int64#3),<xmm12=int6464#13
# asm 2: pxor 32(<inp=%rdx),<xmm12=%xmm12
pxor 32(%rdx),%xmm12

# qhasm: xmm14 ^= *(int128 *)(inp + 48)
# asm 1: pxor 48(<inp=int64#3),<xmm14=int6464#15
# asm 2: pxor 48(<inp=%rdx),<xmm14=%xmm14
pxor 48(%rdx),%xmm14

# qhasm: xmm11 ^= *(int128 *)(inp + 64)
# asm 1: pxor 64(<inp=int64#3),<xmm11=int6464#12
# asm 2: pxor 64(<inp=%rdx),<xmm11=%xmm11
pxor 64(%rdx),%xmm11

# qhasm: xmm15 ^= *(int128 *)(inp + 80)
# asm 1: pxor 80(<inp=int64#3),<xmm15=int6464#16
# asm 2: pxor 80(<inp=%rdx),<xmm15=%xmm15
pxor 80(%rdx),%xmm15

# qhasm: xmm10 ^= *(int128 *)(inp + 96)
# asm 1: pxor 96(<inp=int64#3),<xmm10=int6464#11
# asm 2: pxor 96(<inp=%rdx),<xmm10=%xmm10
pxor 96(%rdx),%xmm10

# qhasm: xmm13 ^= *(int128 *)(inp + 112)
# asm 1: pxor 112(<inp=int64#3),<xmm13=int6464#14
# asm 2: pxor 112(<inp=%rdx),<xmm13=%xmm13
pxor 112(%rdx),%xmm13

# qhasm: *(int128 *) (outp + 0) = xmm8
# asm 1: movdqa <xmm8=int6464#9,0(<outp=int64#4)
# asm 2: movdqa <xmm8=%xmm8,0(<outp=%rcx)
movdqa %xmm8,0(%rcx)

# qhasm: *(int128 *) (outp + 16) = xmm9
# asm 1: movdqa <xmm9=int6464#10,16(<outp=int64#4)
# asm 2: movdqa <xmm9=%xmm9,16(<outp=%rcx)
movdqa %xmm9,16(%rcx)

# qhasm: *(int128 *) (outp + 32) = xmm12
# asm 1: movdqa <xmm12=int6464#13,32(<outp=int64#4)
# asm 2: movdqa <xmm12=%xmm12,32(<outp=%rcx)
movdqa %xmm12,32(%rcx)

# qhasm: *(int128 *) (outp + 48) = xmm14
# asm 1: movdqa <xmm14=int6464#15,48(<outp=int64#4)
# asm 2: movdqa <xmm14=%xmm14,48(<outp=%rcx)
movdqa %xmm14,48(%rcx)

# qhasm: *(int128 *) (outp + 64) = xmm11
# asm 1: movdqa <xmm11=int6464#12,64(<outp=int64#4)
# asm 2: movdqa <xmm11=%xmm11,64(<outp=%rcx)
movdqa %xmm11,64(%rcx)

# qhasm: *(int128 *) (outp + 80) = xmm15
# asm 1: movdqa <xmm15=int6464#16,80(<outp=int64#4)
# asm 2: movdqa <xmm15=%xmm15,80(<outp=%rcx)
movdqa %xmm15,80(%rcx)

# qhasm: *(int128 *) (outp + 96) = xmm10
# asm 1: movdqa <xmm10=int6464#11,96(<outp=int64#4)
# asm 2: movdqa <xmm10=%xmm10,96(<outp=%rcx)
movdqa %xmm10,96(%rcx)

# qhasm: *(int128 *) (outp + 112) = xmm13
# asm 1: movdqa <xmm13=int6464#14,112(<outp=int64#4)
# asm 2: movdqa <xmm13=%xmm13,112(<outp=%rcx)
movdqa %xmm13,112(%rcx)

# qhasm: len -= 128
# asm 1: sub  $128,<len=int64#5
# asm 2: sub  $128,<len=%r8
sub  $128,%r8

# qhasm: inp += 128
# asm 1: add  $128,<inp=int64#3
# asm 2: add  $128,<inp=%rdx
add  $128,%rdx

# qhasm: outp += 128
# asm 1: add  $128,<outp=int64#4
# asm 2: add  $128,<outp=%rcx
add  $128,%rcx
# comment:fp stack unchanged by jump

# qhasm: goto enc_block
jmp ._enc_block

# qhasm: partial:
._partial:

# qhasm: lensav = len
# asm 1: mov  <len=int64#5,>lensav=int64#1
# asm 2: mov  <len=%r8,>lensav=%rdi
mov  %r8,%rdi

# qhasm: (uint32) len >>= 4
# asm 1: shr  $4,<len=int64#5d
# asm 2: shr  $4,<len=%r8d
shr  $4,%r8d

# qhasm: tmp = *(uint32 *)(c + 1420)
# asm 1: movl   1420(<c=int64#2),>tmp=int64#6d
# asm 2: movl   1420(<c=%rsi),>tmp=%r9d
movl   1420(%rsi),%r9d

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#6d
# asm 2: bswap <tmp=%r9d
bswap %r9d

# qhasm: tmp += len
# asm 1: add  <len=int64#5,<tmp=int64#6
# asm 2: add  <len=%r8,<tmp=%r9
add  %r8,%r9

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#6d
# asm 2: bswap <tmp=%r9d
bswap %r9d

# qhasm: *(uint32 *)(c + 1420) = tmp
# asm 1: movl   <tmp=int64#6d,1420(<c=int64#2)
# asm 2: movl   <tmp=%r9d,1420(<c=%rsi)
movl   %r9d,1420(%rsi)

# qhasm: blp = &bl
# asm 1: leaq <bl=stack1024#1,>blp=int64#2
# asm 2: leaq <bl=0(%rsp),>blp=%rsi
leaq 0(%rsp),%rsi

# qhasm: *(int128 *)(blp + 0) = xmm8
# asm 1: movdqa <xmm8=int6464#9,0(<blp=int64#2)
# asm 2: movdqa <xmm8=%xmm8,0(<blp=%rsi)
movdqa %xmm8,0(%rsi)

# qhasm: *(int128 *)(blp + 16) = xmm9
# asm 1: movdqa <xmm9=int6464#10,16(<blp=int64#2)
# asm 2: movdqa <xmm9=%xmm9,16(<blp=%rsi)
movdqa %xmm9,16(%rsi)

# qhasm: *(int128 *)(blp + 32) = xmm12
# asm 1: movdqa <xmm12=int6464#13,32(<blp=int64#2)
# asm 2: movdqa <xmm12=%xmm12,32(<blp=%rsi)
movdqa %xmm12,32(%rsi)

# qhasm: *(int128 *)(blp + 48) = xmm14
# asm 1: movdqa <xmm14=int6464#15,48(<blp=int64#2)
# asm 2: movdqa <xmm14=%xmm14,48(<blp=%rsi)
movdqa %xmm14,48(%rsi)

# qhasm: *(int128 *)(blp + 64) = xmm11
# asm 1: movdqa <xmm11=int6464#12,64(<blp=int64#2)
# asm 2: movdqa <xmm11=%xmm11,64(<blp=%rsi)
movdqa %xmm11,64(%rsi)

# qhasm: *(int128 *)(blp + 80) = xmm15
# asm 1: movdqa <xmm15=int6464#16,80(<blp=int64#2)
# asm 2: movdqa <xmm15=%xmm15,80(<blp=%rsi)
movdqa %xmm15,80(%rsi)

# qhasm: *(int128 *)(blp + 96) = xmm10
# asm 1: movdqa <xmm10=int6464#11,96(<blp=int64#2)
# asm 2: movdqa <xmm10=%xmm10,96(<blp=%rsi)
movdqa %xmm10,96(%rsi)

# qhasm: *(int128 *)(blp + 112) = xmm13
# asm 1: movdqa <xmm13=int6464#14,112(<blp=int64#2)
# asm 2: movdqa <xmm13=%xmm13,112(<blp=%rsi)
movdqa %xmm13,112(%rsi)

# qhasm: bytes:
._bytes:

# qhasm: =? lensav-0
# asm 1: cmp  $0,<lensav=int64#1
# asm 2: cmp  $0,<lensav=%rdi
cmp  $0,%rdi
# comment:fp stack unchanged by jump

# qhasm: goto end if =
je ._end

# qhasm: b = *(uint8 *)(blp + 0)
# asm 1: movzbq 0(<blp=int64#2),>b=int64#5
# asm 2: movzbq 0(<blp=%rsi),>b=%r8
movzbq 0(%rsi),%r8

# qhasm: (uint8) b ^= *(uint8 *)(inp + 0)
# asm 1: xorb 0(<inp=int64#3),<b=int64#5b
# asm 2: xorb 0(<inp=%rdx),<b=%r8b
xorb 0(%rdx),%r8b

# qhasm: *(uint8 *)(outp + 0) = b
# asm 1: movb   <b=int64#5b,0(<outp=int64#4)
# asm 2: movb   <b=%r8b,0(<outp=%rcx)
movb   %r8b,0(%rcx)

# qhasm: blp += 1
# asm 1: add  $1,<blp=int64#2
# asm 2: add  $1,<blp=%rsi
add  $1,%rsi

# qhasm: inp +=1
# asm 1: add  $1,<inp=int64#3
# asm 2: add  $1,<inp=%rdx
add  $1,%rdx

# qhasm: outp +=1
# asm 1: add  $1,<outp=int64#4
# asm 2: add  $1,<outp=%rcx
add  $1,%rcx

# qhasm: lensav -= 1
# asm 1: sub  $1,<lensav=int64#1
# asm 2: sub  $1,<lensav=%rdi
sub  $1,%rdi
# comment:fp stack unchanged by jump

# qhasm: goto bytes
jmp ._bytes

# qhasm: full:
._full:

# qhasm: tmp = *(uint32 *)(c + 1420)
# asm 1: movl   1420(<c=int64#2),>tmp=int64#1d
# asm 2: movl   1420(<c=%rsi),>tmp=%edi
movl   1420(%rsi),%edi

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#1d
# asm 2: bswap <tmp=%edi
bswap %edi

# qhasm: tmp += 8
# asm 1: add  $8,<tmp=int64#1
# asm 2: add  $8,<tmp=%rdi
add  $8,%rdi

# qhasm: (uint32) bswap tmp
# asm 1: bswap <tmp=int64#1d
# asm 2: bswap <tmp=%edi
bswap %edi

# qhasm: *(uint32 *)(c + 1420) = tmp
# asm 1: movl   <tmp=int64#1d,1420(<c=int64#2)
# asm 2: movl   <tmp=%edi,1420(<c=%rsi)
movl   %edi,1420(%rsi)

# qhasm: xmm8 ^= *(int128 *)(inp + 0)
# asm 1: pxor 0(<inp=int64#3),<xmm8=int6464#9
# asm 2: pxor 0(<inp=%rdx),<xmm8=%xmm8
pxor 0(%rdx),%xmm8

# qhasm: xmm9 ^= *(int128 *)(inp + 16)
# asm 1: pxor 16(<inp=int64#3),<xmm9=int6464#10
# asm 2: pxor 16(<inp=%rdx),<xmm9=%xmm9
pxor 16(%rdx),%xmm9

# qhasm: xmm12 ^= *(int128 *)(inp + 32)
# asm 1: pxor 32(<inp=int64#3),<xmm12=int6464#13
# asm 2: pxor 32(<inp=%rdx),<xmm12=%xmm12
pxor 32(%rdx),%xmm12

# qhasm: xmm14 ^= *(int128 *)(inp + 48)
# asm 1: pxor 48(<inp=int64#3),<xmm14=int6464#15
# asm 2: pxor 48(<inp=%rdx),<xmm14=%xmm14
pxor 48(%rdx),%xmm14

# qhasm: xmm11 ^= *(int128 *)(inp + 64)
# asm 1: pxor 64(<inp=int64#3),<xmm11=int6464#12
# asm 2: pxor 64(<inp=%rdx),<xmm11=%xmm11
pxor 64(%rdx),%xmm11

# qhasm: xmm15 ^= *(int128 *)(inp + 80)
# asm 1: pxor 80(<inp=int64#3),<xmm15=int6464#16
# asm 2: pxor 80(<inp=%rdx),<xmm15=%xmm15
pxor 80(%rdx),%xmm15

# qhasm: xmm10 ^= *(int128 *)(inp + 96)
# asm 1: pxor 96(<inp=int64#3),<xmm10=int6464#11
# asm 2: pxor 96(<inp=%rdx),<xmm10=%xmm10
pxor 96(%rdx),%xmm10

# qhasm: xmm13 ^= *(int128 *)(inp + 112)
# asm 1: pxor 112(<inp=int64#3),<xmm13=int6464#14
# asm 2: pxor 112(<inp=%rdx),<xmm13=%xmm13
pxor 112(%rdx),%xmm13

# qhasm: *(int128 *) (outp + 0) = xmm8
# asm 1: movdqa <xmm8=int6464#9,0(<outp=int64#4)
# asm 2: movdqa <xmm8=%xmm8,0(<outp=%rcx)
movdqa %xmm8,0(%rcx)

# qhasm: *(int128 *) (outp + 16) = xmm9
# asm 1: movdqa <xmm9=int6464#10,16(<outp=int64#4)
# asm 2: movdqa <xmm9=%xmm9,16(<outp=%rcx)
movdqa %xmm9,16(%rcx)

# qhasm: *(int128 *) (outp + 32) = xmm12
# asm 1: movdqa <xmm12=int6464#13,32(<outp=int64#4)
# asm 2: movdqa <xmm12=%xmm12,32(<outp=%rcx)
movdqa %xmm12,32(%rcx)

# qhasm: *(int128 *) (outp + 48) = xmm14
# asm 1: movdqa <xmm14=int6464#15,48(<outp=int64#4)
# asm 2: movdqa <xmm14=%xmm14,48(<outp=%rcx)
movdqa %xmm14,48(%rcx)

# qhasm: *(int128 *) (outp + 64) = xmm11
# asm 1: movdqa <xmm11=int6464#12,64(<outp=int64#4)
# asm 2: movdqa <xmm11=%xmm11,64(<outp=%rcx)
movdqa %xmm11,64(%rcx)

# qhasm: *(int128 *) (outp + 80) = xmm15
# asm 1: movdqa <xmm15=int6464#16,80(<outp=int64#4)
# asm 2: movdqa <xmm15=%xmm15,80(<outp=%rcx)
movdqa %xmm15,80(%rcx)

# qhasm: *(int128 *) (outp + 96) = xmm10
# asm 1: movdqa <xmm10=int6464#11,96(<outp=int64#4)
# asm 2: movdqa <xmm10=%xmm10,96(<outp=%rcx)
movdqa %xmm10,96(%rcx)

# qhasm: *(int128 *) (outp + 112) = xmm13
# asm 1: movdqa <xmm13=int6464#14,112(<outp=int64#4)
# asm 2: movdqa <xmm13=%xmm13,112(<outp=%rcx)
movdqa %xmm13,112(%rcx)
# comment:fp stack unchanged by fallthrough

# qhasm: end:
._end:

# qhasm: leave
add %r11,%rsp
mov %rdi,%rax
mov %rsi,%rdx
ret

# qhasm: int64 arg1

# qhasm: int64 arg2

# qhasm: input arg1

# qhasm: input arg2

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

# qhasm: int64 sboxp

# qhasm: int64 c

# qhasm: int64 k

# qhasm: int64 x0

# qhasm: int64 x1

# qhasm: int64 x2

# qhasm: int64 x3

# qhasm: int64 e

# qhasm: int64 q0

# qhasm: int64 q1

# qhasm: int64 q2

# qhasm: int64 q3

# qhasm: int6464 xmm0

# qhasm: int6464 xmm1

# qhasm: int6464 xmm2

# qhasm: int6464 xmm3

# qhasm: int6464 xmm4

# qhasm: int6464 xmm5

# qhasm: int6464 xmm6

# qhasm: int6464 xmm7

# qhasm: int6464 xmm8

# qhasm: int6464 xmm9

# qhasm: int6464 xmm10

# qhasm: int6464 xmm11

# qhasm: int6464 xmm12

# qhasm: int6464 xmm13

# qhasm: int6464 xmm14

# qhasm: int6464 xmm15

# qhasm: int6464 t

# qhasm: enter ECRYPT_keysetup
.text
.p2align 5
.globl _ECRYPT_keysetup
.globl ECRYPT_keysetup
_ECRYPT_keysetup:
ECRYPT_keysetup:
mov %rsp,%r11
and $31,%r11
add $0,%r11
sub %r11,%rsp

# qhasm: c = arg1
# asm 1: mov  <arg1=int64#1,>c=int64#1
# asm 2: mov  <arg1=%rdi,>c=%rdi
mov  %rdi,%rdi

# qhasm: k = arg2
# asm 1: mov  <arg2=int64#2,>k=int64#2
# asm 2: mov  <arg2=%rsi,>k=%rsi
mov  %rsi,%rsi

# qhasm:   xmm0 = *(int128 *) (k + 0)
# asm 1: movdqa 0(<k=int64#2),>xmm0=int6464#1
# asm 2: movdqa 0(<k=%rsi),>xmm0=%xmm0
movdqa 0(%rsi),%xmm0

# qhasm:   shuffle bytes of xmm0 by M0
# asm 1: pshufb M0,<xmm0=int6464#1
# asm 2: pshufb M0,<xmm0=%xmm0
pshufb M0,%xmm0

# qhasm:   xmm1 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm1=int6464#2
# asm 2: movdqa <xmm0=%xmm0,>xmm1=%xmm1
movdqa %xmm0,%xmm1

# qhasm:   xmm2 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm2=int6464#3
# asm 2: movdqa <xmm0=%xmm0,>xmm2=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   xmm3 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm3=int6464#4
# asm 2: movdqa <xmm0=%xmm0,>xmm3=%xmm3
movdqa %xmm0,%xmm3

# qhasm:   xmm4 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm4=int6464#5
# asm 2: movdqa <xmm0=%xmm0,>xmm4=%xmm4
movdqa %xmm0,%xmm4

# qhasm:   xmm5 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm5=int6464#6
# asm 2: movdqa <xmm0=%xmm0,>xmm5=%xmm5
movdqa %xmm0,%xmm5

# qhasm:   xmm6 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm6=int6464#7
# asm 2: movdqa <xmm0=%xmm0,>xmm6=%xmm6
movdqa %xmm0,%xmm6

# qhasm:   xmm7 = xmm0
# asm 1: movdqa <xmm0=int6464#1,>xmm7=int6464#8
# asm 2: movdqa <xmm0=%xmm0,>xmm7=%xmm7
movdqa %xmm0,%xmm7

# qhasm:       t = xmm6
# asm 1: movdqa <xmm6=int6464#7,>t=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>t=%xmm8
movdqa %xmm6,%xmm8

# qhasm:       uint6464 t >>= 1
# asm 1: psrlq $1,<t=int6464#9
# asm 2: psrlq $1,<t=%xmm8
psrlq $1,%xmm8

# qhasm:       t ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<t=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<t=%xmm8
pxor  %xmm7,%xmm8

# qhasm:       t &= BS0
# asm 1: pand  BS0,<t=int6464#9
# asm 2: pand  BS0,<t=%xmm8
pand  BS0,%xmm8

# qhasm:       xmm7 ^= t
# asm 1: pxor  <t=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <t=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:       uint6464 t <<= 1
# asm 1: psllq $1,<t=int6464#9
# asm 2: psllq $1,<t=%xmm8
psllq $1,%xmm8

# qhasm:       xmm6 ^= t
# asm 1: pxor  <t=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <t=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:       t = xmm4
# asm 1: movdqa <xmm4=int6464#5,>t=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>t=%xmm8
movdqa %xmm4,%xmm8

# qhasm:       uint6464 t >>= 1
# asm 1: psrlq $1,<t=int6464#9
# asm 2: psrlq $1,<t=%xmm8
psrlq $1,%xmm8

# qhasm:       t ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<t=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<t=%xmm8
pxor  %xmm5,%xmm8

# qhasm:       t &= BS0
# asm 1: pand  BS0,<t=int6464#9
# asm 2: pand  BS0,<t=%xmm8
pand  BS0,%xmm8

# qhasm:       xmm5 ^= t
# asm 1: pxor  <t=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <t=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:       uint6464 t <<= 1
# asm 1: psllq $1,<t=int6464#9
# asm 2: psllq $1,<t=%xmm8
psllq $1,%xmm8

# qhasm:       xmm4 ^= t
# asm 1: pxor  <t=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <t=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       t = xmm2
# asm 1: movdqa <xmm2=int6464#3,>t=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>t=%xmm8
movdqa %xmm2,%xmm8

# qhasm:       uint6464 t >>= 1
# asm 1: psrlq $1,<t=int6464#9
# asm 2: psrlq $1,<t=%xmm8
psrlq $1,%xmm8

# qhasm:       t ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<t=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<t=%xmm8
pxor  %xmm3,%xmm8

# qhasm:       t &= BS0
# asm 1: pand  BS0,<t=int6464#9
# asm 2: pand  BS0,<t=%xmm8
pand  BS0,%xmm8

# qhasm:       xmm3 ^= t
# asm 1: pxor  <t=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <t=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:       uint6464 t <<= 1
# asm 1: psllq $1,<t=int6464#9
# asm 2: psllq $1,<t=%xmm8
psllq $1,%xmm8

# qhasm:       xmm2 ^= t
# asm 1: pxor  <t=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <t=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       t = xmm0
# asm 1: movdqa <xmm0=int6464#1,>t=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>t=%xmm8
movdqa %xmm0,%xmm8

# qhasm:       uint6464 t >>= 1
# asm 1: psrlq $1,<t=int6464#9
# asm 2: psrlq $1,<t=%xmm8
psrlq $1,%xmm8

# qhasm:       t ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<t=int6464#9
# asm 2: pxor  <xmm1=%xmm1,<t=%xmm8
pxor  %xmm1,%xmm8

# qhasm:       t &= BS0
# asm 1: pand  BS0,<t=int6464#9
# asm 2: pand  BS0,<t=%xmm8
pand  BS0,%xmm8

# qhasm:       xmm1 ^= t
# asm 1: pxor  <t=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <t=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:       uint6464 t <<= 1
# asm 1: psllq $1,<t=int6464#9
# asm 2: psllq $1,<t=%xmm8
psllq $1,%xmm8

# qhasm:       xmm0 ^= t
# asm 1: pxor  <t=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <t=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:       t = xmm5
# asm 1: movdqa <xmm5=int6464#6,>t=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>t=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       uint6464 t >>= 2
# asm 1: psrlq $2,<t=int6464#9
# asm 2: psrlq $2,<t=%xmm8
psrlq $2,%xmm8

# qhasm:       t ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<t=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<t=%xmm8
pxor  %xmm7,%xmm8

# qhasm:       t &= BS1
# asm 1: pand  BS1,<t=int6464#9
# asm 2: pand  BS1,<t=%xmm8
pand  BS1,%xmm8

# qhasm:       xmm7 ^= t
# asm 1: pxor  <t=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <t=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:       uint6464 t <<= 2
# asm 1: psllq $2,<t=int6464#9
# asm 2: psllq $2,<t=%xmm8
psllq $2,%xmm8

# qhasm:       xmm5 ^= t
# asm 1: pxor  <t=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <t=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:       t = xmm4
# asm 1: movdqa <xmm4=int6464#5,>t=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>t=%xmm8
movdqa %xmm4,%xmm8

# qhasm:       uint6464 t >>= 2
# asm 1: psrlq $2,<t=int6464#9
# asm 2: psrlq $2,<t=%xmm8
psrlq $2,%xmm8

# qhasm:       t ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<t=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<t=%xmm8
pxor  %xmm6,%xmm8

# qhasm:       t &= BS1
# asm 1: pand  BS1,<t=int6464#9
# asm 2: pand  BS1,<t=%xmm8
pand  BS1,%xmm8

# qhasm:       xmm6 ^= t
# asm 1: pxor  <t=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <t=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:       uint6464 t <<= 2
# asm 1: psllq $2,<t=int6464#9
# asm 2: psllq $2,<t=%xmm8
psllq $2,%xmm8

# qhasm:       xmm4 ^= t
# asm 1: pxor  <t=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <t=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       t = xmm1
# asm 1: movdqa <xmm1=int6464#2,>t=int6464#9
# asm 2: movdqa <xmm1=%xmm1,>t=%xmm8
movdqa %xmm1,%xmm8

# qhasm:       uint6464 t >>= 2
# asm 1: psrlq $2,<t=int6464#9
# asm 2: psrlq $2,<t=%xmm8
psrlq $2,%xmm8

# qhasm:       t ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<t=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<t=%xmm8
pxor  %xmm3,%xmm8

# qhasm:       t &= BS1
# asm 1: pand  BS1,<t=int6464#9
# asm 2: pand  BS1,<t=%xmm8
pand  BS1,%xmm8

# qhasm:       xmm3 ^= t
# asm 1: pxor  <t=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <t=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:       uint6464 t <<= 2
# asm 1: psllq $2,<t=int6464#9
# asm 2: psllq $2,<t=%xmm8
psllq $2,%xmm8

# qhasm:       xmm1 ^= t
# asm 1: pxor  <t=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <t=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:       t = xmm0
# asm 1: movdqa <xmm0=int6464#1,>t=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>t=%xmm8
movdqa %xmm0,%xmm8

# qhasm:       uint6464 t >>= 2
# asm 1: psrlq $2,<t=int6464#9
# asm 2: psrlq $2,<t=%xmm8
psrlq $2,%xmm8

# qhasm:       t ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<t=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<t=%xmm8
pxor  %xmm2,%xmm8

# qhasm:       t &= BS1
# asm 1: pand  BS1,<t=int6464#9
# asm 2: pand  BS1,<t=%xmm8
pand  BS1,%xmm8

# qhasm:       xmm2 ^= t
# asm 1: pxor  <t=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <t=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       uint6464 t <<= 2
# asm 1: psllq $2,<t=int6464#9
# asm 2: psllq $2,<t=%xmm8
psllq $2,%xmm8

# qhasm:       xmm0 ^= t
# asm 1: pxor  <t=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <t=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:       t = xmm3
# asm 1: movdqa <xmm3=int6464#4,>t=int6464#9
# asm 2: movdqa <xmm3=%xmm3,>t=%xmm8
movdqa %xmm3,%xmm8

# qhasm:       uint6464 t >>= 4
# asm 1: psrlq $4,<t=int6464#9
# asm 2: psrlq $4,<t=%xmm8
psrlq $4,%xmm8

# qhasm:       t ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<t=int6464#9
# asm 2: pxor  <xmm7=%xmm7,<t=%xmm8
pxor  %xmm7,%xmm8

# qhasm:       t &= BS2
# asm 1: pand  BS2,<t=int6464#9
# asm 2: pand  BS2,<t=%xmm8
pand  BS2,%xmm8

# qhasm:       xmm7 ^= t
# asm 1: pxor  <t=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <t=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:       uint6464 t <<= 4
# asm 1: psllq $4,<t=int6464#9
# asm 2: psllq $4,<t=%xmm8
psllq $4,%xmm8

# qhasm:       xmm3 ^= t
# asm 1: pxor  <t=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <t=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:       t = xmm2
# asm 1: movdqa <xmm2=int6464#3,>t=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>t=%xmm8
movdqa %xmm2,%xmm8

# qhasm:       uint6464 t >>= 4
# asm 1: psrlq $4,<t=int6464#9
# asm 2: psrlq $4,<t=%xmm8
psrlq $4,%xmm8

# qhasm:       t ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<t=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<t=%xmm8
pxor  %xmm6,%xmm8

# qhasm:       t &= BS2
# asm 1: pand  BS2,<t=int6464#9
# asm 2: pand  BS2,<t=%xmm8
pand  BS2,%xmm8

# qhasm:       xmm6 ^= t
# asm 1: pxor  <t=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <t=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:       uint6464 t <<= 4
# asm 1: psllq $4,<t=int6464#9
# asm 2: psllq $4,<t=%xmm8
psllq $4,%xmm8

# qhasm:       xmm2 ^= t
# asm 1: pxor  <t=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <t=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:       t = xmm1
# asm 1: movdqa <xmm1=int6464#2,>t=int6464#9
# asm 2: movdqa <xmm1=%xmm1,>t=%xmm8
movdqa %xmm1,%xmm8

# qhasm:       uint6464 t >>= 4
# asm 1: psrlq $4,<t=int6464#9
# asm 2: psrlq $4,<t=%xmm8
psrlq $4,%xmm8

# qhasm:       t ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<t=int6464#9
# asm 2: pxor  <xmm5=%xmm5,<t=%xmm8
pxor  %xmm5,%xmm8

# qhasm:       t &= BS2
# asm 1: pand  BS2,<t=int6464#9
# asm 2: pand  BS2,<t=%xmm8
pand  BS2,%xmm8

# qhasm:       xmm5 ^= t
# asm 1: pxor  <t=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <t=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:       uint6464 t <<= 4
# asm 1: psllq $4,<t=int6464#9
# asm 2: psllq $4,<t=%xmm8
psllq $4,%xmm8

# qhasm:       xmm1 ^= t
# asm 1: pxor  <t=int6464#9,<xmm1=int6464#2
# asm 2: pxor  <t=%xmm8,<xmm1=%xmm1
pxor  %xmm8,%xmm1

# qhasm:       t = xmm0
# asm 1: movdqa <xmm0=int6464#1,>t=int6464#9
# asm 2: movdqa <xmm0=%xmm0,>t=%xmm8
movdqa %xmm0,%xmm8

# qhasm:       uint6464 t >>= 4
# asm 1: psrlq $4,<t=int6464#9
# asm 2: psrlq $4,<t=%xmm8
psrlq $4,%xmm8

# qhasm:       t ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<t=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<t=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       t &= BS2
# asm 1: pand  BS2,<t=int6464#9
# asm 2: pand  BS2,<t=%xmm8
pand  BS2,%xmm8

# qhasm:       xmm4 ^= t
# asm 1: pxor  <t=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <t=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:       uint6464 t <<= 4
# asm 1: psllq $4,<t=int6464#9
# asm 2: psllq $4,<t=%xmm8
psllq $4,%xmm8

# qhasm:       xmm0 ^= t
# asm 1: pxor  <t=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <t=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   *(int128 *) (c + 0) = xmm0
# asm 1: movdqa <xmm0=int6464#1,0(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,0(<c=%rdi)
movdqa %xmm0,0(%rdi)

# qhasm:   *(int128 *) (c + 16) = xmm1
# asm 1: movdqa <xmm1=int6464#2,16(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,16(<c=%rdi)
movdqa %xmm1,16(%rdi)

# qhasm:   *(int128 *) (c + 32) = xmm2
# asm 1: movdqa <xmm2=int6464#3,32(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,32(<c=%rdi)
movdqa %xmm2,32(%rdi)

# qhasm:   *(int128 *) (c + 48) = xmm3
# asm 1: movdqa <xmm3=int6464#4,48(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,48(<c=%rdi)
movdqa %xmm3,48(%rdi)

# qhasm:   *(int128 *) (c + 64) = xmm4
# asm 1: movdqa <xmm4=int6464#5,64(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,64(<c=%rdi)
movdqa %xmm4,64(%rdi)

# qhasm:   *(int128 *) (c + 80) = xmm5
# asm 1: movdqa <xmm5=int6464#6,80(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,80(<c=%rdi)
movdqa %xmm5,80(%rdi)

# qhasm:   *(int128 *) (c + 96) = xmm6
# asm 1: movdqa <xmm6=int6464#7,96(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,96(<c=%rdi)
movdqa %xmm6,96(%rdi)

# qhasm:   *(int128 *) (c + 112) = xmm7
# asm 1: movdqa <xmm7=int6464#8,112(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,112(<c=%rdi)
movdqa %xmm7,112(%rdi)

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:   xmm0 ^= RCON
# asm 1: pxor  RCON,<xmm0=int6464#1
# asm 2: pxor  RCON,<xmm0=%xmm0
pxor  RCON,%xmm0

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   xmm8 = *(int128 *)(c + 0)
# asm 1: movdqa 0(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 0(<c=%rdi),>xmm8=%xmm8
movdqa 0(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 16)
# asm 1: movdqa 16(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 16(<c=%rdi),>xmm9=%xmm9
movdqa 16(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 32)
# asm 1: movdqa 32(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 32(<c=%rdi),>xmm10=%xmm10
movdqa 32(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 48)
# asm 1: movdqa 48(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 48(<c=%rdi),>xmm11=%xmm11
movdqa 48(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 64)
# asm 1: movdqa 64(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 64(<c=%rdi),>xmm12=%xmm12
movdqa 64(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 80)
# asm 1: movdqa 80(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 80(<c=%rdi),>xmm13=%xmm13
movdqa 80(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 96)
# asm 1: movdqa 96(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 96(<c=%rdi),>xmm14=%xmm14
movdqa 96(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 112)
# asm 1: movdqa 112(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 112(<c=%rdi),>xmm15=%xmm15
movdqa 112(%rdi),%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   *(int128 *)(c + 128) = xmm0
# asm 1: movdqa <xmm0=int6464#1,128(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,128(<c=%rdi)
movdqa %xmm0,128(%rdi)

# qhasm:   *(int128 *)(c + 144) = xmm1
# asm 1: movdqa <xmm1=int6464#2,144(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,144(<c=%rdi)
movdqa %xmm1,144(%rdi)

# qhasm:   *(int128 *)(c + 160) = xmm4
# asm 1: movdqa <xmm4=int6464#5,160(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,160(<c=%rdi)
movdqa %xmm4,160(%rdi)

# qhasm:   *(int128 *)(c + 176) = xmm6
# asm 1: movdqa <xmm6=int6464#7,176(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,176(<c=%rdi)
movdqa %xmm6,176(%rdi)

# qhasm:   *(int128 *)(c + 192) = xmm3
# asm 1: movdqa <xmm3=int6464#4,192(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,192(<c=%rdi)
movdqa %xmm3,192(%rdi)

# qhasm:   *(int128 *)(c + 208) = xmm7
# asm 1: movdqa <xmm7=int6464#8,208(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,208(<c=%rdi)
movdqa %xmm7,208(%rdi)

# qhasm:   *(int128 *)(c + 224) = xmm2
# asm 1: movdqa <xmm2=int6464#3,224(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,224(<c=%rdi)
movdqa %xmm2,224(%rdi)

# qhasm:   *(int128 *)(c + 240) = xmm5
# asm 1: movdqa <xmm5=int6464#6,240(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,240(<c=%rdi)
movdqa %xmm5,240(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm7 ^= ONE
# asm 1: pxor  ONE,<xmm7=int6464#8
# asm 2: pxor  ONE,<xmm7=%xmm7
pxor  ONE,%xmm7

# qhasm:   xmm2 ^= ONE
# asm 1: pxor  ONE,<xmm2=int6464#3
# asm 2: pxor  ONE,<xmm2=%xmm2
pxor  ONE,%xmm2

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm7=int6464#8
# asm 2: pxor  <xmm2=%xmm2,<xmm7=%xmm7
pxor  %xmm2,%xmm7

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm1,<xmm4=%xmm4
pxor  %xmm1,%xmm4

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm2 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm4=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm5 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm5=int6464#6
# asm 2: pxor  <xmm7=%xmm7,<xmm5=%xmm5
pxor  %xmm7,%xmm5

# qhasm:       xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm6=int6464#7
# asm 2: pxor  <xmm1=%xmm1,<xmm6=%xmm6
pxor  %xmm1,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm11 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm11=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm11=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm9=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm9=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#13
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm12
movdqa %xmm2,%xmm12

# qhasm:       xmm11 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm11=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm11=%xmm8
pxor  %xmm3,%xmm8

# qhasm:       xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm9
pxor  %xmm4,%xmm9

# qhasm:       xmm9 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm9=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm9=%xmm10
pxor  %xmm6,%xmm10

# qhasm:       xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#12
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm11
pxor  %xmm3,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#11
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm10
movdqa %xmm6,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm13=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm13=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#12
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm11
movdqa %xmm7,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm11
pxor  %xmm2,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#11
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm10
movdqa %xmm4,%xmm10

# qhasm:       xmm13 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm13=int6464#12
# asm 2: movdqa <xmm3=%xmm3,>xmm13=%xmm11
movdqa %xmm3,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm15=int6464#16
# asm 2: movdqa <xmm5=%xmm5,>xmm15=%xmm15
movdqa %xmm5,%xmm15

# qhasm:       xmm12 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm12=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm12=%xmm10
pand  %xmm6,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm14=int6464#14
# asm 2: pand  <xmm7=%xmm7,<xmm14=%xmm13
pand  %xmm7,%xmm13

# qhasm:       xmm15 |= xmm2
# asm 1: por   <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: por   <xmm2=%xmm2,<xmm15=%xmm15
por   %xmm2,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm8
movdqa %xmm2,%xmm8

# qhasm:         xmm8 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm8=int6464#10
# asm 2: movdqa <xmm7=%xmm7,>xmm8=%xmm9
movdqa %xmm7,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm10=%xmm10
pand  %xmm2,%xmm10

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm11,<xmm2=%xmm2
pand  %xmm11,%xmm2

# qhasm:           xmm7 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm7=int6464#8
# asm 2: pand  <xmm15=%xmm13,<xmm7=%xmm7
pand  %xmm13,%xmm7

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm9
pxor  %xmm6,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm6=int6464#7
# asm 2: pand  <xmm13=%xmm15,<xmm6=%xmm6
pand  %xmm15,%xmm6

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:         xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm9,<xmm7=%xmm7
pxor  %xmm9,%xmm7

# qhasm:         xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm9,<xmm6=%xmm6
pxor  %xmm9,%xmm6

# qhasm:         xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm8
movdqa %xmm5,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm8
pxor  %xmm3,%xmm8

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm9
pxor  %xmm4,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm10=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm10=%xmm10
pand  %xmm3,%xmm10

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm3=int6464#4
# asm 2: pand  <xmm9=%xmm12,<xmm3=%xmm3
pand  %xmm12,%xmm3

# qhasm:           xmm4 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm4=int6464#5
# asm 2: pand  <xmm13=%xmm15,<xmm4=%xmm4
pand  %xmm15,%xmm4

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm11=int6464#11
# asm 2: pand  <xmm5=%xmm5,<xmm11=%xmm10
pand  %xmm5,%xmm10

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm5 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm5=int6464#6
# asm 2: pand  <xmm14=%xmm11,<xmm5=%xmm5
pand  %xmm11,%xmm5

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm12=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:         xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm9,<xmm4=%xmm4
pxor  %xmm9,%xmm4

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm1=int6464#2
# asm 2: pxor  <xmm2=%xmm2,<xmm1=%xmm1
pxor  %xmm2,%xmm1

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm2 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm2=int6464#3
# asm 2: pxor  <xmm0=%xmm0,<xmm2=%xmm2
pxor  %xmm0,%xmm2

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm7 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pxor  <xmm4=%xmm4,<xmm7=%xmm7
pxor  %xmm4,%xmm7

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm4=int6464#5
# asm 2: pxor  <xmm6=%xmm6,<xmm4=%xmm4
pxor  %xmm6,%xmm4

# qhasm:       xmm6 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm6=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm6=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:   xmm1 ^= RCON
# asm 1: pxor  RCON,<xmm1=int6464#2
# asm 2: pxor  RCON,<xmm1=%xmm1
pxor  RCON,%xmm1

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   xmm8 = *(int128 *)(c + 128)
# asm 1: movdqa 128(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 128(<c=%rdi),>xmm8=%xmm8
movdqa 128(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 144)
# asm 1: movdqa 144(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 144(<c=%rdi),>xmm9=%xmm9
movdqa 144(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 160)
# asm 1: movdqa 160(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 160(<c=%rdi),>xmm10=%xmm10
movdqa 160(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 176)
# asm 1: movdqa 176(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 176(<c=%rdi),>xmm11=%xmm11
movdqa 176(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 192)
# asm 1: movdqa 192(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 192(<c=%rdi),>xmm12=%xmm12
movdqa 192(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 208)
# asm 1: movdqa 208(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 208(<c=%rdi),>xmm13=%xmm13
movdqa 208(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 224)
# asm 1: movdqa 224(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 224(<c=%rdi),>xmm14=%xmm14
movdqa 224(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 240)
# asm 1: movdqa 240(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 240(<c=%rdi),>xmm15=%xmm15
movdqa 240(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   *(int128 *)(c + 256) = xmm0
# asm 1: movdqa <xmm0=int6464#1,256(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,256(<c=%rdi)
movdqa %xmm0,256(%rdi)

# qhasm:   *(int128 *)(c + 272) = xmm1
# asm 1: movdqa <xmm1=int6464#2,272(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,272(<c=%rdi)
movdqa %xmm1,272(%rdi)

# qhasm:   *(int128 *)(c + 288) = xmm3
# asm 1: movdqa <xmm3=int6464#4,288(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,288(<c=%rdi)
movdqa %xmm3,288(%rdi)

# qhasm:   *(int128 *)(c + 304) = xmm2
# asm 1: movdqa <xmm2=int6464#3,304(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,304(<c=%rdi)
movdqa %xmm2,304(%rdi)

# qhasm:   *(int128 *)(c + 320) = xmm6
# asm 1: movdqa <xmm6=int6464#7,320(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,320(<c=%rdi)
movdqa %xmm6,320(%rdi)

# qhasm:   *(int128 *)(c + 336) = xmm5
# asm 1: movdqa <xmm5=int6464#6,336(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,336(<c=%rdi)
movdqa %xmm5,336(%rdi)

# qhasm:   *(int128 *)(c + 352) = xmm4
# asm 1: movdqa <xmm4=int6464#5,352(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,352(<c=%rdi)
movdqa %xmm4,352(%rdi)

# qhasm:   *(int128 *)(c + 368) = xmm7
# asm 1: movdqa <xmm7=int6464#8,368(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,368(<c=%rdi)
movdqa %xmm7,368(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm5 ^= ONE
# asm 1: pxor  ONE,<xmm5=int6464#6
# asm 2: pxor  ONE,<xmm5=%xmm5
pxor  ONE,%xmm5

# qhasm:   xmm4 ^= ONE
# asm 1: pxor  ONE,<xmm4=int6464#5
# asm 2: pxor  ONE,<xmm4=%xmm4
pxor  ONE,%xmm4

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:       xmm5 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm5=int6464#6
# asm 2: pxor  <xmm4=%xmm4,<xmm5=%xmm5
pxor  %xmm4,%xmm5

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm4=int6464#5
# asm 2: pxor  <xmm3=%xmm3,<xmm4=%xmm4
pxor  %xmm3,%xmm4

# qhasm:       xmm2 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm2=int6464#3
# asm 2: pxor  <xmm0=%xmm0,<xmm2=%xmm2
pxor  %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm13=int6464#12
# asm 2: movdqa <xmm3=%xmm3,>xmm13=%xmm11
movdqa %xmm3,%xmm11

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#13
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm12
movdqa %xmm4,%xmm12

# qhasm:       xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm8
pxor  %xmm6,%xmm8

# qhasm:       xmm10 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm10=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm10=%xmm9
pxor  %xmm3,%xmm9

# qhasm:       xmm9 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm9=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm9=%xmm10
pxor  %xmm2,%xmm10

# qhasm:       xmm13 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm13=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm13=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm13 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm13=int6464#12
# asm 2: movdqa <xmm6=%xmm6,>xmm13=%xmm11
movdqa %xmm6,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm12=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm12=%xmm10
pand  %xmm2,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm15=int6464#16
# asm 2: por   <xmm4=%xmm4,<xmm15=%xmm15
por   %xmm4,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm8
movdqa %xmm4,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:           xmm4 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm4=int6464#5
# asm 2: pand  <xmm14=%xmm11,<xmm4=%xmm4
pand  %xmm11,%xmm4

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm0=int6464#1
# asm 2: pxor  <xmm2=%xmm2,<xmm0=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm0 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm0=int6464#1
# asm 2: pxor  <xmm2=%xmm2,<xmm0=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm8
pxor  %xmm6,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:           xmm6 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm6=int6464#7
# asm 2: pand  <xmm9=%xmm12,<xmm6=%xmm6
pand  %xmm12,%xmm6

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm1=int6464#2
# asm 2: pxor  <xmm4=%xmm4,<xmm1=%xmm1
pxor  %xmm4,%xmm1

# qhasm:       xmm6 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm6=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm6=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm4=int6464#5
# asm 2: pxor  <xmm0=%xmm0,<xmm4=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm5=int6464#6
# asm 2: pxor  <xmm3=%xmm3,<xmm5=%xmm5
pxor  %xmm3,%xmm5

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm3=int6464#4
# asm 2: pxor  <xmm2=%xmm2,<xmm3=%xmm3
pxor  %xmm2,%xmm3

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm2=int6464#3
# asm 2: pxor  <xmm5=%xmm5,<xmm2=%xmm2
pxor  %xmm5,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:   xmm6 ^= RCON
# asm 1: pxor  RCON,<xmm6=int6464#7
# asm 2: pxor  RCON,<xmm6=%xmm6
pxor  RCON,%xmm6

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   xmm8 = *(int128 *)(c + 256)
# asm 1: movdqa 256(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 256(<c=%rdi),>xmm8=%xmm8
movdqa 256(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 272)
# asm 1: movdqa 272(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 272(<c=%rdi),>xmm9=%xmm9
movdqa 272(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 288)
# asm 1: movdqa 288(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 288(<c=%rdi),>xmm10=%xmm10
movdqa 288(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 304)
# asm 1: movdqa 304(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 304(<c=%rdi),>xmm11=%xmm11
movdqa 304(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 320)
# asm 1: movdqa 320(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 320(<c=%rdi),>xmm12=%xmm12
movdqa 320(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 336)
# asm 1: movdqa 336(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 336(<c=%rdi),>xmm13=%xmm13
movdqa 336(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 352)
# asm 1: movdqa 352(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 352(<c=%rdi),>xmm14=%xmm14
movdqa 352(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 368)
# asm 1: movdqa 368(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 368(<c=%rdi),>xmm15=%xmm15
movdqa 368(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   *(int128 *)(c + 384) = xmm0
# asm 1: movdqa <xmm0=int6464#1,384(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,384(<c=%rdi)
movdqa %xmm0,384(%rdi)

# qhasm:   *(int128 *)(c + 400) = xmm1
# asm 1: movdqa <xmm1=int6464#2,400(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,400(<c=%rdi)
movdqa %xmm1,400(%rdi)

# qhasm:   *(int128 *)(c + 416) = xmm6
# asm 1: movdqa <xmm6=int6464#7,416(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,416(<c=%rdi)
movdqa %xmm6,416(%rdi)

# qhasm:   *(int128 *)(c + 432) = xmm4
# asm 1: movdqa <xmm4=int6464#5,432(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,432(<c=%rdi)
movdqa %xmm4,432(%rdi)

# qhasm:   *(int128 *)(c + 448) = xmm2
# asm 1: movdqa <xmm2=int6464#3,448(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,448(<c=%rdi)
movdqa %xmm2,448(%rdi)

# qhasm:   *(int128 *)(c + 464) = xmm7
# asm 1: movdqa <xmm7=int6464#8,464(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,464(<c=%rdi)
movdqa %xmm7,464(%rdi)

# qhasm:   *(int128 *)(c + 480) = xmm3
# asm 1: movdqa <xmm3=int6464#4,480(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,480(<c=%rdi)
movdqa %xmm3,480(%rdi)

# qhasm:   *(int128 *)(c + 496) = xmm5
# asm 1: movdqa <xmm5=int6464#6,496(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,496(<c=%rdi)
movdqa %xmm5,496(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm7 ^= ONE
# asm 1: pxor  ONE,<xmm7=int6464#8
# asm 2: pxor  ONE,<xmm7=%xmm7
pxor  ONE,%xmm7

# qhasm:   xmm3 ^= ONE
# asm 1: pxor  ONE,<xmm3=int6464#4
# asm 2: pxor  ONE,<xmm3=%xmm3
pxor  ONE,%xmm3

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:       xmm7 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm7=int6464#8
# asm 2: pxor  <xmm3=%xmm3,<xmm7=%xmm7
pxor  %xmm3,%xmm7

# qhasm:       xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm6=int6464#7
# asm 2: pxor  <xmm1=%xmm1,<xmm6=%xmm6
pxor  %xmm1,%xmm6

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm3=int6464#4
# asm 2: pxor  <xmm6=%xmm6,<xmm3=%xmm3
pxor  %xmm6,%xmm3

# qhasm:       xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm4=int6464#5
# asm 2: pxor  <xmm0=%xmm0,<xmm4=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm5 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm5=int6464#6
# asm 2: pxor  <xmm7=%xmm7,<xmm5=%xmm5
pxor  %xmm7,%xmm5

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm1,<xmm4=%xmm4
pxor  %xmm1,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm11 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm11=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm11=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm9=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm9=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm13=int6464#12
# asm 2: movdqa <xmm6=%xmm6,>xmm13=%xmm11
movdqa %xmm6,%xmm11

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#13
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm12
movdqa %xmm3,%xmm12

# qhasm:       xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm8
pxor  %xmm2,%xmm8

# qhasm:       xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm9
pxor  %xmm6,%xmm9

# qhasm:       xmm9 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm9=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm9=%xmm10
pxor  %xmm4,%xmm10

# qhasm:       xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm11
pxor  %xmm2,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#11
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm10
movdqa %xmm4,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm13=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm13=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#12
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm11
movdqa %xmm7,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#12
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm11
pxor  %xmm3,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#11
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm10
movdqa %xmm6,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm15=int6464#16
# asm 2: movdqa <xmm5=%xmm5,>xmm15=%xmm15
movdqa %xmm5,%xmm15

# qhasm:       xmm12 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm12=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm12=%xmm10
pand  %xmm4,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm14=int6464#14
# asm 2: pand  <xmm7=%xmm7,<xmm14=%xmm13
pand  %xmm7,%xmm13

# qhasm:       xmm15 |= xmm3
# asm 1: por   <xmm3=int6464#4,<xmm15=int6464#16
# asm 2: por   <xmm3=%xmm3,<xmm15=%xmm15
por   %xmm3,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#9
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm8
movdqa %xmm3,%xmm8

# qhasm:         xmm8 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm8=int6464#10
# asm 2: movdqa <xmm7=%xmm7,>xmm8=%xmm9
movdqa %xmm7,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm10=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm10=%xmm10
pand  %xmm3,%xmm10

# qhasm:           xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:           xmm3 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm3=int6464#4
# asm 2: pand  <xmm14=%xmm11,<xmm3=%xmm3
pand  %xmm11,%xmm3

# qhasm:           xmm7 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm7=int6464#8
# asm 2: pand  <xmm15=%xmm13,<xmm7=%xmm7
pand  %xmm13,%xmm7

# qhasm:           xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:           xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm9
pxor  %xmm4,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm0=int6464#1
# asm 2: pxor  <xmm4=%xmm4,<xmm0=%xmm0
pxor  %xmm4,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm4 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm4=int6464#5
# asm 2: pand  <xmm13=%xmm15,<xmm4=%xmm4
pand  %xmm15,%xmm4

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm0=int6464#1
# asm 2: pxor  <xmm4=%xmm4,<xmm0=%xmm0
pxor  %xmm4,%xmm0

# qhasm:           xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:         xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm9,<xmm7=%xmm7
pxor  %xmm9,%xmm7

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm9,<xmm4=%xmm4
pxor  %xmm9,%xmm4

# qhasm:         xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm8
movdqa %xmm5,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm8
pxor  %xmm2,%xmm8

# qhasm:         xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm9
pxor  %xmm6,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm10=%xmm10
pand  %xmm2,%xmm10

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:           xmm2 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm9=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm6=int6464#7
# asm 2: pand  <xmm13=%xmm15,<xmm6=%xmm6
pand  %xmm15,%xmm6

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:           xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm11=int6464#11
# asm 2: pand  <xmm5=%xmm5,<xmm11=%xmm10
pand  %xmm5,%xmm10

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm5 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm5=int6464#6
# asm 2: pand  <xmm14=%xmm11,<xmm5=%xmm5
pand  %xmm11,%xmm5

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm12=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:         xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm9,<xmm6=%xmm6
pxor  %xmm9,%xmm6

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm1 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm1=int6464#2
# asm 2: pxor  <xmm3=%xmm3,<xmm1=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm2=int6464#3
# asm 2: pxor  <xmm5=%xmm5,<xmm2=%xmm2
pxor  %xmm5,%xmm2

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm7 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm6=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm6=int6464#7
# asm 2: pxor  <xmm4=%xmm4,<xmm6=%xmm6
pxor  %xmm4,%xmm6

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:   xmm3 ^= RCON
# asm 1: pxor  RCON,<xmm3=int6464#4
# asm 2: pxor  RCON,<xmm3=%xmm3
pxor  RCON,%xmm3

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   xmm8 = *(int128 *)(c + 384)
# asm 1: movdqa 384(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 384(<c=%rdi),>xmm8=%xmm8
movdqa 384(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 400)
# asm 1: movdqa 400(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 400(<c=%rdi),>xmm9=%xmm9
movdqa 400(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 416)
# asm 1: movdqa 416(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 416(<c=%rdi),>xmm10=%xmm10
movdqa 416(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 432)
# asm 1: movdqa 432(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 432(<c=%rdi),>xmm11=%xmm11
movdqa 432(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 448)
# asm 1: movdqa 448(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 448(<c=%rdi),>xmm12=%xmm12
movdqa 448(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 464)
# asm 1: movdqa 464(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 464(<c=%rdi),>xmm13=%xmm13
movdqa 464(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 480)
# asm 1: movdqa 480(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 480(<c=%rdi),>xmm14=%xmm14
movdqa 480(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 496)
# asm 1: movdqa 496(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 496(<c=%rdi),>xmm15=%xmm15
movdqa 496(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   *(int128 *)(c + 512) = xmm0
# asm 1: movdqa <xmm0=int6464#1,512(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,512(<c=%rdi)
movdqa %xmm0,512(%rdi)

# qhasm:   *(int128 *)(c + 528) = xmm1
# asm 1: movdqa <xmm1=int6464#2,528(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,528(<c=%rdi)
movdqa %xmm1,528(%rdi)

# qhasm:   *(int128 *)(c + 544) = xmm2
# asm 1: movdqa <xmm2=int6464#3,544(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,544(<c=%rdi)
movdqa %xmm2,544(%rdi)

# qhasm:   *(int128 *)(c + 560) = xmm3
# asm 1: movdqa <xmm3=int6464#4,560(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,560(<c=%rdi)
movdqa %xmm3,560(%rdi)

# qhasm:   *(int128 *)(c + 576) = xmm4
# asm 1: movdqa <xmm4=int6464#5,576(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,576(<c=%rdi)
movdqa %xmm4,576(%rdi)

# qhasm:   *(int128 *)(c + 592) = xmm5
# asm 1: movdqa <xmm5=int6464#6,592(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,592(<c=%rdi)
movdqa %xmm5,592(%rdi)

# qhasm:   *(int128 *)(c + 608) = xmm6
# asm 1: movdqa <xmm6=int6464#7,608(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,608(<c=%rdi)
movdqa %xmm6,608(%rdi)

# qhasm:   *(int128 *)(c + 624) = xmm7
# asm 1: movdqa <xmm7=int6464#8,624(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,624(<c=%rdi)
movdqa %xmm7,624(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm5 ^= ONE
# asm 1: pxor  ONE,<xmm5=int6464#6
# asm 2: pxor  ONE,<xmm5=%xmm5
pxor  ONE,%xmm5

# qhasm:   xmm6 ^= ONE
# asm 1: pxor  ONE,<xmm6=int6464#7
# asm 2: pxor  ONE,<xmm6=%xmm6
pxor  ONE,%xmm6

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:   xmm3 ^= RCON
# asm 1: pxor  RCON,<xmm3=int6464#4
# asm 2: pxor  RCON,<xmm3=%xmm3
pxor  RCON,%xmm3

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   xmm8 = *(int128 *)(c + 512)
# asm 1: movdqa 512(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 512(<c=%rdi),>xmm8=%xmm8
movdqa 512(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 528)
# asm 1: movdqa 528(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 528(<c=%rdi),>xmm9=%xmm9
movdqa 528(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 544)
# asm 1: movdqa 544(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 544(<c=%rdi),>xmm10=%xmm10
movdqa 544(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 560)
# asm 1: movdqa 560(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 560(<c=%rdi),>xmm11=%xmm11
movdqa 560(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 576)
# asm 1: movdqa 576(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 576(<c=%rdi),>xmm12=%xmm12
movdqa 576(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 592)
# asm 1: movdqa 592(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 592(<c=%rdi),>xmm13=%xmm13
movdqa 592(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 608)
# asm 1: movdqa 608(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 608(<c=%rdi),>xmm14=%xmm14
movdqa 608(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 624)
# asm 1: movdqa 624(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 624(<c=%rdi),>xmm15=%xmm15
movdqa 624(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   *(int128 *)(c + 640) = xmm0
# asm 1: movdqa <xmm0=int6464#1,640(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,640(<c=%rdi)
movdqa %xmm0,640(%rdi)

# qhasm:   *(int128 *)(c + 656) = xmm1
# asm 1: movdqa <xmm1=int6464#2,656(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,656(<c=%rdi)
movdqa %xmm1,656(%rdi)

# qhasm:   *(int128 *)(c + 672) = xmm4
# asm 1: movdqa <xmm4=int6464#5,672(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,672(<c=%rdi)
movdqa %xmm4,672(%rdi)

# qhasm:   *(int128 *)(c + 688) = xmm6
# asm 1: movdqa <xmm6=int6464#7,688(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,688(<c=%rdi)
movdqa %xmm6,688(%rdi)

# qhasm:   *(int128 *)(c + 704) = xmm3
# asm 1: movdqa <xmm3=int6464#4,704(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,704(<c=%rdi)
movdqa %xmm3,704(%rdi)

# qhasm:   *(int128 *)(c + 720) = xmm7
# asm 1: movdqa <xmm7=int6464#8,720(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,720(<c=%rdi)
movdqa %xmm7,720(%rdi)

# qhasm:   *(int128 *)(c + 736) = xmm2
# asm 1: movdqa <xmm2=int6464#3,736(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,736(<c=%rdi)
movdqa %xmm2,736(%rdi)

# qhasm:   *(int128 *)(c + 752) = xmm5
# asm 1: movdqa <xmm5=int6464#6,752(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,752(<c=%rdi)
movdqa %xmm5,752(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm7 ^= ONE
# asm 1: pxor  ONE,<xmm7=int6464#8
# asm 2: pxor  ONE,<xmm7=%xmm7
pxor  ONE,%xmm7

# qhasm:   xmm2 ^= ONE
# asm 1: pxor  ONE,<xmm2=int6464#3
# asm 2: pxor  ONE,<xmm2=%xmm2
pxor  ONE,%xmm2

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm7=int6464#8
# asm 2: pxor  <xmm2=%xmm2,<xmm7=%xmm7
pxor  %xmm2,%xmm7

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm1,<xmm4=%xmm4
pxor  %xmm1,%xmm4

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm2 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm4=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm5 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm5=int6464#6
# asm 2: pxor  <xmm7=%xmm7,<xmm5=%xmm5
pxor  %xmm7,%xmm5

# qhasm:       xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm6=int6464#7
# asm 2: pxor  <xmm1=%xmm1,<xmm6=%xmm6
pxor  %xmm1,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm11 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm11=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm11=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm9=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm9=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#13
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm12
movdqa %xmm2,%xmm12

# qhasm:       xmm11 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm11=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm11=%xmm8
pxor  %xmm3,%xmm8

# qhasm:       xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm9
pxor  %xmm4,%xmm9

# qhasm:       xmm9 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm9=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm9=%xmm10
pxor  %xmm6,%xmm10

# qhasm:       xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#12
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm11
pxor  %xmm3,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#11
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm10
movdqa %xmm6,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm13=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm13=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#12
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm11
movdqa %xmm7,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm11
pxor  %xmm2,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#11
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm10
movdqa %xmm4,%xmm10

# qhasm:       xmm13 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm13=int6464#12
# asm 2: movdqa <xmm3=%xmm3,>xmm13=%xmm11
movdqa %xmm3,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm15=int6464#16
# asm 2: movdqa <xmm5=%xmm5,>xmm15=%xmm15
movdqa %xmm5,%xmm15

# qhasm:       xmm12 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm12=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm12=%xmm10
pand  %xmm6,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm14=int6464#14
# asm 2: pand  <xmm7=%xmm7,<xmm14=%xmm13
pand  %xmm7,%xmm13

# qhasm:       xmm15 |= xmm2
# asm 1: por   <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: por   <xmm2=%xmm2,<xmm15=%xmm15
por   %xmm2,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm8
movdqa %xmm2,%xmm8

# qhasm:         xmm8 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm8=int6464#10
# asm 2: movdqa <xmm7=%xmm7,>xmm8=%xmm9
movdqa %xmm7,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm10=%xmm10
pand  %xmm2,%xmm10

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm11,<xmm2=%xmm2
pand  %xmm11,%xmm2

# qhasm:           xmm7 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm7=int6464#8
# asm 2: pand  <xmm15=%xmm13,<xmm7=%xmm7
pand  %xmm13,%xmm7

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm9
pxor  %xmm6,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm6=int6464#7
# asm 2: pand  <xmm13=%xmm15,<xmm6=%xmm6
pand  %xmm15,%xmm6

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:         xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm9,<xmm7=%xmm7
pxor  %xmm9,%xmm7

# qhasm:         xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm9,<xmm6=%xmm6
pxor  %xmm9,%xmm6

# qhasm:         xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm8
movdqa %xmm5,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm8
pxor  %xmm3,%xmm8

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm9
pxor  %xmm4,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm10=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm10=%xmm10
pand  %xmm3,%xmm10

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm3=int6464#4
# asm 2: pand  <xmm9=%xmm12,<xmm3=%xmm3
pand  %xmm12,%xmm3

# qhasm:           xmm4 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm4=int6464#5
# asm 2: pand  <xmm13=%xmm15,<xmm4=%xmm4
pand  %xmm15,%xmm4

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm11=int6464#11
# asm 2: pand  <xmm5=%xmm5,<xmm11=%xmm10
pand  %xmm5,%xmm10

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm5 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm5=int6464#6
# asm 2: pand  <xmm14=%xmm11,<xmm5=%xmm5
pand  %xmm11,%xmm5

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm12=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:         xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm9,<xmm4=%xmm4
pxor  %xmm9,%xmm4

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm1=int6464#2
# asm 2: pxor  <xmm2=%xmm2,<xmm1=%xmm1
pxor  %xmm2,%xmm1

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm2 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm2=int6464#3
# asm 2: pxor  <xmm0=%xmm0,<xmm2=%xmm2
pxor  %xmm0,%xmm2

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm7 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pxor  <xmm4=%xmm4,<xmm7=%xmm7
pxor  %xmm4,%xmm7

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm4=int6464#5
# asm 2: pxor  <xmm6=%xmm6,<xmm4=%xmm4
pxor  %xmm6,%xmm4

# qhasm:       xmm6 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm6=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm6=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:   xmm5 ^= RCON
# asm 1: pxor  RCON,<xmm5=int6464#6
# asm 2: pxor  RCON,<xmm5=%xmm5
pxor  RCON,%xmm5

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   xmm8 = *(int128 *)(c + 640)
# asm 1: movdqa 640(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 640(<c=%rdi),>xmm8=%xmm8
movdqa 640(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 656)
# asm 1: movdqa 656(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 656(<c=%rdi),>xmm9=%xmm9
movdqa 656(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 672)
# asm 1: movdqa 672(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 672(<c=%rdi),>xmm10=%xmm10
movdqa 672(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 688)
# asm 1: movdqa 688(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 688(<c=%rdi),>xmm11=%xmm11
movdqa 688(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 704)
# asm 1: movdqa 704(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 704(<c=%rdi),>xmm12=%xmm12
movdqa 704(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 720)
# asm 1: movdqa 720(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 720(<c=%rdi),>xmm13=%xmm13
movdqa 720(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 736)
# asm 1: movdqa 736(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 736(<c=%rdi),>xmm14=%xmm14
movdqa 736(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 752)
# asm 1: movdqa 752(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 752(<c=%rdi),>xmm15=%xmm15
movdqa 752(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   *(int128 *)(c + 768) = xmm0
# asm 1: movdqa <xmm0=int6464#1,768(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,768(<c=%rdi)
movdqa %xmm0,768(%rdi)

# qhasm:   *(int128 *)(c + 784) = xmm1
# asm 1: movdqa <xmm1=int6464#2,784(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,784(<c=%rdi)
movdqa %xmm1,784(%rdi)

# qhasm:   *(int128 *)(c + 800) = xmm3
# asm 1: movdqa <xmm3=int6464#4,800(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,800(<c=%rdi)
movdqa %xmm3,800(%rdi)

# qhasm:   *(int128 *)(c + 816) = xmm2
# asm 1: movdqa <xmm2=int6464#3,816(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,816(<c=%rdi)
movdqa %xmm2,816(%rdi)

# qhasm:   *(int128 *)(c + 832) = xmm6
# asm 1: movdqa <xmm6=int6464#7,832(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,832(<c=%rdi)
movdqa %xmm6,832(%rdi)

# qhasm:   *(int128 *)(c + 848) = xmm5
# asm 1: movdqa <xmm5=int6464#6,848(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,848(<c=%rdi)
movdqa %xmm5,848(%rdi)

# qhasm:   *(int128 *)(c + 864) = xmm4
# asm 1: movdqa <xmm4=int6464#5,864(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,864(<c=%rdi)
movdqa %xmm4,864(%rdi)

# qhasm:   *(int128 *)(c + 880) = xmm7
# asm 1: movdqa <xmm7=int6464#8,880(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,880(<c=%rdi)
movdqa %xmm7,880(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm5 ^= ONE
# asm 1: pxor  ONE,<xmm5=int6464#6
# asm 2: pxor  ONE,<xmm5=%xmm5
pxor  ONE,%xmm5

# qhasm:   xmm4 ^= ONE
# asm 1: pxor  ONE,<xmm4=int6464#5
# asm 2: pxor  ONE,<xmm4=%xmm4
pxor  ONE,%xmm4

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:       xmm5 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm5=int6464#6
# asm 2: pxor  <xmm4=%xmm4,<xmm5=%xmm5
pxor  %xmm4,%xmm5

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm4 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm4=int6464#5
# asm 2: pxor  <xmm3=%xmm3,<xmm4=%xmm4
pxor  %xmm3,%xmm4

# qhasm:       xmm2 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm2=int6464#3
# asm 2: pxor  <xmm0=%xmm0,<xmm2=%xmm2
pxor  %xmm0,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm13=int6464#12
# asm 2: movdqa <xmm3=%xmm3,>xmm13=%xmm11
movdqa %xmm3,%xmm11

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#13
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm12
movdqa %xmm4,%xmm12

# qhasm:       xmm11 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm11=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm11=%xmm8
pxor  %xmm6,%xmm8

# qhasm:       xmm10 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm10=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm10=%xmm9
pxor  %xmm3,%xmm9

# qhasm:       xmm9 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm9=int6464#11
# asm 2: pxor  <xmm2=%xmm2,<xmm9=%xmm10
pxor  %xmm2,%xmm10

# qhasm:       xmm13 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm13=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm13=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm13 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm13=int6464#12
# asm 2: movdqa <xmm6=%xmm6,>xmm13=%xmm11
movdqa %xmm6,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm12=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm12=%xmm10
pand  %xmm2,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm4
# asm 1: por   <xmm4=int6464#5,<xmm15=int6464#16
# asm 2: por   <xmm4=%xmm4,<xmm15=%xmm15
por   %xmm4,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#9
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm8
movdqa %xmm4,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:           xmm4 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm4=int6464#5
# asm 2: pand  <xmm14=%xmm11,<xmm4=%xmm4
pand  %xmm11,%xmm4

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm0=int6464#1
# asm 2: pxor  <xmm2=%xmm2,<xmm0=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm0 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm0=int6464#1
# asm 2: pxor  <xmm2=%xmm2,<xmm0=%xmm0
pxor  %xmm2,%xmm0

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#9
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm8
pxor  %xmm6,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:           xmm6 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm6=int6464#7
# asm 2: pand  <xmm9=%xmm12,<xmm6=%xmm6
pand  %xmm12,%xmm6

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm1=int6464#2
# asm 2: pxor  <xmm4=%xmm4,<xmm1=%xmm1
pxor  %xmm4,%xmm1

# qhasm:       xmm6 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm6=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm6=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm4=int6464#5
# asm 2: pxor  <xmm0=%xmm0,<xmm4=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm5=int6464#6
# asm 2: pxor  <xmm3=%xmm3,<xmm5=%xmm5
pxor  %xmm3,%xmm5

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm3 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm3=int6464#4
# asm 2: pxor  <xmm2=%xmm2,<xmm3=%xmm3
pxor  %xmm2,%xmm3

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm2=int6464#3
# asm 2: pxor  <xmm5=%xmm5,<xmm2=%xmm2
pxor  %xmm5,%xmm2

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:   xmm3 ^= RCON
# asm 1: pxor  RCON,<xmm3=int6464#4
# asm 2: pxor  RCON,<xmm3=%xmm3
pxor  RCON,%xmm3

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   xmm8 = *(int128 *)(c + 768)
# asm 1: movdqa 768(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 768(<c=%rdi),>xmm8=%xmm8
movdqa 768(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 784)
# asm 1: movdqa 784(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 784(<c=%rdi),>xmm9=%xmm9
movdqa 784(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 800)
# asm 1: movdqa 800(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 800(<c=%rdi),>xmm10=%xmm10
movdqa 800(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 816)
# asm 1: movdqa 816(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 816(<c=%rdi),>xmm11=%xmm11
movdqa 816(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 832)
# asm 1: movdqa 832(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 832(<c=%rdi),>xmm12=%xmm12
movdqa 832(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 848)
# asm 1: movdqa 848(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 848(<c=%rdi),>xmm13=%xmm13
movdqa 848(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 864)
# asm 1: movdqa 864(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 864(<c=%rdi),>xmm14=%xmm14
movdqa 864(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 880)
# asm 1: movdqa 880(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 880(<c=%rdi),>xmm15=%xmm15
movdqa 880(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:   xmm4 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm4=int6464#5
# asm 2: pxor  <xmm11=%xmm11,<xmm4=%xmm4
pxor  %xmm11,%xmm4

# qhasm:   xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm12,<xmm2=%xmm2
pxor  %xmm12,%xmm2

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm3 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm3=int6464#4
# asm 2: pxor  <xmm14=%xmm14,<xmm3=%xmm3
pxor  %xmm14,%xmm3

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   *(int128 *)(c + 896) = xmm0
# asm 1: movdqa <xmm0=int6464#1,896(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,896(<c=%rdi)
movdqa %xmm0,896(%rdi)

# qhasm:   *(int128 *)(c + 912) = xmm1
# asm 1: movdqa <xmm1=int6464#2,912(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,912(<c=%rdi)
movdqa %xmm1,912(%rdi)

# qhasm:   *(int128 *)(c + 928) = xmm6
# asm 1: movdqa <xmm6=int6464#7,928(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,928(<c=%rdi)
movdqa %xmm6,928(%rdi)

# qhasm:   *(int128 *)(c + 944) = xmm4
# asm 1: movdqa <xmm4=int6464#5,944(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,944(<c=%rdi)
movdqa %xmm4,944(%rdi)

# qhasm:   *(int128 *)(c + 960) = xmm2
# asm 1: movdqa <xmm2=int6464#3,960(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,960(<c=%rdi)
movdqa %xmm2,960(%rdi)

# qhasm:   *(int128 *)(c + 976) = xmm7
# asm 1: movdqa <xmm7=int6464#8,976(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,976(<c=%rdi)
movdqa %xmm7,976(%rdi)

# qhasm:   *(int128 *)(c + 992) = xmm3
# asm 1: movdqa <xmm3=int6464#4,992(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,992(<c=%rdi)
movdqa %xmm3,992(%rdi)

# qhasm:   *(int128 *)(c + 1008) = xmm5
# asm 1: movdqa <xmm5=int6464#6,1008(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,1008(<c=%rdi)
movdqa %xmm5,1008(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm7 ^= ONE
# asm 1: pxor  ONE,<xmm7=int6464#8
# asm 2: pxor  ONE,<xmm7=%xmm7
pxor  ONE,%xmm7

# qhasm:   xmm3 ^= ONE
# asm 1: pxor  ONE,<xmm3=int6464#4
# asm 2: pxor  ONE,<xmm3=%xmm3
pxor  ONE,%xmm3

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:       xmm7 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm7=int6464#8
# asm 2: pxor  <xmm3=%xmm3,<xmm7=%xmm7
pxor  %xmm3,%xmm7

# qhasm:       xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm6=int6464#7
# asm 2: pxor  <xmm1=%xmm1,<xmm6=%xmm6
pxor  %xmm1,%xmm6

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm3 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm3=int6464#4
# asm 2: pxor  <xmm6=%xmm6,<xmm3=%xmm3
pxor  %xmm6,%xmm3

# qhasm:       xmm4 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm4=int6464#5
# asm 2: pxor  <xmm0=%xmm0,<xmm4=%xmm4
pxor  %xmm0,%xmm4

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:       xmm5 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm5=int6464#6
# asm 2: pxor  <xmm7=%xmm7,<xmm5=%xmm5
pxor  %xmm7,%xmm5

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm1,<xmm4=%xmm4
pxor  %xmm1,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm11 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm11=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm11=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm9=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm9=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm13=int6464#12
# asm 2: movdqa <xmm6=%xmm6,>xmm13=%xmm11
movdqa %xmm6,%xmm11

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#13
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm12
movdqa %xmm3,%xmm12

# qhasm:       xmm11 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm11=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<xmm11=%xmm8
pxor  %xmm2,%xmm8

# qhasm:       xmm10 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm10=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm10=%xmm9
pxor  %xmm6,%xmm9

# qhasm:       xmm9 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm9=int6464#11
# asm 2: pxor  <xmm4=%xmm4,<xmm9=%xmm10
pxor  %xmm4,%xmm10

# qhasm:       xmm13 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm13=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm13=%xmm11
pxor  %xmm2,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#11
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm10
movdqa %xmm4,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm13=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm13=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#12
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm11
movdqa %xmm7,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#12
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm11
pxor  %xmm3,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#11
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm10
movdqa %xmm6,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm15=int6464#16
# asm 2: movdqa <xmm5=%xmm5,>xmm15=%xmm15
movdqa %xmm5,%xmm15

# qhasm:       xmm12 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm12=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm12=%xmm10
pand  %xmm4,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm14=int6464#14
# asm 2: pand  <xmm7=%xmm7,<xmm14=%xmm13
pand  %xmm7,%xmm13

# qhasm:       xmm15 |= xmm3
# asm 1: por   <xmm3=int6464#4,<xmm15=int6464#16
# asm 2: por   <xmm3=%xmm3,<xmm15=%xmm15
por   %xmm3,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#9
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm8
movdqa %xmm3,%xmm8

# qhasm:         xmm8 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm8=int6464#10
# asm 2: movdqa <xmm7=%xmm7,>xmm8=%xmm9
movdqa %xmm7,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm10=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm10=%xmm10
pand  %xmm3,%xmm10

# qhasm:           xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:           xmm3 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm3=int6464#4
# asm 2: pand  <xmm14=%xmm11,<xmm3=%xmm3
pand  %xmm11,%xmm3

# qhasm:           xmm7 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm7=int6464#8
# asm 2: pand  <xmm15=%xmm13,<xmm7=%xmm7
pand  %xmm13,%xmm7

# qhasm:           xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:           xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm9
pxor  %xmm4,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm0=int6464#1
# asm 2: pxor  <xmm4=%xmm4,<xmm0=%xmm0
pxor  %xmm4,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm4 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm4=int6464#5
# asm 2: pand  <xmm13=%xmm15,<xmm4=%xmm4
pand  %xmm15,%xmm4

# qhasm:           xmm0 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm0=int6464#1
# asm 2: pxor  <xmm4=%xmm4,<xmm0=%xmm0
pxor  %xmm4,%xmm0

# qhasm:           xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:         xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm9,<xmm7=%xmm7
pxor  %xmm9,%xmm7

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm9,<xmm4=%xmm4
pxor  %xmm9,%xmm4

# qhasm:         xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm8
movdqa %xmm5,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#9
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm8
pxor  %xmm2,%xmm8

# qhasm:         xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm9
pxor  %xmm6,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm10=%xmm10
pand  %xmm2,%xmm10

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:           xmm2 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm2=int6464#3
# asm 2: pand  <xmm9=%xmm12,<xmm2=%xmm2
pand  %xmm12,%xmm2

# qhasm:           xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm6=int6464#7
# asm 2: pand  <xmm13=%xmm15,<xmm6=%xmm6
pand  %xmm15,%xmm6

# qhasm:           xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:           xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm11=int6464#11
# asm 2: pand  <xmm5=%xmm5,<xmm11=%xmm10
pand  %xmm5,%xmm10

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm5 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm5=int6464#6
# asm 2: pand  <xmm14=%xmm11,<xmm5=%xmm5
pand  %xmm11,%xmm5

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm12=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:         xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm9,<xmm6=%xmm6
pxor  %xmm9,%xmm6

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm1 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm1=int6464#2
# asm 2: pxor  <xmm3=%xmm3,<xmm1=%xmm1
pxor  %xmm3,%xmm1

# qhasm:       xmm2 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm2=int6464#3
# asm 2: pxor  <xmm5=%xmm5,<xmm2=%xmm2
pxor  %xmm5,%xmm2

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm7 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm7=int6464#8
# asm 2: pxor  <xmm6=%xmm6,<xmm7=%xmm7
pxor  %xmm6,%xmm7

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm6 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm6=int6464#7
# asm 2: pxor  <xmm4=%xmm4,<xmm6=%xmm6
pxor  %xmm4,%xmm6

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:   xmm7 ^= RCON
# asm 1: pxor  RCON,<xmm7=int6464#8
# asm 2: pxor  RCON,<xmm7=%xmm7
pxor  RCON,%xmm7

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   xmm8 = *(int128 *)(c + 896)
# asm 1: movdqa 896(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 896(<c=%rdi),>xmm8=%xmm8
movdqa 896(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 912)
# asm 1: movdqa 912(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 912(<c=%rdi),>xmm9=%xmm9
movdqa 912(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 928)
# asm 1: movdqa 928(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 928(<c=%rdi),>xmm10=%xmm10
movdqa 928(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 944)
# asm 1: movdqa 944(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 944(<c=%rdi),>xmm11=%xmm11
movdqa 944(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 960)
# asm 1: movdqa 960(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 960(<c=%rdi),>xmm12=%xmm12
movdqa 960(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 976)
# asm 1: movdqa 976(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 976(<c=%rdi),>xmm13=%xmm13
movdqa 976(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 992)
# asm 1: movdqa 992(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 992(<c=%rdi),>xmm14=%xmm14
movdqa 992(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 1008)
# asm 1: movdqa 1008(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 1008(<c=%rdi),>xmm15=%xmm15
movdqa 1008(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:   xmm3 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm3=int6464#4
# asm 2: pxor  <xmm11=%xmm11,<xmm3=%xmm3
pxor  %xmm11,%xmm3

# qhasm:   xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm12,<xmm4=%xmm4
pxor  %xmm12,%xmm4

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm6 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm6=int6464#7
# asm 2: pxor  <xmm14=%xmm14,<xmm6=%xmm6
pxor  %xmm14,%xmm6

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   *(int128 *)(c + 1024) = xmm0
# asm 1: movdqa <xmm0=int6464#1,1024(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,1024(<c=%rdi)
movdqa %xmm0,1024(%rdi)

# qhasm:   *(int128 *)(c + 1040) = xmm1
# asm 1: movdqa <xmm1=int6464#2,1040(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,1040(<c=%rdi)
movdqa %xmm1,1040(%rdi)

# qhasm:   *(int128 *)(c + 1056) = xmm2
# asm 1: movdqa <xmm2=int6464#3,1056(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,1056(<c=%rdi)
movdqa %xmm2,1056(%rdi)

# qhasm:   *(int128 *)(c + 1072) = xmm3
# asm 1: movdqa <xmm3=int6464#4,1072(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,1072(<c=%rdi)
movdqa %xmm3,1072(%rdi)

# qhasm:   *(int128 *)(c + 1088) = xmm4
# asm 1: movdqa <xmm4=int6464#5,1088(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,1088(<c=%rdi)
movdqa %xmm4,1088(%rdi)

# qhasm:   *(int128 *)(c + 1104) = xmm5
# asm 1: movdqa <xmm5=int6464#6,1104(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,1104(<c=%rdi)
movdqa %xmm5,1104(%rdi)

# qhasm:   *(int128 *)(c + 1120) = xmm6
# asm 1: movdqa <xmm6=int6464#7,1120(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,1120(<c=%rdi)
movdqa %xmm6,1120(%rdi)

# qhasm:   *(int128 *)(c + 1136) = xmm7
# asm 1: movdqa <xmm7=int6464#8,1136(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,1136(<c=%rdi)
movdqa %xmm7,1136(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm5 ^= ONE
# asm 1: pxor  ONE,<xmm5=int6464#6
# asm 2: pxor  ONE,<xmm5=%xmm5
pxor  ONE,%xmm5

# qhasm:   xmm6 ^= ONE
# asm 1: pxor  ONE,<xmm6=int6464#7
# asm 2: pxor  ONE,<xmm6=%xmm6
pxor  ONE,%xmm6

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:       xmm5 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm5=int6464#6
# asm 2: pxor  <xmm6=%xmm6,<xmm5=%xmm5
pxor  %xmm6,%xmm5

# qhasm:       xmm2 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm2=int6464#3
# asm 2: pxor  <xmm1=%xmm1,<xmm2=%xmm2
pxor  %xmm1,%xmm2

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm6 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm6=int6464#7
# asm 2: pxor  <xmm2=%xmm2,<xmm6=%xmm6
pxor  %xmm2,%xmm6

# qhasm:       xmm3 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm3=int6464#4
# asm 2: pxor  <xmm0=%xmm0,<xmm3=%xmm3
pxor  %xmm0,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:       xmm7 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm7=int6464#8
# asm 2: pxor  <xmm5=%xmm5,<xmm7=%xmm7
pxor  %xmm5,%xmm7

# qhasm:       xmm3 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm3=int6464#4
# asm 2: pxor  <xmm1=%xmm1,<xmm3=%xmm3
pxor  %xmm1,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm11 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm11=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm11=%xmm8
movdqa %xmm7,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm9=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm9=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm13=int6464#12
# asm 2: movdqa <xmm2=%xmm2,>xmm13=%xmm11
movdqa %xmm2,%xmm11

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#13
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm12
movdqa %xmm6,%xmm12

# qhasm:       xmm11 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm11=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm11=%xmm8
pxor  %xmm4,%xmm8

# qhasm:       xmm10 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm10=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm10=%xmm9
pxor  %xmm2,%xmm9

# qhasm:       xmm9 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm9=int6464#11
# asm 2: pxor  <xmm3=%xmm3,<xmm9=%xmm10
pxor  %xmm3,%xmm10

# qhasm:       xmm13 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm13=int6464#12
# asm 2: pxor  <xmm4=%xmm4,<xmm13=%xmm11
pxor  %xmm4,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm12=int6464#11
# asm 2: movdqa <xmm3=%xmm3,>xmm12=%xmm10
movdqa %xmm3,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm13=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm13=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#12
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm11
movdqa %xmm5,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm12=int6464#12
# asm 2: pxor  <xmm6=%xmm6,<xmm12=%xmm11
pxor  %xmm6,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#11
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm10
movdqa %xmm2,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm15=int6464#16
# asm 2: movdqa <xmm7=%xmm7,>xmm15=%xmm15
movdqa %xmm7,%xmm15

# qhasm:       xmm12 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm12=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm12=%xmm10
pand  %xmm3,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm14=int6464#14
# asm 2: pand  <xmm5=%xmm5,<xmm14=%xmm13
pand  %xmm5,%xmm13

# qhasm:       xmm15 |= xmm6
# asm 1: por   <xmm6=int6464#7,<xmm15=int6464#16
# asm 2: por   <xmm6=%xmm6,<xmm15=%xmm15
por   %xmm6,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#9
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm8
movdqa %xmm6,%xmm8

# qhasm:         xmm8 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm8=int6464#10
# asm 2: movdqa <xmm5=%xmm5,>xmm8=%xmm9
movdqa %xmm5,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm10=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm10=%xmm10
pand  %xmm6,%xmm10

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm6 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm6=int6464#7
# asm 2: pand  <xmm14=%xmm11,<xmm6=%xmm6
pand  %xmm11,%xmm6

# qhasm:           xmm5 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm5=int6464#6
# asm 2: pand  <xmm15=%xmm13,<xmm5=%xmm5
pand  %xmm13,%xmm5

# qhasm:           xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:           xmm5 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm5=int6464#6
# asm 2: pxor  <xmm10=%xmm10,<xmm5=%xmm5
pxor  %xmm10,%xmm5

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm8=int6464#10
# asm 2: pxor  <xmm3=%xmm3,<xmm8=%xmm9
pxor  %xmm3,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm3 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm3=int6464#4
# asm 2: pand  <xmm13=%xmm15,<xmm3=%xmm3
pand  %xmm15,%xmm3

# qhasm:           xmm0 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm0=int6464#1
# asm 2: pxor  <xmm3=%xmm3,<xmm0=%xmm0
pxor  %xmm3,%xmm0

# qhasm:           xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:         xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm8,<xmm6=%xmm6
pxor  %xmm8,%xmm6

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm5 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm5=int6464#6
# asm 2: pxor  <xmm8=%xmm9,<xmm5=%xmm5
pxor  %xmm9,%xmm5

# qhasm:         xmm3 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm3=int6464#4
# asm 2: pxor  <xmm8=%xmm9,<xmm3=%xmm3
pxor  %xmm9,%xmm3

# qhasm:         xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#9
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm8
movdqa %xmm7,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm12=int6464#9
# asm 2: pxor  <xmm4=%xmm4,<xmm12=%xmm8
pxor  %xmm4,%xmm8

# qhasm:         xmm8 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm8=int6464#10
# asm 2: pxor  <xmm2=%xmm2,<xmm8=%xmm9
pxor  %xmm2,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm4
# asm 1: pand  <xmm4=int6464#5,<xmm10=int6464#11
# asm 2: pand  <xmm4=%xmm4,<xmm10=%xmm10
pand  %xmm4,%xmm10

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm4 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm4=int6464#5
# asm 2: pand  <xmm9=%xmm12,<xmm4=%xmm4
pand  %xmm12,%xmm4

# qhasm:           xmm2 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm2=int6464#3
# asm 2: pand  <xmm13=%xmm15,<xmm2=%xmm2
pand  %xmm15,%xmm2

# qhasm:           xmm4 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm4=int6464#5
# asm 2: pxor  <xmm2=%xmm2,<xmm4=%xmm4
pxor  %xmm2,%xmm4

# qhasm:           xmm2 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm2=int6464#3
# asm 2: pxor  <xmm10=%xmm10,<xmm2=%xmm2
pxor  %xmm10,%xmm2

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm11=int6464#11
# asm 2: pand  <xmm7=%xmm7,<xmm11=%xmm10
pand  %xmm7,%xmm10

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm7 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm7=int6464#8
# asm 2: pand  <xmm14=%xmm11,<xmm7=%xmm7
pand  %xmm11,%xmm7

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm7 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm7=int6464#8
# asm 2: pxor  <xmm1=%xmm1,<xmm7=%xmm7
pxor  %xmm1,%xmm7

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm7 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm7=int6464#8
# asm 2: pxor  <xmm12=%xmm8,<xmm7=%xmm7
pxor  %xmm8,%xmm7

# qhasm:         xmm4 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm4=int6464#5
# asm 2: pxor  <xmm12=%xmm8,<xmm4=%xmm4
pxor  %xmm8,%xmm4

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm2 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm2=int6464#3
# asm 2: pxor  <xmm8=%xmm9,<xmm2=%xmm2
pxor  %xmm9,%xmm2

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm1 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm1=int6464#2
# asm 2: pxor  <xmm6=%xmm6,<xmm1=%xmm1
pxor  %xmm6,%xmm1

# qhasm:       xmm4 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm4=int6464#5
# asm 2: pxor  <xmm7=%xmm7,<xmm4=%xmm4
pxor  %xmm7,%xmm4

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm1=int6464#2
# asm 2: pxor  <xmm5=%xmm5,<xmm1=%xmm1
pxor  %xmm5,%xmm1

# qhasm:       xmm5 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm5=int6464#6
# asm 2: pxor  <xmm2=%xmm2,<xmm5=%xmm5
pxor  %xmm2,%xmm5

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm2 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm2=int6464#3
# asm 2: pxor  <xmm3=%xmm3,<xmm2=%xmm2
pxor  %xmm3,%xmm2

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:   xmm0 ^= RCON
# asm 1: pxor  RCON,<xmm0=int6464#1
# asm 2: pxor  RCON,<xmm0=%xmm0
pxor  RCON,%xmm0

# qhasm:   xmm1 ^= RCON
# asm 1: pxor  RCON,<xmm1=int6464#2
# asm 2: pxor  RCON,<xmm1=%xmm1
pxor  RCON,%xmm1

# qhasm:   xmm6 ^= RCON
# asm 1: pxor  RCON,<xmm6=int6464#7
# asm 2: pxor  RCON,<xmm6=%xmm6
pxor  RCON,%xmm6

# qhasm:   xmm3 ^= RCON
# asm 1: pxor  RCON,<xmm3=int6464#4
# asm 2: pxor  RCON,<xmm3=%xmm3
pxor  RCON,%xmm3

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   xmm8 = *(int128 *)(c + 1024)
# asm 1: movdqa 1024(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 1024(<c=%rdi),>xmm8=%xmm8
movdqa 1024(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 1040)
# asm 1: movdqa 1040(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 1040(<c=%rdi),>xmm9=%xmm9
movdqa 1040(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 1056)
# asm 1: movdqa 1056(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 1056(<c=%rdi),>xmm10=%xmm10
movdqa 1056(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 1072)
# asm 1: movdqa 1072(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 1072(<c=%rdi),>xmm11=%xmm11
movdqa 1072(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 1088)
# asm 1: movdqa 1088(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 1088(<c=%rdi),>xmm12=%xmm12
movdqa 1088(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 1104)
# asm 1: movdqa 1104(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 1104(<c=%rdi),>xmm13=%xmm13
movdqa 1104(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 1120)
# asm 1: movdqa 1120(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 1120(<c=%rdi),>xmm14=%xmm14
movdqa 1120(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 1136)
# asm 1: movdqa 1136(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 1136(<c=%rdi),>xmm15=%xmm15
movdqa 1136(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:   xmm6 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm6=int6464#7
# asm 2: pxor  <xmm11=%xmm11,<xmm6=%xmm6
pxor  %xmm11,%xmm6

# qhasm:   xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm12,<xmm3=%xmm3
pxor  %xmm12,%xmm3

# qhasm:   xmm7 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm7=int6464#8
# asm 2: pxor  <xmm13=%xmm13,<xmm7=%xmm7
pxor  %xmm13,%xmm7

# qhasm:   xmm2 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm2=int6464#3
# asm 2: pxor  <xmm14=%xmm14,<xmm2=%xmm2
pxor  %xmm14,%xmm2

# qhasm:   xmm5 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm5=int6464#6
# asm 2: pxor  <xmm15=%xmm15,<xmm5=%xmm5
pxor  %xmm15,%xmm5

# qhasm:   *(int128 *)(c + 1152) = xmm0
# asm 1: movdqa <xmm0=int6464#1,1152(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,1152(<c=%rdi)
movdqa %xmm0,1152(%rdi)

# qhasm:   *(int128 *)(c + 1168) = xmm1
# asm 1: movdqa <xmm1=int6464#2,1168(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,1168(<c=%rdi)
movdqa %xmm1,1168(%rdi)

# qhasm:   *(int128 *)(c + 1184) = xmm4
# asm 1: movdqa <xmm4=int6464#5,1184(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,1184(<c=%rdi)
movdqa %xmm4,1184(%rdi)

# qhasm:   *(int128 *)(c + 1200) = xmm6
# asm 1: movdqa <xmm6=int6464#7,1200(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,1200(<c=%rdi)
movdqa %xmm6,1200(%rdi)

# qhasm:   *(int128 *)(c + 1216) = xmm3
# asm 1: movdqa <xmm3=int6464#4,1216(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,1216(<c=%rdi)
movdqa %xmm3,1216(%rdi)

# qhasm:   *(int128 *)(c + 1232) = xmm7
# asm 1: movdqa <xmm7=int6464#8,1232(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,1232(<c=%rdi)
movdqa %xmm7,1232(%rdi)

# qhasm:   *(int128 *)(c + 1248) = xmm2
# asm 1: movdqa <xmm2=int6464#3,1248(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,1248(<c=%rdi)
movdqa %xmm2,1248(%rdi)

# qhasm:   *(int128 *)(c + 1264) = xmm5
# asm 1: movdqa <xmm5=int6464#6,1264(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,1264(<c=%rdi)
movdqa %xmm5,1264(%rdi)

# qhasm:   xmm0 ^= ONE
# asm 1: pxor  ONE,<xmm0=int6464#1
# asm 2: pxor  ONE,<xmm0=%xmm0
pxor  ONE,%xmm0

# qhasm:   xmm1 ^= ONE
# asm 1: pxor  ONE,<xmm1=int6464#2
# asm 2: pxor  ONE,<xmm1=%xmm1
pxor  ONE,%xmm1

# qhasm:   xmm7 ^= ONE
# asm 1: pxor  ONE,<xmm7=int6464#8
# asm 2: pxor  ONE,<xmm7=%xmm7
pxor  ONE,%xmm7

# qhasm:   xmm2 ^= ONE
# asm 1: pxor  ONE,<xmm2=int6464#3
# asm 2: pxor  ONE,<xmm2=%xmm2
pxor  ONE,%xmm2

# qhasm:     shuffle bytes of xmm0 by ROTB
# asm 1: pshufb ROTB,<xmm0=int6464#1
# asm 2: pshufb ROTB,<xmm0=%xmm0
pshufb ROTB,%xmm0

# qhasm:     shuffle bytes of xmm1 by ROTB
# asm 1: pshufb ROTB,<xmm1=int6464#2
# asm 2: pshufb ROTB,<xmm1=%xmm1
pshufb ROTB,%xmm1

# qhasm:     shuffle bytes of xmm4 by ROTB
# asm 1: pshufb ROTB,<xmm4=int6464#5
# asm 2: pshufb ROTB,<xmm4=%xmm4
pshufb ROTB,%xmm4

# qhasm:     shuffle bytes of xmm6 by ROTB
# asm 1: pshufb ROTB,<xmm6=int6464#7
# asm 2: pshufb ROTB,<xmm6=%xmm6
pshufb ROTB,%xmm6

# qhasm:     shuffle bytes of xmm3 by ROTB
# asm 1: pshufb ROTB,<xmm3=int6464#4
# asm 2: pshufb ROTB,<xmm3=%xmm3
pshufb ROTB,%xmm3

# qhasm:     shuffle bytes of xmm7 by ROTB
# asm 1: pshufb ROTB,<xmm7=int6464#8
# asm 2: pshufb ROTB,<xmm7=%xmm7
pshufb ROTB,%xmm7

# qhasm:     shuffle bytes of xmm2 by ROTB
# asm 1: pshufb ROTB,<xmm2=int6464#3
# asm 2: pshufb ROTB,<xmm2=%xmm2
pshufb ROTB,%xmm2

# qhasm:     shuffle bytes of xmm5 by ROTB
# asm 1: pshufb ROTB,<xmm5=int6464#6
# asm 2: pshufb ROTB,<xmm5=%xmm5
pshufb ROTB,%xmm5

# qhasm:       xmm7 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm7=int6464#8
# asm 2: pxor  <xmm2=%xmm2,<xmm7=%xmm7
pxor  %xmm2,%xmm7

# qhasm:       xmm4 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm4=int6464#5
# asm 2: pxor  <xmm1=%xmm1,<xmm4=%xmm4
pxor  %xmm1,%xmm4

# qhasm:       xmm7 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm7=int6464#8
# asm 2: pxor  <xmm0=%xmm0,<xmm7=%xmm7
pxor  %xmm0,%xmm7

# qhasm:       xmm2 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm2=int6464#3
# asm 2: pxor  <xmm4=%xmm4,<xmm2=%xmm2
pxor  %xmm4,%xmm2

# qhasm:       xmm6 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm6=int6464#7
# asm 2: pxor  <xmm0=%xmm0,<xmm6=%xmm6
pxor  %xmm0,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:       xmm6 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm6=int6464#7
# asm 2: pxor  <xmm5=%xmm5,<xmm6=%xmm6
pxor  %xmm5,%xmm6

# qhasm:       xmm6 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm6=int6464#7
# asm 2: pxor  <xmm3=%xmm3,<xmm6=%xmm6
pxor  %xmm3,%xmm6

# qhasm:       xmm5 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm5=int6464#6
# asm 2: pxor  <xmm7=%xmm7,<xmm5=%xmm5
pxor  %xmm7,%xmm5

# qhasm:       xmm6 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm6=int6464#7
# asm 2: pxor  <xmm1=%xmm1,<xmm6=%xmm6
pxor  %xmm1,%xmm6

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm4=int6464#5
# asm 2: pxor  <xmm5=%xmm5,<xmm4=%xmm4
pxor  %xmm5,%xmm4

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm11 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm11=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm11=%xmm8
movdqa %xmm5,%xmm8

# qhasm:       xmm10 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm10=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm10=%xmm9
movdqa %xmm1,%xmm9

# qhasm:       xmm9 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm9=int6464#11
# asm 2: movdqa <xmm7=%xmm7,>xmm9=%xmm10
movdqa %xmm7,%xmm10

# qhasm:       xmm13 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm13=int6464#12
# asm 2: movdqa <xmm4=%xmm4,>xmm13=%xmm11
movdqa %xmm4,%xmm11

# qhasm:       xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#13
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm12
movdqa %xmm2,%xmm12

# qhasm:       xmm11 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm11=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm11=%xmm8
pxor  %xmm3,%xmm8

# qhasm:       xmm10 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm10=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm10=%xmm9
pxor  %xmm4,%xmm9

# qhasm:       xmm9 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm9=int6464#11
# asm 2: pxor  <xmm6=%xmm6,<xmm9=%xmm10
pxor  %xmm6,%xmm10

# qhasm:       xmm13 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm13=int6464#12
# asm 2: pxor  <xmm3=%xmm3,<xmm13=%xmm11
pxor  %xmm3,%xmm11

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#13
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm12
pxor  %xmm0,%xmm12

# qhasm:       xmm14 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm14=int6464#14
# asm 2: movdqa <xmm11=%xmm8,>xmm14=%xmm13
movdqa %xmm8,%xmm13

# qhasm:       xmm8 = xmm10
# asm 1: movdqa <xmm10=int6464#10,>xmm8=int6464#15
# asm 2: movdqa <xmm10=%xmm9,>xmm8=%xmm14
movdqa %xmm9,%xmm14

# qhasm:       xmm15 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm15=int6464#16
# asm 2: movdqa <xmm11=%xmm8,>xmm15=%xmm15
movdqa %xmm8,%xmm15

# qhasm:       xmm10 |= xmm9
# asm 1: por   <xmm9=int6464#11,<xmm10=int6464#10
# asm 2: por   <xmm9=%xmm10,<xmm10=%xmm9
por   %xmm10,%xmm9

# qhasm:       xmm11 |= xmm12
# asm 1: por   <xmm12=int6464#13,<xmm11=int6464#9
# asm 2: por   <xmm12=%xmm12,<xmm11=%xmm8
por   %xmm12,%xmm8

# qhasm:       xmm15 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm15=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm15=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm14 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm14=int6464#14
# asm 2: pand  <xmm12=%xmm12,<xmm14=%xmm13
pand  %xmm12,%xmm13

# qhasm:       xmm8 &= xmm9
# asm 1: pand  <xmm9=int6464#11,<xmm8=int6464#15
# asm 2: pand  <xmm9=%xmm10,<xmm8=%xmm14
pand  %xmm10,%xmm14

# qhasm:       xmm12 ^= xmm9
# asm 1: pxor  <xmm9=int6464#11,<xmm12=int6464#13
# asm 2: pxor  <xmm9=%xmm10,<xmm12=%xmm12
pxor  %xmm10,%xmm12

# qhasm:       xmm15 &= xmm12
# asm 1: pand  <xmm12=int6464#13,<xmm15=int6464#16
# asm 2: pand  <xmm12=%xmm12,<xmm15=%xmm15
pand  %xmm12,%xmm15

# qhasm:       xmm12 = xmm6
# asm 1: movdqa <xmm6=int6464#7,>xmm12=int6464#11
# asm 2: movdqa <xmm6=%xmm6,>xmm12=%xmm10
movdqa %xmm6,%xmm10

# qhasm:       xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#11
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm10
pxor  %xmm0,%xmm10

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#11,<xmm13=int6464#12
# asm 2: pand  <xmm12=%xmm10,<xmm13=%xmm11
pand  %xmm10,%xmm11

# qhasm:       xmm11 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm11=int6464#9
# asm 2: pxor  <xmm13=%xmm11,<xmm11=%xmm8
pxor  %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm13 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm13=int6464#11
# asm 2: movdqa <xmm5=%xmm5,>xmm13=%xmm10
movdqa %xmm5,%xmm10

# qhasm:       xmm13 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm13=int6464#11
# asm 2: pxor  <xmm1=%xmm1,<xmm13=%xmm10
pxor  %xmm1,%xmm10

# qhasm:       xmm12 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm12=int6464#12
# asm 2: movdqa <xmm7=%xmm7,>xmm12=%xmm11
movdqa %xmm7,%xmm11

# qhasm:       xmm9 = xmm13
# asm 1: movdqa <xmm13=int6464#11,>xmm9=int6464#13
# asm 2: movdqa <xmm13=%xmm10,>xmm9=%xmm12
movdqa %xmm10,%xmm12

# qhasm:       xmm12 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm12=int6464#12
# asm 2: pxor  <xmm2=%xmm2,<xmm12=%xmm11
pxor  %xmm2,%xmm11

# qhasm:       xmm9 |= xmm12
# asm 1: por   <xmm12=int6464#12,<xmm9=int6464#13
# asm 2: por   <xmm12=%xmm11,<xmm9=%xmm12
por   %xmm11,%xmm12

# qhasm:       xmm13 &= xmm12
# asm 1: pand  <xmm12=int6464#12,<xmm13=int6464#11
# asm 2: pand  <xmm12=%xmm11,<xmm13=%xmm10
pand  %xmm11,%xmm10

# qhasm:       xmm8 ^= xmm13
# asm 1: pxor  <xmm13=int6464#11,<xmm8=int6464#15
# asm 2: pxor  <xmm13=%xmm10,<xmm8=%xmm14
pxor  %xmm10,%xmm14

# qhasm:       xmm11 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm11=int6464#9
# asm 2: pxor  <xmm15=%xmm15,<xmm11=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm10=int6464#10
# asm 2: pxor  <xmm14=%xmm13,<xmm10=%xmm9
pxor  %xmm13,%xmm9

# qhasm:       xmm9 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm15=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm8 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm8=int6464#15
# asm 2: pxor  <xmm14=%xmm13,<xmm8=%xmm14
pxor  %xmm13,%xmm14

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm12 = xmm4
# asm 1: movdqa <xmm4=int6464#5,>xmm12=int6464#11
# asm 2: movdqa <xmm4=%xmm4,>xmm12=%xmm10
movdqa %xmm4,%xmm10

# qhasm:       xmm13 = xmm3
# asm 1: movdqa <xmm3=int6464#4,>xmm13=int6464#12
# asm 2: movdqa <xmm3=%xmm3,>xmm13=%xmm11
movdqa %xmm3,%xmm11

# qhasm:       xmm14 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm14=int6464#14
# asm 2: movdqa <xmm1=%xmm1,>xmm14=%xmm13
movdqa %xmm1,%xmm13

# qhasm:       xmm15 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm15=int6464#16
# asm 2: movdqa <xmm5=%xmm5,>xmm15=%xmm15
movdqa %xmm5,%xmm15

# qhasm:       xmm12 &= xmm6
# asm 1: pand  <xmm6=int6464#7,<xmm12=int6464#11
# asm 2: pand  <xmm6=%xmm6,<xmm12=%xmm10
pand  %xmm6,%xmm10

# qhasm:       xmm13 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm13=int6464#12
# asm 2: pand  <xmm0=%xmm0,<xmm13=%xmm11
pand  %xmm0,%xmm11

# qhasm:       xmm14 &= xmm7
# asm 1: pand  <xmm7=int6464#8,<xmm14=int6464#14
# asm 2: pand  <xmm7=%xmm7,<xmm14=%xmm13
pand  %xmm7,%xmm13

# qhasm:       xmm15 |= xmm2
# asm 1: por   <xmm2=int6464#3,<xmm15=int6464#16
# asm 2: por   <xmm2=%xmm2,<xmm15=%xmm15
por   %xmm2,%xmm15

# qhasm:       xmm11 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm11=int6464#9
# asm 2: pxor  <xmm12=%xmm10,<xmm11=%xmm8
pxor  %xmm10,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#12,<xmm10=int6464#10
# asm 2: pxor  <xmm13=%xmm11,<xmm10=%xmm9
pxor  %xmm11,%xmm9

# qhasm:       xmm9 ^= xmm14
# asm 1: pxor  <xmm14=int6464#14,<xmm9=int6464#13
# asm 2: pxor  <xmm14=%xmm13,<xmm9=%xmm12
pxor  %xmm13,%xmm12

# qhasm:       xmm8 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm8=int6464#15
# asm 2: pxor  <xmm15=%xmm15,<xmm8=%xmm14
pxor  %xmm15,%xmm14

# qhasm:       xmm12 = xmm11
# asm 1: movdqa <xmm11=int6464#9,>xmm12=int6464#11
# asm 2: movdqa <xmm11=%xmm8,>xmm12=%xmm10
movdqa %xmm8,%xmm10

# qhasm:       xmm12 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm12=int6464#11
# asm 2: pxor  <xmm10=%xmm9,<xmm12=%xmm10
pxor  %xmm9,%xmm10

# qhasm:       xmm11 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm11=int6464#9
# asm 2: pand  <xmm9=%xmm12,<xmm11=%xmm8
pand  %xmm12,%xmm8

# qhasm:       xmm14 = xmm8
# asm 1: movdqa <xmm8=int6464#15,>xmm14=int6464#12
# asm 2: movdqa <xmm8=%xmm14,>xmm14=%xmm11
movdqa %xmm14,%xmm11

# qhasm:       xmm14 ^= xmm11
# asm 1: pxor  <xmm11=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm11=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm15 = xmm12
# asm 1: movdqa <xmm12=int6464#11,>xmm15=int6464#14
# asm 2: movdqa <xmm12=%xmm10,>xmm15=%xmm13
movdqa %xmm10,%xmm13

# qhasm:       xmm15 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm15=int6464#14
# asm 2: pand  <xmm14=%xmm11,<xmm15=%xmm13
pand  %xmm11,%xmm13

# qhasm:       xmm15 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm15=int6464#14
# asm 2: pxor  <xmm10=%xmm9,<xmm15=%xmm13
pxor  %xmm9,%xmm13

# qhasm:       xmm13 = xmm9
# asm 1: movdqa <xmm9=int6464#13,>xmm13=int6464#16
# asm 2: movdqa <xmm9=%xmm12,>xmm13=%xmm15
movdqa %xmm12,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm11 ^= xmm10
# asm 1: pxor  <xmm10=int6464#10,<xmm11=int6464#9
# asm 2: pxor  <xmm10=%xmm9,<xmm11=%xmm8
pxor  %xmm9,%xmm8

# qhasm:       xmm13 &= xmm11
# asm 1: pand  <xmm11=int6464#9,<xmm13=int6464#16
# asm 2: pand  <xmm11=%xmm8,<xmm13=%xmm15
pand  %xmm8,%xmm15

# qhasm:       xmm13 ^= xmm8
# asm 1: pxor  <xmm8=int6464#15,<xmm13=int6464#16
# asm 2: pxor  <xmm8=%xmm14,<xmm13=%xmm15
pxor  %xmm14,%xmm15

# qhasm:       xmm9 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm9=int6464#13
# asm 2: pxor  <xmm13=%xmm15,<xmm9=%xmm12
pxor  %xmm15,%xmm12

# qhasm:       xmm10 = xmm14
# asm 1: movdqa <xmm14=int6464#12,>xmm10=int6464#9
# asm 2: movdqa <xmm14=%xmm11,>xmm10=%xmm8
movdqa %xmm11,%xmm8

# qhasm:       xmm10 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm10=int6464#9
# asm 2: pxor  <xmm13=%xmm15,<xmm10=%xmm8
pxor  %xmm15,%xmm8

# qhasm:       xmm10 &= xmm8
# asm 1: pand  <xmm8=int6464#15,<xmm10=int6464#9
# asm 2: pand  <xmm8=%xmm14,<xmm10=%xmm8
pand  %xmm14,%xmm8

# qhasm:       xmm9 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm9=int6464#13
# asm 2: pxor  <xmm10=%xmm8,<xmm9=%xmm12
pxor  %xmm8,%xmm12

# qhasm:       xmm14 ^= xmm10
# asm 1: pxor  <xmm10=int6464#9,<xmm14=int6464#12
# asm 2: pxor  <xmm10=%xmm8,<xmm14=%xmm11
pxor  %xmm8,%xmm11

# qhasm:       xmm14 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm14=int6464#12
# asm 2: pand  <xmm15=%xmm13,<xmm14=%xmm11
pand  %xmm13,%xmm11

# qhasm:       xmm14 ^= xmm12
# asm 1: pxor  <xmm12=int6464#11,<xmm14=int6464#12
# asm 2: pxor  <xmm12=%xmm10,<xmm14=%xmm11
pxor  %xmm10,%xmm11

# qhasm:         xmm12 = xmm2
# asm 1: movdqa <xmm2=int6464#3,>xmm12=int6464#9
# asm 2: movdqa <xmm2=%xmm2,>xmm12=%xmm8
movdqa %xmm2,%xmm8

# qhasm:         xmm8 = xmm7
# asm 1: movdqa <xmm7=int6464#8,>xmm8=int6464#10
# asm 2: movdqa <xmm7=%xmm7,>xmm8=%xmm9
movdqa %xmm7,%xmm9

# qhasm:           xmm10 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm10=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm10=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm10 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm10=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm10=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm10 &= xmm2
# asm 1: pand  <xmm2=int6464#3,<xmm10=int6464#11
# asm 2: pand  <xmm2=%xmm2,<xmm10=%xmm10
pand  %xmm2,%xmm10

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm2 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm2=int6464#3
# asm 2: pand  <xmm14=%xmm11,<xmm2=%xmm2
pand  %xmm11,%xmm2

# qhasm:           xmm7 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm7=int6464#8
# asm 2: pand  <xmm15=%xmm13,<xmm7=%xmm7
pand  %xmm13,%xmm7

# qhasm:           xmm2 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm2=int6464#3
# asm 2: pxor  <xmm7=%xmm7,<xmm2=%xmm2
pxor  %xmm7,%xmm2

# qhasm:           xmm7 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm7=int6464#8
# asm 2: pxor  <xmm10=%xmm10,<xmm7=%xmm7
pxor  %xmm10,%xmm7

# qhasm:         xmm12 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm12=int6464#9
# asm 2: pxor  <xmm0=%xmm0,<xmm12=%xmm8
pxor  %xmm0,%xmm8

# qhasm:         xmm8 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm8=int6464#10
# asm 2: pxor  <xmm6=%xmm6,<xmm8=%xmm9
pxor  %xmm6,%xmm9

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm0
# asm 1: pand  <xmm0=int6464#1,<xmm10=int6464#11
# asm 2: pand  <xmm0=%xmm0,<xmm10=%xmm10
pand  %xmm0,%xmm10

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm0 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm0=int6464#1
# asm 2: pand  <xmm9=%xmm12,<xmm0=%xmm0
pand  %xmm12,%xmm0

# qhasm:           xmm6 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm6=int6464#7
# asm 2: pand  <xmm13=%xmm15,<xmm6=%xmm6
pand  %xmm15,%xmm6

# qhasm:           xmm0 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm0=int6464#1
# asm 2: pxor  <xmm6=%xmm6,<xmm0=%xmm0
pxor  %xmm6,%xmm0

# qhasm:           xmm6 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm6=int6464#7
# asm 2: pxor  <xmm10=%xmm10,<xmm6=%xmm6
pxor  %xmm10,%xmm6

# qhasm:         xmm2 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm2=int6464#3
# asm 2: pxor  <xmm12=%xmm8,<xmm2=%xmm2
pxor  %xmm8,%xmm2

# qhasm:         xmm0 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm12=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:         xmm7 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm7=int6464#8
# asm 2: pxor  <xmm8=%xmm9,<xmm7=%xmm7
pxor  %xmm9,%xmm7

# qhasm:         xmm6 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm6=int6464#7
# asm 2: pxor  <xmm8=%xmm9,<xmm6=%xmm6
pxor  %xmm9,%xmm6

# qhasm:         xmm12 = xmm5
# asm 1: movdqa <xmm5=int6464#6,>xmm12=int6464#9
# asm 2: movdqa <xmm5=%xmm5,>xmm12=%xmm8
movdqa %xmm5,%xmm8

# qhasm:         xmm8 = xmm1
# asm 1: movdqa <xmm1=int6464#2,>xmm8=int6464#10
# asm 2: movdqa <xmm1=%xmm1,>xmm8=%xmm9
movdqa %xmm1,%xmm9

# qhasm:         xmm12 ^= xmm3
# asm 1: pxor  <xmm3=int6464#4,<xmm12=int6464#9
# asm 2: pxor  <xmm3=%xmm3,<xmm12=%xmm8
pxor  %xmm3,%xmm8

# qhasm:         xmm8 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm8=int6464#10
# asm 2: pxor  <xmm4=%xmm4,<xmm8=%xmm9
pxor  %xmm4,%xmm9

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm12
# asm 1: pand  <xmm12=int6464#9,<xmm11=int6464#11
# asm 2: pand  <xmm12=%xmm8,<xmm11=%xmm10
pand  %xmm8,%xmm10

# qhasm:           xmm12 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm12=int6464#9
# asm 2: pxor  <xmm8=%xmm9,<xmm12=%xmm8
pxor  %xmm9,%xmm8

# qhasm:           xmm12 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm12=int6464#9
# asm 2: pand  <xmm14=%xmm11,<xmm12=%xmm8
pand  %xmm11,%xmm8

# qhasm:           xmm8 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm8=int6464#10
# asm 2: pand  <xmm15=%xmm13,<xmm8=%xmm9
pand  %xmm13,%xmm9

# qhasm:           xmm8 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm8=int6464#10
# asm 2: pxor  <xmm12=%xmm8,<xmm8=%xmm9
pxor  %xmm8,%xmm9

# qhasm:           xmm12 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm12=int6464#9
# asm 2: pxor  <xmm11=%xmm10,<xmm12=%xmm8
pxor  %xmm10,%xmm8

# qhasm:           xmm10 = xmm13
# asm 1: movdqa <xmm13=int6464#16,>xmm10=int6464#11
# asm 2: movdqa <xmm13=%xmm15,>xmm10=%xmm10
movdqa %xmm15,%xmm10

# qhasm:           xmm10 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm10=int6464#11
# asm 2: pxor  <xmm9=%xmm12,<xmm10=%xmm10
pxor  %xmm12,%xmm10

# qhasm:           xmm10 &= xmm3
# asm 1: pand  <xmm3=int6464#4,<xmm10=int6464#11
# asm 2: pand  <xmm3=%xmm3,<xmm10=%xmm10
pand  %xmm3,%xmm10

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm3 &= xmm9
# asm 1: pand  <xmm9=int6464#13,<xmm3=int6464#4
# asm 2: pand  <xmm9=%xmm12,<xmm3=%xmm3
pand  %xmm12,%xmm3

# qhasm:           xmm4 &= xmm13
# asm 1: pand  <xmm13=int6464#16,<xmm4=int6464#5
# asm 2: pand  <xmm13=%xmm15,<xmm4=%xmm4
pand  %xmm15,%xmm4

# qhasm:           xmm3 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm3=int6464#4
# asm 2: pxor  <xmm4=%xmm4,<xmm3=%xmm3
pxor  %xmm4,%xmm3

# qhasm:           xmm4 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm4=int6464#5
# asm 2: pxor  <xmm10=%xmm10,<xmm4=%xmm4
pxor  %xmm10,%xmm4

# qhasm:         xmm15 ^= xmm13
# asm 1: pxor  <xmm13=int6464#16,<xmm15=int6464#14
# asm 2: pxor  <xmm13=%xmm15,<xmm15=%xmm13
pxor  %xmm15,%xmm13

# qhasm:         xmm14 ^= xmm9
# asm 1: pxor  <xmm9=int6464#13,<xmm14=int6464#12
# asm 2: pxor  <xmm9=%xmm12,<xmm14=%xmm11
pxor  %xmm12,%xmm11

# qhasm:           xmm11 = xmm15
# asm 1: movdqa <xmm15=int6464#14,>xmm11=int6464#11
# asm 2: movdqa <xmm15=%xmm13,>xmm11=%xmm10
movdqa %xmm13,%xmm10

# qhasm:           xmm11 ^= xmm14
# asm 1: pxor  <xmm14=int6464#12,<xmm11=int6464#11
# asm 2: pxor  <xmm14=%xmm11,<xmm11=%xmm10
pxor  %xmm11,%xmm10

# qhasm:           xmm11 &= xmm5
# asm 1: pand  <xmm5=int6464#6,<xmm11=int6464#11
# asm 2: pand  <xmm5=%xmm5,<xmm11=%xmm10
pand  %xmm5,%xmm10

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm5 &= xmm14
# asm 1: pand  <xmm14=int6464#12,<xmm5=int6464#6
# asm 2: pand  <xmm14=%xmm11,<xmm5=%xmm5
pand  %xmm11,%xmm5

# qhasm:           xmm1 &= xmm15
# asm 1: pand  <xmm15=int6464#14,<xmm1=int6464#2
# asm 2: pand  <xmm15=%xmm13,<xmm1=%xmm1
pand  %xmm13,%xmm1

# qhasm:           xmm5 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm5=int6464#6
# asm 2: pxor  <xmm1=%xmm1,<xmm5=%xmm5
pxor  %xmm1,%xmm5

# qhasm:           xmm1 ^= xmm11
# asm 1: pxor  <xmm11=int6464#11,<xmm1=int6464#2
# asm 2: pxor  <xmm11=%xmm10,<xmm1=%xmm1
pxor  %xmm10,%xmm1

# qhasm:         xmm5 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm5=int6464#6
# asm 2: pxor  <xmm12=%xmm8,<xmm5=%xmm5
pxor  %xmm8,%xmm5

# qhasm:         xmm3 ^= xmm12
# asm 1: pxor  <xmm12=int6464#9,<xmm3=int6464#4
# asm 2: pxor  <xmm12=%xmm8,<xmm3=%xmm3
pxor  %xmm8,%xmm3

# qhasm:         xmm1 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm8=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:         xmm4 ^= xmm8
# asm 1: pxor  <xmm8=int6464#10,<xmm4=int6464#5
# asm 2: pxor  <xmm8=%xmm9,<xmm4=%xmm4
pxor  %xmm9,%xmm4

# qhasm:       xmm5 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm5=int6464#6
# asm 2: pxor  <xmm0=%xmm0,<xmm5=%xmm5
pxor  %xmm0,%xmm5

# qhasm:       xmm1 ^= xmm2
# asm 1: pxor  <xmm2=int6464#3,<xmm1=int6464#2
# asm 2: pxor  <xmm2=%xmm2,<xmm1=%xmm1
pxor  %xmm2,%xmm1

# qhasm:       xmm3 ^= xmm5
# asm 1: pxor  <xmm5=int6464#6,<xmm3=int6464#4
# asm 2: pxor  <xmm5=%xmm5,<xmm3=%xmm3
pxor  %xmm5,%xmm3

# qhasm:       xmm2 ^= xmm0
# asm 1: pxor  <xmm0=int6464#1,<xmm2=int6464#3
# asm 2: pxor  <xmm0=%xmm0,<xmm2=%xmm2
pxor  %xmm0,%xmm2

# qhasm:       xmm0 ^= xmm1
# asm 1: pxor  <xmm1=int6464#2,<xmm0=int6464#1
# asm 2: pxor  <xmm1=%xmm1,<xmm0=%xmm0
pxor  %xmm1,%xmm0

# qhasm:       xmm1 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm1=int6464#2
# asm 2: pxor  <xmm7=%xmm7,<xmm1=%xmm1
pxor  %xmm7,%xmm1

# qhasm:       xmm7 ^= xmm4
# asm 1: pxor  <xmm4=int6464#5,<xmm7=int6464#8
# asm 2: pxor  <xmm4=%xmm4,<xmm7=%xmm7
pxor  %xmm4,%xmm7

# qhasm:       xmm3 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm3=int6464#4
# asm 2: pxor  <xmm7=%xmm7,<xmm3=%xmm3
pxor  %xmm7,%xmm3

# qhasm:       xmm4 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm4=int6464#5
# asm 2: pxor  <xmm6=%xmm6,<xmm4=%xmm4
pxor  %xmm6,%xmm4

# qhasm:       xmm6 ^= xmm7
# asm 1: pxor  <xmm7=int6464#8,<xmm6=int6464#7
# asm 2: pxor  <xmm7=%xmm7,<xmm6=%xmm6
pxor  %xmm7,%xmm6

# qhasm:       xmm2 ^= xmm6
# asm 1: pxor  <xmm6=int6464#7,<xmm2=int6464#3
# asm 2: pxor  <xmm6=%xmm6,<xmm2=%xmm2
pxor  %xmm6,%xmm2

# qhasm:   xmm1 ^= RCON
# asm 1: pxor  RCON,<xmm1=int6464#2
# asm 2: pxor  RCON,<xmm1=%xmm1
pxor  RCON,%xmm1

# qhasm:   xmm3 ^= RCON
# asm 1: pxor  RCON,<xmm3=int6464#4
# asm 2: pxor  RCON,<xmm3=%xmm3
pxor  RCON,%xmm3

# qhasm:   xmm6 ^= RCON
# asm 1: pxor  RCON,<xmm6=int6464#7
# asm 2: pxor  RCON,<xmm6=%xmm6
pxor  RCON,%xmm6

# qhasm:   xmm5 ^= RCON
# asm 1: pxor  RCON,<xmm5=int6464#6
# asm 2: pxor  RCON,<xmm5=%xmm5
pxor  RCON,%xmm5

# qhasm:   shuffle bytes of xmm0 by EXPB0
# asm 1: pshufb EXPB0,<xmm0=int6464#1
# asm 2: pshufb EXPB0,<xmm0=%xmm0
pshufb EXPB0,%xmm0

# qhasm:   shuffle bytes of xmm1 by EXPB0
# asm 1: pshufb EXPB0,<xmm1=int6464#2
# asm 2: pshufb EXPB0,<xmm1=%xmm1
pshufb EXPB0,%xmm1

# qhasm:   shuffle bytes of xmm3 by EXPB0
# asm 1: pshufb EXPB0,<xmm3=int6464#4
# asm 2: pshufb EXPB0,<xmm3=%xmm3
pshufb EXPB0,%xmm3

# qhasm:   shuffle bytes of xmm2 by EXPB0
# asm 1: pshufb EXPB0,<xmm2=int6464#3
# asm 2: pshufb EXPB0,<xmm2=%xmm2
pshufb EXPB0,%xmm2

# qhasm:   shuffle bytes of xmm6 by EXPB0
# asm 1: pshufb EXPB0,<xmm6=int6464#7
# asm 2: pshufb EXPB0,<xmm6=%xmm6
pshufb EXPB0,%xmm6

# qhasm:   shuffle bytes of xmm5 by EXPB0
# asm 1: pshufb EXPB0,<xmm5=int6464#6
# asm 2: pshufb EXPB0,<xmm5=%xmm5
pshufb EXPB0,%xmm5

# qhasm:   shuffle bytes of xmm4 by EXPB0
# asm 1: pshufb EXPB0,<xmm4=int6464#5
# asm 2: pshufb EXPB0,<xmm4=%xmm4
pshufb EXPB0,%xmm4

# qhasm:   shuffle bytes of xmm7 by EXPB0
# asm 1: pshufb EXPB0,<xmm7=int6464#8
# asm 2: pshufb EXPB0,<xmm7=%xmm7
pshufb EXPB0,%xmm7

# qhasm:   xmm8 = *(int128 *)(c + 1152)
# asm 1: movdqa 1152(<c=int64#1),>xmm8=int6464#9
# asm 2: movdqa 1152(<c=%rdi),>xmm8=%xmm8
movdqa 1152(%rdi),%xmm8

# qhasm:   xmm9 = *(int128 *)(c + 1168)
# asm 1: movdqa 1168(<c=int64#1),>xmm9=int6464#10
# asm 2: movdqa 1168(<c=%rdi),>xmm9=%xmm9
movdqa 1168(%rdi),%xmm9

# qhasm:   xmm10 = *(int128 *)(c + 1184)
# asm 1: movdqa 1184(<c=int64#1),>xmm10=int6464#11
# asm 2: movdqa 1184(<c=%rdi),>xmm10=%xmm10
movdqa 1184(%rdi),%xmm10

# qhasm:   xmm11 = *(int128 *)(c + 1200)
# asm 1: movdqa 1200(<c=int64#1),>xmm11=int6464#12
# asm 2: movdqa 1200(<c=%rdi),>xmm11=%xmm11
movdqa 1200(%rdi),%xmm11

# qhasm:   xmm12 = *(int128 *)(c + 1216)
# asm 1: movdqa 1216(<c=int64#1),>xmm12=int6464#13
# asm 2: movdqa 1216(<c=%rdi),>xmm12=%xmm12
movdqa 1216(%rdi),%xmm12

# qhasm:   xmm13 = *(int128 *)(c + 1232)
# asm 1: movdqa 1232(<c=int64#1),>xmm13=int6464#14
# asm 2: movdqa 1232(<c=%rdi),>xmm13=%xmm13
movdqa 1232(%rdi),%xmm13

# qhasm:   xmm14 = *(int128 *)(c + 1248)
# asm 1: movdqa 1248(<c=int64#1),>xmm14=int6464#15
# asm 2: movdqa 1248(<c=%rdi),>xmm14=%xmm14
movdqa 1248(%rdi),%xmm14

# qhasm:   xmm15 = *(int128 *)(c + 1264)
# asm 1: movdqa 1264(<c=int64#1),>xmm15=int6464#16
# asm 2: movdqa 1264(<c=%rdi),>xmm15=%xmm15
movdqa 1264(%rdi),%xmm15

# qhasm:   xmm8 ^= ONE
# asm 1: pxor  ONE,<xmm8=int6464#9
# asm 2: pxor  ONE,<xmm8=%xmm8
pxor  ONE,%xmm8

# qhasm:   xmm9 ^= ONE
# asm 1: pxor  ONE,<xmm9=int6464#10
# asm 2: pxor  ONE,<xmm9=%xmm9
pxor  ONE,%xmm9

# qhasm:   xmm13 ^= ONE
# asm 1: pxor  ONE,<xmm13=int6464#14
# asm 2: pxor  ONE,<xmm13=%xmm13
pxor  ONE,%xmm13

# qhasm:   xmm14 ^= ONE
# asm 1: pxor  ONE,<xmm14=int6464#15
# asm 2: pxor  ONE,<xmm14=%xmm14
pxor  ONE,%xmm14

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   uint32323232 xmm8 >>= 8
# asm 1: psrld $8,<xmm8=int6464#9
# asm 2: psrld $8,<xmm8=%xmm8
psrld $8,%xmm8

# qhasm:   uint32323232 xmm9 >>= 8
# asm 1: psrld $8,<xmm9=int6464#10
# asm 2: psrld $8,<xmm9=%xmm9
psrld $8,%xmm9

# qhasm:   uint32323232 xmm10 >>= 8
# asm 1: psrld $8,<xmm10=int6464#11
# asm 2: psrld $8,<xmm10=%xmm10
psrld $8,%xmm10

# qhasm:   uint32323232 xmm11 >>= 8
# asm 1: psrld $8,<xmm11=int6464#12
# asm 2: psrld $8,<xmm11=%xmm11
psrld $8,%xmm11

# qhasm:   uint32323232 xmm12 >>= 8
# asm 1: psrld $8,<xmm12=int6464#13
# asm 2: psrld $8,<xmm12=%xmm12
psrld $8,%xmm12

# qhasm:   uint32323232 xmm13 >>= 8
# asm 1: psrld $8,<xmm13=int6464#14
# asm 2: psrld $8,<xmm13=%xmm13
psrld $8,%xmm13

# qhasm:   uint32323232 xmm14 >>= 8
# asm 1: psrld $8,<xmm14=int6464#15
# asm 2: psrld $8,<xmm14=%xmm14
psrld $8,%xmm14

# qhasm:   uint32323232 xmm15 >>= 8
# asm 1: psrld $8,<xmm15=int6464#16
# asm 2: psrld $8,<xmm15=%xmm15
psrld $8,%xmm15

# qhasm:   xmm0 ^= xmm8
# asm 1: pxor  <xmm8=int6464#9,<xmm0=int6464#1
# asm 2: pxor  <xmm8=%xmm8,<xmm0=%xmm0
pxor  %xmm8,%xmm0

# qhasm:   xmm1 ^= xmm9
# asm 1: pxor  <xmm9=int6464#10,<xmm1=int6464#2
# asm 2: pxor  <xmm9=%xmm9,<xmm1=%xmm1
pxor  %xmm9,%xmm1

# qhasm:   xmm3 ^= xmm10
# asm 1: pxor  <xmm10=int6464#11,<xmm3=int6464#4
# asm 2: pxor  <xmm10=%xmm10,<xmm3=%xmm3
pxor  %xmm10,%xmm3

# qhasm:   xmm2 ^= xmm11
# asm 1: pxor  <xmm11=int6464#12,<xmm2=int6464#3
# asm 2: pxor  <xmm11=%xmm11,<xmm2=%xmm2
pxor  %xmm11,%xmm2

# qhasm:   xmm6 ^= xmm12
# asm 1: pxor  <xmm12=int6464#13,<xmm6=int6464#7
# asm 2: pxor  <xmm12=%xmm12,<xmm6=%xmm6
pxor  %xmm12,%xmm6

# qhasm:   xmm5 ^= xmm13
# asm 1: pxor  <xmm13=int6464#14,<xmm5=int6464#6
# asm 2: pxor  <xmm13=%xmm13,<xmm5=%xmm5
pxor  %xmm13,%xmm5

# qhasm:   xmm4 ^= xmm14
# asm 1: pxor  <xmm14=int6464#15,<xmm4=int6464#5
# asm 2: pxor  <xmm14=%xmm14,<xmm4=%xmm4
pxor  %xmm14,%xmm4

# qhasm:   xmm7 ^= xmm15
# asm 1: pxor  <xmm15=int6464#16,<xmm7=int6464#8
# asm 2: pxor  <xmm15=%xmm15,<xmm7=%xmm7
pxor  %xmm15,%xmm7

# qhasm:   shuffle bytes of xmm0 by M0
# asm 1: pshufb M0,<xmm0=int6464#1
# asm 2: pshufb M0,<xmm0=%xmm0
pshufb M0,%xmm0

# qhasm:   shuffle bytes of xmm1 by M0
# asm 1: pshufb M0,<xmm1=int6464#2
# asm 2: pshufb M0,<xmm1=%xmm1
pshufb M0,%xmm1

# qhasm:   shuffle bytes of xmm4 by M0
# asm 1: pshufb M0,<xmm4=int6464#5
# asm 2: pshufb M0,<xmm4=%xmm4
pshufb M0,%xmm4

# qhasm:   shuffle bytes of xmm6 by M0
# asm 1: pshufb M0,<xmm6=int6464#7
# asm 2: pshufb M0,<xmm6=%xmm6
pshufb M0,%xmm6

# qhasm:   shuffle bytes of xmm3 by M0
# asm 1: pshufb M0,<xmm3=int6464#4
# asm 2: pshufb M0,<xmm3=%xmm3
pshufb M0,%xmm3

# qhasm:   shuffle bytes of xmm7 by M0
# asm 1: pshufb M0,<xmm7=int6464#8
# asm 2: pshufb M0,<xmm7=%xmm7
pshufb M0,%xmm7

# qhasm:   shuffle bytes of xmm2 by M0
# asm 1: pshufb M0,<xmm2=int6464#3
# asm 2: pshufb M0,<xmm2=%xmm2
pshufb M0,%xmm2

# qhasm:   shuffle bytes of xmm5 by M0
# asm 1: pshufb M0,<xmm5=int6464#6
# asm 2: pshufb M0,<xmm5=%xmm5
pshufb M0,%xmm5

# qhasm:   *(int128 *)(c + 1280) = xmm0
# asm 1: movdqa <xmm0=int6464#1,1280(<c=int64#1)
# asm 2: movdqa <xmm0=%xmm0,1280(<c=%rdi)
movdqa %xmm0,1280(%rdi)

# qhasm:   *(int128 *)(c + 1296) = xmm1
# asm 1: movdqa <xmm1=int6464#2,1296(<c=int64#1)
# asm 2: movdqa <xmm1=%xmm1,1296(<c=%rdi)
movdqa %xmm1,1296(%rdi)

# qhasm:   *(int128 *)(c + 1312) = xmm3
# asm 1: movdqa <xmm3=int6464#4,1312(<c=int64#1)
# asm 2: movdqa <xmm3=%xmm3,1312(<c=%rdi)
movdqa %xmm3,1312(%rdi)

# qhasm:   *(int128 *)(c + 1328) = xmm2
# asm 1: movdqa <xmm2=int6464#3,1328(<c=int64#1)
# asm 2: movdqa <xmm2=%xmm2,1328(<c=%rdi)
movdqa %xmm2,1328(%rdi)

# qhasm:   *(int128 *)(c + 1344) = xmm6
# asm 1: movdqa <xmm6=int6464#7,1344(<c=int64#1)
# asm 2: movdqa <xmm6=%xmm6,1344(<c=%rdi)
movdqa %xmm6,1344(%rdi)

# qhasm:   *(int128 *)(c + 1360) = xmm5
# asm 1: movdqa <xmm5=int6464#6,1360(<c=int64#1)
# asm 2: movdqa <xmm5=%xmm5,1360(<c=%rdi)
movdqa %xmm5,1360(%rdi)

# qhasm:   *(int128 *)(c + 1376) = xmm4
# asm 1: movdqa <xmm4=int6464#5,1376(<c=int64#1)
# asm 2: movdqa <xmm4=%xmm4,1376(<c=%rdi)
movdqa %xmm4,1376(%rdi)

# qhasm:   *(int128 *)(c + 1392) = xmm7
# asm 1: movdqa <xmm7=int6464#8,1392(<c=int64#1)
# asm 2: movdqa <xmm7=%xmm7,1392(<c=%rdi)
movdqa %xmm7,1392(%rdi)

# qhasm: leave
add %r11,%rsp
mov %rdi,%rax
mov %rsi,%rdx
ret
# Author: Emilia Käsper and Peter Schwabe
# Date: 2009-03-19
# Public domain

.data

.globl BM31
.globl BM30
.globl BM29
.globl BM28

.globl BM27
.globl BM26
.globl BM25
.globl BM24

.globl BM23
.globl BM22
.globl BM21
.globl BM20

.globl BM19
.globl BM18
.globl BM17
.globl BM16

.globl BM15
.globl BM14
.globl BM13
.globl BM12

.globl BM11
.globl BM10
.globl BM09
.globl BM08

.globl BM07
.globl BM06
.globl BM05
.globl BM04

.globl BM03
.globl BM02
.globl BM01
.globl BM00

.globl REVERS

.globl BIT063
.globl BIT064
.globl BIT127
.globl GCMPOL

.globl SWAP32
.globl M0SWAP
.globl RCON
.globl ROTB
.globl EXPB0
.globl ONE
.globl BS0
.globl BS1
.globl BS2
.globl CTRINC1
.globl CTRINC2
.globl CTRINC3
.globl CTRINC4
.globl CTRINC5
.globl CTRINC6
.globl CTRINC7
.globl RCTRINC1
.globl RCTRINC2
.globl RCTRINC3
.globl RCTRINC4
.globl RCTRINC5
.globl RCTRINC6
.globl RCTRINC7
.globl M0
.globl M0SR
.globl SRM0
.globl SR
.globl PTRMSK

.p2align 6
#.align 16

#.section .rodata

RCON: .int 0x00000000, 0x00000000, 0x00000000, 0xffffffff
ROTB: .int 0x0c000000, 0x00000000, 0x04000000, 0x08000000
EXPB0: .int 0x03030303, 0x07070707, 0x0b0b0b0b, 0x0f0f0f0f
CTRINC1: .int 0x00000001, 0x00000000, 0x00000000, 0x00000000
CTRINC2: .int 0x00000002, 0x00000000, 0x00000000, 0x00000000
CTRINC3: .int 0x00000003, 0x00000000, 0x00000000, 0x00000000
CTRINC4: .int 0x00000004, 0x00000000, 0x00000000, 0x00000000
CTRINC5: .int 0x00000005, 0x00000000, 0x00000000, 0x00000000
CTRINC6: .int 0x00000006, 0x00000000, 0x00000000, 0x00000000
CTRINC7: .int 0x00000007, 0x00000000, 0x00000000, 0x00000000

SWAP32: .int 0x00010203, 0x04050607, 0x08090a0b, 0x0c0d0e0f
RCTRINC1: .int 0x00000000, 0x00000000, 0x00000000, 0x00000001
RCTRINC2: .int 0x00000000, 0x00000000, 0x00000000, 0x00000002
RCTRINC3: .int 0x00000000, 0x00000000, 0x00000000, 0x00000003
RCTRINC4: .int 0x00000000, 0x00000000, 0x00000000, 0x00000004
RCTRINC5: .int 0x00000000, 0x00000000, 0x00000000, 0x00000005
RCTRINC6: .int 0x00000000, 0x00000000, 0x00000000, 0x00000006
RCTRINC7: .int 0x00000000, 0x00000000, 0x00000000, 0x00000007

REVERS: .quad 0x08090A0B0C0D0E0F, 0x0001020304050607

BIT063: .quad 0x0000000000000000, 0x0000000000000001
BIT064: .quad 0x8000000000000000, 0x0000000000000000
BIT127: .quad 0x0000000000000001, 0x0000000000000000
GCMPOL: .quad 0x0000000000000000, 0xE100000000000000

BM31: .quad 0x0000000100000001, 0x0000000100000001
BM30: .quad 0x0000000200000002, 0x0000000200000002
BM29: .quad 0x0000000400000004, 0x0000000400000004
BM28: .quad 0x0000000800000008, 0x0000000800000008

BM27: .quad 0x0000001000000010, 0x0000001000000010
BM26: .quad 0x0000002000000020, 0x0000002000000020
BM25: .quad 0x0000004000000040, 0x0000004000000040
BM24: .quad 0x0000008000000080, 0x0000008000000080

BM23: .quad 0x0000010000000100, 0x0000010000000100
BM22: .quad 0x0000020000000200, 0x0000020000000200
BM21: .quad 0x0000040000000400, 0x0000040000000400
BM20: .quad 0x0000080000000800, 0x0000080000000800

BM19: .quad 0x0000100000001000, 0x0000100000001000
BM18: .quad 0x0000200000002000, 0x0000200000002000
BM17: .quad 0x0000400000004000, 0x0000400000004000
BM16: .quad 0x0000800000008000, 0x0000800000008000

BM15: .quad 0x0001000000010000, 0x0001000000010000
BM14: .quad 0x0002000000020000, 0x0002000000020000
BM13: .quad 0x0004000000040000, 0x0004000000040000
BM12: .quad 0x0008000000080000, 0x0008000000080000

BM11: .quad 0x0010000000100000, 0x0010000000100000
BM10: .quad 0x0020000000200000, 0x0020000000200000
BM09: .quad 0x0040000000400000, 0x0040000000400000
BM08: .quad 0x0080000000800000, 0x0080000000800000

BM07: .quad 0x0100000001000000, 0x0100000001000000
BM06: .quad 0x0200000002000000, 0x0200000002000000
BM05: .quad 0x0400000004000000, 0x0400000004000000
BM04: .quad 0x0800000008000000, 0x0800000008000000

BM03: .quad 0x1000000010000000, 0x1000000010000000
BM02: .quad 0x2000000020000000, 0x2000000020000000
BM01: .quad 0x4000000040000000, 0x4000000040000000
BM00: .quad 0x8000000080000000, 0x8000000080000000

BS0: .quad 0x5555555555555555, 0x5555555555555555
BS1: .quad 0x3333333333333333, 0x3333333333333333
BS2: .quad 0x0f0f0f0f0f0f0f0f, 0x0f0f0f0f0f0f0f0f
ONE: .quad 0xffffffffffffffff, 0xffffffffffffffff
M0SWAP: .quad 0x0105090d0004080c , 0x03070b0f02060a0e
M0:  .quad 0x02060a0e03070b0f, 0x0004080c0105090d
M0SR:	.quad 0x0a0e02060f03070b, 0x0004080c05090d01
SRM0:	.quad 0x0304090e00050a0f, 0x01060b0c0207080d
SR: .quad 0x0504070600030201, 0x0f0e0d0c0a09080b
PTRMSK: .int 0xfffffff0, 0xffffffff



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

# qhasm: int64 ctx

# qhasm: int64 hp

# qhasm: input ctx

# qhasm: input hp

# qhasm: int64 i

# qhasm: int64 tablep

# qhasm: int6464 zero

# qhasm: int6464 h

# qhasm: int6464 t0

# qhasm: int6464 t1

# qhasm: enter tablesetup
.text
.p2align 5
.globl _tablesetup
.globl tablesetup
_tablesetup:
tablesetup:
mov %rsp,%r11
and $31,%r11
add $0,%r11
sub %r11,%rsp

# qhasm: i = 128
# asm 1: mov  $128,>i=int64#3
# asm 2: mov  $128,>i=%rdx
mov  $128,%rdx

# qhasm: tablep = ctx
# asm 1: mov  <ctx=int64#1,>tablep=int64#1
# asm 2: mov  <ctx=%rdi,>tablep=%rdi
mov  %rdi,%rdi

# qhasm: tablep += 1456
# asm 1: add  $1456,<tablep=int64#1
# asm 2: add  $1456,<tablep=%rdi
add  $1456,%rdi

# qhasm: zero ^= zero
# asm 1: pxor  <zero=int6464#1,<zero=int6464#1
# asm 2: pxor  <zero=%xmm0,<zero=%xmm0
pxor  %xmm0,%xmm0

# qhasm: h = *(int128 *)(hp + 0)
# asm 1: movdqa 0(<hp=int64#2),>h=int6464#1
# asm 2: movdqa 0(<hp=%rsi),>h=%xmm0
movdqa 0(%rsi),%xmm0

# qhasm: shuffle bytes of h by REVERS
# asm 1: pshufb REVERS,<h=int6464#1
# asm 2: pshufb REVERS,<h=%xmm0
pshufb REVERS,%xmm0

# qhasm: *(int128 *)(tablep + 0) = h
# asm 1: movdqa <h=int6464#1,0(<tablep=int64#1)
# asm 2: movdqa <h=%xmm0,0(<tablep=%rdi)
movdqa %xmm0,0(%rdi)

# qhasm: loop:
._loop:

# qhasm: tablep += 16
# asm 1: add  $16,<tablep=int64#1
# asm 2: add  $16,<tablep=%rdi
add  $16,%rdi

# qhasm: =? i -= 1
# asm 1: sub  $1,<i=int64#3
# asm 2: sub  $1,<i=%rdx
sub  $1,%rdx
# comment:fp stack unchanged by jump

# qhasm: goto tsend if =
je ._tsend

# qhasm:   t0 = h
# asm 1: movdqa <h=int6464#1,>t0=int6464#2
# asm 2: movdqa <h=%xmm0,>t0=%xmm1
movdqa %xmm0,%xmm1

# qhasm:   t1 = h
# asm 1: movdqa <h=int6464#1,>t1=int6464#3
# asm 2: movdqa <h=%xmm0,>t1=%xmm2
movdqa %xmm0,%xmm2

# qhasm:   t0 &= BIT063
# asm 1: pand  BIT063,<t0=int6464#2
# asm 2: pand  BIT063,<t0=%xmm1
pand  BIT063,%xmm1

# qhasm:   t1 &= BIT127
# asm 1: pand  BIT127,<t1=int6464#3
# asm 2: pand  BIT127,<t1=%xmm2
pand  BIT127,%xmm2

# qhasm:   uint6464 h >>= 1
# asm 1: psrlq $1,<h=int6464#1
# asm 2: psrlq $1,<h=%xmm0
psrlq $1,%xmm0

# qhasm:   int32323232 t0 = (t0 == BIT063)q~0:0
# asm 1: pcmpeqd BIT063,<t0=int6464#2
# asm 2: pcmpeqd BIT063,<t0=%xmm1
pcmpeqd BIT063,%xmm1

# qhasm:   int32323232 t1 = (t1 == BIT127)q~0:0
# asm 1: pcmpeqd BIT127,<t1=int6464#3
# asm 2: pcmpeqd BIT127,<t1=%xmm2
pcmpeqd BIT127,%xmm2

# qhasm:   t0 = shuffle dwords of t0 by 0xaa
# asm 1: pshufd $0xaa,<t0=int6464#2,>t0=int6464#2
# asm 2: pshufd $0xaa,<t0=%xmm1,>t0=%xmm1
pshufd $0xaa,%xmm1,%xmm1

# qhasm:   t1 = shuffle dwords of t1 by 0x00
# asm 1: pshufd $0x00,<t1=int6464#3,>t1=int6464#3
# asm 2: pshufd $0x00,<t1=%xmm2,>t1=%xmm2
pshufd $0x00,%xmm2,%xmm2

# qhasm:   t0 &= BIT064
# asm 1: pand  BIT064,<t0=int6464#2
# asm 2: pand  BIT064,<t0=%xmm1
pand  BIT064,%xmm1

# qhasm:   t1 &= GCMPOL
# asm 1: pand  GCMPOL,<t1=int6464#3
# asm 2: pand  GCMPOL,<t1=%xmm2
pand  GCMPOL,%xmm2

# qhasm:   h ^= t0
# asm 1: pxor  <t0=int6464#2,<h=int6464#1
# asm 2: pxor  <t0=%xmm1,<h=%xmm0
pxor  %xmm1,%xmm0

# qhasm:   h ^= t1
# asm 1: pxor  <t1=int6464#3,<h=int6464#1
# asm 2: pxor  <t1=%xmm2,<h=%xmm0
pxor  %xmm2,%xmm0

# qhasm: *(int128 *)(tablep + 0) = h
# asm 1: movdqa <h=int6464#1,0(<tablep=int64#1)
# asm 2: movdqa <h=%xmm0,0(<tablep=%rdi)
movdqa %xmm0,0(%rdi)
# comment:fp stack unchanged by jump

# qhasm: goto loop
jmp ._loop

# qhasm: tsend:
._tsend:

# qhasm: leave
add %r11,%rsp
mov %rdi,%rax
mov %rsi,%rdx
ret
	.file	"wrapper.c"
	.text
	.p2align 4,,15
.globl ECRYPT_init
	.type	ECRYPT_init, @function
ECRYPT_init:
.LFB529:
	rep
	ret
.LFE529:
	.size	ECRYPT_init, .-ECRYPT_init
	.p2align 4,,15
.globl ECRYPT_AE_finalize
	.type	ECRYPT_AE_finalize, @function
ECRYPT_AE_finalize:
.LFB533:
	leaq	1408(%rdi), %rax
	movq	%rbx, -24(%rsp)
.LCFI0:
	movq	%r12, -16(%rsp)
.LCFI1:
	movq	%r13, -8(%rsp)
.LCFI2:
	subq	$40, %rsp
.LCFI3:
	movq	%rdi, %r12
	movq	$0, (%rsp)
	movq	$0, 8(%rsp)
	movq	%rsi, %r13
	movq	%rsp, %rcx
	movq	%rsp, %rdx
	movq	%rdi, %rsi
	movb	$0, 12(%rax)
	movb	$0, 13(%rax)
	movl	$16, %r8d
	movb	$0, 14(%rax)
	movb	$1, 15(%rax)
	xorl	%edi, %edi
	call	process_bytes
	movq	%rsp, %rdx
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	finalmul
	movq	16(%rsp), %rbx
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	addq	$40, %rsp
	ret
.LFE533:
	.size	ECRYPT_AE_finalize, .-ECRYPT_AE_finalize
	.p2align 4,,15
.globl ECRYPT_AE_process_bytes
	.type	ECRYPT_AE_process_bytes, @function
ECRYPT_AE_process_bytes:
.LFB532:
	movq	%rbx, -32(%rsp)
.LCFI4:
	movq	%rbp, -24(%rsp)
.LCFI5:
	movl	%r8d, %ebx
	movq	%r12, -16(%rsp)
.LCFI6:
	movq	%r13, -8(%rsp)
.LCFI7:
	subq	$40, %rsp
.LCFI8:
	testl	%edi, %edi
	movq	%rsi, %r13
	movq	%rdx, %rbp
	movq	%rcx, %r12
	je	.L9
	movl	%r8d, %edx
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	authenticate
	movl	%ebx, %r8d
	movq	%r12, %rcx
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	8(%rsp), %rbx
	movq	16(%rsp), %rbp
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	xorl	%edi, %edi
	addq	$40, %rsp
	jmp	process_bytes
	.p2align 4,,10
	.p2align 3
.L9:
	call	process_bytes
	movl	%ebx, %edx
	movq	%r12, %rsi
	movq	%r13, %rdi
	movq	8(%rsp), %rbx
	movq	16(%rsp), %rbp
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	addq	$40, %rsp
	jmp	authenticate
.LFE532:
	.size	ECRYPT_AE_process_bytes, .-ECRYPT_AE_process_bytes
	.p2align 4,,15
.globl ECRYPT_AE_keysetup
	.type	ECRYPT_AE_keysetup, @function
ECRYPT_AE_keysetup:
.LFB531:
	pushq	%r12
.LCFI9:
	movl	$12, %ecx
	movl	$16, %edx
	pushq	%rbx
.LCFI10:
	movq	%rdi, %rbx
	subq	$24, %rsp
.LCFI11:
	movq	$0, (%rsp)
	movq	$0, 8(%rsp)
	movq	$0, 1408(%rdi)
	movq	$0, 1416(%rdi)
	call	ECRYPT_keysetup
	movq	%rsp, %rcx
	movq	%rsp, %rdx
	movq	%rbx, %rsi
	movl	$16, %r8d
	xorl	%edi, %edi
	call	process_bytes
	movq	%rsp, %rsi
	movq	%rbx, %rdi
	call	tablesetup
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	ret
.LFE531:
	.size	ECRYPT_AE_keysetup, .-ECRYPT_AE_keysetup
	.p2align 4,,15
.globl ECRYPT_AE_ivsetup
	.type	ECRYPT_AE_ivsetup, @function
ECRYPT_AE_ivsetup:
.LFB530:
	movq	(%rsi), %rax
	leaq	1408(%rdi), %rdx
	movq	%rax, 1408(%rdi)
	movl	8(%rsi), %eax
	movb	$0, 12(%rdx)
	movb	$0, 13(%rdx)
	movb	$0, 14(%rdx)
	movb	$2, 15(%rdx)
	movl	%eax, 8(%rdx)
	movq	$0, 1424(%rdi)
	movq	$0, 1432(%rdi)
	movq	$0, 1440(%rdi)
	ret
.LFE530:
	.size	ECRYPT_AE_ivsetup, .-ECRYPT_AE_ivsetup
	.section	.eh_frame,"a",@progbits
.Lframe1:
	.long	.LECIE1-.LSCIE1
.LSCIE1:
	.long	0x0
	.byte	0x1
	.string	"zR"
	.uleb128 0x1
	.sleb128 -8
	.byte	0x10
	.uleb128 0x1
	.byte	0x3
	.byte	0xc
	.uleb128 0x7
	.uleb128 0x8
	.byte	0x90
	.uleb128 0x1
	.align 8
.LECIE1:
.LSFDE1:
	.long	.LEFDE1-.LASFDE1
.LASFDE1:
	.long	.LASFDE1-.Lframe1
	.long	.LFB529
	.long	.LFE529-.LFB529
	.uleb128 0x0
	.align 8
.LEFDE1:
.LSFDE3:
	.long	.LEFDE3-.LASFDE3
.LASFDE3:
	.long	.LASFDE3-.Lframe1
	.long	.LFB533
	.long	.LFE533-.LFB533
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI3-.LFB533
	.byte	0xe
	.uleb128 0x30
	.byte	0x8d
	.uleb128 0x2
	.byte	0x8c
	.uleb128 0x3
	.byte	0x83
	.uleb128 0x4
	.align 8
.LEFDE3:
.LSFDE5:
	.long	.LEFDE5-.LASFDE5
.LASFDE5:
	.long	.LASFDE5-.Lframe1
	.long	.LFB532
	.long	.LFE532-.LFB532
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI5-.LFB532
	.byte	0x86
	.uleb128 0x4
	.byte	0x83
	.uleb128 0x5
	.byte	0x4
	.long	.LCFI8-.LCFI5
	.byte	0xe
	.uleb128 0x30
	.byte	0x8d
	.uleb128 0x2
	.byte	0x8c
	.uleb128 0x3
	.align 8
.LEFDE5:
.LSFDE7:
	.long	.LEFDE7-.LASFDE7
.LASFDE7:
	.long	.LASFDE7-.Lframe1
	.long	.LFB531
	.long	.LFE531-.LFB531
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI9-.LFB531
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.long	.LCFI10-.LCFI9
	.byte	0xe
	.uleb128 0x18
	.byte	0x83
	.uleb128 0x3
	.byte	0x8c
	.uleb128 0x2
	.byte	0x4
	.long	.LCFI11-.LCFI10
	.byte	0xe
	.uleb128 0x30
	.align 8
.LEFDE7:
.LSFDE9:
	.long	.LEFDE9-.LASFDE9
.LASFDE9:
	.long	.LASFDE9-.Lframe1
	.long	.LFB530
	.long	.LFE530-.LFB530
	.uleb128 0x0
	.align 8
.LEFDE9:
	.ident	"GCC: (Debian 4.3.2-1.1) 4.3.2"
	.section	.note.GNU-stack,"",@progbits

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
