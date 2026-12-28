#!/usr/bin/env python3
"""cmp_trace.py VVP.vcd GENSIM.trace TEND_PS -- compare every scalar net of tb_ps.dut, change by change, up to TEND.

Both sides are reduced to the value at the END of each time step (iverilog's VCD writer dumps a net's value once
per step after a change; gensim's -trace does the same), starting from x, with repeats dropped.  Prints the number
of nets compared, total changes on each side, and the earliest differences."""
import sys, collections

def read_vcd(path, tend):
    ids = {}            # id -> name (scope tb_ps.dut, 1-bit)
    scope = []
    ch = collections.defaultdict(list)
    t = 0
    with open(path) as f:
        for line in f:
            if line.startswith('$scope'):
                scope.append(line.split()[2])
                continue
            if line.startswith('$upscope'):
                scope.pop()
                continue
            if line.startswith('$var'):
                p = line.split()
                if scope == ['tb_ps', 'dut'] and p[2] == '1' and p[1] == 'wire':
                    ids[p[3]] = p[4]
                continue
            if line.startswith('$enddefinitions'):
                break
        for line in f:
            c = line[0]
            if c == '#':
                t = int(line[1:])
                if t > tend:
                    break
            elif c in '01xzXZ':
                i = line[1:].strip()
                if i in ids:
                    ch[ids[i]].append((t, c.lower()))
    return ch

def norm(lst):
    out = []
    last = 'x'
    lt = None
    # keep the last value per time step
    byt = collections.OrderedDict()
    for t, v in lst:
        byt[t] = v
    for t, v in byt.items():
        if v != last:
            out.append((t, v))
            last = v
    return out

def read_trace(path, tend):
    ch = collections.defaultdict(list)
    with open(path) as f:
        for line in f:
            t, n, v = line.split()
            t = int(t)
            if t > tend:
                break
            ch[n].append((t, v))
    return ch

if __name__ == '__main__':
    vcd, tr, tend = sys.argv[1], sys.argv[2], int(sys.argv[3])
    a = read_vcd(vcd, tend)
    b = read_trace(tr, tend)
    names = set(b) | set(n for n in a if any(v != 'x' and v != 'z' for t, v in a[n]))
    import os
    names -= {"1b0", "1b1"}   # gensim's two literal pseudo-signals (constant drivers), not nets of tb_ps.dut
    if os.environ.get("ONLY_N"):
        names = set(n for n in names if n[0] == "n")
    nd = 0; na = nb = 0
    diffs = []
    for n in sorted(names):
        la, lb = norm(a.get(n, [])), norm(b.get(n, []))
        na += len(la); nb += len(lb)
        if la != lb:
            nd += 1
            # first differing index
            k = 0
            while k < min(len(la), len(lb)) and la[k] == lb[k]:
                k += 1
            ta = la[k] if k < len(la) else None
            tb = lb[k] if k < len(lb) else None
            diffs.append((min(x[0] for x in (ta, tb) if x), n, ta, tb, len(la), len(lb)))
    print('nets compared %d (vvp side %d, gensim side %d); changes vvp %d gensim %d; nets differing %d'
          % (len(names), len(a), len(b), na, nb, nd))
    for d in sorted(diffs)[:int(sys.argv[4]) if len(sys.argv) > 4 else 25]:
        print('  first diff t=%d %s vvp=%s gensim=%s (changes %d vs %d)' % d)
    print('IDENTICAL' if nd == 0 else 'DIFFERENT')
