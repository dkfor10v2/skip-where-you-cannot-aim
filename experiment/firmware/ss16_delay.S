/* Random delay routine for the patched variant: xorshift32, 0..(2^DELAY_BITS - 1) iterations of a 4-cycle loop.
 * Called from the delay stubs inserted by patch_delays.py, which save r0-r3, r12, lr and the flags. */
    .syntax unified
    .thumb
    .text
    .global ss16_rand_delay
    .type ss16_rand_delay, %function
#ifndef DELAY_BITS
#define DELAY_BITS 4
#endif
ss16_rand_delay:
    ldr r1, =ss16_delay_state
    ldr r0, [r1]
    eor r0, r0, r0, lsl #13
    eor r0, r0, r0, lsr #17
    eor r0, r0, r0, lsl #5
    str r0, [r1]
    and r0, r0, #((1 << DELAY_BITS) - 1)
    cbz r0, 2f
1:  subs r0, r0, #1
    nop
    bne 1b
2:  bx lr
    .ltorg
