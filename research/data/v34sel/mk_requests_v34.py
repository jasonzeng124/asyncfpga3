#!/usr/bin/env python3
"""mk_requests_v34.py [--wave 1|2] [--rows N,N,...] [--name PREFIX] [--out DIR] [--cost FILE] [--factor LO,MID,HI]
-- the refresh's farm requests (research/data/v34sel/README.md sec. 4), NOT filed: one file per (wave part, memory, time class),
each "exec bash research/data/v34sel/arm.sh" with ROWS = its tasks_v34.txt lines (task i = the i-th).
  wave 1: split into the PICK part (seed 1 of every form of a several-form kernel: these decide the pick, so they go first)
          and the SINGLE part (seeds 1-4 of the one-form kernels: table rows, they gate nothing);
  wave 2: --rows = collect_v34.py --wave2's rows (the picked forms' seeds 2-5).
Sizing (research/cluster/README.md; the house rule: time = about 3x the longest farm run of the same tasks, at most 720 min;
at most 240 tasks per request):
  - history H per (kernel, form) = farm BUILD tasks on the in-place sizer's nextpnr (a18 / a21) in research/data/v34sel/hist/
    hist_a18a21.tsv (mk_hist.py): the form's own tasks; for a one-form kernel's x2 also its suite_x4.sh step tasks (= x2);
    for a form with no task of its own, the kernel's step tasks (the SUM over its forms: an upper bound) for the limit and
    step / n_forms for the cost; nothing at all: a per-form default (DEFAULT below).  TIMEOUT rows count at their limit.
  - time limit = 3 x max(H) x the corner sizer's mean slowdown (--factor's MID, from the start-tests), on a 15-min
    grid, at least 60, at most 720; rows are grouped into requests by class (<= 240, <= 480, 720);
  - u8 (x8) rows in their own requests, 32G; the rest 16G; cores 2.
  - a row whose limit is the 720 cap is a resume candidate: v34_build.sh keeps its sizer state on $SHARED, and the resume
    part (the same body and rows, a new name) is written beside each request as <name>_r1.sh (not filed; file it with the
    rows that came back without a result.txt).
--cost FILE: core-hours per request at the history's median x LO / median x MID / mean x HI (each capped at the limit), 2 cores."""
import argparse
import collections
import math
import os
import statistics as stt

ap = argparse.ArgumentParser()
ap.add_argument("--wave", default="1")
ap.add_argument("--rows", default=None)
ap.add_argument("--name", default=None)
ap.add_argument("--out", default=None)
ap.add_argument("--cost", default=None)
ap.add_argument("--factor", default="0.94,1.43,2.07")
ap.add_argument("--declare-rerun", action="store_true", help="with --rows and --name: a DECLARED rerun of those lines (they have a "
                "result.txt, e.g. FLOW-FAILED): the file sets V34_RERUN=1, so mk_kernel_table.sh passes collect_v34.py --rerun NAME")
a = ap.parse_args()
H = os.path.dirname(os.path.abspath(__file__))
OUT = a.out or os.path.join(H, "requests_NOT_FILED")
LO, MID, HI = (float(x) for x in a.factor.split(","))
DEFAULT = {"x2": 3600, "u4": 7200, "p8": 5400, "u8": 14400}
lines = collections.OrderedDict()
for l in open(os.path.join(H, "tasks_v34.txt")):
    if l.startswith("#") or not l.strip():
        continue
    n, k, s, f, w, e = l.rstrip("\n").split("\t")
    lines[n] = dict(n=n, kernel=k, seed=s, form=f, wave=w)
nforms = collections.Counter(d["kernel"] for d in lines.values() if d["seed"] == "1")
hist = collections.defaultdict(list)          # (kernel, form) -> [(secs, state)]
for l in open(os.path.join(H, "hist", "hist_a18a21.tsv")):
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel" or len(f) < 9:
        continue
    if not (f[3] == "COMPLETED" and f[4] == "0") and not f[3].startswith("TIMEOUT"):
        continue
    hist[(f[0], f[1])].append(int(f[2]))


def est(k, f):
    """(median, max, mean, source) seconds of one task of (k, f)"""
    own = list(hist.get((k, f), []))
    if f == "x2" and nforms[k] == 1:
        own += hist.get((k, "step"), [])
    if own:
        return stt.median(own), max(own), stt.mean(own), "own %d" % len(own)
    st = hist.get((k, "step"), [])
    if st:
        return stt.median(st) / nforms[k], max(st), stt.mean(st) / nforms[k], "step/%d of %d" % (nforms[k], len(st))
    return DEFAULT[f], DEFAULT[f], DEFAULT[f], "default"


def limit(mx):
    t = 3 * mx * MID / 60.0
    t = int(math.ceil(t / 15.0) * 15)
    return max(60, min(720, t))


def klass(t):
    return 240 if t <= 240 else (480 if t <= 480 else 720)


if a.declare_rerun:
    if not (a.rows and a.name):
        raise SystemExit("mk_requests_v34.py: --declare-rerun needs --rows and --name")
    rows = [r for r in a.rows.replace("\n", ",").split(",") if r]
    for r in rows:
        if r not in lines:
            raise SystemExit("mk_requests_v34.py: row %s is not a line of tasks_v34.txt" % r)
    parts = collections.OrderedDict([("", rows)])
    prefix = a.name
elif a.wave == "1":
    parts = collections.OrderedDict()
    for n, d in lines.items():
        if d["wave"] != "1":
            continue
        part = "p" if nforms[d["kernel"]] > 1 else "s"
        parts.setdefault(part, []).append(n)
    prefix = a.name or "v34w1"
else:
    if not a.rows:
        raise SystemExit("mk_requests_v34.py: --wave 2 needs --rows (collect_v34.py --wave2)")
    rows = [r for r in a.rows.replace("\n", ",").split(",") if r]
    for r in rows:
        if r not in lines:
            raise SystemExit("mk_requests_v34.py: row %s is not a wave-2 line of tasks_v34.txt" % r)
    parts = collections.OrderedDict([("", rows)])
    prefix = a.name or "v34w2"
os.makedirs(OUT, exist_ok=True)
reqs = []
for part, rows in parts.items():
    groups = collections.OrderedDict()
    for n in rows:
        d = lines[n]
        md, mx, mn, src = est(d["kernel"], d["form"])
        t = limit(mx)
        key = ("x8", 0) if d["form"] == "u8" else ("", klass(t))     # x8: one request (32G), whatever the class
        groups.setdefault(key, []).append((n, md, mx, t, src, mn))
    for (x8, cl), G in sorted(groups.items(), key=lambda kv: (kv[0][0] != "x8", -kv[0][1])):
        for i in range(0, len(G), 240):
            chunk = G[i:i + 240]
            tag = x8 or {240: "s", 480: "m", 720: "l"}[cl]
            name = "%s%s_%s%s" % (prefix, part, tag, "" if len(G) <= 240 else chr(ord("a") + i // 240))
            reqs.append((name, x8, cl, chunk))
FILED = "NOT FILED"
for name, x8, cl, chunk in reqs:
    mem = "32G" if x8 else "16G"
    t = max(c[3] for c in chunk)
    rows = ",".join(c[0] for c in chunk)
    kinds = collections.Counter(lines[c[0]]["form"] for c in chunk)
    body = """#!/bin/bash
#CLUSTER array=1-{N} cores=2 mem={MEM} time={T}
# {NAME} (research, {FILED}; drafted by helper v34flow 2026-12-23, arm by helper selline): the selline A/B ARM (research/data/v34sel/README.md; control: the v34 refresh, same lines):
# {N} tasks ({KINDS}), task i = line ROWS[i] of research/data/v34sel/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34sel/arm.sh (base checkout = v34_check rc 0; selline.patch committed in the task checkout), then v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34sel/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time {T} = 3 x the longest farm build of these (kernel, form)s x {MID} (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34sel/mk_requests_v34.py; hist/hist_a18a21.tsv).  {RESUME}
# READ: research/data/v34sel/compare_sel.py --rows research/data/v34sel/tasks_v34.txt against the v34 refresh's results of the same lines.
RQ={NAME}
ROWS="{ROWS}"
CTL_RULE_CODE=9e84d69e6af3
{RERUN}export RQ ROWS CTL_RULE_CODE
exec bash research/data/v34sel/arm.sh
""".format(N=len(chunk), MEM=mem, T=t, NAME=name, FILED=FILED, W=a.wave,
           PART={"p": " PICK part (seed 1 of every form of the several-form kernels)", "s": " SINGLE part (seeds 1-4 of the one-form kernels)",
                 "": " (the picked forms' seeds 2-5)"}.get(name[len(prefix):len(prefix) + 1] if a.wave == "1" else "", ""),
           KINDS=", ".join("%s %d" % kv for kv in sorted(kinds.items())), MID=MID, ROWS=rows,
           RERUN=("# DECLARED RERUN of these lines (V34_RERUN=1): its rows replace the earlier results of the same lines in collect_v34.py\n"
                  "V34_RERUN=1\n") if a.declare_rerun else "",
           RESUME=("Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; "
                   "%s_r1.sh (beside this file) resumes them." % name) if t >= 720 else "")
    open(os.path.join(OUT, name + ".sh"), "w").write(body)
    if t >= 720:
        r1 = body.replace("#CLUSTER array=1-%d " % len(chunk), "#CLUSTER array=@ROWS_WITHOUT_RESULT@ ", 1) \
                 .replace("RQ=%s\n" % name, "RQ=%s_r1\n" % name, 1) \
                 .replace("# %s (research, %s;" % (name, FILED), "# %s_r1 (RESUME PART of %s: file it with array= the task numbers of %s that "
                          "ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED "
                          "state of each line; collect_v34.py takes its row because the first had no result.txt) (research, %s;"
                          % (name, name, name, FILED), 1)
        open(os.path.join(OUT, name + "_r1.sh"), "w").write(r1)
if a.cost:
    with open(a.cost, "a") as fo:
        fo.write("# wave %s: per request, core-hours at 2 cores: low = sum(median H x %.2f), centre = sum(median H x %.2f), high = "
                 "sum(mean H x %.2f), each task capped at its limit; at_cap = tasks whose max H x MID reaches the limit\n" % (a.wave, LO, MID, HI))
        fo.write("request\ttasks\tmem\ttime\tlow\tcentre\thigh\tat_cap\n")
        tl = tc = th = 0
        for name, x8, cl, chunk in reqs:
            t = max(c[3] for c in chunk) * 60
            lo = sum(min(c[1] * LO, t) for c in chunk) * 2 / 3600
            ce = sum(min(c[1] * MID, t) for c in chunk) * 2 / 3600
            hi = sum(min(c[5] * HI, t) for c in chunk) * 2 / 3600
            cap = sum(1 for c in chunk if c[2] * MID >= t)
            tl, tc, th = tl + lo, tc + ce, th + hi
            fo.write("%s\t%d\t%s\t%d\t%.0f\t%.0f\t%.0f\t%d\n" % (name, len(chunk), "32G" if x8 else "16G", t // 60, lo, ce, hi, cap))
        fo.write("TOTAL wave %s\t%d\t-\t-\t%.0f\t%.0f\t%.0f\t-\n" % (a.wave, sum(len(r[3]) for r in reqs), tl, tc, th))
        fo.write("# per row: n kernel seed form median_s max_s limit_min source\n")
        for name, x8, cl, chunk in reqs:
            for c in chunk:
                d = lines[c[0]]
                fo.write("#  %s %s %s s%s %s %.0f %.0f %d %s\n" % (name, c[0], d["kernel"], d["seed"], d["form"], c[1], c[2], c[3], c[4]))
for name, x8, cl, chunk in reqs:
    print("%s\t%d tasks\t%s\ttime %d" % (name, len(chunk), "32G" if x8 else "16G", max(c[3] for c in chunk)))
