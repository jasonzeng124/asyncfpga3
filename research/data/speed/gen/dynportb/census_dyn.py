#!/usr/bin/env python3
"""census_dyn.py IN OUT -- census.tsv with a with_gen_dyn column (gen_dyn, 2026-12-22): stage 6's generator, unchanged,
accepts Dynamatic's image_resize x2 s1-s4 (the WRAP38_PORTB=1 routes of dynedge38_v22pb).  The refusal in the earlier
columns was a prediction (stage4/scripts/census.py) that the WRAP38_PORTB host is not the pinned dynsil_ps7.v; it is
the pinned file (WRAP38_PORTB changes only host38.py's dynsil_ps7_rtl.v, the zero-delay RTL check's RAM), and port B is
stage 5's model, the default since stage 6.  Every other row keeps with_gen_s6's value."""
import sys, collections
src, dst = sys.argv[1], sys.argv[2]
CHECKED = {
    '1': 'gen_dyn: rebuilt (sta.txt = farm), 26/26 sweep rows, fresh vvp log+judge+dumps x3 (META 0, 2), whole-run trace of the 6290 FAIL run, dg_task.sh SAME',
    '2': 'gen_dyn: rebuilt (sta.txt = farm), 26/26 sweep rows, fresh vvp log+judge+dumps x2, whole-run trace of the 6330 FAIL (wrong_array) run',
    '3': 'gen_dyn: rebuilt (sta.txt = farm), 22/22 sweep rows',
    '4': 'gen_dyn: rebuilt (sta.txt = farm), 34/34 sweep rows'}
L = open(src).read().rstrip('\n').split('\n')
hdr = L[0].split('\t'); i6 = hdr.index('with_gen_s6'); ic = hdr.index('checked_against_vvp')
out = ['\t'.join(hdr[:i6 + 1] + ['with_gen_dyn'] + hdr[i6 + 1:])]
cnt = collections.Counter()
for l in L[1:]:
    f = l.split('\t'); f += [''] * (len(hdr) - len(f))
    new = f[i6]
    if f[0] == 'dynamatic' and f[2] == 'image_resize' and f[1] == 'x2' and new.startswith('REFUSED') and 'WRAP38_PORTB' in new:
        new = 'OK'
        c = CHECKED[f[3]]; f[ic] = c if f[ic] in ('-', '') else f[ic] + '; ' + c
    f2 = f[:i6 + 1] + [new] + f[i6 + 1:]
    out.append('\t'.join(f2))
    cnt[(f[0], new.split(':')[0])] += 1
open(dst, 'w').write('\n'.join(out) + '\n')
for k, v in sorted(cnt.items()):
    print(k[0], k[1], v)
