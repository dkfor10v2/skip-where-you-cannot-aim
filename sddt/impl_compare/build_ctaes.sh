#!/bin/sh
# Build the SubBytes function of ctaes (third_party/ctaes/ctaes.c) for Cortex-M4 with GCC 13.2 -O2 (Table III).
# The only change to upstream ctaes.c is removing `static` from SubBytes so that it can be called directly.
set -e
D=$(cd "$(dirname "$0")" && pwd); C="$D/../../third_party/ctaes"; cd "$D"
sed 's/^static void SubBytes/void SubBytes/' "$C/ctaes.c" > ctaes_sb.c
arm-none-eabi-gcc -O2 -mcpu=cortex-m4 -mthumb -fno-inline -ffunction-sections -I"$C" -c ctaes_sb.c -o ctaes.o
arm-none-eabi-ld -Ttext=0x10000 -e SubBytes --gc-sections -o ctaes.elf ctaes.o
arm-none-eabi-objcopy -O binary ctaes.elf ctaes.bin
echo built ctaes.elf
