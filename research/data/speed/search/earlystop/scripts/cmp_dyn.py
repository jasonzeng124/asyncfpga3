#!/usr/bin/env python3
"""cmp_dyn.py STOP_OUT FULL_OUT [FARM_SWEEP_SORTED] -- edge38.sh's OUT with DYN38_STOP=1 (stop) against DYN38_STOP=0 (full).
SAME requires: edge.txt identical but field 16 (sim_wall_s); the same (period, META) row set; per row the verdict word and
calls identical; every PASS row's columns 3-12, log, .judge and array dumps byte-identical; every FAIL row's stopped log a
prefix of the full log (DYNRES lines), its .judge's wrong-call lines a prefix of the full .judge's (so the first wrong call
is the same), and its JUDGE line ending in the stop text only if it was stopped. Prints simulated time (DYNSUMMARY t_end,
ps) and the rows' wall_s, both arms."""
import os, re, sys, filecmp
S, F = sys.argv[1], sys.argv[2]
def rows(d):
    r = {}
    for l in open(os.path.join(d, "sweep", "sweep.tsv")):
        f = l.rstrip("\n").split("\t"); r[(int(f[0]), int(f[1]))] = f
    return r
def dyn(p):
    return [l for l in open(p, errors="replace").read().splitlines() if l.startswith("DYNRES ")]
def tend(p):
    m = re.search(r"^DYNSUMMARY .* t_end=(\d+)", open(p, errors="replace").read(), re.M)
    return int(m.group(1)) if m else 0
bad = []
es, ef = [open(os.path.join(d, "edge.txt")).read().splitlines() for d in (S, F)]
rs_, rf_ = es[-1].split("\t"), ef[-1].split("\t")
if es[0] != ef[0] or rs_[:15] + rs_[16:] != rf_[:15] + rf_[16:]:
    bad.append("edge.txt differs: %s | %s" % (es[-1], ef[-1]))
rs, rf = rows(S), rows(F)
if set(rs) != set(rf):
    bad.append("row sets differ: stop-only %s full-only %s" % (sorted(set(rs) - set(rf)), sorted(set(rf) - set(rs))))
nst = npass = nfail = 0; ts = tf = ws = wf = 0
for k in sorted(set(rs) & set(rf)):
    a, b = rs[k], rf[k]; n = "p%d_m%d" % k
    la, lb = os.path.join(S, "sweep", n + ".log"), os.path.join(F, "sweep", n + ".log")
    ja, jb = [open(os.path.join(d, "sweep", n + ".judge")).read().splitlines() for d in (S, F)]
    ts += tend(la); tf += tend(lb); ws += int(a[12]); wf += int(b[12])
    if a[2] != b[2] or a[3] != b[3]:
        bad.append("%s: verdict/calls %s/%s vs %s/%s" % (n, a[2], a[3], b[2], b[3])); continue
    stopped = "stopped=1" in open(la, errors="replace").read()
    if a[2] == "PASS":
        npass += 1
        if a[2:12] != b[2:12] or not filecmp.cmp(la, lb, shallow=False) or ja != jb or stopped:
            bad.append("%s: PASS row / log / judge differ" % n)
        ma, mb = os.path.join(S, "sweep", "mem_" + n), os.path.join(F, "sweep", "mem_" + n)
        dc = filecmp.dircmp(ma, mb)
        if dc.left_only or dc.right_only or filecmp.cmpfiles(ma, mb, dc.common_files, shallow=False)[1]:
            bad.append("%s: array dumps differ" % n)
        continue
    nfail += 1; nst += stopped
    da, db = dyn(la), dyn(lb)
    if da != db[:len(da)]:
        bad.append("%s: stopped DYNRES lines not a prefix of the full log's" % n)
    wa, wb = [x for x in ja[1:] if x.startswith("  call ")], [x for x in jb[1:] if x.startswith("  call ")]
    if wa != wb[:len(wa)] or not wa:
        bad.append("%s: wrong-call lines not a prefix (stop %d, full %d)" % (n, len(wa), len(wb)))
    if stopped != ("| stopped at call" in ja[0]):
        bad.append("%s: stop text / DYNSUMMARY disagree" % n)
    if not stopped and (a[2:12] != b[2:12] or ja != jb):
        bad.append("%s: an unstopped FAIL row differs" % n)
    print("  %s FAIL %s: stop ran %s right %s | full ran %s right %s | sim %d vs %d ps | first wrong: %s" % (
        n, "stopped" if stopped else "not stopped (host ended it at a HANG, or no wrong call before the end)",
        a[11], a[4], b[11], b[4], tend(la), tend(lb), (wa[0] if wa else "-")[:90]))
print("rows %d (PASS %d, FAIL %d, of which stopped %d); simulated time stop %.3e ps / full %.3e ps (%.1f %% saved); "
      "rows' wall_s stop %d / full %d" % (len(rs), npass, nfail, nst, ts, tf, 100.0 * (tf - ts) / tf if tf else 0, ws, wf))
if len(sys.argv) > 3:   # the farm's (or a reference's) sweep_sorted.tsv: columns 1-12 against the FULL arm, verdict+calls against stop
    fr = {}
    for l in open(sys.argv[3]):
        f = l.rstrip("\n").split("\t"); fr[(int(f[0]), int(f[1]))] = f
    d12 = [k for k in fr if k in rf and fr[k][:12] != rf[k][:12]]
    print("reference rows %d: row set %s; full arm cols 1-12 differ on %d; stop arm verdict+calls differ on %d" % (
        len(fr), "SAME" if set(fr) == set(rf) else "DIFFERS", len(d12),
        sum(1 for k in fr if k in rs and fr[k][2:4] != rs[k][2:4])))
print("VERDICT", "SAME" if not bad else "DIFFERS")
for b in bad: print("  " + b)
