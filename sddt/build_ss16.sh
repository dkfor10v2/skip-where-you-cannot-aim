#!/bin/sh
# Assemble the SS16 implementation (third_party/ss16/aes_128_ctr_bs.s) for Cortex-M4 into sddt/build/.
set -e
D=$(cd "$(dirname "$0")" && pwd); B="$D/build"; mkdir -p "$B"
cp "$D/../third_party/ss16/aes_128_ctr_bs.s" "$B/ss16.s"
arm-none-eabi-as -mcpu=cortex-m4 -mthumb -al="$B/ss16.lst" -o "$B/ss16.o" "$B/ss16.s"
arm-none-eabi-ld -e AES_128_encrypt_ctr -Ttext=0x10000 -o "$B/ss16.elf" "$B/ss16.o"
arm-none-eabi-objcopy -O binary "$B/ss16.elf" "$B/ss16.bin"
echo "built $B/ss16.elf"
