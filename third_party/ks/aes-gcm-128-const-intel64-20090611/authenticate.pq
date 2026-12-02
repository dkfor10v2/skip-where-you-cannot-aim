@include "common.pq"

int64 arg1
int64 arg2
int64 arg3
input arg1
input arg2
input arg3

int64 ctx
int64 outp
int64 len

int64 r11_caller
int64 r12_caller
int64 r13_caller
int64 r14_caller
int64 r15_caller
int64 rbx_caller
int64 rbp_caller
caller r11_caller
caller r12_caller
caller r13_caller
caller r14_caller
caller r15_caller
caller rbx_caller
caller rbp_caller
stack64 r11_stack
stack64 r12_stack
stack64 r13_stack
stack64 r14_stack
stack64 r15_stack
stack64 rbx_stack
stack64 rbp_stack

int64 consttable
int6464 tag
int6464 tmp0
int6464 tmp1
int6464 newtag
int6464 outblock
int6464 zero

stack128 block_stack
int64 blockp
int64 blockp_sav

enter authenticate

r11_stack = r11_caller
r12_stack = r12_caller
r13_stack = r13_caller
r14_stack = r14_caller
r15_stack = r15_caller
rbx_stack = rbx_caller
rbp_stack = rbp_caller

ctx = arg1
outp = arg2
len = arg3

tag = *(int128 *)(ctx + 1424)
consttable = ctx + 1456

mul_loop:

unsigned<? len -= 16
goto auth_partial if unsigned<

newtag ^= newtag
outblock = *(int128 *)(outp + 0)
shuffle bytes of outblock by REVERS
tag ^= outblock

setH(tag, consttable, tmp0, tmp1, BM00, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM01, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM02, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM03, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM04, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM05, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM06, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM07, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM08, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM09, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM10, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM11, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM12, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM13, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM14, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM15, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM16, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM17, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM18, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM19, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM20, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM21, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM22, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM23, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM24, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM25, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM26, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM27, newtag)
consttable += 16

setH(tag, consttable, tmp0, tmp1, BM28, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM29, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM30, newtag)
consttable += 16
setH(tag, consttable, tmp0, tmp1, BM31, newtag)

tag = newtag
outp += 16
consttable -= 496

goto mul_loop

auth_partial:

len += 16
=? len - 0
goto auth_end if =

blockp = &block_stack 
blockp_sav = blockp

zero ^= zero
*(int128 *)(blockp + 0) = zero
while(len){ *blockp++ = *outp++; --len }

outp = blockp_sav

len = 16
goto mul_loop

auth_end:

*(int128 *)(ctx + 1424) = tag

r11_caller = r11_stack
r12_caller = r12_stack
r13_caller = r13_stack
r14_caller = r14_stack
r15_caller = r15_stack
rbx_caller = rbx_stack
rbp_caller = rbp_stack

leave


