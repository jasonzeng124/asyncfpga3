#!/usr/bin/env python3
"""exit_merge.py IN.ll OUT.ll KERNEL -- one exit test per trip for an unrolled data-dependent loop (research, unrw helper,
2026-12-03; meant as bdc/frontend.sh step 4e after 4d's unroll: research/data/unrw/frontend_exitmerge.patch).

LLVM's runtime unroller (bdc/fe_unroll.py) cannot compute a trip count for a loop whose exit depends on data (collatz:
`while (n != 1)`), so it keeps an exit test in every copy: the loop is a chain of blocks
    B1 (= header H):  body_1 ; br c_1, E, B2
    B2:               body_2 ; br c_2, E, B3          (B_i, i >= 2, has the single predecessor B_{i-1})
    ...
    Bk (latch):       body_k ; br c_k, E, H           (either branch polarity; E the common exit block)
and in the dataflow circuit every copy's test gates the next copy's values: k exit tests and k branch stages in series
on the loop's cycle.  When body_2 .. body_k are PURE (arithmetic, compares, selects, casts: no memory access, no call,
no division -- nothing that can trap or be observed), they can run SPECULATIVELY: the k blocks become one,
    H:  body_1 ; body_2 ; ... ; body_k               (nsw / nuw / exact dropped from the speculated copies: total ops)
        x_i = c_i (or not c_i)                       (copy i takes the exit)
        any = x_1 or ... or x_k
        for each phi of E, the value it got from B_i:  s = select x_1, v_1, select x_2, v_2, ..., v_k
        br any, E, H
Exact: if the source loop exits at copy i (x_1 .. x_{i-1} false, x_i true) the merged block computes copies i+1 .. k
too, but nothing it computes after copy i is observed -- E takes v_i through the selects (the first true x picks), and
the back edge is not taken; if no copy exits, the merged block is the source's k blocks run in order. The speculated
copies only compute (total operations on values), so computing them is unobservable.  One exit decision per trip:
the tests run beside the copies instead of between them.
Refusals (the file is written unchanged, the reason printed): a chain block with a phi, more than one predecessor, an
instruction outside the whitelist, a branch to anything but the next copy / the common exit, an E phi without a value
for every chain block.  Prints one line per loop.  Only KERNEL's function is touched."""
import re
import sys

PURE = {'add', 'sub', 'mul', 'and', 'or', 'xor', 'shl', 'lshr', 'ashr', 'icmp', 'select', 'zext', 'sext', 'trunc',
        'freeze'}
FLAGS = re.compile(r'\b(nsw|nuw|exact|disjoint)\s+')


def parse_func(lines, kern):
    a = next(i for i, l in enumerate(lines) if l.startswith('define') and re.search(r'@%s\(' % re.escape(kern), l))
    b = next(i for i in range(a, len(lines)) if lines[i].startswith('}'))
    blocks = []   # [name, [lines]]
    cur = ['', []]   # the entry block's name is its number (%1 for a function with one argument, ...); see below
    for l in lines[a + 1:b]:
        m = re.match(r'^([-a-zA-Z$._0-9]+):', l)
        if m:
            blocks.append(cur)
            cur = [m.group(1), [l]]
        else:
            cur[1].append(l)
    blocks.append(cur)
    return a, b, blocks


def term(bl):
    for l in reversed(bl[1]):
        if l.strip() and not l.strip().startswith(';'):
            return l
    return None


def succs(t):
    return re.findall(r'label %([-a-zA-Z$._0-9]+)', t)


def renumber(define, body):
    """LLVM numbers unnamed values and blocks in order (arguments, the entry block, then each definition / label): a
    removed numbered block label or a moved definition leaves the numbering out of order, which the parser refuses.
    Renumber the function's numbered names sequentially (names only; nothing else changes)."""
    nargs = len(re.findall(r'%\d+\b', define.split('(', 1)[1]))
    mp = {str(i): str(i) for i in range(nargs)}
    k = nargs
    first = next((l for l in body if l.strip() and not l.strip().startswith(';')), '')
    if not re.match(r'^[-a-zA-Z$._0-9]+:', first):
        k += 1                        # the unlabeled entry block takes the next number
    for l in body:
        m = re.match(r'^(\d+):', l) or re.match(r'^\s*%(\d+) = ', l)
        if m:
            mp[m.group(1)] = str(k)
            k += 1
    sub = lambda l: re.sub(r'%(\d+)\b', lambda m: '%' + mp.get(m.group(1), m.group(1)), l)
    out = []
    for l in body:
        m = re.match(r'^(\d+):(.*)$', l)
        out.append(mp[m.group(1)] + ':' + sub(m.group(2)) if m else sub(l))
    return out


def main():
    src, dst, kern = sys.argv[1], sys.argv[2], sys.argv[3]
    text = open(src).read()
    lines = text.split('\n')
    a, b, blocks = parse_func(lines, kern)
    names = [bl[0] for bl in blocks]
    by = {bl[0]: bl for bl in blocks}
    preds = {n: [] for n in names}
    for bl in blocks:
        t = term(bl)
        for s in succs(t or ''):
            preds.setdefault(s, []).append(bl[0])
    changed = False
    msgs = []
    for H in names:
        if not H:
            continue
        # a header: a predecessor that comes later (a back edge); follow the single-successor-in-loop chain
        back = [p for p in preds[H] if p and names.index(p) >= names.index(H)]
        if len(back) != 1:
            continue
        chain = [H]
        E = None
        why = None
        while True:
            t = term(by[chain[-1]])
            m = re.match(r'^\s*br i1 (%[-\w.]+), label %([-\w.$]+), label %([-\w.$]+)(.*)$', t or '')
            if not m:
                why = f'{chain[-1]} does not end in a conditional branch'
                break
            c, T, F, rest = m.groups()
            nxt = [s for s in (T, F) if s == H or (s in by and names.index(s) > names.index(chain[-1]) and preds[s] == [chain[-1]])]
            ex = [s for s in (T, F) if s not in nxt]
            if len(nxt) != 1 or len(ex) != 1:
                why = f'{chain[-1]}: not one next copy and one exit ({T}, {F})'
                break
            if E is None:
                E = ex[0]
            elif ex[0] != E:
                why = f'{chain[-1]} exits to {ex[0]}, not the common exit {E}'
                break
            if nxt[0] == H:
                break
            chain.append(nxt[0])
        if why is None and len(chain) < 2:
            why = 'one block: nothing to merge'
        if why is None:
            for n in chain[1:]:
                for l in by[n][1][1:]:
                    s = l.strip()
                    if not s or s.startswith(';') or l is term(by[n]):
                        continue
                    if s.startswith('br '):
                        continue
                    op = re.match(r'^%[-\w.]+ = (\w+)', s)
                    if not op or op.group(1) not in PURE:
                        why = f'{n}: not speculatable: {s[:60]}'
                        break
                if why:
                    break
        if why is None:
            for l in by[E][1]:
                if ' = phi ' in l:
                    inc = dict((p, v) for v, p in re.findall(r'\[ ([^,\]]+), %([-\w.$]+) \]', l))
                    if any(n not in inc for n in chain):
                        why = f'exit phi without a value from every copy: {l.strip()[:60]}'
        if why is not None:
            msgs.append(f'exit_merge: {kern} loop at %{H}: refused ({why})')
            continue
        # rewrite
        k = len(chain)
        body = []
        conds = []
        tag = 'em.' + re.sub(r'[^\w]', '', H)
        lat_md = ''
        for i, n in enumerate(chain):
            bl = by[n]
            t = term(bl)
            m = re.match(r'^\s*br i1 (%[-\w.]+), label %([-\w.$]+), label %([-\w.$]+)(.*)$', t)
            c, T, F, rest = m.groups()
            if i == k - 1:
                lat_md = rest
            ins = [l for l in bl[1][(0 if i == 0 else 1):] if l is not t]
            if i > 0:
                ins = [FLAGS.sub('', l) if re.match(r'^\s*%[-\w.]+ = (add|sub|mul|shl|lshr|ashr|or|udiv|sdiv)\b', l) else l
                       for l in ins]
            body += ins
            if T == E:
                conds.append(c)
            else:
                body.append(f'  %{tag}.x{i} = xor i1 {c}, true')
                conds.append(f'%{tag}.x{i}')
        anyv = conds[0]
        for i, c in enumerate(conds[1:]):
            body.append(f'  %{tag}.any{i} = or i1 {anyv}, {c}')
            anyv = f'%{tag}.any{i}'
        # exit phis: one incoming from H, the select chain
        newE = []
        for l in by[E][1]:
            if ' = phi ' in l:
                pm = re.match(r'^(\s*%[-\w.]+ = phi )(\S+) (.*)$', l)
                ty = pm.group(2)
                inc = re.findall(r'\[ ([^,\]]+), %([-\w.$]+) \]', l)
                vals = dict((p, v) for v, p in inc)
                s = vals[chain[-1]]
                for i in range(k - 2, -1, -1):
                    nm = f'%{tag}.s{len(newE)}_{i}'
                    body.append(f'  {nm} = select i1 {conds[i]}, {ty} {vals[chain[i]]}, {ty} {s}')
                    s = nm
                keep = [f'[ {v}, %{p} ]' for v, p in inc if p not in chain]
                newE.append(pm.group(1) + ty + ' ' + ', '.join(keep + [f'[ {s}, %{H} ]']))
            else:
                newE.append(l)
        body.append(f'  br i1 {anyv}, label %{E}, label %{H}{lat_md}')
        # header phis: the back edge now comes from H itself
        hdr = []
        for l in body:
            if ' = phi ' in l:
                l = re.sub(r'%' + re.escape(chain[-1]) + r'(?=\s*\])', '%' + H, l)
            hdr.append(l)
        by[H][1] = hdr
        by[E][1] = newE
        for n in chain[1:]:
            by[n][1] = None
        # the header's own label comment (preds) is left as it was: comments only
        changed = True
        msgs.append(f'exit_merge: {kern} loop at %{H}: {k} copies -> one block, one exit test ({len(newE)} exit lines; '
                    f'{sum(1 for l in newE if " = phi " in l)} exit phis by select)')
        break   # one loop per run
    body_out = []
    for bl in blocks:
        if bl[1] is None:
            continue
        body_out += bl[1]
    if changed:
        body_out = renumber(lines[a], body_out)
    out = lines[:a + 1] + body_out + lines[b:]
    open(dst, 'w').write('\n'.join(out) if changed else text)
    for m in msgs or [f'exit_merge: {kern}: no loop chain found']:
        print(m)
    return 0


if __name__ == '__main__':
    sys.exit(main())
