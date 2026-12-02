@include "common.pq"

int64 ctx
int64 mac
int64 ey0

input ctx
input mac
input ey0

int64 consttable 
int64 len
int6464 tag
int6464 newtag
int6464 tmp0
int6464 tmp1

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


enter finalmul

consttable = ctx + 1456

len = *(uint64 *)(ctx + 1440)
len -= 16
len <<= 3
tag = len
tag ^= *(int128 *)(ctx + 1424)

newtag ^= newtag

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

shuffle bytes of newtag by REVERS

newtag ^= *(int128 *)(ey0 + 0)
*(int128 *)(mac + 0) = newtag

leave
