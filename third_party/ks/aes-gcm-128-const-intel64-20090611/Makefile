CFLAGS =  -Wall -O3
#LFLAGS = -lgmp
QHASM = ~/bin/qhasm/qhasm-amd64
MAQ = ~/bin/maq/maq

name = aes-gcm
type = sync-ae
std = -ansi

srcdir = .
root := $(shell \
  cd "$(srcdir)"; root="$(srcdir)"; \
  while [ "`pwd`" != "/" ]; do \
    if [ -r "`pwd`/test/ecrypt-test.mk" ]; then  \
      echo $$root; exit; \
    fi; \
    cd ..; root="$$root"/..; \
  done; \
  echo ".")

include $(root)/test/ecrypt-test.mk

gcm-test:  aes-gcm.s gcm-test.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LFLAGS) $^ -o $@

aes-gcm.s: process_bytes.s keysetup-const.s consts.s authenticate.s tablesetup.s wrapper.s finalmul.s
	cat $^ > $@

%.s: %.q
	$(QHASM) < $< > $@

%.q: %.pq
	$(MAQ) $< > $@

%.s: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -c -S $^ -o $@
