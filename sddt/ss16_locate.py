import os, sys; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attack'))
BUILD = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'build')
import re
# map source lines of the 9th SubBytes block (same rule as the earlier parser) to binary offsets via the assembler listing
src=open(os.path.join(BUILD, 'ss16.s')).read().split('\n')
hits=[i for i,l in enumerate(src) if '//SubBytes' in l]
s0=hits[8]; e0=next(i for i in range(s0,len(src)) if '//ShiftRows' in src[i])
lines=[(i+1,src[i].split('//')[0].strip()) for i in range(s0,e0) if src[i].split('//')[0].strip()]
lst=open(os.path.join(BUILD, 'ss16.lst')).read().split('\n')
addr={}
for l in lst:
    m=re.match(r'\s*(\d+)\s+([0-9a-f]{4})\s+([0-9A-F]+)\s',l)
    if m: addr[int(m.group(1))]=(int(m.group(2),16),len(m.group(3))//2)
block=[(ln,ins)+addr[ln] for ln,ins in lines]
