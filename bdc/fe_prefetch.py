#!/usr/bin/env python3
"""fe_prefetch.py IN.ll OUT.ll OPT KERNEL CSRC -- bdc/frontend.sh step 4g (ON, no knob, since flow v33; research/data/prefetch,
adopted after the pf_ab A/B; formal A109 sound for the condition below; prefetch helper 2026-12-22;
research/data/validation/trace/valslow2 ns_search, "What would remove it" F1): a one-stage software pipeline of the one
load of a counted loop with an early exit on the loaded value.

WHY: in `for (l = C0; l < N; l++) if (a[..][l] == x) return ...;` every trip is one serial chain in bdc's dataflow:
the header's muxes, the address, ONE port access, the compare, then l is steered by the found test, so the next trip's
address waits for this trip's compare (ns_search: 35.3 ns per inner trip against Dynamatic's 22.05). Here trip l loads
the element of trip l + 1 (guarded by the loop's own bound test) and carries it to trip l + 1 in a phi, so trip l's
compare and trip l + 1's load have no dependence between them; the first element is loaded before the loop. Whether
bdc's dataflow then overlaps them is what a route measures.

THE CONDITION (checked on the IR; nothing else is rewritten):
  K0. The KERNEL function has no store, call, invoke, fence, atomicrmw, cmpxchg, va_arg and no volatile load: memory
      is read-only during the call, so a load returns the same word whenever it is issued, and issuing an in-bounds
      load has no effect.
  L1. A loop of exactly two blocks, header H and latch T: H's predecessors are exactly a block P outside the loop that
      ends `br label %H` and T; T's one predecessor is H.
  L2. H ends `br i1 %f, ...` with one successor T and the other, E1, outside {H, T}; %f depends (within H) on the load
      of L4: the early exit on the loaded value.
  L3. T ends `br i1 %c, label %H, label %E2` (E2 outside {H, T}), %c = `icmp ult|slt iW %ln, N` with N an integer
      constant, %ln = `add iW %l, 1` (either operand order, any flags), %l = a phi of H with exactly the two entries
      [C0, %P] and [%ln, %T], C0 an integer constant with 0 <= C0 < N (C0 >= N is REFUSED, and the refusal is needed:
      formal A109 -- with C0 = 2^(W-1) - 1 the add C0 + 1, moved into H, wraps (poison under nsw), the slt guard passes
      and the prefetch reads outside %A where the C's loop is defined); N >= 1 as printed (LLVM prints constants signed,
      so an unsigned bound >= 2^(W-1) prints negative: refused); every other instruction of T is a pure integer
      operation (add sub mul shl lshr ashr and or xor icmp select zext sext trunc).
  L4. The loop holds exactly one load, in H: `%v = load TY, ptr %p` (not volatile), %p = `getelementptr [inbounds]
      SRC, ptr %A, I0, ..., Ik` in H, %A a pointer argument of the function, every index but the last a constant or a
      value defined outside {H, T}, the last one `i64 %l`'s widening (`zext` / `sext iW %l to i64`, in H) or %l itself.
  B.  IN BOUNDS: the C parameter of %A (CSRC's definition of KERNEL, same position) is declared `T name[d0]...[dk]`
      with integer (or #define'd integer) extents, k + 1 = the GEP's index count, SRC's array extents = d1..dk (SRC = TY
      when k = 0), and C0 < N <= dk (dk = d0 when k = 0). bdc's memory for %A is that shape flattened (memref<d0*...*dk>),
      a whole number of rows of dk words. The guarded index is in [0, dk) and the row is the trip's own row, which
      the trip's own (the C's) load addresses, so the word lies in a row the C addresses: in bounds (see THE FORM).
THE FORM:
  P: before its `br`, `%pf.v0 = load TY` of the same GEP with %l := C0 (the C's load of trip C0, issued before the loop).
  H: a phi `%pf.v = [%pf.v0, %P], [%pf.vn, %T]` replaces every use of %v; T's %ln and %c move into H (H dominates T, so
     the latch and H's phi read them unchanged); in place of %v's load:
       %pf.i  = select i1 %c, iW %ln, iW %l      ; the loop's own bound test: l + 1 only when the loop continues
       %pf.p  = the GEP with the last index := widen(%pf.i)
       %pf.vn = load TY, ptr %pf.p               ; the next trip's word (this trip's own when the loop ends here)
     So every load issued addresses a[..][j] with j in {C0} u {l + 1 : l + 1 < N, l >= C0} u {l}: j in [C0, N - 1] when
     the C reaches trip l, i.e. in the loop's own index range [0, N) subset [0, dk), in the row the C's trip-l load
     reads. The value carried into trip l + 1 is a[..][l + 1] (the back edge is taken only when %c holds), which is what
     the C's trip-(l + 1) load reads, because memory is read-only (K0).
  E1 (if H is its one predecessor): a load of the same address as %v (same base and type, indices equal up to pure
     operations and one-entry phis) is replaced by %pf.v: the C reloads the word the trip has just compared (K0: the
     same word); so %A keeps the control's number of accessors (the found path's reload becomes the preload).
  Dead pure instructions (the old address) are dropped; the result must pass `opt -passes=verify`.
Nothing rewritten: KERNEL is written out exactly as it came in. Prints one line: the loops rewritten or why not.
FE_PREFETCH_NEG=1 (negative control, WRONG ON PURPOSE): the guarded index is %l in place of %ln, so trip l + 1 compares
a[..][l] (an off-by-one: the found element is missed or found one trip late).
FE_PREFETCH_NEG=noguard (negative control of the BOUND, wrong on purpose): no select, the next trip's index is l + 1
always (the last trip reads a[..][N], outside the loop's range; dk = N: outside the row). Its answers are right; only an
address monitor sees it."""
import os
import re
import subprocess
import sys
import tempfile

PURE = {"add", "sub", "mul", "shl", "lshr", "ashr", "and", "or", "xor", "icmp", "select", "zext", "sext", "trunc",
        "getelementptr"}
WRITES = {"store", "call", "invoke", "fence", "atomicrmw", "cmpxchg", "va_arg", "callbr"}
FLAGS = {"nuw", "nsw", "inbounds", "exact", "disjoint", "nneg"}
NAME = r'%(?:"[^"]+"|[-a-zA-Z$._0-9]+)'
NEG = os.environ.get("FE_PREFETCH_NEG", "")


def func_range(lines, name):
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_prefetch: no function @%s" % name)


def rename_numbered(fl):
    """Numbered locals -> %bdcp.N, numbered labels -> bdcp.N:, the unnamed entry block gets its number as a label
    (adding or deleting a numbered value would break LLVM's numbering)."""
    out = [re.sub(r"%(\d+)\b", r"%bdcp.\1", fl[0])]
    nargs = len(re.findall(r"%bdcp\.\d+", out[0]))
    body = fl[1:]
    first = next(i for i, l in enumerate(body) if l.strip() and not l.strip().startswith(";"))
    if not re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', body[first]):
        body = body[:first] + ["%d:" % nargs] + body[first:]
    for l in body:
        l = re.sub(r"%(\d+)\b", r"%bdcp.\1", l)
        l = re.sub(r"^(\d+):", r"bdcp.\1:", l)
        out.append(l)
    return out


def parse_blocks(fl):
    blocks = []
    for l in fl[1:-1]:
        s = l.split(";")[0].rstrip() if not l.lstrip().startswith(";") else ""
        if not s.strip():
            continue
        m = re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', s)
        if m:
            blocks.append([m.group(1).strip('"'), []])
        else:
            blocks[-1][1].append(s)
    return blocks


def lab(x):
    return x.lstrip("%").strip('"')


def succs(ins):
    return [lab(x) for x in re.findall(r"label (%s)" % NAME, ins[-1])]


def opcode(l):
    m = re.match(r"^\s*(?:%s = )?(\w+)" % NAME, l)
    return m.group(1) if m else None


def defname(l):
    m = re.match(r"^\s*(%s) = " % NAME, l)
    return m.group(1) if m else None


def uses(l):
    rhs = l.split(" = ", 1)[1] if defname(l) else l
    return re.findall(NAME, rhs)


def args_of(define_line):
    """[(type, name)] of the function's parameters."""
    inner = define_line[define_line.index("(") + 1:define_line.rindex(")")]
    out = []
    for p in [x.strip() for x in inner.split(",") if x.strip()]:
        m = re.match(r"^(\S+).*?(%s)$" % NAME, p)
        out.append((m.group(1), m.group(2)) if m else (p.split()[0], None))
    return out


def c_param_dims(csrc, kern):
    """[[dims] or None per C parameter of KERNEL's definition] (None: not a fixed-extent array), or None."""
    try:
        text = open(csrc).read()
    except OSError:
        return None
    defs = {}
    d = os.path.dirname(csrc) or "."   # a CSRC without a directory part (frontend.sh always passes one)
    for f in [csrc] + [os.path.join(d, x) for x in sorted(os.listdir(d)) if x.endswith(".h")]:
        try:
            for m in re.finditer(r"^\s*#\s*define\s+(\w+)\s+\(?\s*(\d+)\s*\)?\s*$", open(f).read(), re.M):
                defs[m.group(1)] = int(m.group(2))
        except OSError:
            pass
    t = re.sub(r"/\*.*?\*/", " ", text, flags=re.S)
    t = re.sub(r"//[^\n]*", " ", t)
    m = re.search(r"\b%s\s*\(([^)]*)\)\s*\{" % re.escape(kern), t)
    if not m:
        return None
    res = []
    for p in [x.strip() for x in m.group(1).split(",")]:
        ext = re.findall(r"\[\s*([^\]]*)\s*\]", p)
        if not ext:
            res.append(None)
            continue
        dims = []
        for e in ext:
            e = e.strip()
            if re.fullmatch(r"\d+", e):
                dims.append(int(e))
            elif e in defs:
                dims.append(defs[e])
            else:
                dims = None
                break
        res.append(dims)
    return res


def gep_type_dims(src):
    """'[5 x [5 x i32]]' -> ([5, 5], 'i32')."""
    dims = []
    s = src.strip()
    while True:
        m = re.fullmatch(r"\[\s*(\d+)\s+x\s+(.+)\]", s)
        if not m:
            return dims, s
        dims.append(int(m.group(1)))
        s = m.group(2).strip()


def split_top(s):
    out, depth, cur = [], 0, ""
    for ch in s:
        if ch in "[(<{":
            depth += 1
        elif ch in "])>}":
            depth -= 1
        if ch == "," and depth == 0:
            out.append(cur.strip())
            cur = ""
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return out


def parse_gep(l):
    """(name, inbounds?, SRC, base, [(ty, val)]) of a GEP line, or None."""
    m = re.match(r"^\s*(%s) = getelementptr( inbounds)? (.*)$" % NAME, l)
    if not m:
        return None
    parts = split_top(m.group(3).split(", !")[0])
    if len(parts) < 2:
        return None
    b = re.fullmatch(r"ptr (%s)" % NAME, parts[1])
    if not b:
        return None
    idx = []
    for p in parts[2:]:
        q = re.fullmatch(r"(i\d+) (\S+)", p)
        if not q:
            return None
        idx.append((q.group(1), q.group(2)))
    return m.group(1), bool(m.group(2)), parts[0].strip(), b.group(1), idx


def keyer(blocks):
    defs = {}
    for _, ins in blocks:
        for l in ins:
            d = defname(l)
            if d:
                defs[d] = l
    memo = {}

    def key(v):
        if v in memo:
            return memo[v]
        memo[v] = v
        l = defs.get(v)
        if l is None:
            return v
        op = opcode(l)
        if op == "phi":
            ent = re.findall(r"\[\s*([^,\[\]]+),\s*(%s)\s*\]" % NAME, l)
            if len(ent) == 1 and re.fullmatch(NAME, ent[0][0].strip()):
                memo[v] = key(ent[0][0].strip())
            return memo[v]
        if op not in PURE:
            return v
        rhs = l.split(" = ", 1)[1].split(", !")[0]
        toks = [t for t in re.split(r"(\s+|,)", rhs) if t not in FLAGS]
        memo[v] = "(" + "".join(key(t) if re.fullmatch(NAME, t) else t for t in toks) + ")"
        return memo[v]
    return key


def load_parts(l):
    m = re.match(r"^\s*(%s) = load (?!volatile)([^,]+), ptr (%s)(.*)$" % (NAME, NAME), l)
    return (m.group(1), m.group(2).strip(), m.group(3), m.group(4)) if m else None


def try_loop(blocks, H, cdims, args, why, done):
    """Rewrite the loop headed by H if it meets the condition; returns True if rewritten."""
    idx = {lb: i for i, (lb, _) in enumerate(blocks)}
    preds = {}
    for lb, ins in blocks:
        for s in succs(ins):
            preds.setdefault(s, []).append(lb)
    hi = blocks[idx[H]][1]
    m = re.match(r"^\s*br i1 (%s), label (%s), label (%s)(?:, !.*)?$" % (NAME, NAME, NAME), hi[-1])
    if not m:
        return False
    f, s1, s2 = m.group(1), lab(m.group(2)), lab(m.group(3))
    for T, E1 in ((s1, s2), (s2, s1)):
        if T == H or E1 in (H, T) or T not in idx:
            continue
        ti = blocks[idx[T]][1]
        mt = re.match(r"^\s*br i1 (%s), label (%s), label (%s)(?:, !.*)?$" % (NAME, NAME, NAME), ti[-1])
        if not mt or lab(mt.group(2)) != H:
            continue
        tag = "loop %s/%s" % (H, T)
        c, E2 = mt.group(1), lab(mt.group(3))
        if E2 in (H, T):
            continue
        # L1
        if preds.get(T) != [H]:
            why.append("%s: the latch has other predecessors" % tag)
            continue
        ph = [p for p in preds.get(H, []) if p != T]
        if len(ph) != 1 or preds[H].count(T) != 1:
            why.append("%s: the header's predecessors are not one preheader and the latch" % tag)
            continue
        P = ph[0]
        if not re.match(r"^\s*br label (%s)(?:, !.*)?$" % NAME, blocks[idx[P]][1][-1]):
            why.append("%s: the preheader does not end in br label %%%s" % (tag, H))
            continue
        # L3: the latch's test and increment
        tdefs = {defname(l): l for l in ti[:-1] if defname(l)}
        cl = tdefs.get(c)
        mc = cl and re.match(r"^\s*%s = icmp (ult|slt) (i\d+) (%s), (-?\d+)$" % (re.escape(c), NAME), cl)
        if not mc:
            why.append("%s: the latch test is not icmp ult|slt (l + 1), constant N" % tag)
            continue
        pred, W, ln, N = mc.group(1), mc.group(2), mc.group(3), int(mc.group(4))
        if N < 1:   # LLVM prints constants signed: an unsigned bound >= 2^(W-1) prints negative (N <= dk would pass it)
            why.append("%s: the latch bound N = %d is not a positive constant" % (tag, N))
            continue
        lnl = tdefs.get(ln)
        ma = lnl and re.match(r"^\s*%s = add (?:(?:nuw|nsw) )*%s (%s), 1$" % (re.escape(ln), W, NAME), lnl)
        ma2 = lnl and re.match(r"^\s*%s = add (?:(?:nuw|nsw) )*%s 1, (%s)$" % (re.escape(ln), W, NAME), lnl)
        lv = (ma or ma2).group(1) if (ma or ma2) else None
        if lv is None:
            why.append("%s: the latch's increment is not add l, 1" % tag)
            continue
        if any(opcode(l) not in PURE - {"getelementptr"} for l in ti[:-1]):
            why.append("%s: the latch holds a non-pure instruction" % tag)
            continue
        phl = next((l for l in hi if defname(l) == lv and opcode(l) == "phi"), None)
        ent = re.findall(r"\[\s*([^,\[\]]+),\s*(%s)\s*\]" % NAME, phl) if phl else []
        inc = {lab(b): v.strip() for v, b in ent}
        if len(ent) != 2 or inc.get(T) != ln or P not in inc or not re.fullmatch(r"-?\d+", inc[P]):
            why.append("%s: the index is not a phi [C0, preheader], [l + 1, latch]" % tag)
            continue
        C0 = int(inc[P])
        if C0 < 0:
            why.append("%s: C0 = %d < 0" % (tag, C0))
            continue
        # L4: the one load
        loop_loads = [l for b in (H, T) for l in blocks[idx[b]][1] if opcode(l) == "load"]
        if len(loop_loads) != 1 or not load_parts(loop_loads[0]) or loop_loads[0] not in hi:
            why.append("%s: the loop has %d loads (one non-volatile load in the header is required)" % (tag, len(loop_loads)))
            continue
        vl = loop_loads[0]
        v, TY, p, ltail = load_parts(vl)
        hdefs = {defname(l): l for l in hi if defname(l)}
        g = parse_gep(hdefs.get(p, ""))
        if not g:
            why.append("%s: the load's address is not a GEP in the header" % tag)
            continue
        _, inb, SRC, A, gidx = g
        loopdefs = set(hdefs) | set(tdefs)
        if any(re.fullmatch(NAME, val) and val in loopdefs for _, val in gidx[:-1]):
            why.append("%s: an index other than the last is defined in the loop" % tag)
            continue
        lty, lval = gidx[-1]
        widen = None
        if lval == lv and lty == W:
            pass
        elif lval in hdefs:
            mw = re.match(r"^\s*%s = (zext|sext)(?: nneg)? %s (%s) to (i\d+)$" % (re.escape(lval), W, NAME), hdefs[lval])
            if not mw or mw.group(2) != lv or mw.group(3) != lty:
                why.append("%s: the last index is not l or its zext / sext" % tag)
                continue
            widen = mw.group(1)
        else:
            why.append("%s: the last index is not l" % tag)
            continue
        # L2: the early exit reads the load
        dep, frontier = {v}, True
        while frontier:
            frontier = False
            for l in hi:
                d = defname(l)
                if d and d not in dep and opcode(l) != "phi" and any(u in dep for u in uses(l)):
                    dep.add(d)
                    frontier = True
        if f not in dep:
            why.append("%s: the header's exit test does not read the load" % tag)
            continue
        # B: in bounds
        anames = [n for _, n in args]
        if A not in anames:
            why.append("%s: the load's base is not a pointer argument" % tag)
            continue
        ai = anames.index(A)
        if cdims is None or len(cdims) != len(args) or cdims[ai] is None:
            why.append("%s: no fixed-extent C array declaration for argument %d" % (tag, ai))
            continue
        dims = cdims[ai]
        tdims, elt = gep_type_dims(SRC)
        if len(gidx) != len(dims) or tdims != dims[1:] or elt != TY:
            why.append("%s: the GEP (%s, %d indices) does not index the declared array %s" % (tag, SRC, len(gidx), dims))
            continue
        dk = dims[-1]
        if N > dk:
            why.append("%s: N = %d > the row's extent %d" % (tag, N, dk))
            continue
        if C0 >= N:
            why.append("%s: C0 = %d >= N = %d" % (tag, C0, N))
            continue
        # THE FORM
        n = len(done)
        pre = "%%bdcpf%d" % n
        others = ", ".join("%s %s" % (t, val) for t, val in gidx[:-1])
        others = (others + ", ") if others else ""
        ib = " inbounds" if inb else ""

        def gep(name, last):
            return "  %s = getelementptr%s %s, ptr %s, %s%s %s" % (name, ib, SRC, A, others, lty, last)
        pl = blocks[idx[P]][1]
        pl[-1:-1] = [gep(pre + ".p0", str(C0)), "  %s.v0 = load %s, ptr %s.p0%s" % (pre, TY, pre, ltail)]
        guard_idx = ln if NEG == "noguard" else ("%s.i" % pre)
        new = [lnl, cl]
        if NEG != "noguard":
            new.append("  %s.i = select i1 %s, %s %s, %s %s" % (pre, c, W, (lv if NEG == "1" else ln), W, lv))
        last = guard_idx
        if widen:
            new.append("  %s.x = %s %s %s to %s" % (pre, widen, W, guard_idx, lty))
            last = pre + ".x"
        new += [gep(pre + ".p", last), "  %s.vn = load %s, ptr %s.p%s" % (pre, TY, pre, ltail)]
        phis = [l for l in hi if opcode(l) == "phi"]
        body = [l for l in hi if opcode(l) != "phi"]
        k = body.index(vl)
        body = body[:k] + new + body[k + 1:]
        hnew = phis + ["  %s.v = phi %s [ %s.v0, %%%s ], [ %s.vn, %%%s ]" % (pre, TY, pre, P, pre, T)] + body
        blocks[idx[H]][1] = hnew
        blocks[idx[T]][1] = [l for l in ti if l not in (lnl, cl)]
        ren = {v: pre + ".v"}
        # E1: the found path's reload of the same word
        reused = 0
        if preds.get(E1) == [H]:
            key = keyer(blocks)
            want = (TY, key(p))
            el = blocks[idx[E1]][1]
            for i2, l in enumerate(el):
                q = load_parts(l)
                if q and (q[1], key(q[2])) == want:
                    ren[q[0]] = pre + ".v"
                    el[i2] = None
                    reused += 1
            blocks[idx[E1]][1] = [l for l in el if l is not None]
        for bb in blocks:
            out = []
            for l in bb[1]:
                for r, t in ren.items():
                    l = re.sub(re.escape(r) + r"(?![-a-zA-Z$._0-9])", t, l)
                out.append(l)
            bb[1] = out
        done.append("%s (%s[..][l], l in [%d, %d) %s, row %d; preload in %s; %d found-path reload(s) reused)%s" % (
            tag, A, C0, N, pred, dk, P, reused,
            {"1": " [NEG=1: off by one, WRONG ON PURPOSE]", "noguard": " [NEG=noguard: no bound guard, WRONG ON PURPOSE]"}.get(NEG, "")))
        return True
    return False


def count(fl):
    return sum(1 for l in fl if re.match(r"^\s+(%s = |store |br |ret |call )" % NAME, l))


def main():
    src, dst, opt, kern = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
    csrc = sys.argv[5] if len(sys.argv) > 5 else None
    text = open(src).read()
    lines = text.split("\n")
    a, b = func_range(lines, kern)
    n0 = count(lines[a:b + 1])
    fl = rename_numbered(lines[a:b + 1])
    blocks = parse_blocks(fl)
    why, done = [], []
    bad = [l.strip() for _, ins in blocks for l in ins
           if opcode(l) in WRITES or re.search(r"\bload volatile\b|\bload atomic\b", l)]
    if bad:
        why.append("K0: the kernel writes memory or calls (%s)" % bad[0][:50])
    if not bad:
        args = args_of(fl[0])
        cdims = c_param_dims(csrc, kern) if csrc else None
        rewritten = set()
        progress = True
        while progress:
            progress = False
            for lb, _ in list(blocks):
                if lb in rewritten:
                    continue
                if try_loop(blocks, lb, cdims, args, why, done):
                    rewritten.add(lb)
                    progress = True
                    break
    if not done:
        open(dst, "w").write(text)
        print("fe_prefetch: %s nothing rewritten%s; unchanged" % (kern, (" (" + "; ".join(why) + ")") if why else ""))
        return
    while True:   # the old address arithmetic is dead now
        used = set()
        for _, ins in blocks:
            for l in ins:
                used.update(uses(l))
        dead = [l for _, ins in blocks for l in ins if defname(l) and opcode(l) in PURE and defname(l) not in used]
        if not dead:
            break
        for bb in blocks:
            bb[1] = [l for l in bb[1] if l not in dead]
    body = [fl[0]]
    for lb, ins in blocks:
        body.append("%s:" % (lb if re.fullmatch(r"[-a-zA-Z$._0-9]+", lb) else '"%s"' % lb))
        body.extend(ins)
        body.append("")
    body.append("}")
    res = lines[:a] + body + lines[b + 1:]
    with tempfile.TemporaryDirectory(prefix="fe_prefetch_") as tmp:
        out = os.path.join(tmp, "out.ll")
        open(out, "w").write("\n".join(res))
        r = subprocess.run([opt, "-S", "-passes=verify", out], capture_output=True, text=True)
        if r.returncode:
            raise SystemExit("fe_prefetch: %s: the rewritten IR does not verify: %s" % (kern, r.stderr[-600:]))
    rl = r.stdout.split("\n")
    if rl and rl[0].startswith("; ModuleID") and lines and lines[0].startswith("; ModuleID"):
        rl[0] = lines[0]   # opt names the temporary file there: keep the input's, so the output is deterministic
    a2, b2 = func_range(rl, kern)
    open(dst, "w").write("\n".join(rl))
    print("fe_prefetch: %s %d loop(s) rewritten: %s%s; %d -> %d instructions" % (
        kern, len(done), "; ".join(done), ("; not: " + "; ".join(why)) if why else "", n0, count(rl[a2:b2 + 1])))


if __name__ == "__main__":
    main()
