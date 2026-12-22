#!/usr/bin/env python3
"""tcmp.py A B [TEND] -- compare two net traces of tb_ps.dut (depth 1, scalar nets), written for audit T267 (independent
of research's cmp_trace.py).  A / B: a VCD (iverilog or CVC, scope tb_ps.dut) or a gensim -trace file ("t name v").
Each net is reduced to its END-OF-STEP value per time step, then to the list of (t, v) where v changes, starting from x
(so an initial x is not an entry).  Prints counts, nets present on one side only (and whether they ever leave x/z), the number of
nets whose lists differ and the earliest differences; last line SAME or DIFFERENT."""
import sys, collections

def read(path, tend):
    eos = collections.defaultdict(dict)      # net -> {t: v} (last write per step wins)
    allnames = set(); nvec = 0
    with open(path, errors='replace') as f:
        first = f.readline()
        f.seek(0)
        if first.startswith('$') or first.strip() == '':
            ids = {}; scope = []
            for line in f:
                s = line.split()
                if not s:
                    continue
                if s[0] == '$scope':
                    scope.append(s[2]); continue
                if s[0] == '$upscope':
                    scope.pop(); continue
                if s[0] == '$var':
                    name = s[4].lstrip('\\')
                    if scope == ['tb_ps', 'dut']:
                        if s[2] == '1':
                            ids.setdefault(s[3], []).append(name); allnames.add(name)
                        else:
                            nvec += 1
                    continue
                if s[0] == '$enddefinitions':
                    break
            t = 0
            for line in f:
                c = line[:1]
                if c == '#':
                    t = int(line[1:])
                    if tend is not None and t > tend:
                        break
                elif c in '01xzXZ':
                    i = line[1:].strip()
                    if i in ids:
                        for n in ids[i]:
                            eos[n][t] = c.lower()
        else:
            for line in f:
                p = line.split()
                if len(p) != 3:
                    continue
                t = int(p[0])
                if tend is not None and t > tend:
                    break
                eos[p[1]][t] = p[2].lower(); allnames.add(p[1])
    out = {}
    for n in allnames:
        lst = []; last = 'x'      # every net starts as x: an explicit x at t=0 (vvp / CVC dump it, gensim does not) is no change
        for t in sorted(eos[n]):
            v = eos[n][t]
            if v != last:
                lst.append((t, v)); last = v
        out[n] = lst
    return out, nvec

a, va = read(sys.argv[1], int(sys.argv[3]) if len(sys.argv) > 3 and sys.argv[3] else None)
b, vb = read(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 and sys.argv[3] else None)
a.pop('1b0', None); a.pop('1b1', None); b.pop('1b0', None); b.pop('1b1', None)
import os
if os.environ.get('TCMP_PREFIX'):   # e.g. TCMP_PREFIX=n: cell-output nets only (gen's merged mode keeps no ICBUF-output w* nets)
    a = {k: v for k, v in a.items() if k.startswith(os.environ['TCMP_PREFIX'])}
    b = {k: v for k, v in b.items() if k.startswith(os.environ['TCMP_PREFIX'])}
    print('TCMP_PREFIX=%s: only nets whose name starts with it' % os.environ['TCMP_PREFIX'])
oa = sorted(set(a) - set(b)); ob = sorted(set(b) - set(a))
live = lambda l: any(v in '01' for _, v in l)
print('A %s: %d scalar nets (%d vectors skipped), %d changes' % (sys.argv[1], len(a), va, sum(len(x) for x in a.values())))
print('B %s: %d scalar nets (%d vectors skipped), %d changes' % (sys.argv[2], len(b), vb, sum(len(x) for x in b.values())))
print('only in A: %d (%d ever 0/1); only in B: %d (%d ever 0/1)' % (len(oa), sum(live(a[n]) for n in oa), len(ob), sum(live(b[n]) for n in ob)))
diffs = []
for n in sorted(set(a) & set(b)):
    la, lb = a[n], b[n]
    if la != lb:
        k = 0
        while k < min(len(la), len(lb)) and la[k] == lb[k]:
            k += 1
        ta = la[k] if k < len(la) else None; tb = lb[k] if k < len(lb) else None
        diffs.append((min(x[0] for x in (ta, tb) if x), n, ta, tb, len(la), len(lb)))
bad = [n for n in oa if live(a[n])] + [n for n in ob if live(b[n])]
print('common nets %d, differing %d; one-sided live nets %d' % (len(set(a) & set(b)), len(diffs), len(bad)))
for d in sorted(diffs)[:int(sys.argv[4]) if len(sys.argv) > 4 else 15]:
    print('  first diff t=%d %s A=%s B=%s (changes %d vs %d)' % d)
for n in bad[:5]:
    print('  one-sided live net %s' % n)
print('SAME' if not diffs and not bad else 'DIFFERENT')
