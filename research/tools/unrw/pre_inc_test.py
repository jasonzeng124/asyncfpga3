#!/usr/bin/env python3
"""pre_inc_test.py IN.ll OUT.ll KERNEL -- the plain loop-test move, done in LLVM IR where it is exact (research, unrw
helper, 2026-12-03; meant as bdc/frontend.sh step 4e after 4d's unroll: research/data/unrw/frontend_exitmerge.patch,
BDC_FE_PREINC=1).

After LLVM's runtime unroll + indvars (bdc/fe_unroll.py), a counted loop's exit test is an EQUALITY on the counter
after its step: `%a = add i32 %x, C ; %c = icmp ne i32 %a, %m` (LFTR), %m loop-invariant (n - n mod N, computed in the
preheader).  In the dataflow circuit the test then waits for the add (formal's plain passes, which move `slt(i + 1, n)`,
do not match an equality).  Here, for every such test in KERNEL whose %m is defined OUTSIDE the loop (an argument, a
constant, or a value of a block that is not in the loop) and whose loop has ONE preheader (the one predecessor of the
header from outside the loop):
    preheader:   %m.pre = add i32 %m, -C          (once per (m, C); a constant m is folded)
    loop:        %c = icmp ne i32 %x, %m.pre      (the add stays for its other uses)
Exact for every value: in iW arithmetic x -> x + C is a bijection, so (x + C) != m <=> x != m - C (eq likewise); a
poison %a (nsw / nuw) made the old test poison and the new one is defined, which only refines.  Dynamatic then carries
m - C on the bound's ring (its own bitwidth analysis sizes it) and the test reads the counter before its step.
Prints one line per test moved or refused.  Only KERNEL's function is touched."""
import re
import sys


def main():
    src, dst, kern = sys.argv[1], sys.argv[2], sys.argv[3]
    lines = open(src).read().split('\n')
    a = next(i for i, l in enumerate(lines) if l.startswith('define') and re.search(r'@%s\(' % re.escape(kern), l))
    b = next(i for i in range(a, len(lines)) if lines[i].startswith('}'))
    # blocks: name -> (first line, last line); the entry block has no label (its name is never a branch target)
    blk, order, cur, start = {}, [], '<entry>', a + 1
    for i in range(a + 1, b):
        m = re.match(r'^([-a-zA-Z$._0-9]+):', lines[i])
        if m:
            blk[cur] = (start, i - 1)
            order.append(cur)
            cur, start = m.group(1), i
    blk[cur] = (start, b - 1)
    order.append(cur)

    def term(n):
        s, e = blk[n]
        for i in range(e, s - 1, -1):
            t = lines[i].strip()
            if t and not t.startswith(';'):
                return i
        return None

    succ = {n: re.findall(r'label %([-a-zA-Z$._0-9]+)', lines[term(n)]) for n in order}
    pred = {n: [p for p in order if n in succ[p]] for n in order}
    defblk = {}
    for n in order:
        s, e = blk[n]
        for i in range(s, e + 1):
            m = re.match(r'^\s*(%[-\w.]+) = ', lines[i])
            if m:
                defblk[m.group(1)] = n
    # natural loops from back edges p -> h (h earlier in the text than p: rotated loops, as frontend.sh step 4 makes)
    loops = []
    for h in order:
        for p in pred[h]:
            if order.index(p) >= order.index(h):
                body, todo = {h}, [p]
                while todo:
                    x = todo.pop()
                    if x not in body:
                        body.add(x)
                        todo.extend(pred[x])
                loops.append((h, body))
    ins = {}   # preheader -> lines to insert before its terminator
    made = {}
    msgs = []
    for h, body in loops:
        for n in sorted(body, key=order.index):
            s, e = blk[n]
            for i in range(s, e + 1):
                m = re.match(r'^(\s*)(%[-\w.]+) = icmp (eq|ne) (i\d+) (%[-\w.]+|-?\d+), (%[-\w.]+|-?\d+)\s*$', lines[i])
                if not m:
                    continue
                ind, c, P, ty, o0, o1 = m.groups()
                done = False
                for A, M, side in ((o0, o1, 0), (o1, o0, 1)):
                    if not A.startswith('%') or defblk.get(A) not in body:
                        continue
                    da = next((j for j in range(*[blk[defblk[A]][0], blk[defblk[A]][1] + 1])
                               if re.match(r'^\s*' + re.escape(A) + r' = ', lines[j])), None)
                    ma = da is not None and re.match(r'^\s*' + re.escape(A) + r' = add (?:nuw |nsw )*' + ty +
                                                     r' (%[-\w.]+|-?\d+), (-?\d+)\s*$', lines[da])
                    if not ma:
                        continue
                    X, C = ma.group(1), int(ma.group(2))
                    if M.startswith('%') and defblk.get(M) in body:
                        msgs.append(f'pre_inc_test: {kern} {c}: refused (bound {M} is defined in the loop)')
                        continue
                    ph = [p for p in pred[h] if p not in body]
                    if len(ph) != 1:
                        msgs.append(f'pre_inc_test: {kern} {c}: refused ({len(ph)} preheaders)')
                        continue
                    ph = ph[0]
                    w = int(ty[1:])
                    if M.startswith('%'):
                        key = (ph, M, C)
                        if key not in made:
                            nm = f'%bdc.preinc.{len(made)}'   # a named value: %0.x is not a valid name
                            neg = (-C) % (1 << w)
                            neg = neg - (1 << w) if neg >= (1 << (w - 1)) else neg
                            ins.setdefault(ph, []).append(f'  {nm} = add {ty} {M}, {neg}')
                            made[key] = nm
                        Mn = made[key]
                    else:
                        v = (int(M) - C) % (1 << w)
                        Mn = str(v - (1 << w) if v >= (1 << (w - 1)) else v)
                    ops = (X, Mn) if side == 0 else (Mn, X)
                    lines[i] = f'{ind}{c} = icmp {P} {ty} {ops[0]}, {ops[1]}'
                    msgs.append(f'pre_inc_test: {kern} {c}: {P}({A} = {X} + {C}, {M}) -> {P}({X}, {Mn}) '
                                f'(loop at %{h}, preheader %{ph})')
                    done = True
                    break
    out = []
    tl = {term(n): n for n in ins}
    for i, l in enumerate(lines):
        if i in tl:
            out += ins[tl[i]]
        out.append(l)
    open(dst, 'w').write('\n'.join(out))
    for m in msgs or [f'pre_inc_test: {kern}: no equality test on a stepped counter']:
        print(m)
    return 0


if __name__ == '__main__':
    sys.exit(main())
