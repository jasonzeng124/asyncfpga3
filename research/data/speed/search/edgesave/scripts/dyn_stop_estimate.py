#!/usr/bin/env python3
"""dyn_stop_estimate.py RAW_PKL [LOCAL_SWEEP_DIR...] -- what sweep38_stop.patch would have saved on the recorded farm
Dynamatic searches. The farm keeps no per-call log, only each run's row (calls, right, ..., ran, wall_s), so per FAILED
run the first failing call f is bounded: calls 0 .. f-1 are right, so f <= right; the stop cuts calls f+1 .. ran-1.
Each call's simulated time is modelled as (estimator cycles + 16) x period + OV, the estimator's cycles from the staged
export's est.txt (the judge's own expected cycles; a HANG call costs its bound, cycles + cycles/8 + 64 + 16), OV the host's
per-call overhead in ps (argument loads, echo reads, settle times; host38.py), the median fitted on the local per-call
logs (DYNRES t= differences on passing runs, with their own est.txt). Lower bound: f = right (the cut starts as late as the
row allows); upper: f = 0. Wall cut = the run's wall x the cut's share of its modelled time. LOCAL_SWEEP_DIRs (sweeps
with .log / .judge per run): the exact cut from the DYNRES t= of the first failing call, and C0."""
import glob, os, re, sys, collections, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault("REPLAY_RAW", sys.argv[1])
from replay import load_dyn, RAW
SH = "/orcd/scratch/orcd/012/zjason/afpga/shared/dyn38/"
EST = re.compile(r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$", re.M)


def front(t):
    req = t["req"]
    if req.startswith("val_dyn"):
        m = re.search(r"form (\w+)", t["task"]); f = m.group(1) if m else "x2"
        return SH + "front_val" + ("" if f == "x2" else "_" + f)
    for pre, d in (("dynedge38_u4", "front_u4"), ("dynedge38_u8b", "front_u8b"), ("dynedge38_u8", "front_u8"),
                   ("dynedge38_v20", "front_v20"), ("dynedge38_v22", "front_v22")):
        if req.startswith(pre):
            return SH + d
    return SH + "front"


# ---- local per-call logs: exact cut and the per-call overhead C0
loc = []; c0s = []
for sd in sys.argv[2:]:
    for j in sorted(glob.glob(sd + "/p*_m*.judge")):
        lg = j[:-6] + ".log"
        if not os.path.exists(lg):
            continue
        txt = open(lg, errors="replace").read()
        ts = [(int(m.group(1)), int(m.group(2)), int(m.group(3))) for m in re.finditer(r"^DYNRES call=(\d+) fclk_ps=(\d+) .* t=(\d+)", txt, re.M)]
        h = open(j).readline()
        ef = os.environ.get("LOCAL_EST_" + os.path.basename(os.path.dirname(sd.rstrip("/"))))
        if "VERDICT PASS" in h and len(ts) > 2 and ef and os.path.exists(ef):
            cy = [int(x) for x in EST.findall(open(ef).read())]
            for (c0, p0, t0), (c1, p1, t1) in zip(ts, ts[1:]):
                if c1 < len(cy):
                    c0s.append(t1 - t0 - (cy[c1] + 16) * p1)
        if "VERDICT FAIL" not in h or not ts:
            continue
        bad = [int(x) for x in re.findall(r"^  call (\d+) ", open(j).read(), re.M)]
        m = re.search(r"t_end=(\d+)", txt); tend = int(m.group(1)) if m else ts[-1][2]
        tf = dict((c, t) for c, _, t in ts).get(min(bad), tend) if bad else tend
        loc.append((sd, os.path.basename(j), tend, tf))
if loc:
    S = sum(x[2] for x in loc); Sf = sum(x[3] for x in loc)
    print("local per-call logs: %d failing runs in %d sweeps; simulated time after the end of the first failing call: %.1f%% (exact)"
          % (len(loc), len({x[0] for x in loc}), 100.0 * (S - Sf) / S))
    for sd in sorted({x[0] for x in loc}):
        v = [x for x in loc if x[0] == sd]; s = sum(x[2] for x in v); sf = sum(x[3] for x in v)
        print("  %-70s %3d failing runs: %.0f%% cut" % (sd[-70:], len(v), 100.0 * (s - sf) / s))

OV = statistics.median(c0s) if c0s else float(os.environ.get("OV_PS", "550000"))
print("per-call host overhead OV: %.0f ps (%s)" % (OV, "median of %d local call gaps" % len(c0s) if c0s else "default"))
tot = collections.Counter(); per_flow = collections.defaultdict(collections.Counter); miss = collections.Counter()
# SCAN_JSON (optional): a record-stub replay of edge38_scan.patch (chain2.sh's scan_f.json): the runs counted are then the
# walk's run set (calls.txt) instead of the recorded one -- the stop's saving on top of the walk's. A walk run the record
# lacks (a META_SEED of a step that failed in the same batch) has no row and is not counted.
import json
SCAN = json.load(open(os.environ["SCAN_JSON"])) if os.environ.get("SCAN_JSON") else None
if SCAN is not None:
    print("restricted to the walk's run set:", os.environ["SCAN_JSON"])
# REPRO_DIR (optional): stubrec's tasks dir; only tasks today's replay reproduces (REPRO_DIR/TASK/reproduced = yes)
RD = os.environ.get("REPRO_DIR")
for t in load_dyn():
    if RD and open(os.path.join(RD, "%s_%s" % (t["req"], t["tid"]), "reproduced")).read().strip() != "yes":
        miss["not reproduced by today's replay"] += 1; continue
    if SCAN is not None:
        cs = {tuple(map(int, l.split()[:2])) for l in SCAN.get("%s_%s" % (t["req"], t["tid"]), {}).get("calls.txt", "").splitlines() if l.strip()}
        t = dict(t); t["rec"] = {k: v for k, v in t["rec"].items() if k in cs}
    ef = os.path.join(front(t), t["kernel"], "est.txt")
    if not os.path.exists(ef):
        miss["no est.txt"] += 1; continue
    cyc = [int(x) for x in EST.findall(open(ef).read())]
    for (p, m), r in t["rec"].items():
        tot["all_wall"] += r["wall"]; per_flow[t["flow"]]["all_wall"] += r["wall"]
        if r["v"] == "PASS":
            continue
        tot["fail_runs"] += 1; tot["fail_wall"] += r["wall"]
        n, right, ran = r["calls"], r["right"], r["ran"]
        if len(cyc) != n or ran == 0:
            miss["call count differs from est.txt / ran 0"] += 1; continue
        w = [(c + 16) * p + OV for c in cyc[:ran]]
        if r["hang"] and ran:
            w[ran - 1] = (cyc[ran - 1] + cyc[ran - 1] // 8 + 64 + 16) * p + OV
        T = sum(w)
        f_lo = min(right, ran - 1)            # latest possible first failure
        lo = sum(w[f_lo + 1:ran]) / T; hi = sum(w[1:ran]) / T
        tot["cut_lo"] += r["wall"] * lo; tot["cut_hi"] += r["wall"] * hi
        per_flow[t["flow"]]["cut_lo"] += r["wall"] * lo; per_flow[t["flow"]]["cut_hi"] += r["wall"] * hi
        per_flow[t["flow"]]["fail_wall"] += r["wall"]
H = lambda s: "%.1f" % (s / 3600.0)
print("farm, %d tasks: all runs %s core-h, failing runs %d / %s core-h; stop at the first failing call cuts %s .. %s core-h (%.1f .. %.1f %% of all); skipped: %s"
      % (len(load_dyn()), H(tot["all_wall"]), tot["fail_runs"], H(tot["fail_wall"]), H(tot["cut_lo"]), H(tot["cut_hi"]),
         100.0 * tot["cut_lo"] / tot["all_wall"], 100.0 * tot["cut_hi"] / tot["all_wall"], dict(miss)))
for fl in sorted(per_flow):
    d = per_flow[fl]
    print("  %-6s all %7s core-h, failing %6s, cut %6s .. %6s (%.1f .. %.1f %%)" % (fl, H(d["all_wall"]), H(d["fail_wall"]), H(d["cut_lo"]), H(d["cut_hi"]),
          100.0 * d["cut_lo"] / d["all_wall"], 100.0 * d["cut_hi"] / d["all_wall"]))
