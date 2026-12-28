#!/usr/bin/env python3
"""minimize.py BDIR STIM.txt TEND_NS [plusargs...] -- shrink a differing stimulus (ddmin over its lines) while vvp and
gensim still differ (any net's trace or the printed lines); writes BDIR/min_stim.txt and prints it."""
import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import harness


def differs(bdir, ev, tend, plus, k=[0]):
    k[0] += 1
    r = harness.run(bdir, 'min', ev, tend, plus)
    return not harness.same(r)


def ddmin(bdir, ev, tend, plus):
    n = 2
    while len(ev) >= 2:
        chunk = max(1, len(ev) // n)
        subsets = [ev[i:i + chunk] for i in range(0, len(ev), chunk)]
        reduced = False
        for i in range(len(subsets)):
            comp = [e for j, s in enumerate(subsets) if j != i for e in s]
            if comp and differs(bdir, comp, tend, plus):
                ev = comp; n = max(n - 1, 2); reduced = True
                break
        if not reduced:
            if n >= len(ev):
                break
            n = min(len(ev), 2 * n)
    return ev


if __name__ == '__main__':
    bdir, sf, tend = sys.argv[1], sys.argv[2], int(sys.argv[3])
    plus = sys.argv[4:]
    ev = [tuple(int(x) for x in l.split()) for l in open(sf) if l.strip()]
    assert differs(bdir, ev, tend, plus), 'the full stimulus does not differ'
    m = ddmin(bdir, ev, tend, plus)
    harness.write_stim(os.path.join(bdir, 'min_stim.txt'), m)
    r = harness.run(bdir, 'min', m, tend, plus, keep=True)
    print('minimal stimulus (%d of %d lines):' % (len(m), len(ev)))
    for e in m:
        print('  %d %d %d' % e)
    print('vvp out:', r['vvp_out'].replace('\n', ' | ')[:400])
    for mode, x in r['res']['gensim'].items():
        print('gensim %s: %s; first diffs %s; out same %s; out: %s' % (mode, x['summ'], x['diffs'][:3], x['out_same'], x['gs_out'].replace('\n', ' | ')[:400]))
