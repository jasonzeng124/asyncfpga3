#!/usr/bin/env python3
"""cmp.py VVP.tr GEN.tr -- the T267 audit's own trace comparison (independent of research's cmp_trace.py).

Input: one line per value change, in each engine's own order ("t name v"; the vvp side, from nettrace.vpi, also has
"I name v" = the value at end of compile).  Nets compared: the n<k> nets both sides know.
  L1  per net, the value at the END of each time step, repeats dropped (what a VCD shows; research's level)
  L2  per net, every change inside each step (zero-width glitches), in order
  L3  per time step, the global order of all changes (net, value) -- the engines' event order as seen on the nets
L3 at t = 0 is reported apart (vvp's init phase vs the generator's time-0 code).
"""
import sys, collections, json


def read(path, pref=('n',)):
    init = {}
    ch = collections.defaultdict(list)      # net -> [(t, v)]
    steps = collections.OrderedDict()       # t -> [(net, v)]
    with open(path) as f:
        for line in f:
            p = line.split()
            if len(p) != 3:
                continue
            if p[0] == 'I':
                init[p[1]] = p[2]
                continue
            t, n, v = int(p[0]), p[1], p[2]
            if not n.startswith(pref):
                continue
            ch[n].append((t, v))
            steps.setdefault(t, []).append((n, v))
    return init, ch, steps


def l1(init, lst):
    out = []
    last = 'x'
    byt = collections.OrderedDict()
    if init not in (None, 'x'):
        byt[-1] = init
    for t, v in lst:
        byt[t] = v
    for t, v in byt.items():
        if v != last:
            out.append((max(t, 0), v))
            last = v
    return out


def l2(lst):
    byt = collections.OrderedDict()
    for t, v in lst:
        byt.setdefault(t, []).append(v)
    return [(t, tuple(vs)) for t, vs in byt.items()]


def compare(pv, pg, nshow=8, exclude=(), tmax=None, pref=('n',)):
    iv, cv, sv = read(pv, pref)
    ig, cg, sg = read(pg, pref)
    iv = {k: v for k, v in iv.items() if v in '01'}
    for x in exclude:
        cv.pop(x, None); cg.pop(x, None); iv.pop(x, None)
    if tmax is not None:
        for c in (cv, cg):
            for k in list(c):
                c[k] = [e for e in c[k] if e[0] <= tmax]
        for s_ in (sv, sg):
            for t in list(s_):
                if t > tmax:
                    del s_[t]
    exs = set(exclude)
    for s_ in (sv, sg):
        for t in s_:
            s_[t] = [e for e in s_[t] if e[0] not in exs]
    nets_v = set(cv) | set(k for k in iv if k.startswith(pref))
    nets_g = set(cg)
    both = sorted((nets_v & nets_g) | (nets_v - nets_g if False else set()), key=lambda x: (x[0], int(x[1:]) if x[1:].isdigit() else 0))
    # a net the generator never touched but vvp has: compare too (gen keeps it at x)
    allnets = sorted(nets_v | nets_g, key=lambda x: (x[0], int(x[1:]) if x[1:].isdigit() else 0))
    r = dict(nets=len(allnets), chg_v=sum(len(x) for x in cv.values()), chg_g=sum(len(x) for x in cg.values()))
    d1, d2 = [], []
    for n in allnets:
        a = l1(iv.get(n), cv.get(n, []))
        b = l1(None, cg.get(n, []))
        if a != b:
            k = next((i for i in range(min(len(a), len(b))) if a[i] != b[i]), min(len(a), len(b)))
            d1.append((a[k][0] if k < len(a) else b[k][0], n, a[k:k + 3], b[k:k + 3]))
        a2 = l2(cv.get(n, []))
        b2 = l2(cg.get(n, []))
        a2 = [x for x in a2 if x[0] > 0]
        b2 = [x for x in b2 if x[0] > 0]
        if a2 != b2:
            k = next((i for i in range(min(len(a2), len(b2))) if a2[i] != b2[i]), min(len(a2), len(b2)))
            d2.append((a2[k][0] if k < len(a2) else b2[k][0], n, a2[k:k + 2], b2[k:k + 2]))
    d1.sort()
    d2.sort()
    r['L1_nets_diff'] = len(d1)
    r['L1_first'] = [str(x) for x in d1[:nshow]]
    r['L2_nets_diff'] = len(d2)
    r['L2_first'] = [str(x) for x in d2[:nshow]]
    # L3: global order per step (t > 0), nets known to both sides
    common = nets_v & nets_g
    d3 = []
    ts = sorted(set(sv) | set(sg))
    nst = 0
    for t in ts:
        if t == 0:
            continue
        a = [x for x in sv.get(t, []) if x[0] in common]
        b = [x for x in sg.get(t, []) if x[0] in common]
        if a or b:
            nst += 1
        if a != b:
            d3.append((t, a[:6], b[:6]))
    r['L3_steps'] = nst
    r['L3_steps_diff'] = len(d3)
    r['L3_first'] = [str(x) for x in d3[:nshow]]
    a0 = [x for x in sv.get(0, []) if x[0] in common]
    b0 = [x for x in sg.get(0, []) if x[0] in common]
    r['t0_order_same'] = a0 == b0
    r['only_vvp_nets'] = sorted(nets_v - nets_g)[:10]
    r['only_gen_nets'] = sorted(nets_g - nets_v)[:10]
    r['last_t_v'] = max(sv) if sv else None
    r['last_t_g'] = max(sg) if sg else None
    tend = max(r['last_t_v'] or 0, r['last_t_g'] or 0)
    f1 = min([x[0] for x in d1], default=None)
    f2 = min([x[0] for x in d2], default=None)
    f3 = min([x[0] for x in d3], default=None)
    firsts = [x for x in (f1, f2, f3) if x is not None]
    r['first_diff'] = dict(L1=f1, L2=f2, L3=f3)
    if not firsts:
        r['verdict'] = 'SAME'
    elif min(firsts) >= tend:
        r['verdict'] = 'END-ONLY(t=%d)' % tend
    else:
        lv = [k for k, v in (('L1', f1), ('L2', f2), ('L3', f3)) if v is not None and v < tend]
        r['verdict'] = 'DIFF-' + '+'.join(lv) + '(t=%d)' % min(firsts)
    r['first_diff_t'] = min(firsts) if firsts else None
    return r


if __name__ == '__main__':
    print(json.dumps(compare(sys.argv[1], sys.argv[2]), indent=1))
