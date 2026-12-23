#!/usr/bin/env python3
"""check_lat.py RUN_LOG EXPFILE -- is the bench's own latency count right? (helper benchclk, 2026-12-23)

Per batch of a FIXED-mode bench run (BENCHRES lines, and the KWIN lines of cells/gls/ps/gen_kwin_mon.py's monitor):
  (v) the verdict's own conditions: completed == n, mism_st == 2 (hold_valid, runs agreed, no hold_fallback),
      odata == EXPFILE's line (derived from the C: kernels/K/vec.exp);
  (a) latmax - latmin <= 1 cycle: the two runs of one vector run the same operands, so their kernel windows agree to
      well under a bench period (twoloops s1: < 1 ns) and the counts may differ only by the synchroniser's phase;
  (b) latmin x fclk_ps >= the batch's shortest kernel window: the bench's count runs from S_ISSUE to the synchronised
      completion, so it cannot be shorter than the request -> done window it brackets;
  (c) latmax x fclk_ps <= the batch's longest kernel window + 8 bench periods (issue, async latch, two 2-flop
      synchronisers: 3-5 periods on every clean batch seen).
The 64-cycle drop of kwin_hr/1 (batch 2: latmin 54 x 12 ns = 648 ns against a 1368794 ps window) fails (a) and (b).
Prints one line: CHECK PASS n/n | CHECK FAIL k/n bad=<batch:reason,...>"""
import re, sys
log, expf = sys.argv[1], sys.argv[2]
exp = [l.split()[0].lower() for l in open(expf) if l.strip()]
pend, rows = [], []
for l in open(log, errors="replace"):
    if l.startswith("KWIN "):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "win" in d: pend.append(int(d["win"]))
    elif l.startswith("BENCHRES "):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); rows.append((d, pend)); pend = []
bad = []
for d, w in rows:
    j = int(d["batch"]); why = []
    if d.get("completed") != d.get("n") or d.get("mism_st") != "2" or j >= len(exp) or d.get("odata", "").lower() != exp[j]:
        why.append("verdict")
    try:
        p, lo, hi = int(d["fclk_ps"]), int(d["latmin"]), int(d["latmax"])
    except (KeyError, ValueError):
        bad.append("%d:unreadable" % j); continue
    if len(w) != int(d.get("n", "0")):
        why.append("windows=%d" % len(w))
    if hi - lo > 1:
        why.append("spread=%d" % (hi - lo))
    if w and lo * p < min(w):
        why.append("latmin_short(%dx%d<%d)" % (lo, p, min(w)))
    if w and hi * p > max(w) + 8 * p:
        why.append("latmax_long")
    if why: bad.append("%d:%s" % (j, "+".join(why)))
n = len(exp); ok = len(rows) == n and not bad
print("CHECK %s %d/%d%s" % ("PASS" if ok else "FAIL", n - len(bad) if len(rows) == n else len(rows) - len(bad), n,
                             (" bad=" + ",".join(bad)) if bad else ("" if len(rows) == n else " batches=%d" % len(rows))))
