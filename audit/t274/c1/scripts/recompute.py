#!/usr/bin/env python3
"""Auditor's own recomputation (T274 C1). No research code imported.
Validation: straight from the farm results (results/val_edge_*/N, results/val_dyn_*/N: task.txt + last status= line).
The 37: from the per-(kernel, seed) rows ours_v30.tsv / dyn_v30s.tsv / dyn_v30best.tsv, with a provenance spot check of
our rows against results/PART/TASK/result.txt where PART/TASK name a farm task.
usage: recompute.py RS_TREE FARM_RESULTS OUTDIR
"""
import csv, glob, math, os, re, statistics as st, sys

RS, FARM, OUT = sys.argv[1:4]
os.makedirs(OUT, exist_ok=True)
log = open(os.path.join(OUT, "recompute.txt"), "w")


def P(*a):
    print(*a); print(*a, file=log)


def lastline(p):
    try:
        L = [x for x in open(p).read().splitlines() if "status=" in x]
    except OSError:
        return None
    return L[-1] if L else None


def kv(ln):
    return dict(re.findall(r"(\w+)=(\S+)", ln))


def gm(v):
    return math.exp(sum(math.log(x) for x in v) / len(v))


# ---------------- validation, ours, from farm ----------------
ours_v = {}   # (k, s) -> list of dicts
for d in sorted(glob.glob(FARM + "/val_edge_*/*/")):
    req, n = d.rstrip("/").split("/")[-2:]
    if not n.isdigit():
        continue
    t = open(d + "task.txt").readline() if os.path.exists(d + "task.txt") else ""
    m = re.search(r"specs/(\w+)/(\w+)_s(\d)\.spec form (\w+)", t)
    ln = lastline(d + "result.txt")
    r = kv(ln) if ln else {"status": "NO-RESULT-FILE"}
    form, k, s = (m.group(4), m.group(2), m.group(3)) if m else ("?", r.get("kernel", "?"), r.get("seed", "?"))
    if m and m.group(1) != m.group(4):
        P("WARN spec dir form %s != task form %s at %s/%s" % (m.group(1), m.group(4), req, n))
    if ln and (r.get("kernel") != k or r.get("seed") != s):
        P("WARN result kernel/seed %s/%s != task.txt %s/%s at %s/%s" % (r.get("kernel"), r.get("seed"), k, s, req, n))
    r.update(req=req, n=int(n), form=form, k=k, s=s)
    ours_v.setdefault((k, s), []).append(r)

# cross-check against edge_tasks.txt (task N -> form kernel seed)
E = [l.split() for l in open(RS + "/research/data/validation/edge_tasks.txt") if l.strip() and not l.startswith("#")]
for (k, s), rows in ours_v.items():
    for r in rows:
        f, kk, ss = E[r["n"] - 1]
        if (f, kk, ss) != (r["form"], k, s):
            P("WARN edge_tasks.txt line %d = %s %s %s but farm %s/%d ran %s %s %s" % (r["n"], f, kk, ss, r["req"], r["n"], r["form"], k, s))
P("validation ours: %d (kernel, seed) with farm dirs, %d edge_tasks lines" % (len(ours_v), len(E)))
for ks, rows in sorted(ours_v.items()):
    good = [r for r in rows if r["status"] in ("EDGE", "EDGE-AT-FLOOR")]
    if len(rows) != 1 or len(good) != 1:
        P("NOTE ours %s s%s: %d farm dirs, %d EDGE: %s" % (ks[0], ks[1], len(rows), len(good),
          "; ".join("%s/%d %s %s" % (r["req"], r["n"], r["status"], r.get("lat_edge")) for r in rows)))
missing_ours = [tuple(e[1:]) for e in E if (e[1], e[2]) not in ours_v]
P("edge_tasks lines with no farm dir: %s" % (missing_ours or "-"))

# ---------------- validation, Dynamatic, from farm ----------------
dyn_v = {}   # (k, s, form) -> list
for d in sorted(glob.glob(FARM + "/val_dyn_*/*/")):
    req, n = d.rstrip("/").split("/")[-2:]
    if not n.isdigit():
        continue
    t = open(d + "task.txt").read() if os.path.exists(d + "task.txt") else ""
    m = re.search(r"kernel (\S+) seed (\d) form (\w+)", t)
    ln = lastline(d + "result.txt")
    r = kv(ln) if ln else {"status": "NO-RESULT-FILE"}
    if ln and r.get("status") == "OK" and "kernel" in r:
        pass
    k, s, f = (m.group(1), m.group(2), m.group(3)) if m else (r.get("kernel", "?"), r.get("seed", "?"), "?")
    if ln and "kernel" in r and (r.get("kernel") != k or r.get("seed") != s):
        P("WARN dyn result kernel/seed %s/%s != task.txt %s/%s at %s/%s" % (r.get("kernel"), r.get("seed"), k, s, req, n))
    r.update(req=req, n=int(n), k=k, s=s, f=f)
    dyn_v.setdefault((k, s, f), []).append(r)
D = [l.split() for l in open(RS + "/research/data/validation/tasks_dyn.txt") if l.strip() and not l.startswith("#")]
for key, rows in dyn_v.items():
    for r in rows:
        if r["n"] <= len(D) and tuple(D[r["n"] - 1]) != key:
            P("WARN tasks_dyn.txt line %d = %s but farm %s/%d ran %s" % (r["n"], D[r["n"] - 1], r["req"], r["n"], key))
dyn_pick = {}
for key, rows in sorted(dyn_v.items()):
    ok = [r for r in rows if r["status"] == "OK"]
    landed = [r for r in rows if r["status"] not in ("NO-RESULT-FILE",) and not r["status"].startswith("NO-RESULT")]
    vals = {(r["edge_ps"], r["cycles"]) for r in ok}
    if len(ok) > 1:
        P("NOTE dyn %s: %d OK results %s -> %s" % (key, len(ok), ["%s/%d %s x %s" % (r["req"], r["n"], r["edge_ps"], r["cycles"]) for r in ok],
          "SAME values" if len(vals) == 1 else "DIFFERENT values"))
    if ok:
        dyn_pick[key] = ("OK", float(ok[-1]["edge_ps"]) * float(ok[-1]["cycles"]) / 1000.0, ok, rows)
    elif landed:
        dyn_pick[key] = (landed[-1]["status"], None, [], rows)
    else:
        dyn_pick[key] = ("NOT-LANDED", None, [], rows)
multi = {k: v for k, v in dyn_pick.items() if len(v[2]) > 1 and len({(r["edge_ps"], r["cycles"]) for r in v[2]}) > 1}
P("dyn (kernel, seed, form) with >1 OK of different value: %d" % len(multi))
nonok = sorted((k, v[0]) for k, v in dyn_pick.items() if v[0] != "OK")
P("dyn tasks without OK: %s" % nonok)

# per (kernel, seed): ours value, form; dyn form-matched / best
dkern = {k for (k, s, f) in dyn_pick}
VAL = {}
for (k, s), rows in sorted(ours_v.items()):
    good = [r for r in rows if r["status"] in ("EDGE", "EDGE-AT-FLOOR")]
    if not good:
        continue
    r = good[-1]
    VAL.setdefault(k, {})[s] = dict(ours=float(r["lat_edge"]), form=r["form"], status=r["status"],
                                   req="%s/%d" % (r["req"], r["n"]))
rows_out = open(os.path.join(OUT, "val_pairs.tsv"), "w")
rows_out.write("kernel\tseed\tform\tours_lat_edge_ns\tours_src\tdyn_fm_status\tdyn_fm_ns\tdyn_fm_src\tdyn_best_form\tdyn_best_ns\n")


def kernel_ratio(dd, which, strict=False):
    """dd: seed -> dict(ours, fm, fm_landed, best, best_landed). Research's rule: an ours seed is dropped only when the
    other side's row did NOT LAND; each side's mean over its own valid seeds. strict: only seeds valid on both sides."""
    if strict:
        o = [x["ours"] for x in dd.values() if x[which] is not None]
    else:
        o = [x["ours"] for x in dd.values() if x[which + "_landed"]]
    dv = [x[which] for x in dd.values() if x[which] is not None]
    if not o or not dv:
        return None
    return st.mean(o) / st.mean(dv), len(o), len(dv), st.mean(o), st.mean(dv)


R = {"fm": {}, "best": {}, "fm_strict": {}, "best_strict": {}}
for k in sorted(VAL):
    if k not in dkern:
        P("val kernel %s: no Dynamatic task -> no ratio (ours-only)" % k)
        continue
    dd = {}
    for s, x in sorted(VAL[k].items()):
        fm = dyn_pick.get((k, s, x["form"]))
        oks = [(v[1], f) for (kk, ss, f), v in dyn_pick.items() if kk == k and ss == s and v[0] == "OK"]
        best = min(oks) if oks else (None, None)
        x = dict(x)
        x["fm"] = fm[1] if fm else None
        x["fm_landed"] = bool(fm) and fm[0] != "NOT-LANDED"
        x["best"] = best[0] if best[0] is not None else x["fm"]
        x["best_landed"] = x["fm_landed"] or best[0] is not None
        dd[s] = x
        rows_out.write("%s\t%s\t%s\t%.0f\t%s\t%s\t%s\t%s\t%s\t%s\n" % (
            k, s, x["form"], x["ours"], x["req"], fm[0] if fm else "NO-TASK", "%.3f" % x["fm"] if x["fm"] else "-",
            ",".join("%s/%d" % (r["req"], r["n"]) for r in (fm[2] if fm else [])) or "-",
            best[1] or "-", "%.3f" % best[0] if best[0] else "-"))
    for w in ("fm", "best"):
        a = kernel_ratio(dd, w); b = kernel_ratio(dd, w, strict=True)
        if a:
            R[w][k] = a
        if b:
            R[w + "_strict"][k] = b
rows_out.close()

# ---------------- the 37, from per-seed rows ----------------
def tsv(p):
    return list(csv.DictReader(open(p), delimiter="\t"))


H = RS + "/research/data/headline38/"
O37 = tsv(H + "ours_v30.tsv")
same = {"digitsum": "digitdiv"}
prov = {"checked": 0, "same": 0, "diff": [], "nofarm": 0}
for r in O37:
    p = "%s/tfedge_%s/%s/result.txt" % (FARM, r["part"], r["task"])
    if r["part"] == "p8loc":
        p = "%s/research/data/pred8v29/ours_local/%s_s%s/result.txt" % (RS, r["kernel"], r["seed"])
    if os.path.exists(p):
        prov["checked"] += 1
        ln = lastline(p); d = kv(ln) if ln else {}
        if d.get("kernel") == r["kernel"] and d.get("seed") == r["seed"] and d.get("lat_edge") == r["lat_edge"] and d.get("status") == r["status"]:
            prov["same"] += 1
        else:
            prov["diff"].append("%s s%s %s/%s: tsv %s %s farm %s %s %s/%s" % (r["kernel"], r["seed"], r["part"], r["task"], r["status"],
                                r["lat_edge"], d.get("status"), d.get("lat_edge"), d.get("kernel"), d.get("seed")))
    else:
        prov["nofarm"] += 1
P("the 37, ours rows: %d rows; farm provenance: %d checked against results/PART/TASK, %d identical (status, lat_edge, "
  "kernel, seed), %d differ, %d not a farm task here (local / other)" % (len(O37), prov["checked"], prov["same"], len(prov["diff"]), prov["nofarm"]))
for x in prov["diff"]:
    P("  PROV DIFF " + x)


def h37(dfile):
    Dy = tsv(H + dfile)
    mo = {(r["kernel"], r["seed"]) for r in O37 if r["status"] == "MISSING"}
    md = {(r["kernel"], r["seed"]) for r in Dy if r["status"] == "MISSING"}
    o, d, dup = {}, {}, []
    for r in O37:
        ks = (r["kernel"], r["seed"])
        if r["status"] in ("EDGE", "EDGE-AT-FLOOR") and ks not in md:
            kk = same.get(r["kernel"], r["kernel"])
            if r["seed"] in o.setdefault(kk, {}):
                dup.append(("ours", r["kernel"], r["seed"], r["lat_edge"], o[kk][r["seed"]]))
                continue
            o[kk][r["seed"]] = float(r["lat_edge"])
    for r in Dy:
        ks = (r["kernel"], r["seed"])
        if r["status"] == "OK" and ks not in mo:
            kk = same.get(r["kernel"], r["kernel"])
            v = float(r["edge_ps"]) * float(r["cycles"]) / 1000.0
            if r["seed"] in d.setdefault(kk, {}):
                dup.append(("dyn", r["kernel"], r["seed"], v, d[kk][r["seed"]]))
                continue
            d[kk][r["seed"]] = v
    res = {}
    for k in sorted(set(o) | set(d)):
        if o.get(k) and d.get(k):
            res[k] = (st.mean(o[k].values()) / st.mean(d[k].values()), len(o[k]), len(d[k]), st.mean(o[k].values()), st.mean(d[k].values()))
    nonok = [(r["kernel"], r["seed"], r["status"]) for r in O37 if r["status"] not in ("EDGE", "EDGE-AT-FLOOR")]
    nonokd = [(r["kernel"], r["seed"], r["status"]) for r in Dy if r["status"] != "OK"]
    return res, dup, nonok, nonokd


# Dynamatic rows of the 37: find each OK row's (kernel, seed, edge_ps, cycles) among raw result lines (farm dynedge38_*,
# and research's local dyn dirs)
raw = {}
srcs = glob.glob(FARM + "/dynedge38_*/*/result.txt") + glob.glob(RS + "/research/data/pred8v29/dyn_local/*/result.txt") \
    + glob.glob(RS + "/research/data/*/dyn_local/*/result.txt") + glob.glob(RS + "/research/data/*/local*/*/result.txt")
for p in set(srcs):
    try:
        for ln in open(p).read().splitlines():
            if "status=OK" in ln:
                d = kv(ln)
                raw.setdefault((d.get("kernel"), d.get("seed"), d.get("edge_ps"), d.get("cycles")), set()).add(p.replace(FARM, "farm").replace(RS + "/", ""))
    except OSError:
        pass
for f in ("dyn_v30s.tsv", "dyn_v30best.tsv"):
    hit, miss = 0, []
    for r in tsv(H + f):
        if r["status"] != "OK":
            continue
        key = (r["kernel"], r["seed"], r["edge_ps"], r["cycles"])
        if key in raw:
            hit += 1
        else:
            miss.append("%s s%s %s x %s" % key[:4] if False else "%s s%s %s x %s" % key)
    P("the 37, Dynamatic %s: %d OK rows found verbatim (kernel, seed, edge_ps, cycles) in raw result lines; %d not found: %s" % (f, hit, len(miss), miss))

R37 = {}
for w, f in (("fm", "dyn_v30s.tsv"), ("best", "dyn_v30best.tsv")):
    res, dup, nonok, nonokd = h37(f)
    R37[w] = res
    P("the 37 (%s, %s): %d kernels; duplicate seed after --same (dropped 2nd): %s; ours non-edge rows: %s; dyn non-OK rows: %s" % (
        w, f, len(res), dup, nonok, nonokd))

# ---------------- results ----------------
with open(os.path.join(OUT, "per_kernel.tsv"), "w") as f:
    f.write("group\tcolumn\tkernel\tratio\tn_ours\tn_dyn\tours_mean_ns\tdyn_mean_ns\n")
    for g, RR in (("h37", R37), ("val", R)):
        for w in RR:
            for k, v in sorted(RR[w].items()):
                f.write("%s\t%s\t%s\t%.6f\t%d\t%d\t%.1f\t%.1f\n" % (g, w, k, v[0], v[1], v[2], v[3], v[4]))
P("")
P("| set | column | kernels | geomean (full precision) | geomean of 3-dec ratios |")
P("|---|---|---|---|---|")
for w, lab in (("fm", "form-matched"), ("best", "Dynamatic faster form")):
    v37 = [x[0] for x in R37[w].values()]; vv = [x[0] for x in R[w].values()]
    for name, v in (("full suite", v37 + vv), ("the 37", v37), ("validation", vv)):
        P("| %s | %s | %d | %.4f | %.4f |" % (name, lab, len(v), gm(v), gm([round(x, 3) for x in v])))
for w in ("fm_strict", "best_strict"):
    vv = [x[0] for x in R[w].values()]; v37 = [x[0] for x in R37[w.split("_")[0]].values()]
    P("| validation, strict seed intersection | %s | %d | %.4f | |" % (w, len(vv), gm(vv)))
    P("| full suite, val strict | %s | %d | %.4f | |" % (w, len(vv) + len(v37), gm(vv + v37)))
pr = R["fm"].get("prime")
if pr:
    P("prime form-matched: %.4f (ours mean %.1f ns over %d, dyn %.1f over %d)" % (pr[0], pr[3], pr[1], pr[4], pr[2]))
    pb = R["best"]["prime"]; P("prime faster form: %.4f" % pb[0])
log.close()
