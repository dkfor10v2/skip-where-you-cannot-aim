eor  r0,  r4,  r7
eor  r1,  r4,  r9
eor  r2,  r4, r10
eor  r3,  r7,  r9
eor r12,  r2,  r3
eor r14,  r8, r10
eor  r4,  r0, r14
and  r8, r12,  r4
str r12, [sp, #-4  ]
eor r12, r11,  r4
str r12, [sp, #-8  ]
eor r12,  r5,  r6
str r10, [sp, #-12 ]
eor r10,  r4, r12
str  r7, [sp, #-16 ]
eor  r7,  r1, r10
str r10, [sp, #-20 ]
and r10,  r1, r10
str  r1, [sp, #-24 ]
eor  r1, r11, r12
eor  r5,  r5,  r9
str  r4, [sp, #-28 ]
eor  r4,  r4,  r5
eor  r4,  r4,  r8
eor  r5, r14,  r5
str  r5, [sp, #-32 ]
and  r5,  r0,  r5
eor r10, r10,  r5
eor  r6,  r6,  r9
eor  r9, r14,  r6
eor r14,  r1,  r9
str  r4, [sp, #-36 ]
eor  r4,  r2,  r9
str  r2, [sp, #-40 ]
and  r2,  r2,  r9
eor  r4,  r4,  r2
eor  r6,  r0,  r6
str  r3, [sp, #-44 ]
and  r3,  r3,  r6
eor  r3,  r3,  r5
ldr  r5, [sp, #-16 ]
eor  r5,  r5, r11
eor  r5, r12,  r5
str  r6, [sp, #-16 ]
eor  r6,  r0,  r5
str  r9, [sp, #-48 ]
eor  r9,  r6, r14
str r14, [sp, #-52 ]
and r14,  r6, r14
eor  r2, r14,  r2
eor  r2,  r2, r10
eor  r2,  r2,  r9
and  r9,  r5, r11
eor  r8,  r9,  r8
eor  r7,  r8,  r7
eor  r7,  r7, r10
ldr  r8, [sp, #-12 ]
eor  r8,  r8, r11
eor  r8, r12,  r8
and  r9,  r8,  r1
eor  r4,  r4,  r9
eor  r4,  r4,  r3
eor  r9,  r4,  r2
ldr r10, [sp, #-24 ]
eor r12, r10,  r8
ldr r14, [sp, #-8  ]
str r11, [sp, #-12 ]
and r11, r12, r14
ldr r14, [sp, #-36 ]
eor r11, r14, r11
eor  r3, r11,  r3
and r11,  r4,  r3
eor r14,  r7, r11
and r14, r14,  r9
eor r14,  r2, r14
and  r5, r14,  r5
str  r5, [sp, #-36 ]
eor  r5,  r9, r11
str r12, [sp, #-56 ]
eor r12,  r2, r11
eor r10,  r3,  r7
and r12, r12, r10
eor r12,  r7, r12
str r14, [sp, #-60 ]
eor r14, r12, r14
str  r5, [sp, #-64 ]
ldr  r5, [sp, #-32 ]
and  r5, r14,  r5
and  r0, r14,  r0
str  r5, [sp, #-32 ]
eor  r5,  r5,  r0
and  r6, r12,  r6
str  r5, [sp, #-68 ]
ldr  r5, [sp, #-52 ]
and  r5, r12,  r5
eor r11, r10, r11
and  r2,  r3,  r2
and  r2, r10,  r2
eor  r2,  r2, r11
eor  r3, r12,  r2
ldr r10, [sp, #-48 ]
and r10,  r3, r10
eor r10, r10,  r0
ldr r11, [sp, #-40 ]
and  r3,  r3, r11
and  r8,  r2,  r8
eor  r8,  r5,  r8
eor r11,  r3,  r8
and  r1,  r2,  r1
and  r4,  r7,  r4
and  r4,  r9,  r4
ldr  r7, [sp, #-64 ]
eor  r4,  r4,  r7
eor  r2,  r2,  r4
eor  r7, r14,  r2
ldr  r9, [sp, #-16 ]
and  r9,  r7,  r9
ldr r12, [sp, #-32 ]
eor r12, r12,  r9
ldr r14, [sp, #-44 ]
and  r7,  r7, r14
eor r10,  r7, r10
eor  r0,  r0,  r7
eor  r7,  r1,  r0
ldr r14, [sp, #-20 ]
and r14,  r2, r14
eor  r3, r14,  r3
eor  r9,  r9,  r3
eor r14, r10,  r9
eor  r8,  r8,  r9
eor  r7,  r7,  r8
ldr  r8, [sp, #-24 ]
and  r2,  r2,  r8
eor  r2,  r2,  r3
ldr  r3, [sp, #-60 ]
eor  r8,  r3,  r4
ldr  r9, [sp, #-28 ]
and  r9,  r8,  r9
str  r5, [sp, #-16 ]
ldr  r5, [sp, #-4  ]
and  r5,  r8,  r5
ldr  r8, [sp, #-56 ]
and  r8,  r4,  r8
str  r2, [sp, #-4  ]
eor  r2,  r8,  r0
eor  r1,  r1,  r8
eor  r8,  r5,  r1
eor  r8,  r8, r12
eor  r8, r10,  r8
eor  r0,  r0,  r1
str  r0, [sp, #-20 ]
ldr  r0, [sp, #-36 ]
eor  r0,  r0,  r1
str r14, [sp, #-24 ]
ldr r14, [sp, #-8  ]
and  r4,  r4, r14
eor  r4,  r4,  r5
eor  r5,  r9,  r4
eor  r1,  r1,  r5
eor  r1, r10,  r1
eor  r5,  r5, r12
eor  r2,  r2,  r5
ldr  r5, [sp, #-12 ]
and  r3,  r3,  r5
eor  r5,  r9,  r3
eor  r9, r11,  r5
eor  r9, r10,  r9
eor  r5,  r6,  r5
eor  r0,  r5,  r0
ldr  r6, [sp, #-24 ]
eor  r0,  r6,  r0
ldr  r6, [sp, #-68 ]
eor  r5,  r5,  r6
ldr  r6, [sp, #-4  ]
eor  r5,  r6,  r5
ldr  r6, [sp, #-16 ]
eor  r3,  r3,  r6
eor  r3,  r4,  r3
ldr  r4, [sp, #-20 ]
eor  r3,  r4,  r3
