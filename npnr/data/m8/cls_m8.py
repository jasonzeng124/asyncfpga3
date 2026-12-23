#!/usr/bin/env python3
"""cls_m8.py OLD NEW -- m8 check 2: every differing line of two rulec_size output sets (M7b's, m8's), file by file, with
the route dir of each masked: is it an Ix row?  verdict.tsv: column 2 is "Ix"; negative_sized.tsv: column 1 is "Ix";
report.txt: the line is rule I's cross check ("rule I across the request's storage crossings (rule_i_cross)").  Prints per
file the differing lines (old + new), how many are Ix, the margin changes (verdict.tsv column 3), and any non-Ix line."""
import sys, os, difflib
old, new = sys.argv[1], sys.argv[2]
def files(d):
    out = []
    for sub in ('rule', 'rule_0.20', 'rule_0.31'):
        for f in sorted(os.listdir(os.path.join(d, sub))):
            if f != 'timing.txt':
                out.append(f'{sub}/{f}')
    return out
def ix(f, ln):
    c = ln.split('\t')
    if f.endswith('verdict.tsv'):
        return len(c) > 1 and c[1] == 'Ix'
    if f.endswith('negative_sized.tsv'):
        return c[0] == 'Ix'
    if f.endswith('report.txt'):
        return 'rule I across the request' in ln and '(rule_i_cross)' in ln
    return False
tot_non = 0
fo, fn = files(old), files(new)
if fo != fn:
    print('  FILE SETS DIFFER', sorted(set(fo) ^ set(fn))); tot_non += 1
for f in fo:
    a = open(os.path.join(old, f)).read().replace(old + '/seed1', '<ROUTE>').splitlines()
    b = open(os.path.join(new, f)).read().replace(new + '/seed1', '<ROUTE>').splitlines() if os.path.exists(os.path.join(new, f)) else []
    if a == b:
        continue
    n_ix = n_non = marg = up = down = 0; ex = []
    for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
        if op == 'equal':
            continue
        for ln in a[i1:i2] + b[j1:j2]:
            if ix(f, ln): n_ix += 1
            else: n_non += 1; ex.append(ln[:140])
        if f.endswith('verdict.tsv') and op == 'replace' and i2 - i1 == j2 - j1:
            for x, y in zip(a[i1:i2], b[j1:j2]):
                cx, cy = x.split('\t'), y.split('\t')
                if len(cx) > 3 and len(cy) > 3 and cx[1] == cy[1] == "Ix" and cx[3] == cy[3] and cx[2] != cy[2]:
                    marg += 1
                    try:
                        if int(cy[2]) > int(cx[2]): up += 1
                        else: down += 1
                    except ValueError: pass
    tot_non += n_non
    print(f'  {f}: {n_ix + n_non} line(s) differ (old + new): {n_ix} Ix, {n_non} not Ix'
          + (f'; {marg} Ix margin(s) moved ({up} up, {down} down)' if f.endswith('verdict.tsv') else '')
          + (': ' + ' | '.join(ex[:3]) if ex else ''))
print(f'  => {"only Ix rows differ" if tot_non == 0 else str(tot_non) + " NON-Ix line(s) differ"}')
