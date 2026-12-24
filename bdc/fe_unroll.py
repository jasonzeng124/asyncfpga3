#!/usr/bin/env python3
"""fe_unroll.py IN.ll OUT.ll N OPT KERNEL -- bdc/frontend.sh step 4d (always on, N = 2, counted loops only): LLVM's runtime loop
unrolling by N of the KERNEL function's INNERMOST loops, so one trip of a loop's ring carries N source iterations and
pays the ring's handshake / control (the exit test, the condition's fork to every steer, the loop-back muxes) once.

1. The loop tree: `opt -passes=internalize,globaldce,print<loops>` with only KERNEL kept (so every loop printed is
   KERNEL's).  Every loop that contains another loop gets `llvm.loop.unroll.disable` on its latch branch's loop
   metadata: unrolling an outer loop only copies its inner loops, which run one after another anyway (2-3x the area,
   no time).  Loops of other functions (main) are left to the unroller; translate-llvm-to-std reads KERNEL only.
2. `loop-unroll` with -unroll-runtime -unroll-count=N (a remainder for a trip count that is not a multiple of N; a loop
   whose trip count cannot be computed keeps an exit test in every copy), then indvars (the unroller's second counter
   folded into the loop's own), simplifycfg, dce -- with a data layout whose only native width is 32 bits, as step 4b.
   No instcombine: on unrolled code it makes llvm.smin / llvm.abs out of selects, which translate-llvm-to-std cannot
   import.
3. An `undef` the unroller leaves as an integer operand (a value no path uses) becomes 0, which mlir's importer reads.
4. Refusals, checked on KERNEL's own text (KERNEL is then written out exactly as it came in, and the reason printed):
   a divider or remainder the input did not have (the runtime trip count of a loop stepping by k != 1 is a udiv by k:
   a W*W/2-primitive divider in the preheader), an intrinsic call the input did not have, an undef left anywhere.
   Also refused: more loads / stores than the input had (each copy and the remainder is another accessor of the
   array's port, and bdc's port takes at most 2: bdc/emit.py _resolve_mem_accessors).
   That refusal is LIFTED since 2026-12-06 (no knob; research/data/unrollmem RESULT, criterion C): the copies'
   accessors are bdc's to take, and the line says "memory accesses added". bdc/frontend.sh then keeps the unrolled
   form only where every controller has at most 2 accessors or bdc banks it (bdc/fe_unroll_check.py), and no LSQ
   appears; otherwise it makes the kernel again with FE_UNROLL_MEMOK_FALLBACK=1 (its own switch, not a knob), which
   restores the refusal.
   Before the check, llvm.smin / smax / umin / umax / abs (SCEV writes the trip count of a loop with two exit bounds as
   a min) become icmp + select, exactly. Nothing unrolled (-pass-remarks=loop-unroll): KERNEL is written out unchanged.
Prints one line: what was unrolled (or why not), and KERNEL's instruction count before / after."""
import os
import re
import subprocess
import sys
import tempfile

DL = 'target datalayout = "e-n32"\n'


def func_range(lines, name):
    """(first, last) line index of `define ... @name(` .. its closing `}`."""
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_unroll: no function @%s" % name)


def blocks(lines, a, b):
    """{block name (as print<loops> writes it, without %): index of its terminator line} within lines[a..b]."""
    out = {}
    cur = None  # the entry block has no label and is never a latch of a loop we touch
    last = None
    for i in range(a + 1, b):
        l = lines[i]
        m = re.match(r'^("[^"]+"|[-a-zA-Z$._0-9]+):', l)
        if m:
            if cur is not None and last is not None:
                out[cur] = last
            cur = m.group(1).strip('"')
            last = None
        elif l.strip() and not l.lstrip().startswith(";"):
            last = i
    if cur is not None and last is not None:
        out[cur] = last
    return out


def count(lines, a, b, pat):
    return sum(1 for l in lines[a:b + 1] if re.search(pat, l))


def main():
    with tempfile.TemporaryDirectory(prefix="fe_unroll_") as tmp:
        run(tmp)


def run(tmp):
    src, dst, n, opt, kern = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5]
    text = open(src).read()
    ana = os.path.join(tmp, "ana.ll")
    open(ana, "w").write(DL + text)
    r = subprocess.run([opt, "-passes=internalize,globaldce,print<loops>", "-internalize-public-api-list=" + kern,
                        "-disable-output", ana], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_unroll: loop analysis failed: " + r.stderr[-300:])
    loops = []  # (depth, header, [latches])
    for l in r.stderr.splitlines():
        m = re.match(r"^\s*(?:Parallel )?Loop at depth (\d+) containing: (.*)$", l)
        if not m:
            continue
        bl = m.group(2).split(",")
        hdr = [x.split("<")[0].lstrip("%") for x in bl if "<header>" in x]
        lat = [x.split("<")[0].lstrip("%") for x in bl if "<latch>" in x]
        loops.append((int(m.group(1)), hdr[0] if hdr else None, lat))
    outer = []  # loops printed right before a deeper one contain it (print<loops> nests children under parents)
    for i, (d, h, lat) in enumerate(loops):
        if i + 1 < len(loops) and loops[i + 1][0] > d:
            outer.append((d, h, lat))
    # Counted loops only (PROGRAM, owner 2026-12-04 16:00 UTC): an innermost loop whose backedge-taken count SCEV cannot
    # compute (a data-dependent exit: collatz, gcd, ...) is kept rolled like an outer loop. The unroller would keep an
    # exit test and a steer in every copy of it, in series (collatz +23.5 % in the v15u2 A/B); such loops wait for the
    # predicated form (one exit test per trip). A counted loop gets one exit test per N iterations plus a remainder.
    r = subprocess.run([opt, "-passes=internalize,globaldce,function(print<scalar-evolution>)",
                        "-internalize-public-api-list=" + kern, "-disable-output", ana], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_unroll: trip-count analysis failed: " + r.stderr[-300:])
    fn, unpred = None, set()
    for l in r.stdout.splitlines() + r.stderr.splitlines():
        m = re.match(r"^Determining loop execution counts for: @(\S+)", l)
        if m:
            fn = m.group(1).strip('"')
            continue
        m = re.match(r"^Loop %(\S+): Unpredictable backedge-taken count", l)
        if m and fn == kern:
            unpred.add(m.group(1).rstrip(":").strip('"'))
    keep = [(d, h, lat) for (d, h, lat) in loops if (d, h, lat) not in outer and h in unpred]
    outer = outer + keep
    lines = text.split("\n")
    a, b = func_range(lines, kern)
    bmap = blocks(lines, a, b)
    mdnums = [int(x) for x in re.findall(r"^!(\d+) = ", text, re.M)]
    nxt = max(mdnums + [0]) + 1
    dis = nxt
    nxt += 1
    add_md = ['!%d = !{!"llvm.loop.unroll.disable"}' % dis]
    for d, h, lat in outer:
        for lb in lat:
            ti = bmap.get(lb)
            if ti is None or not lines[ti].lstrip().startswith("br "):
                raise SystemExit("fe_unroll: latch %%%s of the depth-%d loop at %%%s not found" % (lb, d, h))
            m = re.search(r"!llvm\.loop !(\d+)", lines[ti])
            if m:
                k = m.group(1)
                for j, l in enumerate(lines):
                    if l.startswith("!%s = distinct !{" % k):
                        lines[j] = l.rstrip()[:-1] + ", !%d}" % dis
                        break
                else:
                    raise SystemExit("fe_unroll: loop metadata !%s not found" % k)
            else:
                lines[ti] = lines[ti].rstrip() + ", !llvm.loop !%d" % nxt
                add_md.append("!%d = distinct !{!%d, !%d}" % (nxt, nxt, dis))
                nxt += 1
    marked = DL + "\n".join(lines).rstrip("\n") + "\n" + "\n".join(add_md) + "\n"
    mk = os.path.join(tmp, "marked.ll")
    open(mk, "w").write(marked)
    r = subprocess.run([opt, "-S", "-passes=loop-unroll,function(loop(indvars)),simplifycfg,dce", "-unroll-runtime",
                        "-unroll-count=%d" % n, "-pass-remarks-filter=loop-unroll",
                        "-pass-remarks-output=" + os.path.join(tmp, "remarks.yaml"), mk], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit("fe_unroll: opt failed: " + r.stderr[-300:])
    # the unroller's own record, per function (KERNEL's loops only: main's are unrolled too, and dropped later)
    rem = open(os.path.join(tmp, "remarks.yaml")).read().split("--- ")
    nun = sum(1 for x in rem if x.startswith("!Passed") and re.search(r"^Pass:\s+loop-unroll\s*$", x, re.M)
              and re.search(r"^Function:\s+'?%s'?\s*$" % re.escape(kern), x, re.M))
    if nun == 0:   # nothing unrolled anywhere: the kernel as it came in (indvars / simplifycfg alone would still move it)
        open(dst, "w").write(text)
        print("fe_unroll: %s no loop unrolled (none, none the unroller can take, or only data-dependent ones: %d kept "
              "rolled); unchanged" % (kern, len(keep)))
        return
    out = re.sub(r"^target datalayout = .*$", "", r.stdout, flags=re.M)
    # undef operands of integer type -> 0 (phi lists carry the type once, at the front)
    ol = out.split("\n")
    for i, l in enumerate(ol):
        if "undef" not in l:
            continue
        m = re.match(r"^(\s*%[-a-zA-Z$._0-9]+ = phi i\d+ )(.*)$", l)
        if m:
            l = m.group(1) + m.group(2).replace("[ undef, ", "[ 0, ")
        l = re.sub(r"\b(i\d+) undef\b", r"\1 0", l)
        ol[i] = l
    pred = {"smin": "slt", "smax": "sgt", "umin": "ult", "umax": "ugt"}
    for i, l in enumerate(ol):
        m = re.match(r"^(\s*)(%[-a-zA-Z$._0-9]+) = (?:tail )?call (i\d+) @llvm\.(smin|smax|umin|umax)\.i\d+"
                     r"\((i\d+) ([^,]+), (i\d+) ([^)]+)\)\s*$", l)
        if m:
            ind, v, t, f, _, x, _, y = m.groups()
            ol[i] = "%s%s.c = icmp %s %s %s, %s\n%s%s = select i1 %s.c, %s %s, %s %s" % (
                ind, v, pred[f], t, x, y, ind, v, v, t, x, t, y)
            continue
        m = re.match(r"^(\s*)(%[-a-zA-Z$._0-9]+) = (?:tail )?call (i\d+) @llvm\.abs\.i\d+\((i\d+) ([^,]+), i1 [^)]+\)\s*$", l)
        if m:
            ind, v, t, _, x = m.groups()
            ol[i] = "%s%s.n = sub %s 0, %s\n%s%s.c = icmp slt %s %s, 0\n%s%s = select i1 %s.c, %s %s.n, %s %s" % (
                ind, v, t, x, ind, v, t, x, ind, v, v, t, v, t, x)
    out = "\n".join(ol)
    out = "\n".join(l for l in out.split("\n")
                    if not re.match(r"^declare .*@llvm\.(smin|smax|umin|umax|abs)\.", l)
                    or re.search(r"call .*@llvm\.%s\b" % re.escape(l.split("@llvm.")[1].split("(")[0]), out))
    ol = out.split("\n")
    a0, b0 = func_range(text.split("\n"), kern)
    t0 = text.split("\n")
    a1, b1 = func_range(ol, kern)
    ins = r"^\s*(%[-a-zA-Z$._0-9]+ = |store |br |ret |switch |call )"
    n0, n1 = count(t0, a0, b0, ins), count(ol, a1, b1, ins)
    why = []
    if count(ol, a1, b1, r" = (udiv|sdiv|urem|srem) ") > count(t0, a0, b0, r" = (udiv|sdiv|urem|srem) "):
        why.append("a new divider (a runtime trip count with a step other than 1)")
    if count(ol, a1, b1, r"call .*@llvm\.") > count(t0, a0, b0, r"call .*@llvm\."):
        why.append("a new intrinsic call")
    if any(re.search(r"(^|[^a-z_])undef([^a-z_]|$)", l) for l in ol[a1:b1 + 1]):
        why.append("an undef left")
    mem = r"(= load |^\s*store )"
    m0, m1 = count(t0, a0, b0, mem), count(ol, a1, b1, mem)
    if os.environ.get("FE_UNROLL_MEMOK_FALLBACK") == "1" and m1 > m0:
        why.append("more memory accesses (frontend.sh's fallback: criterion C does not hold on the unrolled form)")
    if why:
        open(dst, "w").write(text)
        print("fe_unroll: %s NOT unrolled (%s); %d instructions as before" % (kern, "; ".join(why), n0))
    else:
        open(dst, "w").write(out)
        print("fe_unroll: %s %d loop(s) unrolled x%d (%d outer and %d data-dependent loop(s) kept rolled); %d -> %d "
              "instructions%s" % (kern, nun, n, len(outer) - len(keep), len(keep), n0, n1,
                                  "; memory accesses added (%d -> %d)" % (m0, m1) if m1 > m0 else ""))


if __name__ == "__main__":
    main()
