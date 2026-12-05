#!/usr/bin/env python3
"""judge.py RUN_LOG EXP EST [--flip J] -- judge one dynsil run (research/tools/dynsil/gen_host.py's DYNRES lines).

  EXP   expected results, one 8-digit hex word per call (research/tools/dynsil/oracle.sh: the kernel's C);
  EST   research/tools/suite/dynamatic_est.py's output for the same vector file: its "call ... cycles N ... ok" lines
        give each call's cycle count (dyn_vsim.py checks the exported Verilog against exactly these, zero-delay);
        or "law:A" -- expected cycles = the C's result + A, for vectors outside the estimator's input domain (it applies
        cells/hw/gen_bench.py's DOMAIN_RESTRICTIONS: collatz's n is masked to 16 bits). For collatz A = 2 is the
        estimator's own fit on the suite vectors (cycles = 2.00 + 1.000 x loop-header executions, worst residual 0.00;
        the C's result is the iteration count), so the expectation is still the C's, not a run's.
A call is right iff it is DONE, its echo is ok, its result equals the C's (masked to the result width, 32 bits) and
its cycle count equals the estimator's. PASS iff every call of EXP ran and is right.
--flip J: the negative control on the judge itself -- call J's expected result is XORed with 0x5a5a5a5a before the
comparison, so a judge that works must FAIL that call (and only that call, on a run that otherwise passes).
Prints one JUDGE line (and one line per wrong call); exit 0 PASS, 1 FAIL, 2 the run is not judgeable (no DYNSUMMARY,
plumbing failed, or a different number of calls).
"""
import re
import sys


def main():
    a = sys.argv[1:]
    flip = None
    if "--flip" in a:
        i = a.index("--flip")
        flip = int(a[i + 1])
        del a[i:i + 2]
    log, expf, estf = a
    exp = [int(x, 16) for x in open(expf).read().split()]
    if estf.startswith("law:"):
        estc = [x + int(estf[4:]) for x in exp]
    else:
        estc = [int(m.group(1)) for m in re.finditer(
            r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$", open(estf).read(), re.M)]
    txt = open(log, errors="replace").read()
    summ = re.search(r"DYNSUMMARY calls=(\d+) hang=(\d+) echo_bad=(\d+) fclk_ps=(\d+)", txt)
    period = re.search(r"fclk_ps=(\d+)", txt)
    period = period.group(1) if period else "?"
    if "PLUMBING FAILED" in txt or not summ:
        why = "PLUMBING FAILED" if "PLUMBING FAILED" in txt else "no DYNSUMMARY (the run did not finish)"
        print("JUDGE fclk_ps=%s VERDICT ERROR: %s" % (period, why))
        return 2
    rows = re.findall(r"DYNRES call=(\d+) fclk_ps=(\d+) args=(\S+) result=([0-9a-fx]+) cycles=(\d+) status=(\S+) "
                      r"echo=(\S+) (DONE|HANG)", txt)
    if len(rows) != len(exp) or len(estc) != len(exp):
        print("JUDGE fclk_ps=%s VERDICT ERROR: %d calls run, %d expected results, %d estimator cycle counts" % (
            period, len(rows), len(exp), len(estc)))
        return 2
    nres = ncyc = nhang = necho = 0
    bad = []
    for j, (c, p, args, res, cyc, st, echo, dn) in enumerate(rows):
        e = exp[j] ^ (0x5A5A5A5A if flip == j else 0)
        r = int(res[-8:], 16) if "x" not in res[-8:] else None
        why = []
        if dn != "DONE":
            nhang += 1
            why.append("HANG")
        if echo != "ok":
            necho += 1
            why.append("ECHO")
        if dn == "DONE" and r != e:
            nres += 1
            why.append("result %s, C %08x" % (res[-8:], e))
        if dn == "DONE" and int(cyc) != estc[j]:
            ncyc += 1
            why.append("cycles %s, estimator %d" % (cyc, estc[j]))
        if why:
            bad.append("  call %d args=%s: %s" % (j, args, "; ".join(why)))
    ok = len(rows) - len(bad)
    v = "PASS" if not bad else "FAIL"
    print("JUDGE fclk_ps=%s calls=%d right=%d wrong_result=%d wrong_cycles=%d hang=%d echo_bad=%d VERDICT %s%s" % (
        period, len(rows), ok, nres, ncyc, nhang, necho, v, " (--flip %d)" % flip if flip is not None else ""))
    for b in bad:
        print(b)
    return 0 if v == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
