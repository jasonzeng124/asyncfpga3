#!/usr/bin/env python3
"""cmp.py VVP.vcd GENSIM.trace TEND_PS [n|all] -- compare the value-change traces of every 1-bit net of tb_ps.dut,
both sides reduced to the value at the END of each time step, starting from x, repeats dropped, times < TEND_PS.
'n': only the n-nets (cell outputs, the PS7 channels, constants: the w-nets of collapsed ICBUFs are not driven in
gensim's default mode); 'all': every net (gensim -faithful).  Prints one summary line and the first differences;
exit 0 when identical, 1 when different."""
import sys, collections

def read_vcd(path, tend):
    ids = {}; scope = []; ch = collections.defaultdict(list); t = 0
    with open(path) as f:
        for line in f:
            if line.startswith('$scope'):
                scope.append(line.split()[2]); continue
            if line.startswith('$upscope'):
                scope.pop(); continue
            if line.startswith('$var'):
                p = line.split()
                if scope == ['tb_ps', 'dut'] and p[2] == '1' and p[1] == 'wire':
                    ids.setdefault(p[3], []).append(p[4])
                continue
            if line.startswith('$enddefinitions'):
                break
        for line in f:
            c = line[0]
            if c == '#':
                t = int(line[1:])
                if t >= tend:
                    break
            elif c in '01xzXZ':
                i = line[1:].strip()
                for nm in ids.get(i, ()):
                    ch[nm].append((t, c.lower()))
    return ch, set(n for v in ids.values() for n in v)

def read_trace(path, tend):
    ch = collections.defaultdict(list)
    with open(path) as f:
        for line in f:
            t, n, v = line.split()
            t = int(t)
            if t >= tend:
                break
            ch[n].append((t, v))
    return ch

def norm(lst):
    byt = collections.OrderedDict()
    for t, v in lst:
        byt[t] = v
    out = []; last = 'x'
    for t, v in byt.items():
        if v != last:
            out.append((t, v)); last = v
    return out

def compare(vcd, tr, tend, mode='n', nshow=5):
    a, declared = read_vcd(vcd, tend)
    b = read_trace(tr, tend)
    names = (set(b) | set(a)) - {'1b0', '1b1'}
    if mode == 'n':
        names = set(n for n in names if n[0] == 'n')
    nd = 0; na = nb = 0; diffs = []
    for n in sorted(names):
        la, lb = norm(a.get(n, [])), norm(b.get(n, []))
        na += len(la); nb += len(lb)
        if la != lb:
            nd += 1
            k = 0
            while k < min(len(la), len(lb)) and la[k] == lb[k]:
                k += 1
            ta = la[k] if k < len(la) else None
            tb = lb[k] if k < len(lb) else None
            diffs.append((min(x[0] for x in (ta, tb) if x), n, ta, tb, len(la), len(lb)))
    diffs.sort()
    summ = 'nets %d changes vvp %d gensim %d differing %d' % (len(names), na, nb, nd)
    return nd, summ, diffs[:nshow]

if __name__ == '__main__':
    nd, summ, diffs = compare(sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4] if len(sys.argv) > 4 else 'n')
    print(summ)
    for d in diffs:
        print('  first diff t=%d %s vvp=%s gensim=%s (changes %d vs %d)' % d)
    print('IDENTICAL' if nd == 0 else 'DIFFERENT')
    sys.exit(1 if nd else 0)
