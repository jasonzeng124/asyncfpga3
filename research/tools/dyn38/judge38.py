#!/usr/bin/env python3
"""judge38.py RUN_LOG VECDIR EST [--memout DIR] [--flip J] -- research/tools/dynsil/judge.py's test (a COPY; judge.py is
unchanged) for any kernel of the v16 38: a call is right iff it is DONE, its echo is ok, its result equals the C's
(VECDIR/vec.exp, exp38.py; "-" = a void kernel, no result to compare), its cycle count equals the estimator's (EST =
est.txt), no load / store COLLISION was flagged (wrap38.py's STATUS bit 8), and every array the C leaves
(VECDIR/mem/exp_J_M.hex) equals what dyn38_mem.dump(J) read back from the RAMB18 cells (--memout DIR/out_J_M_K.hex,
16-bit slices; an x bit never matches), and every dumped word PAST the array (index >= size, to 1023) equals, all 18
bits, what dyn38_mem.fill(J) loaded there (VECDIR/mem/in_J_M_K.hex; exp38.py puts a parity-bit canary there, which the
kernel cannot see, so a dead, stale or aliased read-back slice, or a store past the array, FAILs; audit T272 A3 (e)).
PASS iff every call of vec.exp ran and is right.
Refused (VERDICT ERROR, exit 2; audit T272 A3 (b), fail closed): a (call, array) of vec.exp x memgeo with neither an
expected file (mem/exp_J_M.hex) nor exp38.py's "none expected" marker (mem/none_J_M.txt, the oracle's reason: that
array is then not compared, and the JUDGE output lists it); a vector dir that has in_ files but not this (call, array,
slice)'s, or whose in_ file carries no canary past the array; a log in which the memory backdoor could not read or
write a file ($readmemh / $writememh "Unable to open", or dyn38_mem.v's $readmemh word-count warnings). A vector dir
with no in_ file at all (synthetic test builds) is judged without the check past the array. An x / X / z / Z (the GLS's
unknown) in a call's result, cycle count or status makes that call wrong (result, cycles, COLLISION); a DYNRES line
this judge still cannot read is refused (ERROR), never skipped. A run the host ended at its
first HANG (aborted=1) is a FAIL with the calls it ran. --flip J: call J's expected result (or, for a void kernel,
element 0 of its first expected array) is XORed with 0x5a5a5a5a -- the negative control on the judge: a working judge
FAILs exactly that call on a run that otherwise passes.
Prints one JUDGE line (and one per wrong call); exit 0 PASS, 1 FAIL, 2 not judgeable.
A run the host STOPPED at a wrong call (DYNSUMMARY ... stopped=1: sweep38.sh's DYN38_STOP=1, the generator's bench_dyn.c
+STOPEXP; research/data/speed/search/earlystop) is judged as an aborted run; its JUDGE line ends "| stopped at call J, its
first wrong call (DYN38_STOP)". If no call of it is wrong by this judge, the stop rule erred: "VERDICT GENSIM-FAILED stop
rule ...", exit 2 (never a verdict; edge38.sh stops on it).
judge38.py --stoptab OUT - VECDIR EST: write the stop table bench_dyn.c's +STOPEXP reads (this judge's own expected results,
estimator cycles and memgeo, as parsed below), then exit 0."""
import glob
import os
import re
import sys


def main():
    a = sys.argv[1:]
    flip = memout = None
    if "--flip" in a:
        i = a.index("--flip"); flip = int(a[i + 1]); del a[i:i + 2]
    if "--memout" in a:
        i = a.index("--memout"); memout = a[i + 1]; del a[i:i + 2]
    stoptab = None
    if "--stoptab" in a:
        i = a.index("--stoptab"); stoptab = a[i + 1]; del a[i:i + 2]
    log, vd, estf = a
    exp = [None if x == "-" else int(x, 16) for x in open(os.path.join(vd, "vec.exp")).read().split()]
    estc = [int(m.group(1)) for m in re.finditer(
        r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$", open(estf).read(), re.M)]
    geo = [t.split(":") for t in open(os.path.join(vd, "memgeo")).read().strip().split(",") if t]
    md = os.path.join(vd, "mem")
    noexp = [(j, g[0]) for j in range(len(exp)) for g in geo
             if not os.path.exists(os.path.join(md, "exp_%d_%s.hex" % (j, g[0])))]
    lost = [(j, n) for j, n in noexp if not os.path.exists(os.path.join(md, "none_%d_%s.txt" % (j, n)))]
    if lost:
        print("JUDGE fclk_ps=? VERDICT ERROR: %d (call, array) pairs have neither an expected file nor a none-expected "
              "marker (first: call %d array %s: no %s/exp_%d_%s.hex, no none_%d_%s.txt)" % (
                  len(lost), lost[0][0], lost[0][1], md, lost[0][0], lost[0][1], lost[0][0], lost[0][1]))
        return 2
    hasin = os.path.isdir(md) and any(f.startswith("in_") for f in os.listdir(md))
    if stoptab is not None:   # bench_dyn.c's stop table: what a call is checked against, from the lines above
        with open(stoptab, "w") as f:
            if len(estc) != len(exp) or any(len(g) != 3 for g in geo):
                f.write("stop38 off (%d expected results, %d estimator cycle counts, memgeo %s)\n" % (len(exp), len(estc), geo))
                return 0
            f.write("stop38 calls %d geo %d memdir %s\n" % (len(exp), len(geo), os.path.join(vd, "mem")))
            for name, size, ew in geo:
                f.write("geo %s %d %d\n" % (name, int(size), int(ew)))
            for j, (e, c) in enumerate(zip(exp, estc)):
                f.write("call %d %s %d\n" % (j, "-" if e is None else "%08x" % (e & 0xFFFFFFFF), c))
        return 0
    txt = open(log, errors="replace").read()
    summ = re.search(r"DYNSUMMARY calls=(\d+) hang=(\d+) echo_bad=(\d+) fclk_ps=(\d+) t_end=\d+ aborted=(\d) ran=(\d+)", txt)
    period = re.search(r"fclk_ps=(\d+)", txt)
    period = period.group(1) if period else "?"
    bd = [m.group(0) for m in re.finditer(
        r"^(?:ERROR|WARNING): .*\$(?:readmemh|writememh)(?:: Unable to open|\(.*\): (?:Not enough|Too many) words).*$",
        txt, re.M) if "Unable to open" in m.group(0) or "dyn38_mem.v" in m.group(0)]
    if bd:
        print("JUDGE fclk_ps=%s VERDICT ERROR: memory backdoor (%d messages): %s" % (period, len(bd), bd[0][:300]))
        return 2
    if "PLUMBING FAILED" in txt or not summ:
        why = "PLUMBING FAILED" if "PLUMBING FAILED" in txt else "no DYNSUMMARY (the run did not finish)"
        print("JUDGE fclk_ps=%s VERDICT ERROR: %s" % (period, why))
        return 2
    aborted = summ.group(5) == "1"
    stopped = re.search(r"^DYNSUMMARY .* stopped=1", txt, re.M) is not None
    # an x / X / z / Z value (the GLS's unknown) in result, cycles or status is read, and makes that call wrong (below); a
    # DYNRES line that still does not parse is refused, never skipped (fail closed; dynfair 12-23: cycles=X / result X at
    # P/2 gave "0 calls run" ERROR on f22a/2, f22b/112, 250, 274, 294, f22c/437)
    rows = re.findall(r"DYNRES call=(\d+) fclk_ps=(\d+) args=(\S+) result=([0-9a-fA-FxXzZ]+) cycles=(\d+|[xXzZ]+) "
                      r"status=([0-9a-fA-FxXzZ]+) echo=(\S+) (DONE|HANG)", txt)
    if len(rows) != len(re.findall(r"DYNRES call=", txt)):
        print("JUDGE fclk_ps=%s VERDICT ERROR: %d DYNRES lines, %d of them readable" % (
            period, len(re.findall(r"DYNRES call=", txt)), len(rows)))
        return 2
    if len(estc) != len(exp) or (len(rows) != len(exp) and not aborted):
        print("JUDGE fclk_ps=%s VERDICT ERROR: %d calls run, %d expected results, %d estimator cycle counts" % (
            period, len(rows), len(exp), len(estc)))
        return 2
    nres = ncyc = nhang = necho = ncoll = narr = 0
    bad = []
    for j, (c, p, args, res, cyc, st, echo, dn) in enumerate(rows):
        e = exp[j]
        if flip == j and e is not None:
            e ^= 0x5A5A5A5A
        r = None if re.search(r"[xXzZ]", res[-8:]) else int(res[-8:], 16)
        cx, cyc = cyc, cyc if cyc.isdigit() else "-1"   # an unknown cycle count (X) never equals the estimator's
        why = []
        if dn != "DONE":
            nhang += 1; why.append("HANG")
        if echo != "ok":
            necho += 1; why.append("ECHO")
        if dn == "DONE" and e is not None and r != e:
            nres += 1; why.append("result %s, C %08x" % (res[-8:], e))
        if dn == "DONE" and int(cyc) != estc[j]:
            ncyc += 1; why.append("cycles %s, estimator %d" % (cx, estc[j]))
        if geo and (re.search(r"[xXzZ]", st) or (int(st, 16) >> 8) & 1):
            ncoll += 1; why.append("COLLISION (status %s)" % st)
        if dn == "DONE" and geo:
            first = True
            for name, size, ew in geo:
                ef = os.path.join(vd, "mem", "exp_%d_%s.hex" % (j, name))
                if not os.path.exists(ef):
                    continue
                want = [int(x, 16) for x in open(ef).read().split()]
                if flip == j and exp[j] is None and first and want:
                    want[0] ^= 0x5A5A5A5A
                first = False
                got = [0] * len(want)
                ok = True
                past = []
                for k in range((int(ew) + 15) // 16):
                    of = os.path.join(memout or ".", "out_%d_%s_%d.hex" % (j, name, k))
                    if not os.path.exists(of):
                        ok = False; break
                    wall = [l.strip() for l in open(of) if l.strip() and not l.startswith("//")]
                    ws = wall[:len(want)]
                    if hasin:   # the words past the array: what fill loaded (exp38.py's canary), all 18 bits
                        inf = os.path.join(md, "in_%d_%s_%d.hex" % (j, name, k))
                        if not os.path.exists(inf):
                            print("JUDGE fclk_ps=%s VERDICT ERROR: %s has in_ files but not %s" % (period, md, inf))
                            return 2
                        lw = [int(x, 16) & 0x3FFFF for x in open(inf).read().split()]
                        if int(size) < len(lw) and not any(lw[int(size):]):
                            print("JUDGE fclk_ps=%s VERDICT ERROR: %s carries no read-back canary past the array "
                                  "(an exp38.py before audit T272 A3)" % (period, inf))
                            return 2
                        for i in range(int(size), len(lw)):
                            x = wall[i].lower() if i < len(wall) else "x"
                            if "x" in x or "z" in x or int(x, 16) & 0x3FFFF != lw[i]:
                                past.append((k, i, x, lw[i]))
                    for i, x in enumerate(ws):
                        if got[i] is None or "x" in x.lower() or "z" in x.lower():
                            got[i] = None
                        else:
                            got[i] |= (int(x, 16) & 0xFFFF) << (16 * k)
                    if len(ws) < len(want):
                        ok = False
                mask = (1 << int(ew)) - 1
                nd = [i for i in range(len(want)) if got[i] is None or got[i] != (want[i] & mask)] if ok else list(range(len(want)))
                if nd:
                    narr += 1
                    i0 = nd[0]
                    why.append("array %s: %d of %d elements differ (first [%d] %s, C %08x)" % (
                        name, len(nd), len(want), i0, "x" if not ok or got[i0] is None else "%08x" % got[i0], want[i0] & mask))
                if past and ok:
                    narr += 0 if nd else 1
                    why.append("array %s: %d words past the array differ from what fill loaded (first slice %d [%d] %s, "
                               "loaded %05x)" % (name, len(past), past[0][0], past[0][1], past[0][2], past[0][3]))
        if why:
            bad.append("  call %d args=%s: %s" % (j, args, "; ".join(why)))
    nrun = len(rows)
    ok = nrun - len(bad)
    v = "PASS" if not bad and nrun == len(exp) else "FAIL"
    if stopped and (not bad or not bad[-1].startswith("  call %d " % (nrun - 1))):
        print("JUDGE fclk_ps=%s VERDICT GENSIM-FAILED stop rule: the host stopped the run after call %d, which this judge "
              "does not find wrong (%d wrong of %d run)" % (period, nrun - 1, len(bad), nrun))
        return 2
    print("JUDGE fclk_ps=%s calls=%d right=%d wrong_result=%d wrong_cycles=%d hang=%d echo_bad=%d collision=%d "
          "wrong_array=%d ran=%d aborted=%d VERDICT %s%s%s" % (
              period, len(exp), ok, nres, ncyc, nhang, necho, ncoll, narr, nrun, int(aborted), v,
              " (--flip %d)" % flip if flip is not None else "",
              " | stopped at call %d, its first wrong call (DYN38_STOP)" % (nrun - 1) if stopped else ""))
    for b in bad:
        print(b)
    for j, n in noexp:   # exp38.py's none-expected markers: not compared, said so
        print("  none expected: call %d array %s: %s" % (j, n, open(os.path.join(md, "none_%d_%s.txt" % (j, n))).read().strip()[:200]))
    return 0 if v == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
