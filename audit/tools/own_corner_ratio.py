#!/usr/bin/env python3
"""own_corner_ratio.py (audit): one-corner Dynamatic ratios of a flow straight from the farm's raw result lines.

    python3 -I own_corner_ratio.py --commit CLUSTER_COMMIT --parts NAME[,NAME...] --t187 audit/t187/t187_summary.tsv
                                   --ref DYNAMATIC_REF_TSV [--seeds 1,2] [--exclude K,K]

Ours: every TASK/result.txt line of results/<part>/ at the given origin/claude/cluster commit (read with git show; a
later part supersedes an earlier one for the same kernel and seed). Kept: status=PASS, rule=clean, numeric P, P_slowmax
and P_meas (every other route printed with its reason). Kernel figure = median over kept routes (ns per iteration).
Dynamatic: the AUDIT's own STA (T187, audit/t187/t187_summary.tsv: mean over its 4 routes of the period at the P
convention = our flow column, at the measured band, at prjxray SLOW_MAX) x the simulated cycles per iteration from
research's dynamatic_ref.tsv ("x C simulated cycles per iteration"; only 'measured' rows).
Ratios per kernel and geometric means: flow column (both at the P convention), meas, SLOW_MAX; plus the 'headline'
ratio against nextpnr's period (npr_ns) for reference.
No research code imported.
"""
import argparse
import math
import re
import statistics as st
import subprocess
import sys

ap = argparse.ArgumentParser()
ap.add_argument("--commit", required=True)
ap.add_argument("--parts", required=True)
ap.add_argument("--t187", required=True)
ap.add_argument("--ref", required=True)
ap.add_argument("--seeds", default="")
ap.add_argument("--exclude", default="")
ap.add_argument("--repo", default="/tmp/bot/repo")
a = ap.parse_args()
git = lambda *c: subprocess.run(["git", "-C", a.repo] + list(c), capture_output=True, text=True).stdout

best = {}
for part in a.parts.split(","):
    base = "results/%s/" % part
    tasks = [t for t in git("ls-tree", "--name-only", a.commit, base).split() if t.rstrip("/").split("/")[-1].isdigit()]
    for t in sorted(tasks, key=lambda s: int(s.rstrip("/").split("/")[-1])):
        txt = git("show", "%s:%s/result.txt" % (a.commit, t.rstrip("/")))
        for l in txt.splitlines():
            w = l.split()
            if len(w) >= 3 and "status=" in l:
                best[(w[0], w[1])] = (l, part)
seeds = set(a.seeds.split(",")) if a.seeds else None
excl = set(a.exclude.split(",")) if a.exclude else set()
kept = {}
left = []
for (k, s), (l, part) in sorted(best.items()):
    kv = dict(re.findall(r"(\w+)=(\S+)", l))
    why = None
    if seeds and s not in seeds:
        why = "seed not counted"
    elif kv.get("status") != "PASS":
        why = "status=%s" % kv.get("status")
    elif kv.get("rule") != "clean":
        why = "rule=%s" % kv.get("rule")
    elif not all(kv.get(f, "").isdigit() for f in ("P", "P_slowmax", "P_meas")):
        why = "P=%s P_slowmax=%s P_meas=%s" % (kv.get("P"), kv.get("P_slowmax"), kv.get("P_meas"))
    if why:
        left.append("%s s%s (%s): %s" % (k, s, part, why))
        continue
    kept.setdefault(k, []).append((int(kv["P"]), int(kv["P_slowmax"]), int(kv["P_meas"]), s))

dyn = {}
for l in open(a.t187):
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        hdr = f; continue
    r = dict(zip(hdr, f))
    dyn[f[0]] = r
cyc = {}
for l in open(a.ref):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    m = re.search(r"x ([0-9.]+) simulated cycles per iteration", f[3]) if len(f) > 3 else None
    if m and f[2].startswith("measured"):
        cyc[f[0]] = float(m.group(1))

gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v))
cols = {"flow": [], "meas": [], "slowmax": [], "npr": []}
print("kernel\troutes\tours_P\tours_slowmax\tours_meas\tdyn_P\tdyn_meas\tdyn_slowmax\tr_flow\tr_meas\tr_slowmax")
nodyn = []
for k in sorted(kept):
    if k in excl:
        nodyn.append(k + " (excluded)"); continue
    if k not in dyn or k not in cyc:
        nodyn.append(k); continue
    v = kept[k]
    o = [st.median(x[i] for x in v) / 1000 for i in range(3)]
    c = cyc[k]
    d_flow, d_meas, d_sm, d_npr = (float(dyn[k][f]) * c for f in ("bandP_ns", "meas_ns", "xmax_ns", "npr_ns"))
    r = (o[0] / d_flow, o[2] / d_meas, o[1] / d_sm, o[0] / d_npr)
    for key, x in zip(("flow", "meas", "slowmax", "npr"), r):
        cols[key].append(x)
    print("%s\t%d\t%.3f\t%.3f\t%.3f\t%.3f\t%.3f\t%.3f\t%.3f\t%.3f\t%.3f" % (k, len(v), o[0], o[1], o[2], d_flow, d_meas,
                                                                        d_sm, r[0], r[1], r[2]))
print("routes kept %d of %d; kernels with a ratio %d; kernels without a measured Dynamatic figure: %s" % (
    sum(len(v) for v in kept.values()), len(best), len(cols["flow"]), ", ".join(nodyn) or "-"))
for key in ("flow", "meas", "slowmax", "npr"):
    print("geomean %-8s %.3f" % (key, gm(cols[key])))
print("left out:", file=sys.stderr)
for x in left:
    print("  " + x, file=sys.stderr)
