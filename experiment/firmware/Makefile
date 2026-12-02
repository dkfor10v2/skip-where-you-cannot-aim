# Place this directory in chipwhisperer/hardware/victims/firmware/ and copy aes_128_ctr_bs.s here.
# make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE                      -> unprotected SS16
# make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE DELAY=between        -> random delays between rounds
# make PLATFORM=CW308_STM32F4 CRYPTO_TARGET=NONE DELAY=inside         -> 8 random delays inside every S-box layer
.DEFAULT_GOAL := all
TARGET = simpleserial-ss16
DELAY_BITS ?= 4            # delay = 0 .. 2^DELAY_BITS - 1 iterations of a 4-cycle loop per stub
ASFLAGS += -DDELAY_BITS=$(DELAY_BITS)   # VERIFY: name of the assembler-flag variable in your Makefile.inc
SRC += ss16_ss.c
SS_VER = SS_VER_1_1
ifeq ($(DELAY),between)
  ASRC += ss16_patched.S ss16_delay.S
  PATCHARGS = --between
else ifeq ($(DELAY),inside)
  ASRC += ss16_patched.S ss16_delay.S
  PATCHARGS = --inside 8
else
  ASRC += ss16_patched.S
  PATCHARGS =
endif
.PHONY: FORCE
FORCE:

# DELAY and DELAY_BITS are build-time configuration.  The upstream kit's
# generated assembly is not removed by `make clean`, so force regeneration to
# prevent a previous variant from being silently reused.
ss16_patched.S: FORCE aes_128_ctr_bs.s patch_delays.py
	python3 patch_delays.py aes_128_ctr_bs.s ss16_patched.S $(PATCHARGS)
FIRMWAREPATH = ../.
include $(FIRMWAREPATH)/simpleserial/Makefile.simpleserial
include $(FIRMWAREPATH)/Makefile.inc
