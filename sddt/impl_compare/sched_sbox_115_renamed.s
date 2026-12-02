eor  r0,  r7,  r9    //Exec y14 = U3 ^ U5; into r0
eor  r1,  r4, r10    //Exec y13 = U0 ^ U6; into r1
eor  r2,  r1,  r0    //Exec y12 = y13 ^ y14; into r2
eor  r3,  r8,  r2    //Exec t1 = U4 ^ y12; into r3
eor r12,  r3,  r9    //Exec y15 = t1 ^ U5; into r12
and r14,  r2, r12    //Exec t2 = y12 & y15; into r14
eor  r8, r12, r11    //Exec y6 = y15 ^ U7; into r8
eor  r3,  r3,  r5    //Exec y20 = t1 ^ U1; into r3
str  r2, [sp, #-4  ] //Store r2/y12 on stack
eor  r2,  r4,  r7    //Exec y9 = U0 ^ U3; into r2
str  r3, [sp, #-8  ] //Store r3/y20 on stack
eor  r3,  r3,  r2    //Exec y11 = y20 ^ y9; into r3
str  r2, [sp, #-12 ] //Store r2/y9 on stack
and  r2,  r2,  r3    //Exec t12 = y9 & y11; into r2
str  r8, [sp, #-16 ] //Store r8/y6 on stack
eor  r8, r11,  r3    //Exec y7 = U7 ^ y11; into r8
eor  r9,  r4,  r9    //Exec y8 = U0 ^ U5; into r9
eor  r5,  r5,  r6    //Exec t0 = U1 ^ U2; into r5
eor  r6, r12,  r5    //Exec y10 = y15 ^ t0; into r6
str r12, [sp, #-20 ] //Store r12/y15 on stack
eor r12,  r6,  r3    //Exec y17 = y10 ^ y11; into r12
str  r0, [sp, #-24 ] //Store r0/y14 on stack
and  r0,  r0, r12    //Exec t13 = y14 & y17; into r0
eor  r0,  r0,  r2    //Exec t14 = t13 ^ t12; into r0
str r12, [sp, #-28 ] //Store r12/y17 on stack
eor r12,  r6,  r9    //Exec y19 = y10 ^ y8; into r12
str  r6, [sp, #-32 ] //Store r6/y10 on stack
and  r6,  r9,  r6    //Exec t15 = y8 & y10; into r6
eor  r2,  r6,  r2    //Exec t16 = t15 ^ t12; into r2
eor  r6,  r5,  r3    //Exec y16 = t0 ^ y11; into r6
str  r3, [sp, #-36 ] //Store r3/y11 on stack
eor  r3,  r1,  r6    //Exec y21 = y13 ^ y16; into r3
str  r1, [sp, #-40 ] //Store r1/y13 on stack
and  r1,  r1,  r6    //Exec t7 = y13 & y16; into r1
str  r6, [sp, #-44 ] //Store r6/y16 on stack
eor  r6,  r4,  r6    //Exec y18 = U0 ^ y16; into r6
eor  r5,  r5, r11    //Exec y1 = t0 ^ U7; into r5
eor  r7,  r5,  r7    //Exec y4 = y1 ^ U3; into r7
str r11, [sp, #-48 ] //Store r11/U7 on stack
and r11,  r7, r11    //Exec t5 = y4 & U7; into r11
eor r11, r11, r14    //Exec t6 = t5 ^ t2; into r11
eor r11, r11,  r2    //Exec t18 = t6 ^ t16; into r11
eor r11, r11, r12    //Exec t22 = t18 ^ y19; into r11
eor  r4,  r5,  r4    //Exec y2 = y1 ^ U0; into r4
and r12,  r4,  r8    //Exec t10 = y2 & y7; into r12
eor r12, r12,  r1    //Exec t11 = t10 ^ t7; into r12
eor  r2, r12,  r2    //Exec t20 = t11 ^ t16; into r2
eor  r2,  r2,  r6    //Exec t24 = t20 ^ y18; into r2
eor  r6,  r5, r10    //Exec y5 = y1 ^ U6; into r6
and r10,  r6,  r5    //Exec t8 = y5 & y1; into r10
eor  r1, r10,  r1    //Exec t9 = t8 ^ t7; into r1
eor  r1,  r1,  r0    //Exec t19 = t9 ^ t14; into r1
eor  r1,  r1,  r3    //Exec t23 = t19 ^ y21; into r1
eor  r3,  r6,  r9    //Exec y3 = y5 ^ y8; into r3
ldr r10, [sp, #-16 ] //Load y6 into r10
and r12,  r3, r10    //Exec t3 = y3 & y6; into r12
eor r12, r12, r14    //Exec t4 = t3 ^ t2; into r12
eor  r0, r12,  r0    //Exec t17 = t4 ^ t14; into r0
ldr r12, [sp, #-8  ] //Load y20 into r12
eor  r0,  r0, r12    //Exec t21 = t17 ^ y20; into r0
and r12,  r0,  r1    //Exec t26 = t21 & t23; into r12
eor r14,  r2, r12    //Exec t27 = t24 ^ t26; into r14
eor r12, r11, r12    //Exec t31 = t22 ^ t26; into r12
eor  r0,  r0, r11    //Exec t25 = t21 ^ t22; into r0
str  r7, [sp, #-8  ] //Store r7/y4 on stack
and  r7,  r0, r14    //Exec t28 = t25 & t27; into r7
eor  r7,  r7, r11    //Exec t29 = t28 ^ t22; into r7
and  r4,  r7,  r4    //Exec z14 = t29 & y2; into r4
and  r8,  r7,  r8    //Exec z5 = t29 & y7; into r8
eor r11,  r1,  r2    //Exec t30 = t23 ^ t24; into r11
and r11, r12, r11    //Exec t32 = t31 & t30; into r11
eor r11, r11,  r2    //Exec t33 = t32 ^ t24; into r11
eor r12, r14, r11    //Exec t35 = t27 ^ t33; into r12
and  r2,  r2, r12    //Exec t36 = t24 & t35; into r2
eor r12, r14,  r2    //Exec t38 = t27 ^ t36; into r12
and r12,  r7, r12    //Exec t39 = t29 & t38; into r12
eor  r0,  r0, r12    //Exec t40 = t25 ^ t39; into r0
eor r12,  r7,  r0    //Exec t43 =  t29 ^ t40; into r12
ldr r14, [sp, #-44 ] //Load y16 into r14
and r14, r12, r14    //Exec z3 = t43 & y16; into r14
str  r4, [sp, #-44 ] //Store r4/z14 on stack
ldr  r4, [sp, #-40 ] //Load y13 into r4
and  r4, r12,  r4    //Exec z12 = t43 & y13; into r4
and  r6,  r0,  r6    //Exec z13 = t40 & y5; into r6
eor  r6,  r8,  r6    //Exec t48 = z5 ^ z13; into r6
eor r12,  r4,  r6    //Exec t56 = z12 ^ t48; into r12
and  r5,  r0,  r5    //Exec z4 = t40 & y1; into r5
eor  r1,  r1, r11    //Exec t34 = t23 ^ t33; into r1
eor  r1,  r2,  r1    //Exec t37 = t36 ^ t34; into r1
eor  r0,  r0,  r1    //Exec t41 = t40 ^ t37; into r0
ldr  r2, [sp, #-32 ] //Load y10 into r2
and  r2,  r0,  r2    //Exec z8 = t41 & y10; into r2
and  r9,  r0,  r9    //Exec z17 = t41 & y8; into r9
str  r8, [sp, #-32 ] //Store r8/z5 on stack
eor  r8, r11,  r1    //Exec t44 =  t33 ^ t37; into r8
str  r6, [sp, #-40 ] //Store r6/t48 on stack
ldr  r6, [sp, #-20 ] //Load y15 into r6
and  r6,  r8,  r6    //Exec z0 = t44 & y15; into r6
eor  r6,  r6, r14    //Exec t53 = z0 ^ z3; into r6
str  r4, [sp, #-20 ] //Store r4/z12 on stack
ldr  r4, [sp, #-4  ] //Load y12 into r4
and  r4,  r8,  r4    //Exec z9 = t44 & y12; into r4
and  r3,  r1,  r3    //Exec z10 = t37 & y3; into r3
eor  r4,  r4,  r3    //Exec t49 = z9 ^ z10; into r4
and  r1,  r1, r10    //Exec z1 = t37 & y6; into r1
ldr  r8, [sp, #-8  ] //Load y4 into r8
and  r8, r11,  r8    //Exec z11 = t33 & y4; into r8
eor  r3,  r3,  r8    //Exec t47 = z10 ^ z11; into r3
eor  r7,  r7, r11    //Exec t42 = t29 ^ t33; into r7
eor  r0,  r7,  r0    //Exec t45 = t42 ^ t41; into r0
ldr  r8, [sp, #-28 ] //Load y17 into r8
and  r8,  r0,  r8    //Exec z7 = t45 & y17; into r8
eor  r2,  r8,  r2    //Exec t52 = z7 ^ z8; into r2
ldr r10, [sp, #-24 ] //Load y14 into r10
and  r0,  r0, r10    //Exec z16 = t45 & y14; into r0
eor  r9,  r0,  r9    //Exec t55 = z16 ^ z17; into r9
ldr r10, [sp, #-36 ] //Load y11 into r10
and r10,  r7, r10    //Exec z6 = t42 & y11; into r10
eor  r8, r10,  r8    //Exec t54 = z6 ^ z7; into r8
eor  r8, r14,  r8    //Exec t59 = z3 ^ t54; into r8
eor r10,  r5,  r8    //Exec t64 = z4 ^ t59; into r10
ldr r14, [sp, #-12 ] //Load y9 into r14
and  r7,  r7, r14    //Exec z15 = t42 & y9; into r7
eor  r0,  r7,  r0    //Exec t46 = z15 ^ z16; into r0
eor  r5,  r5,  r0    //Exec t58 = z4 ^ t46; into r5
eor  r2,  r2,  r5    //Exec t62 = t52 ^ t58; into r2
eor  r7, r12,  r2    //Exec S6 = t56 ^ t62 ^ 1; into r7
eor  r4,  r4,  r5    //Exec t63 = t49 ^ t58; into r4
eor  r5,  r8,  r4    //Exec S0 = t59 ^ t63; into r5
eor  r1,  r1,  r4    //Exec t66 = z1 ^ t63; into r1
eor  r4,  r6,  r1    //Exec S3 = t53 ^ t66; into r4
eor  r8, r10,  r4    //Exec S1 = t64 ^ S3 ^ 1; into r8
ldr r12, [sp, #-48 ] //Load U7 into r12
and r11, r11, r12    //Exec z2 = t33 & U7; into r11
ldr r12, [sp, #-20 ] //Load z12 into r12
eor r12, r11, r12    //Exec t50 = z2 ^ z12; into r12
eor  r6, r12,  r6    //Exec t57 = t50 ^ t53; into r6
eor  r0,  r0,  r6    //Exec t60 = t46 ^ t57; into r0
ldr r12, [sp, #-40 ] //Load t48 into r12
eor  r0, r12,  r0    //Exec S7 = t48 ^ t60 ^ 1; into r0
ldr r12, [sp, #-44 ] //Load z14 into r12
eor  r6, r12,  r6    //Exec t61 = z14 ^ t57; into r6
eor  r2,  r6,  r2    //Exec t65 = t61 ^ t62; into r2
eor  r6, r10,  r2    //Exec t67 = t64 ^ t65; into r6
eor  r6,  r9,  r6    //Exec S2 = t55 ^ t67 ^ 1; into r6
eor  r2,  r3,  r2    //Exec S5 = t47 ^ t65; into r2
ldr  r3, [sp, #-32 ] //Load z5 into r3
eor  r3, r11,  r3    //Exec t51 = z2 ^ z5; into r3
eor  r1,  r3,  r1    //Exec S4 = t51 ^ t66; into r1
//[('r0', 'S7'), ('r1', 'S4'), ('r2', 'S5'), ('r3', 't51'), ('r4', 'S3'), ('r5', 'S0'), ('r6', 'S2'), ('r7', 'S6'), ('r8', 'S1'), ('r9', 't55'), ('r10', 't64'), ('r11', 'z2'), ('r12', 'z14'), ('r14', 'y9')]
