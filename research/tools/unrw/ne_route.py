#!/usr/bin/env python3
"""ne_route.py IN.mlir OUT.mlir [--only CMPNAME] [--all]   (research, unrw helper, 2026-12-03; UNTRUSTED edit)

The plain loop-test move for the exit test LLVM's runtime unroller leaves (bdc/fe_unroll.py, BDC_FE_UNROLL=N):
indvars' LFTR writes the unrolled loop's test as an EQUALITY on the counter after its step,

    %s = addi I, %c            (%c a constant c, any value: the unroll step N times the source step)
    %c = cmpi ne|eq, F#a, B    (F a fork of %s; B the bound, m = n - n mod N, on a ring through routing)

and formal's passes (plain_pass / plain_route_pass / plain_const_pass: `cmpi slt|ult` on `addi I, 1` only) find
nothing to match.  This is formal's ring_dec_route.py (claude/formal formal/tools-A/rewrite/, same bound-class
closure and side conditions, copied here unedited in spirit) with two changes:
  - the predicate is ne or eq (either operand order) and the step any constant c;
  - each entry of the bound class becomes `addi e, -c` (the class carries m - c), and the test reads I:
    `cmpi P, I, B`.
Why this needs no side condition beyond the class's: in i32 arithmetic (mod 2^32) x -> x + c is a bijection, so
(i + c) != m  <=>  i != m - c  for EVERY i and m (no overflow case, no loop invariant), unlike slt / ult.
The class conditions (from ring_dec_route.py) make sure carrying m - c is observable only at the test:
  - every reader of a class channel is a routing node of the class (fork, br, cond_br data, mux / merge data), a
    sink, or the test itself -- the bound is never computed on;
  - the class is entered only from outside it (the loop entries), where the decrement is placed.
F may have any number of outputs (the test's output is removed from it; a fork left with one output is removed).
Exit 0 rewrote (one test per run unless --all: then every match, one after another), 3 nothing matched.
Prints what it did and what it refused, and why.  Proof: NONE here -- see research/data/unrw/README.md (RTL against
the C per kernel; the formal request text)."""
import re
import sys


def run(L, only=None, tag='ur'):
    def defl(v):
        base = v.split('#')[0]
        for n, l in enumerate(L):
            if l is None:
                continue
            lhs = l.split('=')[0] if '=' in l else ''
            if re.search(re.escape(base) + r'(?::\d+)?(?![\w])', lhs):
                return n
        return None

    def readers(v):   # line numbers reading v as an operand
        out = []
        for n, l in enumerate(L):
            if l is None:
                continue
            st = l.strip()
            rhs = l.split('=', 1)[1] if '=' in l and not st.startswith(('sink', 'end')) else l
            rhs = rhs.split('{')[0] if '{' in rhs else rhs.split('[bb')[0]
            if re.search(re.escape(v) + r'(?![\w#])', rhs):
                out.append(n)
        return out

    def outs(n):      # result value names of line n (fork outputs expanded)
        l = L[n].strip()
        lhs = l.split('=')[0].strip()
        m = re.match(r'(%\w+):(\d+)$', lhs)
        if m:
            return [f'{m.group(1)}#{i}' for i in range(int(m.group(2)))]
        return [x.strip() for x in lhs.split(',')]

    def const_val(v, w):
        """value of a constant v (directly or through forks of it), else None"""
        n = defl(v)
        if n is None:
            return None
        l = L[n]
        mf = re.match(r'^\s*%[\w]+(?::\d+)? = fork \[\d+\] (%\w+(?:#\d+)?) ', l)
        if mf:
            return const_val(mf.group(1), w)
        mk = re.match(r'^\s*%\w+ = constant (%\w+(?:#\d+)?) \{.*value = (-?\d+) : i' + w + r'\}', l)
        return int(mk.group(2)) if mk else None

    for n0, l in enumerate(list(L)):
        m = re.match(r'^(\s*)(%\w+) = cmpi (ne|eq), (%\w+(?:#\d+)?), (%\w+(?:#\d+)?) \{(.*)\} : <i(\d+)>$', l or '')
        if not m:
            continue
        ind, c, P, X0, X1, attrs, w = m.groups()
        cname = re.search(r'handshake.name = "([^"]+)"', attrs).group(1)
        if only and cname != only:
            continue
        why = 'neither operand is a fork of an addi by a constant'
        for A_, B, side in ((X0, X1, 0), (X1, X0, 1)):
            if '#' not in A_:
                continue
            sf = A_.split('#')[0]
            nsf = defl(sf)
            ms = nsf is not None and re.match(r'^\s*' + re.escape(sf) + r':(\d+) = fork \[\d+\] (%\w+(?:#\d+)?) ', L[nsf])
            if not ms:
                continue
            s = ms.group(2)
            ns = defl(s)
            ma = ns is not None and re.match(r'^\s*' + re.escape(s) + r' = addi (%\w+(?:#\d+)?), (%\w+(?:#\d+)?) \{.*\} : <i' + w + r'>$', L[ns])
            if not ma:
                continue
            I, cv = ma.groups()
            step = const_val(cv, w)
            if step is None:
                I, cv = cv, I
                step = const_val(cv, w)
            if step is None:
                continue
            why = None
            break
        if why is not None:
            print(f'refused {cname}: {why}')
            continue
        if const_val(B, w) is not None:
            print(f'refused {cname}: constant bound (formal plain_const_pass territory)')
            continue
        # the bound class, by closure backward and forward through routing (ring_dec_route.py)
        cls, entries, todo, seen = set(), [], [B], set()
        while todo and why is None:
            v = todo.pop()
            if v in seen:
                continue
            seen.add(v)
            cls.add(v)
            nd = defl(v)
            dl = L[nd].strip() if nd is not None else ''
            if re.match(r'%[\w:]+ = fork ', dl) or re.match(r'%\w+ = br ', dl):
                todo.append(re.search(r'= (?:fork \[\d+\]|br) (%\w+(?:#\d+)?)', dl).group(1))
            elif re.match(r'%\w+, %\w+ = cond_br ', dl):
                todo.append(re.search(r'cond_br %\w+(?:#\d+)?, (%\w+(?:#\d+)?)', dl).group(1))
            elif re.match(r'%\w+ = mux ', dl):
                for d in re.search(r'\[([^\]]*)\]', dl.split('mux', 1)[1]).group(1).split(','):
                    todo.append(d.strip())
            elif re.match(r'%\w+ = merge ', dl):
                for d in dl.split('merge', 1)[1].split('{')[0].split('[bb')[0].split(','):
                    todo.append(d.strip())
            else:
                entries.append(v)
                cls.discard(v)
                continue
            for r in readers(v):
                rl = L[r].strip()
                if r == n0 or rl.startswith('sink '):
                    continue
                if re.match(r'%[\w:]+ = fork ', rl) or re.match(r'%\w+ = br ', rl):
                    todo.extend(outs(r))
                    continue
                mc = re.match(r'(%\w+), (%\w+) = cond_br (%\w+(?:#\d+)?), (%\w+(?:#\d+)?)', rl)
                if mc and mc.group(4) == v:
                    todo.extend([mc.group(1), mc.group(2)])
                    continue
                mm = re.match(r'(%\w+) = mux (%\w+(?:#\d+)?) \[', rl)
                if mm and mm.group(2) != v:
                    todo.append(mm.group(1))
                    continue
                mg = re.match(r'(%\w+) = merge ', rl)
                if mg:
                    todo.append(mg.group(1))
                    continue
                why = f'bound class value {v} is read by a computing op: {rl[:70]}'
        if why is None:
            ent = sorted(set(e for e in entries if e not in cls))
            if not ent:
                why = 'no entry into the bound class'
        if why is not None:
            print(f'refused {cname}: {why}')
            continue
        uses = []
        todo2 = list(ent)
        while todo2:
            e = todo2.pop()
            for r in readers(e):
                rl = L[r]
                if r == n0 or rl.strip().startswith('sink '):
                    continue
                o = outs(r) if '=' in rl else []
                if o and all(x in cls for x in o):
                    uses.append((r, e))
                elif o and any(x in cls for x in o) and re.match(r'\s*%[\w:]+ = fork ', rl):
                    todo2.extend(x for x in o if x in cls)
                elif o and any(x in cls for x in o):
                    mc = re.match(r'\s*(%\w+), (%\w+) = cond_br (%\w+(?:#\d+)?), (%\w+(?:#\d+)?)', rl)
                    if mc and mc.group(4) == e:
                        uses.append((r, e))
                    else:
                        why = f'entry {e} reaches the class through {rl.strip()[:60]}'
        if why is None and not uses:
            why = f'entries {ent} do not feed the class'
        if why is not None:
            print(f'refused {cname}: {why}')
            continue
        neg = (-step) % (1 << int(w))
        neg = neg if neg < (1 << (int(w) - 1)) else neg - (1 << int(w))   # MLIR prints signed
        k = 0
        for r, e in uses:
            bb = re.search(r'handshake.bb = (\d+)', L[r]).group(1)
            ind2 = re.match(r'(\s*)', L[r]).group(1)
            nm = f'%{tag}{cname}{k}'
            k += 1
            A = lambda x, bb=bb: '{handshake.bb = %s : ui32, handshake.name = "%s"}' % (bb, x)
            pre = (f'{ind2}{nm}s = source {A("source" + nm[1:])} : <>\n'
                   f'{ind2}{nm}c = constant {nm}s {{handshake.bb = {bb} : ui32, handshake.name = "constant{nm[1:]}", '
                   f'value = {neg} : i{w}}} : <>, <i{w}>\n'
                   f'{ind2}{nm}d = addi {e}, {nm}c {A("addi" + nm[1:])} : <i{w}>\n')
            L[r] = pre + re.sub(re.escape(e) + r'(?![\w#])', nm + 'd', L[r], count=1)
        # the test reads I: fork I before the increment; the test's output of F is removed
        nf = int(ms.group(1))
        j = int(A_.split('#')[1])
        rest = [f'{sf}#{i}' for i in range(nf) if i != j]
        if len(rest) == 1:
            for r in readers(rest[0]):
                L[r] = re.sub(re.escape(rest[0]) + r'(?![\w#])', s, L[r], count=1)
            L[nsf] = None
        else:
            for i, o in enumerate(rest):
                for r in readers(o):
                    if r == nsf:
                        continue
                    L[r] = re.sub(re.escape(o) + r'(?![\w#])', f'{sf}#{i}', L[r], count=1)
            L[nsf] = re.sub(r':\d+ = fork \[\d+\]', f':{nf - 1} = fork [{nf - 1}]', L[nsf], count=1)
        bba = re.search(r'handshake.bb = (\d+)', L[ns]).group(1)
        t = f'{tag}{cname}'
        L[ns] = (f'{ind}%{t}f:2 = fork [2] {I} {{handshake.bb = {bba} : ui32, handshake.name = "fork{t}f"}} : <i{w}>\n' +
                 L[ns].replace(f'= addi {I}, ', f'= addi %{t}f#0, ', 1).replace(f', {I} {{', f', %{t}f#0 {{', 1))
        ops = (f'%{t}f#1', B) if side == 0 else (B, f'%{t}f#1')
        L[n0] = f'{ind}{c} = cmpi {P}, {ops[0]}, {ops[1]} {{{attrs}}} : <i{w}>'
        print(f'rewrote {cname}: {P}(i + {step}, m) -> {P}(i, m - {step}) (i{w}); bound class of {len(cls)} channels, '
              f'entries {[e for _, e in uses]}')
        return True
    return False


def main():
    a = sys.argv[1:]
    only = None
    every = '--all' in a
    if every:
        a.remove('--all')
    if '--only' in a:
        i = a.index('--only')
        only = a[i + 1]
        del a[i:i + 2]
    L = open(a[0]).read().split('\n')
    n = 0
    while True:
        ok = run(L, only)
        if not ok:
            break
        L = '\n'.join(x for x in L if x is not None).split('\n')
        n += 1
        if not every:
            break
    open(a[1], 'w').write('\n'.join(x for x in L if x is not None))
    return 0 if n else 3


if __name__ == '__main__':
    sys.exit(main())
