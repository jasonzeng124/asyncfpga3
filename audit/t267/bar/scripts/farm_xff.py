#!/usr/bin/env python3
"""farm_xff.py RESULTS_DIR -- over every our-side edge task in the farm results (RESULTS_DIR/REQ/TASK/result.txt with
status=EDGE*): how many have a FIRST_FAIL META-0 run whose vvp verdict is not PASS/FAIL (the X ValueError), and of those
how many carry an x-merged DONE / HANG status string in their BENCHRES lines (the generator refuses such a run:
bench.c "bs[1] is x") versus clean DONE / HANG strings with X fields (the generator must print the X digits as vvp)."""
import glob, os, re, sys, collections

c = collections.Counter(); ex = {}
for r in sorted(glob.glob(os.path.join(sys.argv[1], '*', '*', 'result.txt'))):
    s = open(r, errors='replace').read()
    m = re.search(r'status=(EDGE\S*) kernel=(\S+) seed=(\S+) .*first_fail=(\S+)', s)
    if not m:
        continue
    c['edge tasks (status EDGE*)'] += 1
    g = os.path.join(os.path.dirname(r), 'g', m.group(4) + '_m0')
    v = os.path.join(g, 'verdict.txt')
    if not os.path.exists(v):
        c['  FIRST_FAIL row not kept'] += 1; continue
    line = open(v, errors='replace').readline()
    if line.startswith(('PASS', 'FAIL')):
        c['  FIRST_FAIL verdict PASS*/FAIL*'] += 1; continue
    c['  FIRST_FAIL verdict other (X)'] += 1
    b = os.path.join(g, 'benchres.txt')
    toks = set(l.split()[-1] for l in open(b, errors='replace') if l.startswith('BENCHRES')) if os.path.exists(b) else set()
    k = '    clean DONE/HANG strings, X in fields' if toks and toks <= {'DONE', 'HANG'} else '    x-merged status string (gen refuses)'
    c[k] += 1; ex.setdefault(k, os.path.dirname(r))
for k in sorted(c, key=lambda x: (x.strip()[:4], x)):
    print('%5d %s' % (c[k], k))
for k, d in ex.items():
    print('example (%s): %s' % (k.strip(), d))
