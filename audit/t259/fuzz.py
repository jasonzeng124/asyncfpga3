#!/usr/bin/env python3
"""T259: random structured C kernels over one or two 8-word arrays -- nested for / do-while / if-else / break, loads and
stores at computed indices -- for BDC_MEM_XBLOCK (force-mc keeps Dynamatic's deps, so most controllers cross blocks).
usage: fuzz.py SEED0 COUNT > fuzz_kernels.py   (a dict KF in kernels.py's format; kernels.py merges it)"""
import random
import sys

S0, CNT = int(sys.argv[1]), int(sys.argv[2])


def gen(seed):
    r = random.Random(seed)
    arrays = ["a"] if r.random() < 0.5 else ["a", "b"]
    scal = ["n", "m", "p"]
    loopvars = []
    cnt = [0]

    def idx(lv):
        c = r.randint(0, 7)
        opts = [f"({c} + x) & 7", f"(p + {c}) & 7", f"(m ^ {c}) & 7"]
        for v in lv:
            opts += [f"({v} + {c}) & 7", f"({v} ^ x) & 7"]
            if r.random() < 0.3:
                opts += [f"{r.choice(arrays)}[({v} + {c}) & 7] & 7"]
        return r.choice(opts)

    def expr(lv):
        c = r.randint(-9, 9)
        opts = [f"x + {c}", f"(x ^ {abs(c)}) - p", f"n - x"]
        for v in lv:
            opts += [f"x + {v}", f"{v} - {c}"]
        if r.random() < 0.4:
            opts += [f"x + {r.choice(arrays)}[{idx(lv)}]"]
        return r.choice(opts)

    def cond(lv):
        c = r.randint(-20, 20)
        opts = [f"x > {c}", f"(x & 1) == 0", f"{r.choice(arrays)}[{idx(lv)}] > {c}"]
        for v in lv:
            opts += [f"({v} & 1) == {r.randint(0, 1)}", f"{v} < p"]
        return r.choice(opts)

    def block(depth, lv, inloop, nstmt):
        out = []
        for _ in range(nstmt):
            k = r.random()
            if k < 0.30:
                out.append(f"{r.choice(arrays)}[{idx(lv)}] = {expr(lv)};")
            elif k < 0.55:
                out.append(f"x = {expr(lv)} + {r.choice(arrays)}[{idx(lv)}];")
            elif k < 0.70 and depth < 3:
                t = block(depth + 1, lv, inloop, r.randint(1, 3))
                e = block(depth + 1, lv, inloop, r.randint(1, 2)) if r.random() < 0.5 else []
                out.append(f"if ({cond(lv)}) {{ {' '.join(t)} }}" + (f" else {{ {' '.join(e)} }}" if e else ""))
            elif k < 0.85 and depth < 3:
                cnt[0] += 1
                v = f"i{cnt[0]}"
                bound = r.choice(["n", "m", "3", "(p & 3)"])
                body = block(depth + 1, lv + [v], True, r.randint(1, 3))
                if r.random() < 0.15:
                    body.insert(r.randint(0, len(body)), f"if ({cond(lv + [v])}) break;")
                out.append(f"for (int {v} = 0; {v} < {bound}; {v}++) {{ {' '.join(body)} }}")
            elif depth < 3:
                cnt[0] += 1
                v = f"j{cnt[0]}"
                bound = r.choice(["n", "m", "2", "(p & 3)"])
                body = block(depth + 1, lv + [v], True, r.randint(1, 3))
                out.append(f"{{ int {v} = 0; do {{ {' '.join(body)} {v}++; }} while ({v} < {bound}); }}")
            else:
                out.append(f"x = {expr(lv)};")
        return out

    body = block(0, [], False, r.randint(2, 5))
    if not any(f"{arrays[0]}[" in s for s in body):
        body.append(f"x = x + {arrays[0]}[(x + 1) & 7];")
    name = f"fz{seed}"
    args = ", ".join([f"inout_int_t {a}[N]" for a in arrays] + [f"in_int_t {s}" for s in scal])
    src = f"int {name}({args}) {{\n  int x = p;\n  " + "\n  ".join(body) + "\n  return x;\n}"
    calls = []
    for _ in range(5):
        calls.append(((r.randint(0, 5), r.randint(0, 5), r.randint(-8, 8)), {}))
    return name, dict(fmc=True, ret="int", arrays=arrays, scalars=scal, body=src, calls=calls)


print("KF = {}")
for s in range(S0, S0 + CNT):
    n, d = gen(s)
    print(f"KF[{n!r}] = {d!r}")
