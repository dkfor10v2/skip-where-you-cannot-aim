#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include "ecrypt-sync-ae.h"

#define BYTES 64

int main(int arc, char *argv[])
{


    size_t i;


    unsigned char inp[64] = { 
        0xd9, 0x31, 0x32, 0x25, 0xf8, 0x84, 0x06, 0xe5, 0xa5, 0x59, 0x09, 0xc5, 0xaf, 0xf5, 0x26, 0x9a,
        0x86, 0xa7, 0xa9, 0x53, 0x15, 0x34, 0xf7, 0xda, 0x2e, 0x4c, 0x30, 0x3d, 0x8a, 0x31, 0x8a, 0x72,
        0x1c, 0x3c, 0x0c, 0x95, 0x95, 0x68, 0x09, 0x53, 0x2f, 0xcf, 0x0e, 0x24, 0x49, 0xa6, 0xb5, 0x25, 
        0xb1, 0x6a, 0xed, 0xf5, 0xaa, 0x0d, 0xe6, 0x57, 0xba, 0x63, 0x7b, 0x39, 0x1a, 0xaf, 0xd2, 0x55
    };
    unsigned char iv[12] = {0xca, 0xfe, 0xba, 0xbe, 0xfa, 0xce, 0xdb, 0xad, 0xde, 0xca, 0xf8, 0x88}; 
    unsigned char key[16] = {0xfe, 0xff, 0xe9, 0x92, 0x86, 0x65, 0x73, 0x1c, 0x6d, 0x6a, 0x8f, 0x94, 0x67, 0x30, 0x83, 0x08};

 /*   
    unsigned char inp[BYTES] = {0}; 
    unsigned char iv[12] = {0};
    unsigned char key[16] = {0};
    
*/
    unsigned char *outp = inp;
    unsigned char t[16];

    ECRYPT_AE_ctx c;
    ECRYPT_AE_keysetup(&c, key, 16, 12, 16); 

    /*
    printf("Key: ");
    for(i=0;i<16;i++) printf("%02x", key[i]);
    printf("\nRK0: ");
    for(i=0;i<16;i++) printf("%02x", *(((unsigned char *)&c.round_key) +i));
    printf("\nH: ");
    for(i=0;i<16;i++) printf("%02x", *(((unsigned char *)&c.gfmtable) + 128 + i));
    printf("\n");
    */
    
    ECRYPT_AE_ivsetup(&c, iv);
    
    printf("IV: ");
    for(i=0;i<12;i++) printf("%02x", iv[i]);
    printf("\nIV: ");
    for(i=0;i<16;i++) printf("%02x", *(((unsigned char *)&c.counter) + i));
    printf("\n");

    ECRYPT_AE_process_bytes(0, &c, inp, outp, 32);
    ECRYPT_AE_process_bytes(0, &c, inp+32, outp+32, 32);

    printf("C: ");
    for(i=0;i<BYTES;i++)
    {
        printf("%02x", outp[i]);
        if(!((i+1)%16)) printf("\n");
    }

    printf("X: ");
    for(i=0;i<16;i++) printf("%02x", *(((unsigned char *)&c.authtag) + i));
    printf("\n");

    printf("Akklen: %lu\n", c.totallen);

    ECRYPT_AE_finalize(&c, t); 
   
    printf("T: ");
    for(i=0;i<16;i++) printf("%02x", t[i]);
    printf("\n");

    /*

    ECRYPT_process_bytes(0, &c, h, h, 16);
    tablesetup(&c, h);
    ECRYPT_ivsetup(&c, ey0);
    ECRYPT_process_bytes(0, &c, zero, ey0, 16);

    ECRYPT_process_bytes(0, &c, inp, outp, BYTES);
    authenticate(t, &c, ey0, outp, BYTES);

    printf("e(Y0): ");
    for(i=0;i<16;i++)
        printf("%02x", ey0[i]);
    printf("\n");

    printf("H: ");
    for(i=0;i<16;i++)
        printf("%02x", c.gfmtable[i+128]);
    printf("\n");

    printf("T: ");
    for(i=0;i<16;i++)
        printf("%02x", t[i]);
    printf("\n");

    printf("C: ");
    for(i=0;i<BYTES;i++)
    {
        printf("%02x", outp[i]);
        if(!((i+1)%16)) printf("\n");
    }

    */
    return 0;
}
