#!/usr/bin/env python3
"""vcd_cmp.py REF.vcd GEN.vcd [NSHOW] -- the generator's dump.vcd (fullstack_dump.sh, -vcd) against vvp's, streaming.

Normalization: the $date block (wall clock) only.  Then:
  header   every line from $version to $enddefinitions ($var names, types, widths, identifiers, order) identical;
  dumpall  the parameter values ($comment / $dumpall block) identical;
  dumpvars the #0 checkpoint (every variable's value at the end of time 0, in iverilog's order) identical;
  body     step by step: the same '#t' lines, and per step and per identifier the same value lines in the same order
           (= every variable's change list: times, values, the repeats included).  The order of the lines of DIFFERENT
           identifiers inside a step (iverilog: latest first-change first) is compared as well and reported apart
           (no consumer reads it: research/data/speed/gen/vcd/README.md).
Prints counts, the first differences (identifiers translated to names), and one verdict line:
  VCD-IDENTICAL (byte for byte after $date) | VCD-SAME-PER-VARIABLE (N of M steps with another in-step order) |
  VCD-DIFFERENT."""
import sys, itertools, collections


def blocks(path):
    """yields ('date', lines) ('head', lines), then ('step', t, lines)..., then ('dumpall', lines) ('dumpvars', lines)"""
    f = open(path, 'r', buffering=1 << 22)
    head, date = [], []
    for l in f:
        if l.startswith('$date'):
            date.append(l)
            for l2 in f:
                date.append(l2)
                if l2.startswith('$end'): break
            continue
        head.append(l)
        if l.startswith('$enddefinitions'): break
    yield ('date', date)
    yield ('head', head)
    da, dv = [], []
    cur = None
    t = None; step = []
    for l in f:
        if cur is not None:                 # inside $dumpall / $dumpvars up to its $end
            cur.append(l)
            if l.startswith('$end'): cur = None
            continue
        if l.startswith('$comment') and t is None:
            da.append(l); continue
        if l.startswith('$dumpall'):
            da.append(l); cur = da; continue
        if l.startswith('$dumpvars'):
            dv.append(l); cur = dv; continue
        if l[0] == '#':
            if t is not None:
                yield ('step', t, step)
            t = int(l[1:]); step = []
            continue
        step.append(l)
    if t is not None:
        yield ('step', t, step)
    f.close()
    yield ('dumpall', da)
    yield ('dumpvars', dv)


def ident(l):
    return l.split()[1] if l[0] in 'br' else l[1:].strip()


def per_var(lines):
    d = collections.defaultdict(list)
    for l in lines:
        d[ident(l)].append(l)
    return d


def names(head):
    m = {}
    for l in head:
        if l.startswith('$var'):
            p = l.split()
            m.setdefault(p[3], []).append(p[4])
    return m


def main():
    a, b = sys.argv[1], sys.argv[2]
    nshow = int(sys.argv[3]) if len(sys.argv) > 3 else 10
    A, B = blocks(a), blocks(b)
    next(A); next(B)                        # $date
    ha, hb = next(A)[1], next(B)[1]
    nm = names(ha)
    ok_head = ha == hb
    nvar = sum(1 for l in ha if l.startswith('$var'))
    alias = sum(1 for k, v in nm.items() if len(v) > 1)
    nsteps = nlines = nreord = 0
    diff = []

    def show(ls):
        return ' '.join('%s=%s' % ('/'.join(nm.get(ident(l), ['?'])), l.split()[0] if l[0] in 'br' else l[0])
                        for l in sorted(ls))[:300]
    for x, y in itertools.zip_longest(A, B):
        if x is None or y is None or x[0] != y[0]:
            diff.append('structure: %r vs %r' % (x[:2] if x else None, y[:2] if y else None)); break
        if x[0] == 'step':
            nsteps += 1
            if x[1] != y[1]:
                diff.append('step time %d vs %d (steps before: %d)' % (x[1], y[1], nsteps - 1)); break
            nlines += len(x[2])
            if x[2] != y[2]:
                if per_var(x[2]) != per_var(y[2]):
                    sa, sb = collections.Counter(x[2]), collections.Counter(y[2])
                    diff.append('#%d: only ref: %s | only gen: %s' % (x[1], show(sa - sb), show(sb - sa)))
                    if len(diff) >= nshow: break
                else:
                    nreord += 1
        elif x[1] != y[1]:
            diff.append('%s block differs (%d vs %d lines)' % (x[0], len(x[1]), len(y[1])))
    print('vars %d (identifiers shared by several names: %d); header %s; steps %d, value lines %d; '
          'steps whose in-step order differs %d' % (nvar, alias, 'identical' if ok_head else 'DIFFERENT', nsteps, nlines, nreord))
    for d in diff[:nshow]:
        print('  ' + d)
    if not ok_head or diff:
        print('VCD-DIFFERENT')
    elif nreord:
        print('VCD-SAME-PER-VARIABLE (%d of %d steps with another in-step order)' % (nreord, nsteps))
    else:
        print('VCD-IDENTICAL')


if __name__ == '__main__':
    main()
