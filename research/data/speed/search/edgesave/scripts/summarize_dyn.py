#!/usr/bin/env python3
"""summarize_dyn.py RAW_PKL RS_DIR TASKS_DIR -- the record-stub runs of edge38.sh (all_tasks.sh + compact.py:
RS_DIR/{base,scan_f,scan_p,cachescan_f}.json, per task calls.txt = every (period, META_SEED) the search asked for, in order) against the record and
against replay.py's model of the same policy (refine_scan, J a batch, no kill). Per task: EDGE / FIRST_FAIL equal to
the record's (and between STUB_MISSING=fail / =pass, i.e. the unrecorded runs cannot matter), the run set equal to the
model's, runs, vvp core-h (recorded wall; an unrecorded run -- one whose period already failed at another META_SEED --
costed at the mean recorded wall at its period, as replay.py does), modelled search latency."""
import os, sys, collections, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault("REPLAY_RAW", sys.argv[1])
from replay import load_dyn, dyn_policy
RS = sys.argv[2]; TASKS = sys.argv[3]


import json
_J = {}


def stub(v, name):
    if v not in _J:
        p = os.path.join(RS, v + ".json")
        _J[v] = json.load(open(p)) if os.path.exists(p) else {}
    r = _J[v].get(name, {})
    calls = [tuple(map(int, l.split()[:2])) for l in r.get("calls.txt", "").splitlines() if l.strip()]
    row = r["edge.txt"].strip().splitlines()[-1].split("\t") if r.get("edge.txt") else None
    miss = [l.split() for l in r.get("missing.txt", "").splitlines() if l.strip()]
    return calls, row, miss


def wall(t, x):
    if x in t["rec"]:
        return t["rec"][x]["wall"]
    w = [r["wall"] for (q, m), r in t["rec"].items() if q == x[0]] or [statistics.mean(r["wall"] for r in t["rec"].values())]
    return statistics.mean(w)


agg = collections.defaultdict(collections.Counter); out = []; bad = []
for t in load_dyn():
    name = "%s_%s" % (t["req"], t["tid"])
    J = int(open(os.path.join(TASKS, name, "J")).read()) if os.path.exists(os.path.join(TASKS, name, "J")) else 4
    rep = open(os.path.join(TASKS, name, "reproduced")).read().strip() == "yes"
    cb, rb, _ = stub("base", name); cs, rs_, ms = stub("scan_f", name); cp, rp, _ = stub("scan_p", name)
    cc, rc, _ = stub("cachescan_f", name)
    E, FF = t["E"], t["FF"]
    und = sum(1 for x in ms if x[2] == "NO-FAIL-AT-P")
    ok = rs_ is not None and rs_[7] == E and rs_[8] == FF
    # scan_p runs only the tasks where scan_f asked for a run the record lacks; elsewhere STUB_MISSING is never read
    okp = (rs_ is not None and not ms) or (rp is not None and rs_ is not None and rp[7:9] == rs_[7:9])
    okc = rc is not None and rs_ is not None and rc == rs_ and sorted(cc) == sorted(cs)
    m = dyn_policy(t, J, "today", "scan")
    same_model = (not m["unknown"]) and set(m["r"].tested) == set(cs)
    today = dyn_policy(t, J, "today", "today")
    lat0 = today["r"].cost()[1] if not today["unknown"] else float("nan")
    lat1 = m["r"].cost()[1] if not m["unknown"] else float("nan")
    w0 = sum(r["wall"] for r in t["rec"].values()); w1 = sum(wall(t, x) for x in set(cs))
    o = dict(task=name, kernel=t["kernel"], seed=t["seed"], flow=t["flow"], J=J, reproduced=rep, E=E, FF=FF,
             scan_E=rs_[7] if rs_ else "-", scan_FF=rs_[8] if rs_ else "-", same=ok, miss_pass_same=okp, cache_same=okc,
             model_same=same_model, undecided=und, irrelevant=len(ms) - und, runs0=len(t["rec"]), runs1=len(set(cs)),
             core0=w0, core1=w1, lat0=lat0, lat1=lat1, nm0=rb[11] if rb else "-", nm1=rs_[11] if rs_ else "-")
    out.append(o)
    if rep:
        a = agg["all"]; f = agg[t["flow"]]
        for d in (a, f):
            d["tasks"] += 1; d["same"] += ok; d["okp"] += okp; d["okc"] += okc; d["model"] += same_model; d["und"] += (und > 0)
            d["runs0"] += o["runs0"]; d["runs1"] += o["runs1"]; d["core0"] += w0; d["core1"] += w1; d["lat0"] += lat0; d["lat1"] += lat1
            d["irr"] += o["irrelevant"]
    if rep and not (ok and okp and okc and same_model and und == 0):
        bad.append(o)
with open(os.path.join(RS, "dyn_scan_tasks.tsv"), "w") as f:
    keys = list(out[0].keys()); f.write("\t".join(keys) + "\n")
    for o in out:
        f.write("\t".join(("%.0f" % o[k]) if isinstance(o[k], float) else str(o[k]) for k in keys) + "\n")
H = lambda s: s / 3600.0
for k in ["all"] + sorted(x for x in agg if x != "all"):
    d = agg[k]
    print("%-6s tasks %3d | EDGE/FF = record %3d | unrecorded runs cannot matter (fail=pass) %3d | resumable build (cache+walk) = walk %3d | run set = replay.py model %3d | undecided %d | runs %5d -> %5d (%+.1f%%) | core-h %6.1f -> %6.1f (%+.1f%%) | latency h %6.1f -> %6.1f (%+.1f%%) | unrecorded irrelevant runs %d"
          % (k, d["tasks"], d["same"], d["okp"], d["okc"], d["model"], d["und"], d["runs0"], d["runs1"], 100.0 * (d["runs1"] / d["runs0"] - 1),
             H(d["core0"]), H(d["core1"]), 100.0 * (d["core1"] / d["core0"] - 1), H(d["lat0"]), H(d["lat1"]), 100.0 * (d["lat1"] / d["lat0"] - 1), d["irr"]))
print("not reproduced by today's replay (excluded above):", [o["task"] for o in out if not o["reproduced"]])
for o in bad[:20]:
    print("CHECK", o)
