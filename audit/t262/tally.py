#!/usr/bin/env python3
"""T262: tally results.txt -- per (kernel, form) the BASE / TF / TF j1 / NEG verdicts, and the cross-tab."""
import sys, re, collections
rows = collections.defaultdict(dict)
for ln in open(sys.argv[1]):
    if ln.startswith('FUZZDONE') or ' | ' not in ln: continue
    head, own, mt = ln.split(' | ')[:3]
    k, form, arm, mode = head.split()[:4]
    if not mt.strip() and 'missing' in own: v = 'HARNESS'
    elif own.startswith('EMIT-REFUSED'):
        v = 'REFUSED-lsq' if "'lsq'" in own else ('REFUSED-self' if 'would wait on its own result' in own else 'REFUSED-other')
    elif 'MISMATCH' in own or 'HARNESS' in own: v = 'HARNESS'
    else:
        m = re.search(r'(\d+) wrong', own); wrong = int(m.group(1)) if m else -1
        if 'SUMMARY PASS' in mt and wrong == 0: v = 'PASS'
        elif 'TIMEOUT' in mt: v = 'TIMEOUT' + ('+WRONG' if wrong > 0 else '')
        elif wrong > 0: v = 'WRONG'
        else: v = 'OTHER:' + mt[:30]
    rows[(k, form)][arm + ('' if mode == 'plain' else ' ' + mode)] = v
tab = collections.Counter()
for (k, f), d in sorted(rows.items()):
    b, t = d.get('BASE', '-'), d.get('TF', '-')
    tab[(b, t)] += 1
    if (b != t or any(x not in ('PASS', '-') for x in (d.get('TF j1', '-'),))) and not (b.startswith('REFUSED-lsq') and t.startswith('REFUSED-lsq')):
        print('%-6s %-9s BASE %-14s TF %-14s j1 %-8s NEG %s' % (k, f, b, t, d.get('TF j1', '-'), d.get('NEG', '-')))
print('--- BASE x TF')
for (b, t), n in sorted(tab.items()): print('%4d  BASE %-14s TF %s' % (n, b, t))
neg = collections.Counter(d['NEG'] for d in rows.values() if 'NEG' in d)
j1 = collections.Counter(d['TF j1'] for d in rows.values() if 'TF j1' in d)
print('--- NEG', dict(neg)); print('--- TF j1', dict(j1))
