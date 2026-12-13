#!/usr/bin/env python3
"""T263: the follow-up's emission (emit.txt, research HEAD) against T262's campaign (res/fuzz_results.txt, research
c27d149049): per (kernel, form, arm) the old verdict (tally.py's rules), the old and new dut md5, the fallback flag.
Writes the RTL jobs to run (changed / newly emitted DUTs) to argv[3]: "K FX ARM plain" (+ TF j1 and NEG for TF ones).
usage: cmp_emit.py OLD_RESULTS EMIT_TXT JOBS_OUT"""
import collections, re, sys
old = {}
for ln in open(sys.argv[1]):
    if ' | ' not in ln: continue
    head, own, mt = ln.split(' | ')[:3]
    k, fx, arm, mode = head.split()[:4]
    if mode != 'plain' or arm not in ('BASE', 'TF'): continue
    md = re.search(r'dut=(\w*)', ln).group(1)
    if own.startswith('EMIT-REFUSED'):
        v = 'REFUSED-lsq' if "'lsq'" in own else ('REFUSED-self' if 'would wait on its own result' in own else 'REFUSED-other')
    elif 'MISMATCH' in own or 'HARNESS' in own or (not mt.strip() and 'missing' in own): v = 'HARNESS'
    else:
        m = re.search(r'(\d+) wrong', own); wrong = int(m.group(1)) if m else -1
        v = 'PASS' if ('SUMMARY PASS' in mt and wrong == 0) else 'TIMEOUT' if 'TIMEOUT' in mt else 'WRONG' if wrong > 0 else 'OTHER'
    old[(k, fx, arm)] = (v, md)
new = {}
for ln in open(sys.argv[2]):
    p = ln.rstrip('\n').split(' | ')
    k, fx, arm = p[0].split()
    st = 'EMIT' if p[1].startswith('EMIT ok') else ('REFUSED-lsq' if "'lsq'" in p[1] else 'REFUSED-self' if 'own result' in p[1] else 'REFUSED-other')
    new[(k, fx, arm)] = (st, int(p[2].split()[1]), p[3].split('=')[1], p[1][:160])
cat = collections.Counter(); jobs = []
for key in sorted(set(old) | set(new)):
    ov, om = old.get(key, ('-', ''))
    ns, fb, nm, why = new.get(key, ('-', 0, '', ''))
    if ns == 'EMIT' and nm == om: c = 'same:' + ov
    elif ns == 'EMIT': c = ('changed:' if om else 'newemit:') + ov + (':fallback' if fb else '')
    else: c = 'notemit:' + ov + '->' + ns
    cat[(key[2], c)] += 1
    if ns == 'EMIT' and nm != om:
        jobs.append('%s %s %s plain' % key)
        if key[2] == 'TF': jobs += ['%s %s TF j1' % key[:2], '%s %s NEG plain' % key[:2]]
    if not c.startswith('same:PASS') and not c.startswith('notemit:REFUSED-lsq->REFUSED-lsq'):
        print('%-7s %-9s %-4s old %-14s %s new %-13s fb %d %s %s' % (key[0], key[1], key[2], ov, om or '-', ns, fb, nm or '-', c))
print('--- categories')
for (a, c), n in sorted(cat.items()): print('%4d %-4s %s' % (n, a, c))
open(sys.argv[3], 'w').write('\n'.join(jobs) + '\n')
