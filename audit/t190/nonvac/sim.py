#!/usr/bin/env python3
"""T190 own simulator of formal's Rule semantics (Formal/Net/GcdHwLib.lean: Rule.fire natVI, strictF, muxF, applyF,
E.eval, Ops), written from the Lean definitions, NOT from formal's Python. Parses a `def NAME : List Rule := [...]`
block from a Lean file, runs it from a given store (lowest enabled label first, or a fixed policy), and prints the
schedule and the store sequence as a Lean `chainOK` certificate (sparse stores via `sp`).
usage: sim.py LEANFILE RULESNAME N 'c:v,v;c:v' [--lean PREFIX] [--max K]"""
import re, sys

def tokenize(s):
    return re.findall(r'\d+|[A-Za-z_][A-Za-z_0-9]*|[\[\](),.]', s)

def parse_block(text, name):
    i = text.index('def %s : List Rule := [' % name) + len('def %s : List Rule := ' % name)
    depth = 0; j = i
    while True:
        ch = text[j]
        if ch == '[': depth += 1
        elif ch == ']':
            depth -= 1
            if depth == 0: break
        j += 1
    toks = tokenize(text[i:j + 1]); pos = [0]
    def peek(): return toks[pos[0]]
    def take(t=None):
        x = toks[pos[0]]; pos[0] += 1
        if t is not None and x != t: raise ValueError(f'expected {t} got {x} at {pos[0]}')
        return x
    def atom():
        t = peek()
        if t.isdigit(): take(); return int(t)
        if t == '[':
            take(); xs = []
            while peek() != ']':
                xs.append(atom())
                if peek() == ',': take()
            take(']'); return xs
        if t == '(':
            take(); x = ctor(); take(')'); return x
        if t == '.':
            take(); return (take(),)
        raise ValueError(t)
    def ctor():
        take('.'); nm = take(); args = []
        while peek() not in (')', ',', ']'):
            args.append(atom())
        return (nm,) + tuple(args)
    take('['); rules = []
    while peek() != ']':
        rules.append(ctor())
        if peek() == ',': take()
    return rules

def ev_un(o, w, a):
    if o[0] == 'trunci' or o[0] == 'extui': return a % 2 ** w
    if o[0] == 'extsi':
        dw = o[1]; x = a % 2 ** w
        return x if x < 2 ** (w - 1 if w > 0 else 0) else x + 2 ** dw - 2 ** w
    raise ValueError(o)

def flip(w, a): return (a % 2 ** w + 2 ** (w - 1 if w > 0 else 0)) % 2 ** w

def cmpi(p, w, a, b):
    x, y = a % 2 ** w, b % 2 ** w; sx, sy = flip(w, a), flip(w, b)
    r = {'eq': x == y, 'ne': x != y, 'ult': x < y, 'ule': x <= y, 'ugt': y < x, 'uge': y <= x,
         'slt': sx < sy, 'sle': sx <= sy, 'sgt': sy < sx, 'sge': sy <= sx}[p]
    return 1 if r else 0

def ev_bin(o, w, a, b):
    M = 2 ** w; k = o[0]
    if k == 'addi': return (a + b) % M
    if k == 'subi': return (a % M + M - b % M) % M
    if k == 'muli': return (a * b) % M
    if k == 'andi': return (a & b) % M
    if k == 'ori': return (a | b) % M
    if k == 'xori': return (a ^ b) % M
    if k == 'shli': return (a << b) % M
    if k == 'shrui': return (a % M) >> b
    if k == 'shrsi':
        x = a % M
        return x >> b if x < 2 ** (w - 1 if w > 0 else 0) else (M - 1) - ((M - 1 - x) >> b)
    if k == 'cmpi': return cmpi(o[1][0], w, a, b)
    raise ValueError(o)

def ev(e, env):
    k = e[0]
    if k == 'var': return env[e[1]] if e[1] < len(env) else 0
    if k == 'lit': return e[1]
    if k == 'un': return ev_un(e[1], e[2], ev(e[3], env))
    if k == 'bin': return ev_bin(e[1], e[2], ev(e[3], env), ev(e[4], env))
    if k == 'sel': return ev(e[2], env) if ev(e[1], env) % 2 == 1 else ev(e[3], env)
    raise ValueError(e)

def ins_of(r):
    k = r[0]
    if k == 'comp': return list(r[1])
    if k in ('fork', 'cm', 'sink'): return [r[1]]
    if k == 'branch': return [r[1], r[2]]
    if k == 'mux': return [r[1]] + list(r[2])

def fire(r, st):
    """returns (pop: dict ch->n, push: dict ch->list) or None, exactly as Rule.fire natVI"""
    g = lambda c: st.get(c, [])
    if r[0] == 'mux':
        _, s, ds, o, iw = r
        if not g(s): return None
        v = g(s)[0]; j = v % 2 ** iw
        if j >= len(ds): return None
        d = ds[j]
        if d == s or not g(d): return None
        pop = {}
        pop[s] = pop.get(s, 0) + 1; pop[d] = pop.get(d, 0) + 1
        return pop, {o: [g(d)[0]]}
    ins = ins_of(r)
    if any(not g(c) for c in ins): return None
    vs = [g(c)[0] for c in ins]
    pop = {c: 1 for c in ins}            # popOf: 1 per listed channel, even if listed twice
    k = r[0]
    if k == 'comp': return pop, {r[2]: [ev(r[3], vs)]}
    if k == 'fork': return pop, {o: vs[:1] for o in r[2]}
    if k == 'branch':
        v, x = vs; tgt = r[3] if v % 2 == 1 else r[4]
        return pop, {tgt: [x]}
    if k == 'cm':
        _, i, res, idx, kk = r; push = {}
        push[res] = list(vs[:1]); push[idx] = push.get(idx, []) + [kk] if res == idx else [kk]
        if res == idx: push[res] = list(vs[:1]) + [kk]
        return pop, push
    if k == 'sink': return pop, {}
    raise ValueError(r)

def apply(st, fr):
    pop, push = fr; new = {}
    for c in set(st) | set(pop) | set(push):
        v = st.get(c, [])[pop.get(c, 0):] + push.get(c, [])
        if v: new[c] = v
    return new

def run(rules, st, maxsteps=100000):
    sched, stores = [], []
    for _ in range(maxsteps):
        for l, r in enumerate(rules):
            fr = fire(r, st)
            if fr is not None:
                st = apply(st, fr); sched.append(l); stores.append(st); break
        else:
            return sched, stores, st, True
    return sched, stores, st, False

def parse_store(s):
    st = {}
    for part in s.split(';'):
        if not part: continue
        c, vs = part.split(':'); st[int(c)] = [int(x) for x in vs.split(',') if x != '']
    return {c: v for c, v in st.items() if v}

def sp(N, st):
    return 'sp %d [%s]' % (N, ', '.join('(%d, %s)' % (c, '[' + ', '.join(map(str, v)) + ']') for c, v in sorted(st.items())))

if __name__ == '__main__':
    a = sys.argv[1:]
    f, name, N, s0 = a[0], a[1], int(a[2]), a[3]
    rules = parse_block(open(f).read(), name)
    st0 = parse_store(s0)
    sched, stores, fin, term = run(rules, st0)
    print(f'-- {name}: {len(rules)} rules, start {sorted(st0.items())}, {len(sched)} firings, terminal={term}')
    print(f'-- final store: {sorted(fin.items())}')
    if '--lean' in a:
        p = a[a.index('--lean') + 1]
        print(f'def {p}_l0 : List (List Nat) := {sp(N, st0)}')
        print(f'def {p}_is : List Nat := {sched}')
        print(f'def {p}_ms : List (List (List Nat)) := [\n  ' + ',\n  '.join('(' + sp(N, x) + ')' for x in stores) + ']')
        print(f'def {p}_lF : List (List Nat) := {sp(N, fin)}')
