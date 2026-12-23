#!/usr/bin/env python3
"""anecheck.py RESULTS BARDIR: every run the v1 parts (gensuite_a/b/c/v, generator 184db0e5) left NO-CHECK (the x-merged
DONE/HANG '@ANE' refusal) -- what the same run became in the x2 parts (generator 195dfdd5, gs_task v2)."""
import csv, os, sys
R, B = sys.argv[1:3]
T = list(csv.DictReader(open(os.path.join(B, 'table.tsv')), delimiter='\t'))
by = {}
for r in T:
    if r['part'].startswith('gensuite_x2') and r['status'] != '-':
        for l in open(os.path.join(R, r['part'], r['task'], 'rows.tsv')):
            c = l.rstrip('\n').split('\t')
            by.setdefault((r['spec'], c[0], c[1]), []).append('%s/%s:%s' % (r['part'][9:], r['task'], c[2]))
n = 0
for r in T:
    if r['part'] in ('gensuite_a', 'gensuite_b', 'gensuite_c', 'gensuite_v') and r['status'] not in ('-', 'SAME'):
        p = os.path.join(R, r['part'], r['task'], 'rows.tsv')
        if not os.path.exists(p): continue
        for l in open(p):
            c = l.rstrip('\n').split('\t')
            if c[2] in ('NO-CHECK', 'DIFFERS'):
                n += 1
                print('%s/%s %s s%s %s %s_m%s v1:%s ref[%s] -> %s' % (r['part'], r['task'], r['kernel'], r['seed'], r['form'], c[0], c[1], c[2], c[4][:40], ' '.join(by.get((r['spec'], c[0], c[1]), ['not rerun'])) ))
print(n, 'v1 runs not SAME')
