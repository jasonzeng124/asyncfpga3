#!/usr/bin/env python3
"""census_s6.py IN OUT -- census.tsv with a with_gen_s6 column: what stage 6's generator accepts, predicted from the same
artefacts as stages 4-5 (the evidence column): RAMB18 port B is the default (no GENSIM_PORTB), combinational BCASC is
modelled.  The run-time x DONE / HANG refusal is gone and was not a census property; the z-source refusals (open
value pins, undriven nets) are netlist properties the census artefacts do not show (none on stage 6's 37 netlists).
Routes checked against vvp in stage 6 are added to checked_against_vvp."""
import sys, collections
src, dst = sys.argv[1], sys.argv[2]
CHECKED = {
    ('ours', 'x2', 'lfsrfind', '1'): 'stage 6: rebuilt, gs_task 9/9 runs; d4_m0 (bs[1] x, 10 "@ANE" lines) whole-run vvp byte compare',
    ('ours', 'x2', 'digitsum', '3'): 'stage 6: rebuilt, gs_task 9/9 runs; d4_m0 (bs[1] x, 18 "@ANE" lines) whole-run vvp byte compare',
    ('ours', 'x2', 'digitdiv', '3'): 'stage 6: rebuilt, gs_task 9/9 runs; d4_m0 (bs[1] x, 18 "@ANE" lines) whole-run vvp byte compare',
    ('ours', 'x2', 'memsum', '4'): 'stage 6: rebuilt, combinational BCASC, gs_task 5/5 runs; ke1_m0 (an x run) + ke_m2 whole-run vvp byte compare',
    ('ours', 'x2', 'gather', '4'): 'stage 6: rebuilt, combinational BCASC, gs_task 5/5 runs; ke1_m0 (an x run) + ke_m1 whole-run vvp byte compare',
    ('ours', 'x2', 'mul_example', '1'): 'stage 6: rebuilt, port B, gs_task 5/5 runs incl. META 1 / 2; ke_m1 whole-run vvp byte compare',
    ('ours', 'x2', 'iir', '1'): 'stage 6: rebuilt, port B, gs_task 5/5 runs incl. META 1 / 2',
}
ONLY = set(a for a in sys.argv[3:])          # restrict CHECKED to these kernel_seed keys (what actually agreed)
L = open(src).read().rstrip('\n').split('\n')
hdr = L[0].split('\t')
i5 = hdr.index('with_gen_s5')
out = ['\t'.join(hdr[:i5 + 1] + ['with_gen_s6'] + hdr[i5 + 1:])]
cnt = collections.Counter()
for l in L[1:]:
    f = l.split('\t')
    side, form, k, seed, prev = f[0], f[1], f[2], f[3], f[i5]
    new = prev
    if side == 'ours' and prev.startswith('REFUSED') and ('PORTB' in prev or 'BCASC' in prev):
        new = 'OK'
    chk_i = hdr.index('checked_against_vvp')
    chk = f[chk_i] if len(f) > chk_i else '-'
    key = (side, form, k, seed)
    if key in CHECKED and (not ONLY or '%s_%s' % (k, seed) in ONLY):
        chk = CHECKED[key] if chk in ('-', '') else chk + '; ' + CHECKED[key]
    f2 = f[:i5 + 1] + [new] + f[i5 + 1:]
    f2[chk_i + 1] = chk
    out.append('\t'.join(f2))
    cnt[(side, new.split(':')[0] if new.startswith('REFUSED') else new)] += 1
open(dst, 'w').write('\n'.join(out) + '\n')
for k, v in sorted(cnt.items()):
    print(k[0], k[1], v)
