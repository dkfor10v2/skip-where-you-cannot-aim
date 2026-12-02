/* SimpleSerial wrapper for the bitsliced AES-128-CTR of Schwabe and Stoffelen (SAC 2016) on CW308 STM32F415.
 *  'k' 16 B : set key (runs AES_128_keyschedule)
 *  'p' 16 B : counter block (ctr little-endian 4 B || nonce 12 B); encrypts 32 zero bytes (2 blocks, the
 *             second block uses counter+1) and returns the first 16 output bytes (= AES_K(counter block)).
 *  'q'  0 B : returns the second 16 output bytes of the last 'p' (optional second pair per injection)
 * trigger_high()/trigger_low() bracket the encryption: the GPIO trigger is used for profiling and for the
 * no-delay experiments; the waveform-matching (SAD) trigger of the Husky is used with random delays. */
#include "hal.h"
#include "simpleserial.h"
#include <stdint.h>
#include <string.h>
typedef struct param { uint32_t ctr; uint8_t nonce[12]; uint8_t rk[2*11*16]; } param;
extern void AES_128_keyschedule(const uint8_t *, uint8_t *);
extern void AES_128_encrypt_ctr(param const *, const uint8_t *, uint8_t *, uint32_t);
uint32_t ss16_delay_state = 0x12345678;          /* used only by the random-delay variant */
static param p;
static uint8_t zero[32], out[32];
static uint8_t set_key(uint8_t *k, uint8_t len) { AES_128_keyschedule(k, p.rk); return 0x00; }
static uint8_t enc(uint8_t *blk, uint8_t len) {
    memcpy(&p.ctr, blk, 4); memcpy(p.nonce, blk + 4, 12);
    trigger_high();
    AES_128_encrypt_ctr(&p, zero, out, 32);
    trigger_low();
    simpleserial_put('r', 16, out);
    return 0x00;
}
static uint8_t second(uint8_t *x, uint8_t len) { simpleserial_put('r', 16, out + 16); return 0x00; }
static uint8_t seed(uint8_t *s, uint8_t len) { memcpy(&ss16_delay_state, s, 4); if (!ss16_delay_state) ss16_delay_state = 1; return 0x00; }
int main(void) {
    platform_init(); init_uart(); trigger_setup();
    simpleserial_init();
    simpleserial_addcmd('k', 16, set_key);
    simpleserial_addcmd('p', 16, enc);
    simpleserial_addcmd('q', 0, second);
    simpleserial_addcmd('s', 4, seed);
    while (1) simpleserial_get();
}
