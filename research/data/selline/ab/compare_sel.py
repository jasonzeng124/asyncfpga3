#!/usr/bin/env python3
"""compare_sel.py --arm GLOB --control GLOB [--rows FILE] [--tsv OUT] -- the selline A/B's decision (helper selline's
PREDICTION.txt sec. D, written 2026-12-23T20:06:27Z before any routed result).  NOT filed with anything; read-only.
Each GLOB matches result.txt files of v34_build.sh tasks (the control: the v34 refresh; the arm: research/data/v34sel's,
whose lines carry selab=1).  A line is keyed by (kernel, form, seed); --rows (research/data/v34sel/tasks_v34.txt) lists the
keys the A/B must have: a key with no result on either side makes the decision INCOMPLETE (fail closed).
Per route, fail closed (collect_v34.py's CLEAN re-derivation): CLEAN = status=PASS, clean=CLEAN, so_slow and so_fast both
CLEAN(...), rj=CLEAN with rj_code = rule_code, verdict_smax and verdict_meas PASS with kwin_*_status ok, nextpnr
e5015ac1c00ecc25, code_dirty=0, flow_dirty=0.  EQUIVALENT = the suite part says bits=EQUIVALENT and both kernel-window runs
PASS.  Speed = kwin_smax_ps (the kernel window at SLOW_MAX, kernel only).
DECISION (all over the A/B's rows): LAND if every arm route is EQUIVALENT, the arm's CLEAN fraction is not below the
control's by more than 5 points, the geomean over kernel-forms of (arm seed mean / control seed mean) kwin_smax is <= 1.03
(over all, AND over all but if_loop_3: one kernel at ~0.25 would otherwise hide a cost on every symmetric mux),
no kernel-form has that ratio > 1.10 with the arm's fastest seed slower than the control's slowest, and if_loop_3 (any form)
is <= 0.5; else NO-LAND with the failed clauses.  Area (k_lut of area=) is reported, never gated."""
import argparse, glob, math, re, statistics as st, sys
from collections import defaultdict

ap = argparse.ArgumentParser()
ap.add_argument("--arm", required=True)
ap.add_argument("--control", required=True)
ap.add_argument("--rows", default=None)
ap.add_argument("--tsv", default=None)
a = ap.parse_args()


def parse(path):
    try:
        line = open(path, errors="replace").readline().rstrip("\n")
    except OSError:
        return None
    head, _, suite = line.partition(" || suite: ")
    d = dict(t.split("=", 1) for t in head.split() if "=" in t)
    d["_suite"], d["_path"] = suite, path
    return d


def vok(v):
    """a kernel-window verdict that passed: 'PASS' or v34_build.sh's 'PASS_<n>/<n>' (every call; main 2026-12-24: the
    first collect of selab1a_l read every farm route as neither CLEAN nor EQUIVALENT because this said == "PASS")"""
    m = re.fullmatch(r"PASS_(\d+)/(\d+)", v or "")
    return v == "PASS" or bool(m and m.group(1) == m.group(2) and int(m.group(1)) > 0)


def clean(d):
    return (d.get("status") == "PASS" and d.get("clean") == "CLEAN" and d.get("so_slow", "").startswith("CLEAN(")
            and d.get("so_fast", "").startswith("CLEAN(") and d.get("rj") == "CLEAN" and d.get("rj_code")
            and d.get("rj_code") == d.get("rule_code") and vok(d.get("verdict_smax")) and vok(d.get("verdict_meas"))
            and d.get("kwin_smax_status") == "ok" and d.get("kwin_meas_status") == "ok"
            and d.get("nextpnr", "").startswith("e5015ac1c00ecc25") and d.get("code_dirty") == "0" and d.get("flow_dirty") == "0")


def equiv(d):
    return "bits=EQUIVALENT" in d.get("_suite", "") and vok(d.get("verdict_smax")) and vok(d.get("verdict_meas"))


def kwin(d):
    v = d.get("kwin_smax_ps", "")
    return int(v) if v.isdigit() and d.get("kwin_smax_status") == "ok" else None


def klut(d):
    for t in d.get("area", "").split(","):
        if t.startswith("k_lut:") and t[6:].isdigit():
            return int(t[6:])
    return None


def load(g, want_sel):
    out, bad = {}, []
    for p in sorted(glob.glob(g, recursive=True)):
        d = parse(p)
        if not d or "kernel" not in d:
            continue
        if ("selab" in d) != want_sel:
            bad.append(p); continue
        k = (d["kernel"], d.get("form", "x2"), d.get("seed", "?"))
        if k in out:
            print("compare_sel: two results for %s: %s, %s (fail closed: the later is ignored)" % (k, out[k]["_path"], p))
            continue
        out[k] = d
    return out, bad


A, abad = load(a.arm, True)
C, cbad = load(a.control, False)
for p in abad:
    print("compare_sel: %s is not an arm line (no selab=1): ignored" % p)
for p in cbad:
    print("compare_sel: %s carries selab=1 but was given as control: ignored" % p)
keys = set(A) | set(C)
if a.rows:
    keys = set()
    for l in open(a.rows):
        if l.startswith("#") or not l.strip():
            continue
        n, k, s, f = l.split("\t")[:4]
        keys.add((k, f, s))
missing = sorted(k for k in keys if k not in A or k not in C)
pairs = sorted(k for k in keys if k in A and k in C)
fails = []
noneq = [k for k in pairs if not equiv(A[k])]
if noneq:
    fails.append("arm not EQUIVALENT on %d route(s): %s" % (len(noneq), noneq[:6]))
ca = sum(clean(A[k]) for k in pairs); cc = sum(clean(C[k]) for k in pairs)
fa = 100.0 * ca / len(pairs) if pairs else 0.0; fc = 100.0 * cc / len(pairs) if pairs else 0.0
if fa < fc - 5:
    fails.append("CLEAN fraction arm %.1f%% < control %.1f%% - 5" % (fa, fc))
byf = defaultdict(list)
for k in pairs:
    byf[k[:2]].append(k)
rows, logs = [], []
for kf in sorted(byf):
    ks = byf[kf]
    xa = [kwin(A[k]) for k in ks]; xc = [kwin(C[k]) for k in ks]
    if any(v is None for v in xa + xc):
        fails.append("%s %s: a route has no whole kernel window (kwin_smax_status != ok)" % kf)
        continue
    r = st.mean(xa) / st.mean(xc)
    la = [klut(A[k]) for k in ks]; lc = [klut(C[k]) for k in ks]
    ar = (st.mean(la) / st.mean(lc)) if all(v for v in la + lc) else None
    rows.append((kf, len(ks), r, min(xa), max(xa), min(xc), max(xc), ar,
                 sum(clean(A[k]) for k in ks), sum(clean(C[k]) for k in ks)))
    logs.append(math.log(r))
    if r > 1.10 and min(xa) > max(xc):
        fails.append("%s %s: kwin ratio %.3f > 1.10, arm's fastest seed %d > control's slowest %d" % (kf + (r, min(xa), max(xc))))
    if kf[0] == "if_loop_3" and r > 0.5:
        fails.append("if_loop_3 %s: kwin ratio %.3f > 0.5 (read its rows first: the cheap leg is sized by something else)" % (kf[1], r))
gm = math.exp(st.mean(logs)) if logs else float("nan")
# the geomean clause WITHOUT if_loop_3 too (stricter than PREDICTION sec. D's wording; fixed at drafting, before any A/B
# result): one kernel at ~0.25 moves a 16-kernel geomean by ~8 % and would hide a cost on every symmetric mux
lx = [math.log(x[2]) for x in rows if x[0][0] != "if_loop_3"]
gx = math.exp(st.mean(lx)) if lx else float("nan")
if not logs or gm > 1.03:
    fails.append("geomean kwin ratio %.4f > 1.03 (or none)" % gm)
if not lx or gx > 1.03:
    fails.append("geomean kwin ratio without if_loop_3 %.4f > 1.03 (or none)" % gx)
if a.tsv:
    with open(a.tsv, "w") as f:
        f.write("kernel\tform\tseeds\tkwin_ratio\tarm_min\tarm_max\tctl_min\tctl_max\tklut_ratio\tclean_arm\tclean_ctl\n")
        for kf, n, r, a0, a1, c0, c1, ar, xa, xc in rows:
            f.write("%s\t%s\t%d\t%.4f\t%d\t%d\t%d\t%d\t%s\t%d\t%d\n" % (kf[0], kf[1], n, r, a0, a1, c0, c1,
                                                                    "%.4f" % ar if ar else "NA", xa, xc))
ars = [x[7] for x in rows if x[7]]
print("compare_sel: %d pairs, %d keys missing a side; CLEAN arm %d/%d (%.1f%%) control %d/%d (%.1f%%); kernel-forms %d, geomean kwin "
      "ratio %.4f (without if_loop_3 %.4f), median %.4f; k_lut ratio median %s" % (len(pairs), len(missing), ca, len(pairs), fa, cc,
      len(pairs), fc, len(rows), gm, gx,
      st.median([x[2] for x in rows]) if rows else float("nan"), "%.4f" % st.median(ars) if ars else "NA"))
if missing:
    print("DECISION: INCOMPLETE (%d key(s) without both results, e.g. %s)" % (len(missing), missing[:6]))
    sys.exit(2)
print("DECISION: %s" % ("LAND" if not fails else "NO-LAND: " + "; ".join(fails)))
sys.exit(0 if not fails else 1)
