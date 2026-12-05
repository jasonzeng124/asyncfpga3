#!/usr/bin/env python3
"""fe_const_split.py IN.mlir OUT.mlir -- one source-fired constant per reader. bdc/frontend.sh step 9 runs it when step
4e predicated a loop (flow v20). A copy of research/tools/unrw/const_split.py (the unrw helper's, 2026-12-03, an edit
checked by RTL per kernel: research/data/predicate/rtl.txt; the suite13t_s5a_v18pr A/B ran its output).

Dynamatic gives each basic block ONE `source -> fork -> constant -> fork [k]` per value, shared by every reader in the
block. bdc absorbs a constant into its reader only when a bare `source` fires it and it has ONE reader
(compute_fusion; BDC_CONST_DATA reads its data as a literal but keeps the channel's handshake), so a shared constant
stays a k-way fork whose next token waits for ALL k readers. After the exit merge (exit_merge.py) one block holds two
copies of the loop body, and the shared `1` couples copy 2's readers (late in the trip) to copy 1's (early): the
source / fork chain sits on the critical cycle (collatz s1 local route: usource3, ulink_n23__7).
Edit: every `constant` whose trigger is a `source` (directly or through forks of sources only), unless it is already one
bare-source constant with one reader, gets one `source -> constant` per final reader (a reader that is a sink is
dropped); the old constant and its forks are removed,
and its trigger is taken off the source's fork. Token level: a source fires without bound, so a source-fired constant is
an endless stream of one value, and k forked copies of it are k endless streams of that value -- every reader sees the
same tokens, only the forks' synchronisation is gone. Constants fired by control (a block's start token) are left
alone. Prints what it split."""
import re
import sys

DEF = re.compile(r'^(\s*)(%[\w.]+)(?::(\d+))? = (\w+)\b(.*)$')


def rhs_of(l):
    m = DEF.match(l)
    r = l.split('=', 1)[1] if m else l
    return r.split('{')[0] if '{' in r else r.split('[bb')[0]


def one(L, k):
    defs = {DEF.match(l).group(2): i for i, l in enumerate(L) if DEF.match(l)}

    def readers(tok):
        pat = re.compile(re.escape(tok) + r'(?![\w#])')
        return [i for i, l in enumerate(L) if pat.search(rhs_of(l))]

    def kind(v):
        i = defs.get(v.split('#')[0])
        return (DEF.match(L[i]).group(4), i) if i is not None else (None, None)

    def from_source(tok):
        o, i = kind(tok)
        if o == 'source':
            return True
        if o == 'fork':
            return from_source(re.search(r'= fork \[\d+\] (%[\w.]+(?:#\d+)?)', L[i]).group(1))
        return False

    def leaves(tok, acc, forks):
        for r in readers(tok):
            m = DEF.match(L[r])
            if m and m.group(4) == 'fork':
                forks.append(r)
                for j in range(int(m.group(3) or 1)):
                    leaves(f'{m.group(2)}#{j}', acc, forks)
            else:
                acc.append((r, tok))
        return acc

    for i, l in enumerate(L):
        m = re.match(r'^(\s*)(%[\w.]+) = constant (%[\w.]+(?:#\d+)?) \{handshake.bb = (\d+) : ui32, '
                     r'handshake.name = "([^"]+)"(.*)\} : <>, <(\w+)>$', l)
        if not m:
            continue
        ind, cv, trig, bb, name, rest, ty = m.groups()
        if not from_source(trig):
            continue
        forks = []
        acc = leaves(cv, [], forks)
        sinks = [r for r, _ in acc if L[r].strip().startswith('sink ')]
        acc = [(r, t) for r, t in acc if r not in sinks]
        if not acc or any(L[r].strip().startswith('end') for r, _ in acc):
            continue
        if len(acc) == 1 and not sinks and kind(trig)[0] == 'source':
            continue    # already one bare-source constant with one reader: bdc absorbs it
        new = list(L)
        for r in sinks:
            new[r] = None
        for j, (r, tok) in enumerate(acc):
            nm = f'%cs{k}_{j}'
            new[r] = (f'{ind}{nm}s = source {{handshake.bb = {bb} : ui32, handshake.name = "source_cs{k}_{j}"}} : <>\n'
                      f'{ind}{nm}c = constant {nm}s {{handshake.bb = {bb} : ui32, handshake.name = "constant_cs{k}_{j}"'
                      f'{rest}}} : <>, <{ty}>\n' + re.sub(re.escape(tok) + r'(?![\w#])', nm + 'c', L[r], count=1))
        for f in forks:
            new[f] = None
        new[i] = None
        # the trigger: a bare source goes; a fork output goes (the fork shrinks, or is bypassed when one output is left)
        tb = trig.split('#')[0]
        ti = defs[tb]
        tm = DEF.match(L[ti])
        if tm.group(4) == 'source':
            new[ti] = None
        else:
            n = int(tm.group(3) or 1)
            j0 = int(trig.split('#')[1])
            src = re.search(r'= fork \[\d+\] (%[\w.]+(?:#\d+)?)', L[ti]).group(1)
            rest_o = [f'{tb}#{x}' for x in range(n) if x != j0]
            if len(rest_o) == 1:
                for r in readers(rest_o[0]):
                    new[r] = re.sub(re.escape(rest_o[0]) + r'(?![\w#])', src, new[r], count=1)
                new[ti] = None
            else:
                for x, o in enumerate(rest_o):
                    for r in readers(o):
                        new[r] = re.sub(re.escape(o) + r'(?![\w#])', f'{tb}#{x}', new[r], count=1)
                new[ti] = re.sub(r':\d+ = fork \[\d+\]', f':{n - 1} = fork [{n - 1}]', L[ti], count=1)
        print(f'const_split: {name} ({rest.split("value = ")[-1].strip()}) -> {len(acc)} source-fired copies')
        return '\n'.join(x for x in new if x is not None).split('\n')
    return None


def main():
    L = open(sys.argv[1]).read().split('\n')
    k = 0
    while True:
        r = one(L, k)
        if r is None:
            break
        L = r
        k += 1
    open(sys.argv[2], 'w').write('\n'.join(L))
    return 0 if k else 3


if __name__ == '__main__':
    sys.exit(main())
