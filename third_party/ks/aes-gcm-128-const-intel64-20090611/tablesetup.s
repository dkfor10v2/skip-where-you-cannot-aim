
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
