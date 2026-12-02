#define MulX(x, t0, t1) ;\
XXXCOMMENT_d41d8cd98f00b204e9800998ecf8427e_XXCOMMENT BEGIN MACRO MulX;\
  t0 = x;\
  t1 = x;\
  t0 &= BIT063;\
  t1 &= BIT127;\
  XXXCOMMENT_d41d8cd98f00b204e9800998ecf8427e_XXCOMMENT mtest;\
  uint6464 x >>= 1;\
  int32323232 t0 = (t0 == BIT063)q~0:0;\
  int32323232 t1 = (t1 == BIT127)q~0:0;\
  t0 = shuffle dwords of t0 by 0xaa;\
  t1 = shuffle dwords of t1 by 0x00;\
  t0 &= BIT064;\
  t1 &= GCMPOL;\
  x ^= t0;\
  x ^= t1;\
XXXCOMMENT_d41d8cd98f00b204e9800998ecf8427e_XXCOMMENTEND MACRO MulX;\

int64 ctx
int64 hp

input ctx
input hp

int64 i
int64 tablep
int6464 zero
int6464 h
int6464 t0
int6464 t1

enter tablesetup
i = 128
tablep = ctx
tablep += 1456
zero ^= zero
h = *(int128 *)(hp + 0)
shuffle bytes of h by REVERS
*(int128 *)(tablep + 0) = h

loop:
tablep += 16
=? i -= 1
goto tsend if =
//XXXCOMMENT_d41d8cd98f00b204e9800998ecf8427e_XXCOMMENTMulX(h, t0, t1)
*(int128 *)(tablep + 0) = h
//XXXCOMMENT_d41d8cd98f00b204e9800998ecf8427e_XXCOMMENTtest
goto loop

tsend:

leave
