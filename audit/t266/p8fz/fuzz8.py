#!/usr/bin/env python3
"""T266 (fuzz8.py, from T262's fuzz2.py): scalar kernels (no arrays) whose loops are mostly data-dependent whiles, so that
bdc/frontend.sh step 4e predicates them (the p8 form at FE_PRED_K=8, flow v30), 16 calls each, while bounds up to 31 (every
exit position in a K = 8 trip).  Below, T262's docstring:
random kernels aimed at BDC_TRIP_FUSE -- loop bodies of fusable ops over mixed widths (char / short / int /
long long, signed and unsigned: trunci / extui / extsi everywhere), loop-carried variables, counted loops (the frontend
unrolls them x2) and data-dependent while loops (predicated K = 4), exit tests and selects from the trip's own values,
and loads / stores inside the trip (a store then a load of the same array in one iteration, addresses from the trip's
values).  usage: fuzz2.py SEED0 COUNT [MEMP] > fuzz2_kernels.py  (dict KF in t259/kernels.py's format)"""
import random
import sys

S0, CNT = int(sys.argv[1]), int(sys.argv[2])
MEMP = float(sys.argv[3]) if len(sys.argv) > 3 else 0.0
TYPES = [("int", "x"), ("unsigned", "u"), ("short", "s"), ("unsigned char", "c"), ("long long", "w"),
         ("unsigned short", "h"), ("signed char", "g")]


def gen(seed):
    r = random.Random(seed)
    arrays = [] if r.random() > MEMP else (["a"] if r.random() < 0.6 else ["a", "b"])
    scal = ["n", "m", "p"]
    nv = r.randint(2, 4)
    vs = [("int", "x")] + r.sample(TYPES[1:], nv - 1)
    names = [v for _, v in vs]
    tyof = dict((v, t) for t, v in vs)
    cnt = [0]

    def atom(lv):
        o = [r.choice(names), r.choice(names), str(r.randint(-40, 40)), "p", "m"] + lv
        return r.choice(o)

    def cast(e):
        t = r.choice(["(short)", "(unsigned char)", "(int)", "(unsigned)", "(long long)", "(unsigned short)",
                      "(signed char)", ""])
        return f"{t}({e})" if t else e

    def expr(lv, d=0):
        k = r.random()
        if d > 2 or k < 0.25:
            return cast(atom(lv))
        a, b = expr(lv, d + 1), expr(lv, d + 1)
        k = r.random()
        if k < 0.45:
            return f"({a} {r.choice(['+', '-', '^', '&', '|', '+', '-', '^'])} {b})"
        if k < 0.6:
            return f"((unsigned)({a}) << {r.randint(1, 7)})" if r.random() < 0.5 else f"(({a}) >> {r.randint(1, 9)})"
        if k < 0.75:
            return f"(({a}) {r.choice(['<', '>', '==', '!=', '<=', '>='])} ({b}) ? {cast(atom(lv))} : {cast(atom(lv))})"
        if k < 0.85:
            return f"((({a}) & 1) == {r.randint(0, 1)} ? ({a}) >> 1 : ({b}) + 1)"
        if k < 0.92 and arrays:
            return f"{r.choice(arrays)}[{idx(lv)}]"
        return f"({a} * {r.choice([3, 5, 7])})" if r.random() < 0.3 else f"({a} + {b})"

    def idx(lv):
        c = r.randint(0, 7)
        o = [f"({c} + x) & 7", f"(p + {c}) & 7"] + [f"({v} + {c}) & 7" for v in lv] + \
            [f"({r.choice(names)} ^ {c}) & 7"]
        return r.choice(o)

    def stmt(lv, depth):
        k = r.random()
        if arrays and k < 0.22:
            a = r.choice(arrays)
            if r.random() < 0.5:   # a store then a load of the same array in one iteration
                i1, i2 = idx(lv), idx(lv)
                v = r.choice(names)
                return [f"{a}[{i1}] = {expr(lv)};", f"{v} = {v} + {a}[{i2}];"]
            return [f"{a}[{idx(lv)}] = {expr(lv)};"]
        if k < 0.30 and depth < 2:
            return [loop(lv, depth + 1)]
        if k < 0.38:
            v = r.choice(names)
            return [f"if ({expr(lv)} > {r.randint(-9, 9)}) {v} = {expr(lv)}; else {v} = {v} ^ {expr(lv)};"]
        v = r.choice(names)
        return [f"{v} = {expr(lv)};"]

    def body(lv, depth, nst):
        out = []
        for _ in range(nst):
            out += stmt(lv, depth)
        return out

    def loop(lv, depth):
        cnt[0] += 1
        v = f"i{cnt[0]}"
        if r.random() < 0.2:  # counted: unrolled x2 / x4 by the frontend
            bound = r.choice(["n", "4", "6", "(m & 7)", "n + 1"])
            b = body(lv + [v], depth, r.randint(2, 5))
            return f"for (int {v} = 0; {v} < {bound}; {v}++) {{ {' '.join(b)} }}"
        # data-dependent: a while over a trip value, bounded by a counter (predicated K = 4)
        t = r.choice(names)
        c = r.choice([f"({t} & 1) == 0", f"{t} != 1", f"({t} & 255) != 0", f"{t} > {r.randint(-5, 30)}",
                      f"({t} >> 3) != 0"])
        b = body(lv + [v], depth, r.randint(2, 5))
        return f"{{ int {v} = 0; while (({c}) && {v} < {r.choice(['n + 3', '12', '9', '(m & 15)', '(m & 31)', 'n + 17', '23'])}) {{ {' '.join(b)} {v}++; }} }}"

    stmts = []
    for _ in range(r.randint(1, 2)):
        stmts += body([], 0, r.randint(0, 2))
        stmts.append(loop([], 0))
    stmts += body([], 0, r.randint(0, 1))
    name = f"pf{seed}"
    args = ", ".join([f"inout_int_t {a}[N]" for a in arrays] + [f"in_int_t {s}" for s in scal])
    decl = " ".join(f"{t} {v} = ({t})({r.choice(['p', 'm', 'n', 'p ^ m', 'p + 7'])});" for t, v in vs)
    ret = " + ".join(f"(int){v}" for v in names)
    src = f"int {name}({args}) {{\n  {decl}\n  " + "\n  ".join(stmts) + f"\n  return {ret};\n}}"
    calls = []
    for _ in range(16):
        calls.append(((r.randint(0, 9), r.randint(-60, 60), r.choice([r.randint(-100, 100), r.getrandbits(32) - 2**31])), {}))
    return name, dict(fmc=bool(arrays), ret="int", arrays=arrays, scalars=scal, body=src, calls=calls)


print("KF = {}")
for s in range(S0, S0 + CNT):
    n, d = gen(s)
    print(f"KF[{n!r}] = {d!r}")
