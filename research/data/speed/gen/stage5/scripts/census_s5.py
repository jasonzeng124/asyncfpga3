#!/usr/bin/env python3
"""census_s5.py IN OUT PORTB_OK [B0_OK] -- census.tsv with a with_gen_s5 column: what stage 5's generator accepts, predicted from
the same artefacts as stage 4 (the evidence column: emit counts, yosys DSP48E1 configurations, the dyn38 hosts); and the
routes checked against vvp here added to checked_against_vvp."""
import sys, re, collections
src, dst, portb_ok = sys.argv[1], sys.argv[2], sys.argv[3] == '1'
b0_ok = len(sys.argv) > 4 and sys.argv[4] == '1'   # stage 5b: BREG = BCASCREG = 0 accepted
OKREG = {(0, 0), (5, 0), (1, 1), (5, 1)}
CHECKED = {('dynamatic', 'dot2', '1'): 'stage 5: dot2 s1 (3 registered DSPs) 12000/6475/6450 m0, 6475 m2, 6450 m1 + whole-run trace + TCLK_P control',
           ('dynamatic', 'digitsum', '1'): 'stage 5: digitsum s1 (3 registered DSPs) 5375/5350 m0',
           ('ours', 'fill', '1'): 'stage 5: port B (GENSIM_PORTB=1), rebuilt (nextpnr 8eb763d9512916cd), draw 1 run.log identical + TSU_DIB netlist-edit control',
           ('dynamatic', 'memsum', '1'): 'stage 5: memsum s1 (ZMUX 5 + PREG 1) 6825/6800 m0, 6825 m2, 6825 m3'}
if b0_ok:   # stage 5b's routes
    CHECKED[('dynamatic', 'share_test_2', '1')] = 'stage 5b: share_test_2 s1 (BREG=0 + BCASC=1 cells) 8050/8025 m0, 8050 m1'
    CHECKED[('dynamatic', 'share_test_2', '2')] = 'stage 5b: share_test_2 s2 7675/7650 m0'
L = open(src).read().rstrip('\n').split('\n')
hdr = L[0].split('\t')
out = ['\t'.join(hdr[:7] + ['with_gen_s5'] + hdr[7:])]
cnt = collections.Counter()
for l in L[1:]:
    f = l.split('\t')
    side, form, k, seed, prev, ev = f[0], f[1], f[2], f[3], f[6], f[7]
    new = prev
    if prev.startswith('REFUSED') and 'registered' in prev:
        bad = []
        for n, z, ac, regs in re.findall(r'(\d+)xZMUX=(\d)/ACASC=(\d)/([A-Za-z0-9,]*)', ev):
            r = set(regs.split(',')) if regs else set()
            if not r:
                continue
            bregs = r & {'B1', 'Bc1'}
            if not ({'A1', 'Ac1'} <= r and (bregs == {'B1', 'Bc1'} or (b0_ok and not bregs)) and not r - {'A1', 'Ac1', 'B1', 'Bc1', 'P1'} and ac == '0'
                    and (int(z), int('P1' in r)) in OKREG):
                bad.append('ZMUX=%s/ACASC=%s/%s' % (z, ac, regs))
        new = 'OK' if not bad else 'REFUSED: DSP48E1 registered configuration not covered (%s)' % ' '.join(sorted(set(bad)))
    elif prev.startswith('REFUSED') and 'PORTB' in prev and side == 'ours':
        new = 'OK' if portb_ok else prev + ' [stage 5: modelled, opt-in GENSIM_PORTB=1; checked on the harness and on fill x2 s1 only]'
    chk = f[8] if len(f) > 8 else '-'
    if (side, k, seed) in CHECKED and form == 'x2':
        chk = CHECKED[(side, k, seed)] if chk in ('-', '') else chk + '; ' + CHECKED[(side, k, seed)]
    cnt[(side, new.split(':')[0] if new.startswith('REFUSED') else new)] += 1
    out.append('\t'.join(f[:7] + [new] + [ev, chk]))
open(dst, 'w').write('\n'.join(out) + '\n')
for k, v in sorted(cnt.items()):
    print(k, v)
