#!/usr/bin/env python3
"""fe_predicate.py IN.ll OUT.ll K OPT KERNEL -- bdc/frontend.sh step 4e: the predicated form of the KERNEL function's
data-dependent innermost loops, K source iterations per trip with ONE exit test per trip (PROGRAM, owner 2026-12-04
16:00 UTC, item 2; the hand-built collatz x2 / x4 of research/data/unroll_collatz/ paid: 13.78 -> 9.89 / 8.01 ns per
iteration on the single-loop testbed).

Which loops: innermost, one basic block (header = latch = the only exiting block, as loop-rotate leaves a while loop),
an exit test SCEV cannot count ("Unpredictable backedge-taken count": step 4d keeps these rolled), and a body of pure
integer operations only (add sub mul shl lshr ashr and or xor icmp select zext sext trunc).  Anything else in the
body (a load, store, call, divider, ...) leaves the loop as it is: a copy computed on a discarded path must have no
effect and no fault.

The form, for a loop block B with phis P, body f and exit test c (B's `br i1 c`):
  copy 1 is B's body as it is (same names); copy k >= 2 is the body again, its phis replaced by copy k-1's back-edge
  values (raw, not held: a copy after the exit computes garbage that is never selected, so the bodies chain with no
  mux between them).  go_k says the source loop is still running after copy k:
      go_1 = continue_1,  go_k = go_{k-1} ? continue_k : false
  and every value the trip hands on (a back-edge value, or a value used after the loop) is held at the copy where the
  source loop stopped:
      H_1(V) = V_1,  H_k(V) = go_{k-1} ? V_k : H_{k-1}(V)
  B ends in `br i1 go_K` (polarity as B's own), the phis take H_K of their back-edge values, uses after the loop
  read H_K.  The selects are LLVM's poison-safe form: a value of a discarded copy (an overflow under nsw, say) is never
  the chosen operand.  The guards hang off the chain: the critical path is K bodies plus one select.
Exit polarity: B's `br i1 c, label %B, label %E` continues on c; `br i1 c, label %E, label %B` stops on c, and then
the same equations run on "stopped" (st_k = st_{k-1} ? true : c_k; H_k(V) = st_{k-1} ? H_{k-1}(V) : V_k): no inverter.
FE_PRED_RAWPHI=1 (opt-in, 2026-12-06, research/data/rawphi): the phis take the RAW back-edge value of copy K, V_K, not
H_K(V), and only values used after the loop are held. Exact: when the trip continues (go_K), every copy was on the path
and H_K(V) = V_K; when it stops, the loop exits and the back edge is never taken, so its value is dead. The holds then
feed only the uses after the loop and leave the loop-carried rings (on fill's x2 form the hold of x was 5.4 ns of
matched delay on the critical cycle: research/data/deadsel). FE_PRED_RAWPHI=neg, the negative control, holds
nothing: the uses after the loop read V_K too, which is wrong when the source loop stops inside a trip. Unset: unchanged.
STORE LOOPS (adopted 2026-12-06, no knob: A/B suite13t_s5a_v21sg met its rule, research/data/storegen): also a single-block innermost loop, counted or not, whose
body is pure but for ONE store through a getelementptr of a loop-invariant base, in a kernel with no other load, store
or call -- fill (research/data/storepred, twostore, deadsel: by hand, -35.6 % call latency against v20 on 4 seeds).
Such a loop gets K = 2 whatever FE_PRED_K says (bdc pairs two stores onto the RAM's two ports, BDC_PSTORE), raw phis
as FE_PRED_RAWPHI=1, and copy 2's store becomes  a[go_1 ? i_2 : i_1] = go_1 ? v_2 : v_1  (i the index before its
zext / sext, v the stored value): off the path it repeats copy 1's write -- the same word, the same value, nothing in
between -- which changes no memory state. Only on a loop that continues on true (`br i1 c, label %B, ...`), so the
selects' FALSE arms are copy 1's own operands, the form bdc's pstore_rewrite matches. The values used after such a loop
are held AFTER it (exit_holds: the exit block's phi becomes one phi per copy and one per go flag, and the hold chain of
selects runs there, once), not in the loop every trip: on fill that took RTL call cycles at 500 ps per arc from 1078 to
715 (the hand-written form: 721; research/data/storegen). The line says "store-predicated" and bdc/frontend.sh then
lowers the kernel with force-mc (the pair would get an LSQ: it aliases off the path).
FE_PRED_STORE_NEG=1, the negative control: copy 2's store is not held (a[i_2] = v_2 always), wrong on an odd count.
FE_PRED_STORE_FALLBACK=1 is bdc/frontend.sh's own switch, not a knob: it makes the kernel again without the store form
when bdc would not take the pair (fe_pstore_check.py) or Dynamatic gave it an LSQ.
FE_PRED_EXITHOLD=1 (opt-in, 2026-12-06, research/data/exithold): every predicated loop as FE_PRED_RAWPHI=1, with its
holds after the loop (exit_holds) as a store loop's are. Exact as the in-loop hold: the same selects, run once on the
exit edge's values. A use after the loop that is not an exit block's phi leaves that loop as it is (unpredicated).
FE_PRED_EXITHOLD=neg, its negative control: the exit block's hold reads go_{c+1} where it should read go_c, which is
wrong whenever the source loop stops exactly at copy c + 1 of a trip.

The result is checked by `opt -passes=verify` and printed through opt (names normalised).  Nothing to do: KERNEL is
written out exactly as it came in.  Prints one line: the loops predicated (or why not), instructions before / after."""
import os
import re
import subprocess
import sys
import tempfile

DL = 'target datalayout = "e-n32"\n'
PURE = {"add", "sub", "mul", "shl", "lshr", "ashr", "and", "or", "xor", "icmp", "select", "zext", "sext", "trunc"}
NAME = r'%(?:"[^"]+"|[-a-zA-Z$._0-9]+)'


def func_range(lines, name):
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_predicate: no function @%s" % name)


def block_span(lines, a, b, label):
    """(label line, end) of block `label` within function lines[a..b]: end is the index of its last line + 1."""
    s = None
    for i in range(a + 1, b):
        m = re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', lines[i])
        if m:
            if s is not None:
                return s, i
            if m.group(1).strip('"') == label:
                s = i
    if s is None:
        raise SystemExit("fe_predicate: no block %s" % label)
    return s, b


def ren(v, k):
    """The name of value v (with its %) in copy k: copy 1 keeps it; k >= 2 gets a fresh named value."""
    if k == 1:
        return v
    return "%%bdcp%d.%s" % (k, v[1:].strip('"'))


def subst(line, m):
    """Replace every %name in line that m maps, as a whole name."""
    return re.sub(NAME, lambda x: m.get(x.group(0), x.group(0)), line)


def store_parts(ops, stores, label, why):
    """FE_PRED_STORE: the one store's parts, or None (why appended): {store, gep, ext, idx, ityp, val, vtyp}.
    The pointer must be a getelementptr in the block, of a base from outside it, with one index; that index is a
    zext / sext in the block of an integer (ext and idx then name it), or any other value (ext None, idx the index)."""
    if len(stores) != 1:
        why.append("%s: %d stores in the body (one only)" % (label, len(stores)))
        return None
    st = stores[0]
    ms = re.match(r"^\s*store (\S+) (%s), ptr (%s)(?:, align \d+)?\s*$" % (NAME, NAME), st)
    if not ms:
        why.append("%s: store %s" % (label, st.strip()[:50]))
        return None
    vtyp, val, ptr = ms.groups()
    byname = {re.match(r"^\s*(%s) =" % NAME, l).group(1): l for l in ops if l is not st}
    g = byname.get(ptr)
    mg = re.match(r"^\s*%s = getelementptr (?:inbounds )?(\S+), ptr (%s), (\S+) (%s)\s*$" % (NAME, NAME, NAME), g or "")
    if not mg or mg.group(2) in byname:
        why.append("%s: the store's pointer is not a one-index getelementptr of a base from outside" % label)
        return None
    gts = [l for l in ops if l is not g and re.search(r"(?<![-\w.$\"])%s(?![-\w.$\"])" % re.escape(ptr), l)]
    if gts != [st]:
        why.append("%s: the store's pointer has another use" % label)
        return None
    idx, ityp = mg.group(4), mg.group(3)
    ext = None
    me = re.match(r"^\s*%s = (zext|sext)(?: nneg)? (\S+) (%s) to (\S+)\s*$" % (NAME, NAME), byname.get(idx, ""))
    if me:
        uses = [l for l in ops if re.search(r"(?<![-\w.$\"])%s(?![-\w.$\"])" % re.escape(idx), l)
                and not re.match(r"^\s*%s =" % re.escape(idx), l)]
        if uses == [g]:
            ext, ityp, idx = byname[idx], me.group(2), me.group(3)
    return {"store": st, "gep": g, "ext": ext, "idx": idx, "ityp": ityp, "val": val, "vtyp": vtyp}


def store_copy(ops, m, sp, c, flag, ind, prev):
    """FE_PRED_STORE: copy c (= 2) of the body with its store's index and value each a select on go_{c-1}: the TRUE
    arm copy c's own, the FALSE arm copy c-1's (prev maps a value to copy c-1's name).  FE_PRED_STORE_NEG=1 (the
    negative control) leaves the store as it is copied: a[i_c] = v_c always."""
    out = []
    neg = os.environ.get("FE_PRED_STORE_NEG") == "1"
    ii = "%%bdcs%d.idx" % c
    vv = "%%bdcs%d.val" % c
    for l in ops:
        if neg:
            out.append(subst(l, m))
            continue
        if l is (sp["ext"] or sp["gep"]):
            out.append("%s%s = select i1 %s, %s %s, %s %s" % (ind, ii, flag, sp["ityp"], m.get(sp["idx"], sp["idx"]),
                                                               sp["ityp"], prev.get(sp["idx"], sp["idx"])))
            mm = dict(m)
            mm[sp["idx"]] = ii
            out.append(subst(l, mm))
        elif l is sp["store"]:
            out.append("%s%s = select i1 %s, %s %s, %s %s" % (ind, vv, flag, sp["vtyp"], m.get(sp["val"], sp["val"]),
                                                               sp["vtyp"], prev.get(sp["val"], sp["val"])))
            mm = dict(m)
            mm[sp["val"]] = vv
            out.append(subst(l, mm))
        else:
            out.append(subst(l, m))
    return out


def exit_holds(seg, need, val, gos, k, me, typ, cont_on_true, ind):
    """Rewrite, in the lines seg (outside the loop block), each phi with an incoming [V, B] for a held value V into K
    phis of copy 1..K's values and K-1 phis of go_1..go_{K-1} (the other incomings: their own value, and false -- or
    true when the loop stops on true -- for the flags), with the hold chain as selects after the block's phis:
    H_1 = V_1, H_k = go_{k-1} ? V_k : H_{k-1}.  The hold is then computed once, after the loop, not every trip.
    Returns the new seg, or None when some use of a held value is not such a phi."""
    uses = {v: 0 for v in need}
    for l in seg:
        for v in need:
            if re.search(r"(?<![-\w.$\"])%s(?![-\w.$\"])" % re.escape(v), l):
                uses[v] += 1
                if not re.match(r"^\s*%s = phi " % NAME, l) or not re.search(
                        r"\[\s*%s,\s*%s\s*\]" % (re.escape(v), re.escape(me)), l):
                    return None
    out, pending = [], []
    off = "false" if cont_on_true else "true"
    for l in seg:
        mp = re.match(r"^(\s*)(%s) = phi (\S+) (.*)$" % NAME, l)
        hv = None
        if mp:
            for v in need:
                if re.search(r"\[\s*%s,\s*%s\s*\]" % (re.escape(v), re.escape(me)), mp.group(4)):
                    hv = v
        if mp is None and pending:
            out += pending
            pending = []
        if hv is None:
            out.append(l)
            continue
        pi, p, t, inc = mp.groups()
        pat = r"\[\s*%s,\s*%s\s*\]" % (re.escape(hv), re.escape(me))
        base = p[1:].strip('"')
        xs = []
        for c in range(1, k + 1):
            x = "%%%s.bdcx%d" % (base, c)
            out.append("%s%s = phi %s %s" % (pi, x, t, re.sub(pat, "[ %s, %s ]" % (val[c].get(hv, hv), me), inc)))
            xs.append(x)
        gs = []
        sh = 1 if os.environ.get("FE_PRED_EXITHOLD") == "neg" else 0   # the negative control: go_{c+1} for go_c
        for c in range(1, k):
            g = "%%%s.bdcxg%d" % (base, c)
            gi = re.sub(r"\[\s*([^,\]]+),\s*(%s)\s*\]" % NAME,
                        lambda q: "[ %s, %s ]" % (gos[c - 1 + sh] if q.group(2) == me else off, q.group(2)), inc)
            out.append("%s%s = phi i1 %s" % (pi, g, gi))
            gs.append(g)
        h = xs[0]
        for c in range(2, k + 1):
            hn = p if c == k else "%%%s.bdcxh%d" % (base, c)
            if cont_on_true:
                pending.append("%s%s = select i1 %s, %s %s, %s %s" % (pi, hn, gs[c - 2], t, xs[c - 1], t, h))
            else:
                pending.append("%s%s = select i1 %s, %s %s, %s %s" % (pi, hn, gs[c - 2], t, h, t, xs[c - 1]))
            h = hn
    out += pending
    return out


def predicate(lines, a, b, label, k, why, store_ok=False):
    s, e = block_span(lines, a, b, label)
    body = [l for l in lines[s + 1:e] if l.strip() and not l.lstrip().startswith(";")]
    phis, ops, term, stores = [], [], None, []
    for l in body:
        m = re.match(r"^\s*(%s) = (\w+) " % NAME, l)
        if m and m.group(2) == "phi":
            phis.append(l)
        elif m:
            if m.group(2) not in PURE and not (store_ok and m.group(2) == "getelementptr"):
                why.append("%s: %s in the body" % (label, m.group(2)))
                return False
            ops.append(l)
        elif re.match(r"^\s*br i1 ", l):
            term = l
        elif store_ok and re.match(r"^\s*store ", l):
            ops.append(l)
            stores.append(l)
        else:
            why.append("%s: %s" % (label, l.strip()[:40]))
            return False
    me = "%" + label if re.match(r"^[-a-zA-Z$._][-a-zA-Z$._0-9]*$", label) else '%"' + label + '"'
    if label[:1].isdigit():
        me = "%" + label
    mt = re.match(r"^(\s*)br i1 (%s), label (%s), label (%s)(.*)$" % (NAME, NAME, NAME), term or "")
    if not mt or me not in (mt.group(3), mt.group(4)) or mt.group(3) == mt.group(4):
        why.append("%s: terminator %s" % (label, (term or "none").strip()[:50]))
        return False
    ind, cond, t_true, t_false, tail = mt.groups()
    cont_on_true = t_true == me                  # br c, B, E: c = continue; else c = stop
    sp = None                                    # FE_PRED_STORE: the store's parts
    if stores:
        sp = store_parts(ops, stores, label, why)
        if sp is None:
            return False
        if not cont_on_true:
            why.append("%s: a store loop that exits on true (the selects' false arms would not be copy 1's)" % label)
            return False
        if k != 2:
            why.append("%s: a store loop at K = %d (only 2)" % (label, k))
            return False
    # phis: name -> back-edge value (from B), entry incomings left as they are
    back = {}
    for l in phis:
        mp = re.match(r"^\s*(%s) = phi (\S+) (.*)$" % NAME, l)
        inc = re.findall(r"\[\s*([^,\]]+),\s*(%s)\s*\]" % NAME, mp.group(3))
        bv = [v.strip() for v, blk in inc if blk == me]
        if len(bv) != 1:
            why.append("%s: phi %s back edges %d" % (label, mp.group(1), len(bv)))
            return False
        back[mp.group(1)] = (mp.group(2), bv[0])
    defs = {re.match(r"^\s*(%s) =" % NAME, l).group(1): re.match(r"^\s*%s = (\w+) (\S+)" % NAME, l).group(2)
            for l in ops if l not in stores}
    # types: an op's result type is its own for most ops; icmp gives i1; casts give the type after `to`
    typ = {}
    for l in ops:
        if l in stores:
            continue
        nm = re.match(r"^\s*(%s) =" % NAME, l).group(1)
        if defs[nm] == "getelementptr":
            typ[nm] = "ptr"
            continue
        mm = re.match(r"^\s*%s = (\w+)(?: (?:nuw|nsw|exact|disjoint|samesign))* (.*)$" % NAME, l)
        opc, rest = mm.group(1), mm.group(2)
        if opc == "icmp":
            typ[nm] = "i1"
        elif opc in ("zext", "sext", "trunc"):
            typ[nm] = re.search(r" to (\S+)", rest).group(1)
        elif opc == "select":
            typ[nm] = re.match(r"i1 \S+, (\S+) ", rest).group(1)
        else:
            typ[nm] = rest.split()[0]
    for p, (t, _) in back.items():
        typ[p] = t
    # values the trip hands on: back-edge values, and values of B used outside B
    outside = set()
    for i in list(range(a + 1, s)) + list(range(e, b)):
        for v in re.findall(NAME, lines[i]):
            if v in defs or v in back:
                outside.add(v)
    exithold = os.environ.get("FE_PRED_EXITHOLD") in ("1", "neg")   # every predicated loop: raw phis, holds after
    rawphi = os.environ.get("FE_PRED_RAWPHI") in ("1", "neg") or sp is not None or exithold   # a store loop: always
    negraw = os.environ.get("FE_PRED_RAWPHI") == "neg"   # the negative control: nothing held, uses after read V_K
    if negraw:
        need = []
    elif rawphi:   # the phis take the raw back-edge values: only the values used after the loop are held
        need = [v for v in list(back) + list(defs) if v in outside]
    else:
        need = [v for v in list(back) + list(defs) if v in outside or v in {bv for _, bv in back.values()}]
    for v in need:
        if v in back:
            continue
        if v not in typ:
            why.append("%s: no type for %s" % (label, v))
            return False
    # FE_PRED_STORE's loops: the holds after the loop (exit_holds), not in it
    xh = (sp is not None or exithold) and not negraw
    new = [lines[s]] + phis
    val = {1: {v: v for v in list(back) + list(defs)}}   # value of V in copy k
    new += ops
    held = {v: v for v in need}                        # H_1
    flag = cond                                         # go_1 (or st_1)
    gos = [cond]                                        # go_1 .. go_K
    for c in range(2, k + 1):
        m = {p: val[c - 1][bv] if bv in val[c - 1] else bv for p, (_, bv) in back.items()}
        for d in defs:
            m[d] = ren(d, c)
        val[c] = {v: m[v] for v in list(back) + list(defs)}
        if sp is None:
            new += [subst(l, m) for l in ops]
        else:
            new += store_copy(ops, m, sp, c, flag, ind, val[c - 1])
        ccond = m.get(cond, cond)
        for v in (need if not xh else []):
            h = "%%bdch%d.%s" % (c, v[1:].strip('"'))
            if cont_on_true:
                new.append("%s%s = select i1 %s, %s %s, %s %s" % (ind, h, flag, typ[v], val[c][v], typ[v], held[v]))
            else:
                new.append("%s%s = select i1 %s, %s %s, %s %s" % (ind, h, flag, typ[v], held[v], typ[v], val[c][v]))
            held[v] = h
        f = "%%bdcg%d.%s" % (c, label.strip('"'))
        if cont_on_true:
            new.append("%s%s = select i1 %s, i1 %s, i1 false" % (ind, f, flag, ccond))
        else:
            new.append("%s%s = select i1 %s, i1 true, i1 %s" % (ind, f, flag, ccond))
        flag = f
        gos.append(f)
    new.append("%sbr i1 %s, label %s, label %s%s" % (ind, flag, t_true, t_false, tail))
    # phis take H_K of their back-edge value
    for i in range(1, 1 + len(phis)):
        mp = re.match(r"^(\s*)(%s) = phi (\S+) (.*)$" % NAME, new[i])
        p = mp.group(2)
        bv = back[p][1]
        hv = val[k].get(bv, bv) if rawphi else held.get(bv, bv)
        inc = re.sub(r"\[\s*%s,\s*%s\s*\]" % (re.escape(bv), re.escape(me)), "[ %s, %s ]" % (hv, me), mp.group(4))
        new[i] = "%s%s = phi %s %s" % (mp.group(1), p, mp.group(3), inc)
    # uses after the loop read H_K
    if xh:
        pre = exit_holds(lines[a + 1:s], need, val, gos, k, me, typ, cont_on_true, ind)
        post = exit_holds(lines[e:b], need, val, gos, k, me, typ, cont_on_true, ind)
        if pre is None or post is None:
            why.append("%s: a value used after the loop is not read through an exit block's phi" % label)
            return False
        lines[a + 1:b] = pre + new + [""] + post
        return True
    om = {v: held[v] for v in need if v in outside}
    if negraw:
        om = {v: val[k][v] for v in outside if v in val[k]}
    for i in list(range(a + 1, s)) + list(range(e, b)):
        lines[i] = subst(lines[i], om)
    lines[s:e] = new + [""]
    return True


def main():
    with tempfile.TemporaryDirectory(prefix="fe_predicate_") as tmp:
        run(tmp)


def run(tmp):
    src, dst, k, opt, kern = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5]
    text = open(src).read()
    ana = os.path.join(tmp, "ana.ll")
    open(ana, "w").write(DL + text)
    r = subprocess.run([opt, "-passes=internalize,globaldce,print<loops>", "-internalize-public-api-list=" + kern,
                        "-disable-output", ana], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_predicate: loop analysis failed: " + r.stderr[-300:])
    loops = []
    for l in r.stderr.splitlines():
        m = re.match(r"^(\s*)(?:Parallel )?Loop at depth (\d+) containing: (.*)$", l)
        if m:
            loops.append((int(m.group(2)), [x.split("<")[0].lstrip("%").strip('"') for x in m.group(3).split(",")]))
    single = [bl[0] for i, (d, bl) in enumerate(loops)
              if len(bl) == 1 and not (i + 1 < len(loops) and loops[i + 1][0] > d)]
    r = subprocess.run([opt, "-passes=internalize,globaldce,function(print<scalar-evolution>)",
                        "-internalize-public-api-list=" + kern, "-disable-output", ana], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_predicate: trip-count analysis failed: " + r.stderr[-300:])
    fn, unpred = None, set()
    for l in r.stdout.splitlines() + r.stderr.splitlines():
        m = re.match(r"^Determining loop execution counts for: @(\S+)", l)
        if m:
            fn = m.group(1).strip('"')
            continue
        m = re.match(r"^Loop %(\S+): Unpredictable backedge-taken count", l)
        if m and fn == kern:
            unpred.add(m.group(1).rstrip(":").strip('"'))
    cand = [h for h in single if h in unpred]
    lines = text.split("\n")
    a, b = func_range(lines, kern)
    n0 = sum(1 for l in lines[a:b + 1] if re.match(r"^\s+(%s = |store |br |ret |call )" % NAME, l))
    # store loops (FE_PRED_STORE_FALLBACK=1: frontend.sh's fallback, none): single-block loops with a store, counted or not, in a kernel whose only memory access is that one
    # store (no load, no call, one store in the whole function)
    sloops = set()
    if os.environ.get("FE_PRED_STORE_FALLBACK") != "1":
        fl = lines[a:b + 1]
        nst = sum(1 for l in fl if re.match(r"^\s+store ", l))
        nld = sum(1 for l in fl if re.match(r"^\s+(%s = )?(load|call|invoke) " % NAME, l)
                  or re.search(r"= (load|call|invoke|atomicrmw|cmpxchg) ", l))
        if nst == 1 and nld == 0:
            for h in single:
                hs, he = block_span(lines, a, b, h)
                if any(re.match(r"^\s+store ", l) for l in lines[hs + 1:he]):
                    sloops.add(h)
                    if h not in cand:
                        cand.append(h)
    done, why = [], []
    for h in cand:
        a, b = func_range(lines, kern)
        if predicate(lines, a, b, h, 2 if h in sloops else k, why, store_ok=h in sloops):
            done.append(h)
    if not done:
        open(dst, "w").write(text)
        print("fe_predicate: %s no loop predicated (%d data-dependent single-block innermost loop(s)%s); unchanged" % (
            kern, len(cand), (": " + "; ".join(why)) if why else ""))
        return
    out = os.path.join(tmp, "out.ll")
    open(out, "w").write(DL + "\n".join(lines))
    r = subprocess.run([opt, "-S", "-passes=verify", out], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_predicate: %s: the predicated IR does not verify: %s" % (kern, r.stderr[-600:]))
    res = re.sub(r"^target datalayout = .*$", "", r.stdout, flags=re.M)
    rl = res.split("\n")
    a, b = func_range(rl, kern)
    n1 = sum(1 for l in rl[a:b + 1] if re.match(r"^\s+(%s = |store |br |ret |call )" % NAME, l))
    open(dst, "w").write(res)
    sd = [h for h in done if h in sloops]
    print("fe_predicate: %s %d loop(s) predicated x%d (%s)%s%s; %d -> %d instructions" % (
        kern, len(done), k, " ".join(done), ("; store-predicated x2: %s" % " ".join(sd)) if sd else "",
        ("; not: " + "; ".join(why)) if why else "", n0, n1))


if __name__ == "__main__":
    main()
