#!/usr/bin/env python3
"""analyze.py -- run every policy of replay.py on every recorded task; write the tables REPORT.md quotes.
Usage: python3 analyze.py > analyze.out"""
import sys, os, glob, re, collections, statistics
sys.path.insert(0, "/tmp/bot/speed/search")
from replay import *

OUT = "/tmp/bot/speed/search"
dyn = load_dyn()
ours = load_ours()


def H(x):
    return "%.1f" % (x / 3600.0)


# ================================================================ Dynamatic: today's replay, J inferred
for t in dyn:
    t["J"] = None
    for J in (4, 8):
        res = dyn_policy(t, J, "today", "today")
        if not res["unknown"] and set(res["r"].tested) == set(t["rec"]) and res["E"] == t["E"] and res["FF"] == t["FF"]:
            t["J"] = J; t["today"] = res; break
toolfail = [t for t in dyn if t["J"] and any(r["v"] == "ERROR" for r in t["rec"].values())]
exact = [t for t in dyn if t["J"] and t not in toolfail]
pert = [t for t in dyn if not t["J"]]
print("## excluded as a tool-failure record (ERROR verdicts = the judge failed, superseded by a rerun): %s" % ", ".join(
    "%s/%s %s s%s (%d ERROR rows of %d)" % (t["req"], t["tid"], t["kernel"], t["seed"], sum(r["v"] == "ERROR" for r in t["rec"].values()), len(t["rec"])) for t in toolfail))
print("## Dynamatic: %d tasks with a sweep; today's replay reproduces %d exactly (run set, EDGE, FIRST_FAIL); J=4: %d, J=8: %d; not reproduced: %d (%s)"
      % (len(dyn), len(exact), sum(t["J"] == 4 for t in exact), sum(t["J"] == 8 for t in exact), len(pert),
         ", ".join(f"{t['req']}/{t['tid']} {t['kernel']} s{t['seed']}" for t in pert)))

# runs today, split by phase
tot = collections.Counter()
per_task = []
for t in exact:
    r = t["today"]["r"]
    g = set(r.grid); neg = r.neg
    lad = sum(1 for (p, m) in r.tested if m == 0 and p in g and p != neg)
    fb = sum(1 for (p, m) in r.tested if m == 0 and p in per(t["mb"], ["2.0", "3.0"]))
    m0w = sum(1 for (p, m) in r.tested if m == 0 and p not in g and p not in per(t["mb"], ["2.0", "3.0"]))
    m1 = sum(1 for (p, m) in r.tested if m == 1); m2 = sum(1 for (p, m) in r.tested if m == 2)
    ng = 1
    tot.update(dict(runs=r.runs(), ladder=lad, fallback=fb, win0=m0w, meta1=m1, meta2=m2, neg=ng, core=r.core_s(), lat=r.latency_s()))
    wl = sum(t["rec"][x]["wall"] for x in r.tested if x[0] in g and x[1] == 0 and x[0] != neg)
    wr = r.core_s() - wl - t["rec"][(neg, 0)]["wall"]
    tot.update(dict(core_ladder=wl, core_ref=wr, core_neg=t["rec"][(neg, 0)]["wall"]))
    per_task.append((t, r.runs(), r.core_s(), r.latency_s()))
print("today, %d tasks: runs %d (ladder A %d, 2.0/3.0 fallback %d, refinement META0 %d, META1 %d, META2 %d, neg control %d); "
      "vvp core-h %s (ladder %s, refinement %s, neg %s); modelled search latency h %s (sum over tasks)"
      % (len(exact), tot["runs"], tot["ladder"], tot["fallback"], tot["win0"], tot["meta1"], tot["meta2"], tot["neg"],
         H(tot["core"]), H(tot["core_ladder"]), H(tot["core_ref"]), H(tot["core_neg"]), H(tot["lat"])))
rs = [x[1] for x in per_task]
print("runs per task: median %d, mean %.1f, min %d, max %d" % (statistics.median(rs), statistics.mean(rs), min(rs), max(rs)))
byflow = collections.defaultdict(list)
for t, n, c, l in per_task:
    byflow[t["flow"]].append((n, c, l))
for f in sorted(byflow):
    v = byflow[f]
    print("  flow %-6s tasks %3d  runs/task %.1f  core-h/task %.2f  latency-h/task %.2f" % (f, len(v), statistics.mean(x[0] for x in v),
          statistics.mean(x[1] for x in v) / 3600, statistics.mean(x[2] for x in v) / 3600))

# ---------------------------------------------------------------- non-monotone statistics (Dynamatic)
print("\n### Dynamatic non-monotone statistics (exactly replayed tasks)")
nm_grid = []; nm_m0 = []; meta_flip = collections.Counter(); meta_flip_tasks = set(); m0_edge_diff = []; nm_all = []
win_nonmono = []; eA_fail_meta = []
for t in exact:
    r = t["today"]["r"]; rec = t["rec"]
    g = r.grid; neg = r.neg
    # (1) grid at META 0: a grid point below the top-most failing grid point that passes (the failing batch)
    gf = [p for p in g if (p, 0) in rec and rec[(p, 0)]["v"] != "PASS" and p != neg]
    if gf:
        fA = max(gf)
        below = [p for p in g if p < fA and (p, 0) in rec and rec[(p, 0)]["v"] == "PASS"]
        if below:
            nm_grid.append((t, fA, below))
    # (2) META 0 over every tested period: pass below a fail
    p0 = {p: rec[(p, 0)]["v"] == "PASS" for (p, m) in rec if m == 0}
    fails0 = [p for p in p0 if not p0[p]]
    if fails0:
        top_fail0 = max(fails0)
        pb = sorted(p for p in p0 if p0[p] and p < top_fail0)
        if pb:
            nm_m0.append((t, top_fail0, pb))
    # (3) META 0 pass, META 1 or 2 fail at the same period
    for p in p0:
        if p0[p]:
            v1 = rec.get((p, 1), {}).get("v"); v2 = rec.get((p, 2), {}).get("v")
            if v1 is not None or v2 is not None:
                meta_flip["m0pass_with_m1m2_run"] += 1
                if v1 is not None and v1 != "PASS":
                    meta_flip["m1fail"] += 1; meta_flip_tasks.add(t["tid"] + t["req"])
                elif v1 == "PASS" and v2 is not None and v2 != "PASS":
                    meta_flip["m1pass_m2fail"] += 1; meta_flip_tasks.add(t["tid"] + t["req"])
    # (4) the edge from META 0 rows only (same tested periods)
    ok0 = {p: p0[p] for p in p0}
    e0 = None
    for p in sorted(ok0, reverse=True):
        if ok0[p]:
            e0 = p
        else:
            break
    if str(e0) != t["E"]:
        m0_edge_diff.append((t, e0))
    # (5) all-seed verdict non-monotone inside the refinement windows: a period with every run passing below one that failed,
    #     above today's FIRST_FAIL's grid bracket (fA)
    ok = r.ok()
    E = int(t["E"]); FF = int(t["FF"]) if t["FF"] != "NA" else None
    allp = sorted(ok)
    fA = t["today"]["fA"]
    reg = [p for p in allp if p >= fA]
    bad = [p for p in reg if ok[p] and any((not ok[q]) and q > p for q in reg)]
    if bad:
        win_nonmono.append((t, bad))
    # (6) eA (ladder edge) failing at META 1 or 2
    eA = t["today"]["eA"]
    if not ok[eA]:
        eA_fail_meta.append(t)
print("(1) grid points at META 0 passing BELOW the top-most failing grid point (inside the failing batch): %d of %d tasks" % (len(nm_grid), len(exact)))
for t, fA, b in nm_grid[:12]:
    print("    %s/%s %s s%s: first failing grid point %d (%.3f x STA), passes below at %s" % (t["req"], t["tid"], t["kernel"], t["seed"], fA, fA / float(t["mb"]), b))
print("(2) any tested period passing META 0 below the top-most META-0 failure: %d tasks" % len(nm_m0))
for t, f, b in nm_m0[:20]:
    print("    %s/%s %s s%s: top META-0 failure %d; META-0 passes below: %s; EDGE %s" % (t["req"], t["tid"], t["kernel"], t["seed"], f, b[-6:], t["E"]))
print("(3) periods that passed META 0 and were run at META 1/2: %d; META 1 failed: %d; META 1 passed and META 2 failed: %d; tasks with such a flip: %d"
      % (meta_flip["m0pass_with_m1m2_run"], meta_flip["m1fail"], meta_flip["m1pass_m2fail"], len(meta_flip_tasks)))
print("(4) EDGE from the META 0 rows alone differs from EDGE: %d of %d tasks; by (ps): %s" % (len(m0_edge_diff), len(exact),
      sorted(collections.Counter(int(t["E"]) - (e0 or 0) for t, e0 in m0_edge_diff).items())[:30]))
print("(5) all-seed verdict non-monotone at or above the ladder's first failure fA (a period passing every run below one that failed): %d tasks" % len(win_nonmono))
for t, b in win_nonmono[:15]:
    print("    %s/%s %s s%s EDGE %s FF %s fA %d: all-pass periods below a failing one: %s" % (t["req"], t["tid"], t["kernel"], t["seed"], t["E"], t["FF"], t["today"]["fA"], b[:8]))
print("(6) the ladder's edge eA failing at META 1 or 2 (the window moves up a grid step): %d tasks" % len(eA_fail_meta))


# ---------------------------------------------------------------- previous flow's edge (Dynamatic)
def prev_of(t, pool):
    c = [u for u in pool if u["kernel"] == t["kernel"] and u["seed"] == t["seed"] and u["flow"] != t["flow"] and u["date"] < t["date"]
         and u["E"] not in ("NA", "")]
    if not c:
        return None
    return max(c, key=lambda u: u["date"])


def start_index(t, prev, off):
    ratio = int(prev["E"]) / float(prev["mb"])
    pred = ratio * float(t["mb"])
    g = per(t["mb"], LADDER_X)
    idx = [i for i, p in enumerate(g) if p >= pred]
    s = max(idx) if idx else 0
    return max(0, s + off)


print("\n### Dynamatic policies (each on the %d exactly replayed tasks)" % len(exact))
POL = [  # (name, ladder, refine, kill, mono, exact-by-construction)
    ("today", "today", "today", False, False, True),
    ("today + kill below a failure in a batch", "today", "today", True, False, True),
    ("window scan top-down, J=4 runs per batch", "today", "scan", False, False, True),
    ("window scan top-down + kill below a failure", "today", "scan", True, False, True),
    ("window scan top-down, 3 runs per batch + kill", "today", "scan3", True, False, True),
    ("window scan top-down, 1 run at a time", "today", "scan1", False, False, True),
    ("window bisection, META 0->1->2 sequential", "today", "bisect_seq", False, False, False),
    ("window bisection, META 0+1+2 parallel", "today", "bisect_par", False, False, False),
    ("window bisection at META 0, META 1/2 on the candidate", "today", "bisect_lazy", False, False, False),
    ("window at META 0, META 1/2 on the candidate only", "today", "lazy_scan", False, False, False),
    ("ladder bisection (binary)", "bisect", "today", False, False, False),
    ("ladder bisection (binary), monotone below fA assumed", "bisect", "today", False, True, False),
    ("ladder 4-ary search, monotone below fA assumed", "kary", "today", False, True, False),
    ("ladder from 1.0 x STA", "start1.0", "today", False, False, False),
    ("ladder from 1.0 x STA, monotone below fA assumed", "start1.0", "today", False, True, False),
    ("ladder from 1.0 x STA + window scan + kill, monotone below fA assumed", "start1.0", "scan", True, True, False),
    ("ladder from prev flow's edge", "prev+0", "today", False, False, False),
    ("ladder from one grid step above prev flow's edge", "prev-1", "today", False, False, False),
    ("ladder from one grid step above prev flow's edge, monotone below fA assumed", "prev-1", "today", False, True, False),
    ("prev-1 ladder + window scan + kill", "prev-1", "scan", True, True, False),
    ("ladder bisection + window bisection (seq), monotone assumed", "bisect", "bisect_seq", False, True, False),
]
rows = []
detail = {}
pol_task = {}
for name, lad, ref, kill, mono, exact_c in POL:
    agg = collections.Counter(); mism = []; unk = []; noprev = 0; nass = 0; nirr = 0
    for t in exact:
        J = t["J"]; base = t["today"]["r"]
        kw = dict(mono=mono, fA=t["today"]["fA"], kill=kill)
        if lad.startswith("prev"):
            pv = prev_of(t, exact)
            if pv is None:
                noprev += 1
                res = dyn_policy(t, J, "today", ref, **kw)
            else:
                res = dyn_policy(t, J, "contig", ref, start=start_index(t, pv, int(lad[4:])), **kw)
        elif lad == "start1.0":
            res = dyn_policy(t, J, "contig", ref, start=5, **kw)
        else:
            res = dyn_policy(t, J, lad, ref, **kw)
        if res["unknown"]:
            unk.append((t, res["missing"])); continue
        r = res["r"]
        nass += bool(r.assumed); nirr += len(r.irrelevant)
        c0, l0 = base.cost(); c1, l1 = r.cost()
        agg["n"] += 1
        agg["runs0"] += base.runs(); agg["runs"] += r.runs()
        agg["core0"] += c0; agg["core"] += c1; agg["lat0"] += l0; agg["lat"] += l1
        pol_task[(name, t["req"], t["tid"])] = (r.runs(), c1, l1)
        if r.assumed:
            # robust iff the opposite assumption (those runs PASS) gives the same EDGE / FIRST_FAIL
            kw2 = dict(kw); kw2["mono"] = "pass"
            if lad.startswith("prev") and pv is not None:
                res2 = dyn_policy(t, J, "contig", ref, start=start_index(t, pv, int(lad[4:])), **kw2)
            elif lad == "start1.0":
                res2 = dyn_policy(t, J, "contig", ref, start=5, **kw2)
            else:
                res2 = dyn_policy(t, J, lad, ref, **kw2)
            if res2["unknown"] or (res2["E"], res2["FF"]) != (res["E"], res["FF"]):
                agg["assump_dep"] += 1
        if res["E"] != t["E"] or res["FF"] != t["FF"]:
            mism.append((t, res["E"], res["FF"], bool(r.assumed)))
    detail[name] = (mism, unk)
    rows.append((name, exact_c, len(exact) - len(unk), len(unk), len(mism), agg, noprev, nass, nirr))

print("| policy | exact by construction | tasks decided | unknown | EDGE/FIRST_FAIL differs | runs today -> policy | vvp core-h today -> policy | search latency h today -> policy | notes |")
print("|---|---|---|---|---|---|---|---|---|")
for name, ex, nd, nu, nm, a, noprev, nass, nirr in rows:
    notes = []
    if "prev" in name: notes.append("no prior flow: %d (start at the top)" % noprev)
    if nass: notes.append("assumption used on %d tasks, EDGE depends on it on %d" % (nass, a["assump_dep"]))
    if nirr: notes.append("%d runs whose verdict cannot matter, cost estimated" % nirr)
    print("| %s | %s | %d | %d | %d | %d -> %d (%+.0f%%) | %s -> %s (%+.0f%%) | %s -> %s (%+.0f%%) | %s |" % (
        name, "yes" if ex else "no", nd, nu, nm, a["runs0"], a["runs"], 100.0 * (a["runs"] - a["runs0"]) / max(1, a["runs0"]),
        H(a["core0"]), H(a["core"]), 100.0 * (a["core"] - a["core0"]) / max(1, a["core0"]),
        H(a["lat0"]), H(a["lat"]), 100.0 * (a["lat"] - a["lat0"]) / max(1, a["lat0"]), "; ".join(notes)))
for name in detail:
    mism, unk = detail[name]
    if mism:
        print("  [%s] EDGE mismatches (%d): %s" % (name, len(mism), "; ".join("%s/%s %s s%s today %s/%s policy %s/%s%s" % (
            t["req"], t["tid"], t["kernel"], t["seed"], t["E"], t["FF"], e, f, " (assumption used)" if a else "") for t, e, f, a in mism[:10])))
    if unk:
        kinds = collections.Counter("m%d" % m for t, (p, m) in unk)
        print("  [%s] unknown (%d; missing run META: %s): e.g. %s" % (name, len(unk), dict(kinds), "; ".join("%s/%s %s s%s needs p%d m%d" % (
            t["req"], t["tid"], t["kernel"], t["seed"], p, m) for t, (p, m) in unk[:4])))

# lower bound for any exact policy: grid points down to fA at META 0, window steps down to FF at every META (FF: up to its first failing META), neg control
lb = collections.Counter()
for t in exact:
    r = t["today"]["r"]; rec = t["rec"]
    need = set()
    E = int(t["E"]); FF = int(t["FF"]) if t["FF"] != "NA" else None
    for (p, m) in r.tested:
        if p > (FF if FF is not None else -1) or (p, m) == (r.neg, 0):
            need.add((p, m))
    if FF is not None:
        for m in (0, 1, 2):
            if (FF, m) in rec:
                need.add((FF, m))
                if rec[(FF, m)]["v"] != "PASS":
                    break
    lb["runs"] += len(need); lb["core"] += sum(rec[x]["wall"] for x in need)
print("lower bound for ANY exact policy (the runs at or above FIRST_FAIL that today ran, FIRST_FAIL's up to its first failing META, the neg control): runs %d, core-h %s (today %d runs, %s core-h)"
      % (lb["runs"], H(lb["core"]), tot["runs"], H(tot["core"])))
# where FIRST_FAIL sits in today's first window
pos = collections.Counter()
for t in exact:
    eA, fA = t["today"]["eA"], t["today"]["fA"]
    n = len(range(fA + 25, eA, 25))
    E = int(t["E"])
    if E > eA:
        pos["E above eA (eA failed META 1/2)"] += 1
    else:
        k = (eA - E) // 25 if E != eA else 0
        pos["E = eA" if E == eA else ("E in window, %s" % ("upper half" if (eA - E) / 25.0 <= n / 2.0 else "lower half"))] += 1
print("today's EDGE relative to the first window (eA = the ladder's edge): %s" % dict(pos))
ws = [len(range(t["today"]["fA"] + 25, t["today"]["eA"], 25)) for t in exact]
print("first-window steps (25 ps) per task: median %d, mean %.1f, max %d" % (statistics.median(ws), statistics.mean(ws), max(ws)))
best = "window scan top-down + kill below a failure"
print("per flow, %s vs today:" % best)
for f in sorted(byflow):
    tt = [t for t in exact if t["flow"] == f]
    r0 = sum(t["today"]["r"].runs() for t in tt); c0 = sum(t["today"]["r"].cost()[0] for t in tt); l0 = sum(t["today"]["r"].cost()[1] for t in tt)
    r1 = sum(pol_task[(best, t["req"], t["tid"])][0] for t in tt); c1 = sum(pol_task[(best, t["req"], t["tid"])][1] for t in tt)
    l1 = sum(pol_task[(best, t["req"], t["tid"])][2] for t in tt)
    print("  %-6s %3d tasks: runs %d -> %d (%+.0f%%), core-h %s -> %s (%+.0f%%), latency h %s -> %s (%+.0f%%)" % (f, len(tt), r0, r1, 100.0 * (r1 - r0) / r0,
          H(c0), H(c1), 100.0 * (c1 - c0) / c0, H(l0), H(l1), 100.0 * (l1 - l0) / l0))
fA_ratio = [t["today"]["fA"] / float(t["mb"]) for t in exact]
print("ladder's first failing grid point / STA: min %.2f median %.2f max %.2f; at >= 1.0 x STA: %d tasks (%s)" % (
    min(fA_ratio), statistics.median(fA_ratio), max(fA_ratio), sum(x >= 0.995 for x in fA_ratio),
    ", ".join("%s/%s %s s%s %.2f" % (t["req"], t["tid"], t["kernel"], t["seed"], t["today"]["fA"] / float(t["mb"])) for t in exact if t["today"]["fA"] / float(t["mb"]) >= 0.995)))

# ---------------------------------------------------------------- stop at the first failing call (Dynamatic)
print("\n### Dynamatic: stop a run at its first failing call")
fw = collections.Counter()
for t in exact:
    r = t["today"]["r"]
    for x in r.tested:
        row = t["rec"][x]
        if row["v"] != "PASS":
            k = "neg" if (x == (r.neg, 0)) else "search"
            fw[k + "_n"] += 1; fw[k + "_wall"] += row["wall"]
            if row["ran"] < row["calls"]:
                fw[k + "_already_stopped"] += 1
        fw["all_wall"] += row["wall"]
print("failing runs: search %d (wall %s core-h of %s), of which already cut short by the HANG stop (ran < calls): %d; neg control %d (wall %s core-h)"
      % (fw["search_n"], H(fw["search_wall"]), H(fw["all_wall"]), fw["search_already_stopped"], fw["neg_n"], H(fw["neg_wall"])))
# local per-call logs
loc = []
for sd in sorted(glob.glob("/orcd/scratch/orcd/012/zjason/afpga/shared/local_parts/u8_v30/dynstate/*/sweep") +
                 glob.glob("/orcd/scratch/orcd/012/zjason/afpga/shared/val_dyn/dynstate/*/sweep")):
    for j in sorted(glob.glob(sd + "/p*_m*.judge")):
        h = open(j).readline()
        if "VERDICT FAIL" not in h:
            continue
        lg = j[:-6] + ".log"
        if not os.path.exists(lg):
            continue
        ts = {}
        for l in open(lg, errors="replace"):
            m = re.match(r"DYNRES call=(\d+) .* t=(\d+)", l)
            if m:
                ts[int(m.group(1))] = int(m.group(2))
        m = re.search(r"t_end=(\d+)", open(lg, errors="replace").read())
        tend = int(m.group(1)) if m else (max(ts.values()) if ts else None)
        bad = [int(x) for x in re.findall(r"^  call (\d+) ", open(j).read(), re.M)]
        warr = int(re.search(r"wrong_array=(\d+)", h).group(1)); hang = int(re.search(r"hang=(\d+)", h).group(1))
        if not ts or tend is None:
            continue
        if bad:
            fc = min(bad)
            tf = ts.get(fc, tend)
        else:
            fc = None; tf = tend   # array-only / hang-only failure: nothing to cut before the end
        loc.append((sd.split("/")[-2], os.path.basename(j), tend, tf, fc, len(ts), warr, hang))
if loc:
    S = sum(x[2] for x in loc); Sf = sum(x[3] for x in loc)
    print("local per-call logs: %d failing runs in %d sweeps (the prime x2 sweeps have no failing run yet): simulated time %.3g ps, up to the end of the first failing call %.3g ps -> %.0f%% of the failing runs' simulated time would be cut"
          % (len(loc), len({x[0] for x in loc}), S, Sf, 100 * (S - Sf) / S))
    pos = collections.Counter((x[4] if x[4] is not None else -1) for x in loc)
    print("  first failing call index (-1 = none listed: array/hang only): %s" % sorted(pos.items()))
    for sweep in sorted({x[0] for x in loc}):
        v = [x for x in loc if x[0] == sweep]
        s = sum(x[2] for x in v); sf = sum(x[3] for x in v)
        print("  %-22s %3d failing runs: %.0f%% of their simulated time after the first failing call" % (sweep, len(v), 100 * (s - sf) / s))

# ================================================================ Ours
print("\n## Ours: %d tasks with rows.tsv and status EDGE / EDGE-AT-FLOOR" % len(ours))
for t in ours:
    t["J"] = None
    rowset = set((r[0], int(r[1])) for r in t["rows"])
    for J in (2, 4):
        res = our_policy(t, J, "today")
        if not res["unknown"] and res["E"] == t["E"] and res["FF"] == t["FF"] and set(res["r"].tested) == rowset:
            t["J"] = J; t["today"] = res; break
oex = [t for t in ours if t["J"]]
print("today's replay reproduces %d of %d exactly (J=2: %d, J=4: %d)" % (len(oex), len(ours), sum(t["J"] == 2 for t in oex), sum(t["J"] == 4 for t in oex)))
c = collections.Counter()
for t in oex:
    r = t["today"]["r"]
    c["runs"] += r.runs(); c["m0"] += sum(1 for x in r.tested if x[1] == 0 and x[0] != "ship"); c["ship"] += 1
    c["m12"] += sum(1 for x in r.tested if x[1] > 0)
    c["stopped"] += sum(1 for (rr, m), v in t["verd"].items() if v.startswith("STOPPED"))
print("today: runs %d (ship %d, rungs at META 0 %d, META 1/2 %d); STOPPED rung runs (killed below a failure, no row) %d" % (c["runs"], c["ship"], c["m0"], c["m12"], c["stopped"]))
rs = [t["today"]["r"].runs() for t in oex]
print("runs per task: median %d, mean %.2f, max %d; chain length median %d, max %d" % (statistics.median(rs), statistics.mean(rs), max(rs),
      statistics.median(len(t["L"]) for t in oex), max(len(t["L"]) for t in oex)))
pos = collections.Counter(t["L"].index(t["E"]) if t["E"] in t["L"] else -1 for t in oex)
print("EDGE's index in the chain (0 = ship, 1 = ke ...): %s" % sorted(pos.items()))


def simt(t, r, m):
    b = t["bres"].get((r, m)) or ""
    ts = [int(x) for x in re.findall(r"\bt=(\d+)", b)]
    return max(ts) if ts else None


# non-monotone (ours)
print("\n### Ours non-monotone statistics")
nm_chain = []; m_flip = collections.Counter(); meta_moved = []; m12_nonmono = []
for t in oex:
    L = t["L"]; v = t["verd"]
    p0 = [(i, r, is_pass(v.get((r, 0)))) for i, r in enumerate(L) if (r, 0) in v and not v[(r, 0)].startswith("STOPPED")]
    fails = [i for i, r, ok in p0 if not ok]
    if fails:
        f = min(fails)
        below = [r for i, r, ok in p0 if ok and i > f]
        if below:
            nm_chain.append((t, L[f], below))
    for i, r in enumerate(L):
        if is_pass(v.get((r, 0))) and ((r, 1) in v or (r, 2) in v):
            m_flip["run"] += 1
            a1, a2 = is_pass(v.get((r, 1))), is_pass(v.get((r, 2)))
            if not a1 and not a2: m_flip["both"] += 1
            elif not a1: m_flip["m1only"] += 1
            elif not a2: m_flip["m2only"] += 1
    ff = min(fails) if fails else len(L)
    c0 = ff - 1
    if L[c0] != t["E"]:
        meta_moved.append((t, L[c0]))
    # a rung passing META 1+2 below one that failed META 1 or 2
    mm = [(i, r) for i, r in enumerate(L) if (r, 1) in v]
    for i, r in mm:
        okr = is_pass(v.get((r, 1))) and is_pass(v.get((r, 2)))
        if okr and any(j < i and not (is_pass(v.get((q, 1))) and is_pass(v.get((q, 2)))) for j, q in mm):
            m12_nonmono.append((t, r)); break
print("(1) a rung passing META 0 below the first failing rung (same batch, before the 12-14 batch stop): %d of %d tasks" % (len(nm_chain), len(oex)))
for t, f, b in nm_chain[:12]:
    print("    %s/%s %s s%s: first failure %s, passes below: %s; EDGE %s" % (t["req"], t["tid"], t["kernel"], t["seed"], f, b, t["E"]))
print("(2) rungs that passed META 0 and ran META 1/2: %d; failed both %d, META 1 only %d, META 2 only %d" % (m_flip["run"], m_flip["both"], m_flip["m1only"], m_flip["m2only"]))
print("(3) META 1/2 moved EDGE above the lowest META-0 pass: %d of %d tasks; moves (rungs): %s" % (len(meta_moved), len(oex),
      sorted(collections.Counter(t["L"].index(c0) - t["L"].index(t["E"]) for t, c0 in meta_moved).items())))
print("(4) a rung passing META 1+2 BELOW a rung that failed META 1 or 2: %d tasks%s" % (len(m12_nonmono), (": " + "; ".join("%s/%s %s s%s at %s (EDGE %s)" % (t["req"], t["tid"], t["kernel"], t["seed"], r, t["E"]) for t, r in m12_nonmono[:8])) if m12_nonmono else ""))


def prev_our(t, pool):
    c = [u for u in pool if u["kernel"] == t["kernel"] and u["seed"] == t["seed"] and u["flow"] != t["flow"] and u["date"] < t["date"]]
    if not c:
        return None
    return max(c, key=lambda u: u["date"])


print("\n### Ours policies (on the %d exactly replayed tasks); cost = runs and simulated time (sum of each run's last BENCHRES t)" % len(oex))
OP = [("today", {}), ("bisect", {}), ("kary", {}), ("prev+0", {}), ("prev-1", {})]
for name, kw in OP:
    agg = collections.Counter(); mism = []; unk = []; noprev = 0
    for t in oex:
        J = t["J"]; base = t["today"]["r"]
        if name.startswith("prev"):
            pv = prev_our(t, oex)
            if pv is None or pv["E"] not in t["L"]:
                noprev += 1; res = our_policy(t, J, "today")
            else:
                s = t["L"].index(pv["E"]) + int(name[4:])
                res = our_policy(t, J, "contig", s=max(1, s))
        else:
            res = our_policy(t, J, name)
        if res["unknown"]:
            unk.append((t, res["missing"])); continue
        r = res["r"]
        agg["n"] += 1; agg["runs0"] += base.runs(); agg["runs"] += r.runs()
        agg["sim0"] += sum(simt(t, *x) or 0 for x in base.tested); agg["sim"] += sum(simt(t, *x) or 0 for x in r.tested)
        agg["rounds0"] += len(base.calls); agg["rounds"] += len(r.calls)
        if res["E"] != t["E"]:
            mism.append((t, res["E"]))
    print("%-8s decided %d unknown %d EDGE differs %d | runs %d -> %d (%+.0f%%) | sim time %+.0f%% | sequential rounds %d -> %d%s" % (
        name, agg["n"], len(unk), len(mism), agg["runs0"], agg["runs"], 100.0 * (agg["runs"] - agg["runs0"]) / max(1, agg["runs0"]),
        100.0 * (agg["sim"] - agg["sim0"]) / max(1, agg["sim0"]), agg["rounds0"], agg["rounds"], (" | no prior flow: %d" % noprev) if name.startswith("prev") else ""))
    if mism:
        print("   mismatches: " + "; ".join("%s/%s %s s%s today %s policy %s" % (t["req"], t["tid"], t["kernel"], t["seed"], t["E"], e) for t, e in mism[:8]))
    if unk:
        print("   unknown e.g.: " + "; ".join("%s/%s %s s%s needs %s m%d" % (t["req"], t["tid"], t["kernel"], t["seed"], r, m) for t, (r, m) in unk[:5]))

# ---------------------------------------------------------------- ours: stop at the first failing batch
print("\n### Ours: stop a run at its first failing batch (BENCHRES per-batch t; verdict's batch lists)")
agg = collections.Counter(); per_req = collections.defaultdict(collections.Counter); nob = 0
for t in oex:
    r = t["today"]["r"]
    tot_sim = sum(simt(t, *x) or 0 for x in r.tested)
    agg["sim_all"] += tot_sim
    rate = (t["gls_sim_s"] / tot_sim) if t["gls_sim_s"] and tot_sim else None
    for x in r.tested:
        v = r.tested[x]
        if is_pass(v):
            continue
        b = t["bres"].get(x) or ""
        bl = [dict(re.findall(r"(\w+)=(\S+)", l)) for l in b.splitlines() if l.startswith("BENCHRES")]
        bl = [d for d in bl if "batch" in d and "t" in d]
        if not bl:
            nob += 1; continue
        tlast = max(int(d["t"]) for d in bl)
        fb = set()
        for m in re.finditer(r"(MISMATCH|MEMORY wrong|X in a run's result \(SIG\)) in batch\(es\) ([\d,]+)", v):
            fb |= {int(z) for z in m.group(2).split(",")}
        hb = {int(d["batch"]) for d in bl if d.get("completed") != d.get("n")}
        cand = fb | hb
        tb = {int(d["batch"]): int(d["t"]) for d in bl}
        if cand:
            f = min(cand); tf = tb.get(f, tlast)
        else:
            tf = tlast
        th = tb.get(min(hb), tlast) if hb else tlast
        agg["fail_n"] += 1; agg["fail_sim"] += tlast; agg["cut_any"] += tlast - tf; agg["cut_hang"] += tlast - th
        if rate:
            agg["wall_fail"] += tlast * rate; agg["wall_cut_any"] += (tlast - tf) * rate; agg["wall_cut_hang"] += (tlast - th) * rate
    if rate:
        agg["gls_sim_s"] += t["gls_sim_s"]
print("failing runs %d (no BENCHRES: %d); their simulated time = %.0f%% of all runs' simulated time" % (agg["fail_n"], nob, 100.0 * agg["fail_sim"] / agg["sim_all"]))
print("cut at the first failing batch (any failure: HANG, MISMATCH, MEMORY, X): %.0f%% of all simulated time; at the first HANG only: %.0f%%" % (
      100.0 * agg["cut_any"] / agg["sim_all"], 100.0 * agg["cut_hang"] / agg["sim_all"]))
print("wall estimate (task gls-sim wall from phases.txt spread over runs by simulated time): gls-sim %s h; failing runs %s h; cut (any) %s h, cut (HANG only) %s h"
      % (H(agg["gls_sim_s"]), H(agg["wall_fail"]), H(agg["wall_cut_any"]), H(agg["wall_cut_hang"])))

# ---------------------------------------------------------------- extra: Dynamatic failing-run wall not already HANG-cut; ours lower bound; ours phase shares
w_full = sum(t["rec"][x]["wall"] for t in exact for x in t["today"]["r"].tested
             if t["rec"][x]["v"] != "PASS" and t["rec"][x]["ran"] >= t["rec"][x]["calls"] and x != (t["today"]["r"].neg, 0))
w_hang = sum(t["rec"][x]["wall"] for t in exact for x in t["today"]["r"].tested
             if t["rec"][x]["v"] != "PASS" and t["rec"][x]["ran"] < t["rec"][x]["calls"] and x != (t["today"]["r"].neg, 0))
print("\nDynamatic failing search runs: ran every call %s core-h, cut short by the HANG stop %s core-h; at the local 50%% cut fraction: ~%s core-h saved (%.0f%% of %s)"
      % (H(w_full), H(w_hang), H(0.5 * w_full), 100 * 0.5 * w_full / tot["core"], H(tot["core"])))
lbo = collections.Counter(); waste = collections.Counter()
for t in oex:
    r = t["today"]["r"]; L = t["L"]; v = t["verd"]
    fails = [i for i, rr in enumerate(L) if (rr, 0) in r.tested and not is_pass(r.tested[(rr, 0)])]
    ff = min(fails) if fails else len(L)
    need = {("ship", 0)} | {(L[i], 0) for i in range(1, min(ff + 1, len(L)))} | {x for x in r.tested if x[1] > 0}
    lbo["runs"] += len(need); lbo["today"] += r.runs()
    waste["below_ff_m0"] += sum(1 for x in r.tested if x[1] == 0 and x[0] in L and L.index(x[0]) > ff)
    for rr in L:
        if (rr, 1) in r.tested:
            a1, a2 = is_pass(r.tested.get((rr, 1))), is_pass(r.tested.get((rr, 2)))
            if not a1:
                waste["m2_after_m1_fail"] += 1
print("Ours: lower bound for an exact policy (ship, rungs down to the first failure at META 0, today's META 1/2 runs): %d runs of today's %d; "
      "today's extra: %d rungs below the first failure (same batch), %d META 2 runs beside a failing META 1"
      % (lbo["runs"], lbo["today"], waste["below_ff_m0"], waste["m2_after_m1_fail"]))
ph = collections.Counter(); nt = 0
for t in oex:
    txt = RAW.get(f"results/{t['req']}/{t['tid']}/phases.txt") or ""
    if "phase_prof" not in txt:
        continue
    nt += 1
    for l in txt.splitlines():
        m = re.match(r"^(\S+)\s+(\d+)\s+[\d.]+%\s+(\d+)", l)
        if m:
            ph[m.group(1)] += int(m.group(2))
tw = ph["total"]
print("Ours phases.txt over %d tasks: total wall %s h; " % (nt, H(tw)) + ", ".join("%s %s h (%.0f%%)" % (k, H(v), 100.0 * v / tw) for k, v in ph.most_common() if k != "total" and v > 0.005 * tw))
m12 = sum(1 for t in oex for x in t["today"]["r"].tested if x[1] > 0); alln = sum(t["today"]["r"].runs() for t in oex)
print("META 1/2 runs are %d of %d (%.0f%%); each re-runs the per-run steps other than gls-sim for a netlist META 0 already built" % (m12, alln, 100.0 * m12 / alln))

# ---------------------------------------------------------------- per-task tables
with open(OUT + "/dyn_tasks.tsv", "w") as f:
    f.write("req\ttask\tkernel\tseed\tflow\tJ\tsta_gls_ps\tedge_ps\tfirst_fail_ps\teA\tfA\truns\tladder_m0\twindow_m0\tm1\tm2\tcore_s\tlatency_s\tscan_runs\tscan_core_s\tscan_latency_s\n")
    for t in exact:
        r = t["today"]["r"]; g = set(r.grid)
        s2 = dyn_policy(t, t["J"], "today", "scan", kill=True)["r"]
        c, l = r.cost(); c2, l2 = s2.cost()
        f.write("\t".join(map(str, [t["req"], t["tid"], t["kernel"], t["seed"], t["flow"], t["J"], t["mb"], t["E"], t["FF"], t["today"]["eA"], t["today"]["fA"],
            r.runs(), sum(1 for x in r.tested if x[1] == 0 and x[0] in g), sum(1 for x in r.tested if x[1] == 0 and x[0] not in g),
            sum(1 for x in r.tested if x[1] == 1), sum(1 for x in r.tested if x[1] == 2), int(c), int(l), s2.runs(), int(c2), int(l2)])) + "\n")
with open(OUT + "/our_tasks.tsv", "w") as f:
    f.write("req\ttask\tkernel\tseed\tflow\tJ\tchain_len\tedge\tfirst_fail\tedge_index\truns\trungs_m0\tm1m2\tsim_ps\n")
    for t in oex:
        r = t["today"]["r"]
        f.write("\t".join(map(str, [t["req"], t["tid"], t["kernel"], t["seed"], t["flow"], t["J"], len(t["L"]), t["E"], t["FF"],
            t["L"].index(t["E"]) if t["E"] in t["L"] else -1, r.runs(), sum(1 for x in r.tested if x[1] == 0 and x[0] != "ship"),
            sum(1 for x in r.tested if x[1] > 0), sum(simt(t, *x) or 0 for x in r.tested)])) + "\n")
print("\nwrote dyn_tasks.tsv (%d rows), our_tasks.tsv (%d rows)" % (len(exact), len(oex)))
c = collections.Counter(); w = collections.Counter()
for t in exact:
    r = t["today"]["r"]
    for x in r.tested:
        row = t["rec"][x]
        if row["v"] == "PASS" or x == (r.neg, 0):
            continue
        if row["ran"] < row["calls"]: k = "cut short by the HANG stop (ran < calls)"
        elif row["wr"] or row["wc"]: k = "wrong result / cycles, every call ran"
        elif row["hang"]: k = "HANG at the last call"
        else: k = "array / echo / collision only (judged at the end)"
        c[k] += 1; w[k] += row["wall"]
print("Dynamatic failing search runs by kind: " + "; ".join("%s: %d runs, %s core-h" % (k, c[k], H(w[k])) for k in c))
