#!/usr/bin/env python3
# classify_trees.py A B TREEFILE... -- for every "DIFFER f" line of cmp_tree.py's output (A = v341b's tree, B = m12's),
# compare the two files again with timings, the m12 path and the corner label masked: B's runs/m12/ as runs/v341b/,
# v341b-before-0951e291's label b1_c1_i0.20 as b1_c0_i0, any number followed by s / s wall / cpu / KB, the engine cpu
# breakdown, time.txt whole.  Prints each file's class: timing, label, label+timing, or REAL (with the first lines).
import re, sys, os, difflib
A, B = sys.argv[1], sys.argv[2]
T = [re.compile(r'\d+(\.\d+)?(?=\s*(s\b|ms\b|s wall|wall|cpu\b|KB\b|user|sys))'), re.compile(r'base [\d.]+, sensitivities [\d.]+, verify [\d.]+'),
     re.compile(r'(nodes in )\d+')]
def norm(s, label, timing):
    s = s.replace('runs/m12/', 'runs/v341b/')
    if label: s = s.replace('b1_c1_i0.20', 'b1_c0_i0')
    if timing:
        for r in T: s = r.sub('T', s)
    return s
counts = {}
for tf in sys.argv[3:]:
    top = None
    for ln in open(tf):
        m = re.match(r'^(\S+): \d+ common', ln)
        if m: top = m.group(1); continue
        m = re.match(r'^\s+DIFFER (\S+)', ln)
        if not m: continue
        f = os.path.join(top, m.group(1))
        a = open(os.path.join(A, f), errors='replace').read(); b = open(os.path.join(B, f), errors='replace').read()
        if os.path.basename(f) == 'time.txt' or f.endswith('.time'): c = 'timing'
        elif norm(a, 0, 0) == norm(b, 0, 0): c = 'path'
        elif norm(a, 1, 0) == norm(b, 1, 0): c = 'label'
        elif norm(a, 0, 1) == norm(b, 0, 1): c = 'timing'
        elif norm(a, 1, 1) == norm(b, 1, 1): c = 'label+timing'
        else:
            c = 'REAL'
            d = [x for x in difflib.unified_diff(norm(a, 1, 1).splitlines(), norm(b, 1, 1).splitlines(), lineterm='', n=0) if x[:1] in '+-' and x[:3] not in ('+++', '---')]
            print(f'REAL {f}:'); [print('   ' + x[:300]) for x in d[:6]]
        counts[c] = counts.get(c, 0) + 1
        if c != 'REAL' and os.environ.get('V'): print(f'{c} {f}')
print('classes:', ' '.join(f'{k} {v}' for k, v in sorted(counts.items())))
