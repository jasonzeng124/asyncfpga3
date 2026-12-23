#!/usr/bin/env python3
"""prefixcheck.py RESULTS: gensuite_c's DIFFERS runs (stored row from a vvp killed before $finish, suite/cut_short.tsv).
For each, the generator's own BENCHRES lines (g/<run>/benchres.txt) cut after k batches: is there a k for which the
generator's prefix gives exactly the stored row's numbers ('FAIL p/n cycles C': p = batches DONE with right data,
C = sum of cycles)?  If yes the stored row is what vvp printed up to batch k-1, and those batches agree in count / cycles.
Pass/fail per batch here = DONE vs HANG (a mismatch batch counts as not passing only if the verdict line names it)."""
import os, re, sys
R = sys.argv[1]
for t in ('5', '6', '13', '14'):
    d = os.path.join(R, 'gensuite_c', t)
    for l in open(os.path.join(d, 'rows.tsv')):
        c = l.rstrip('\n').split('\t')
        if len(c) < 5 or c[2] != 'DIFFERS': continue
        run = '%s_m%s' % (c[0], c[1]); ref = c[4]
        m = re.search(r'(\d+)/(\d+) cycles (\d+)', ref); p, n, cyc = int(m.group(1)), int(m.group(2)), int(m.group(3))
        mm = set(int(x) for x in re.findall(r'\d+', (re.search(r'MISMATCH in batch\(es\) ([\d,]+)', c[3]) or [0, ''])[1]))
        B = [l2 for l2 in open(os.path.join(d, 'g', run, 'benchres.txt')) if l2.startswith('BENCHRES')]
        s = ok = 0; hit = None
        for k, b in enumerate(B, 1):
            s += int(re.search(r'cycles=(\d+)', b).group(1)); j = int(re.search(r'batch=(\d+)', b).group(1))
            ok += int(b.rstrip().endswith('DONE') and j not in mm)
            if s == cyc and ok == p: hit = k
        print('gensuite_c/%s %s stored [%s] gen [%s]: gen prefix of %s batches gives p=%d C=%d -> %s' % (
            t, run, ref.strip(), c[3].strip()[:40], hit, p, cyc, 'consistent with a vvp cut after batch %d' % (hit - 1) if hit else 'NOT consistent'))
