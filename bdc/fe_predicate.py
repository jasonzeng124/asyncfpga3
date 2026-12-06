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


def predicate(lines, a, b, label, k, why):
    s, e = block_span(lines, a, b, label)
    body = [l for l in lines[s + 1:e] if l.strip() and not l.lstrip().startswith(";")]
    phis, ops, term = [], [], None
    for l in body:
        m = re.match(r"^\s*(%s) = (\w+) " % NAME, l)
        if m and m.group(2) == "phi":
            phis.append(l)
        elif m:
            if m.group(2) not in PURE:
                why.append("%s: %s in the body" % (label, m.group(2)))
                return False
            ops.append(l)
        elif re.match(r"^\s*br i1 ", l):
            term = l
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
            for l in ops}
    # types: an op's result type is its own for most ops; icmp gives i1; casts give the type after `to`
    typ = {}
    for l in ops:
        nm = re.match(r"^\s*(%s) =" % NAME, l).group(1)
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
    rawphi = os.environ.get("FE_PRED_RAWPHI") in ("1", "neg")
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
    new = [lines[s]] + phis
    val = {1: {v: v for v in list(back) + list(defs)}}   # value of V in copy k
    new += ops
    held = {v: v for v in need}                        # H_1
    flag = cond                                         # go_1 (or st_1)
    for c in range(2, k + 1):
        m = {p: val[c - 1][bv] if bv in val[c - 1] else bv for p, (_, bv) in back.items()}
        for d in defs:
            m[d] = ren(d, c)
        val[c] = {v: m[v] for v in list(back) + list(defs)}
        new += [subst(l, m) for l in ops]
        ccond = m.get(cond, cond)
        for v in need:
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
    done, why = [], []
    for h in cand:
        a, b = func_range(lines, kern)
        if predicate(lines, a, b, h, k, why):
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
    print("fe_predicate: %s %d loop(s) predicated x%d (%s)%s; %d -> %d instructions" % (
        kern, len(done), k, " ".join(done), ("; not: " + "; ".join(why)) if why else "", n0, n1))


if __name__ == "__main__":
    main()
