"""Insert random-delay stubs into aes_128_ctr_bs.s.
   --between : one stub at the start of every SubBytes block of rounds 2..10 (delay between rounds)
   --inside K: K stubs at evenly spaced positions inside every SubBytes block (dummy delays in the S-box layer)
   The stub preserves r0-r3, r12, lr and the APSR flags; it changes sp only transiently (no sp-relative access
   happens inside the stub), so the spill slots of the original code are unaffected.
   usage: python3 patch_delays.py aes_128_ctr_bs.s out.S [--between] [--inside K]"""
import sys
STUB = ['push {r0-r3, r12, lr}', 'mrs r0, apsr', 'push {r0, r1}', 'bl ss16_rand_delay',
        'pop {r0, r1}', 'msr apsr_nzcvq, r0', 'pop {r0-r3, r12, lr}']
def patch(src, between, inside):
    L = src.split('\n'); out = []; k = 0
    starts = [i for i, l in enumerate(L) if '//SubBytes' in l]
    ends = {s: next(j for j in range(s, len(L)) if '//ShiftRows' in L[j]) for s in starts}
    insert = {}
    for r, s in enumerate(starts):
        if between and r >= 1: insert.setdefault(s, []).append('    // random delay between rounds')
        if inside:
            body = [j for j in range(s + 1, ends[s]) if L[j].split('//')[0].strip()]
            for q in range(1, inside + 1):
                pos = body[(q * len(body)) // (inside + 1)]
                insert.setdefault(pos, []).append('    // random delay inside the S-box layer')
    for i, l in enumerate(L):
        for c in insert.get(i, []): out += [c] + ['    ' + x for x in STUB]
        out.append(l)
    return '\n'.join(out)
if __name__ == '__main__':
    a = sys.argv; between = '--between' in a; inside = int(a[a.index('--inside') + 1]) if '--inside' in a else 0
    open(a[2], 'w').write(patch(open(a[1]).read(), between, inside))
