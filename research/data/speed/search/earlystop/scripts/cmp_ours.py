#!/usr/bin/env python3
"""cmp_ours.py STOP_DIR FULL_DIR [ROOT_STOP ROOT_FULL] -- two ours_run.sh judges of one rung (GATE_STOP_FIRST=1 vs a full
run). SAME requires: the same verdict word; a PASS: verdict.txt, run.log and benchres.txt byte-identical, and no BENCHSTOP;
a FAIL: the stopped run.log, less its last three lines (BENCHSTOP, BENCHSUMMARY, $finish), a prefix of the full run.log,
the stop batch a failing batch of the full run (its BENCHRES line identical), and the verdict line ending in the stop text.
ROOT_*: tree roots to normalise in run.log (the bench prints its source path), when the two runs come from two trees.
Prints the generator's own run line (events, simulated ps, CPU s) and the judge's wall / user / sys, both runs."""
import re, sys
S, F = sys.argv[1], sys.argv[2]
roots = sys.argv[3:5] if len(sys.argv) > 4 else None
def rd(d, f):
    t = open("%s/%s" % (d, f), errors="replace").read()
    if roots and f == "run.log":
        t = t.replace(roots[0] if d == S else roots[1], "<ROOT>")
    return t
vs, vf = rd(S, "verdict.txt").strip(), rd(F, "verdict.txt").strip()
ls, lf = rd(S, "run.log"), rd(F, "run.log")
bad = []
ws, wf = vs.split(" ")[0], vf.split(" ")[0]
if ws != wf: bad.append("verdict word %s vs %s" % (ws, wf))
st = re.search(r"^BENCHSTOP batch=(\d+)", ls, re.M)
if wf == "PASS":
    if vs != vf or ls != lf or rd(S, "benchres.txt") != rd(F, "benchres.txt") or st: bad.append("PASS run not byte-identical")
else:
    if st:
        L = ls.splitlines(True)
        if not (L[-3].startswith("BENCHSTOP ") and L[-2].startswith("BENCHSUMMARY ") and "$finish called" in L[-1]):
            bad.append("stopped run.log does not end BENCHSTOP / BENCHSUMMARY / $finish")
        pre = "".join(L[:-3])
        if not lf.startswith(pre): bad.append("stopped run.log is not a prefix of the full run.log")
        j = int(st.group(1))
        bs = re.search(r"^BENCHRES batch=%d .*$" % j, ls, re.M); bf = re.search(r"^BENCHRES batch=%d .*$" % j, lf, re.M)
        if not bs or not bf or bs.group(0) != bf.group(0): bad.append("stop batch %d's BENCHRES differs" % j)
        if "| stopped at batch %d, its first failing batch (GATE_STOP_FIRST)" % j not in vs: bad.append("no stop text")
    elif vs != vf or ls != lf:
        bad.append("an unstopped FAIL differs")
def sim(d):
    try: return open("%s/sim.txt" % d).read().strip()
    except OSError: return "-"
print("stop: %s\n  %s | judge wall/user/sys %s" % (vs[:200], sim(S), open(S + "/time.txt").read().strip()))
print("full: %s\n  %s | judge wall/user/sys %s" % (vf[:200], sim(F), open(F + "/time.txt").read().strip()))
print("VERDICT", "SAME" if not bad else "DIFFERS", "; ".join(bad))
