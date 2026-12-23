#!/bin/bash
# assemble_val.sh [HEADLINE_S HEADLINE_BEST] -- the validation table (research/data/validation/README.md "Method" and "Our
# edge"): ours / Dynamatic per call set, both at the GLS edge, as research/tools/headline38/assemble_v29.sh / v30.sh build
# the headline's, on the held-out set; reported BESIDE the 37 (HEADLINE_S / HEADLINE_BEST, default the v30 tables), never
# merged into them.
#   - ours (ours_val.tsv): per (kernel, seed), the edge of the route that ships (edge_tasks.txt line N; the request whose
#     #CLUSTER array holds N, val_edge_*; origin/claude/cluster results/REQ/N/result.txt); not landed = MISSING.
#   - Dynamatic, every task (dyn_all.tsv: collect38.sh's columns + form + calls): tasks_dyn.txt line N from the val_dyn_*
#     request holding N (a later request in VAL_DYN's order replaces an earlier one: val_dyn_s1r reran 7 of s1m's tasks);
#     a task in no such request is NOT-FILED (modul64's, which Dynamatic refuses; matrix's, withdrawn unrun).
#   - Dynamatic form-matched (dyn_vals.tsv): per (kernel, seed) of ours, its row of the form ours ships (x2 / x4 = u4 / p8).
#   - Dynamatic at its faster form (dyn_valbest.tsv; NOT the headline's column): per (kernel, seed) of ours, of its OK rows
#     the smallest edge_ps x cycles; none OK: the form-matched row.
#   - a (kernel, seed) MISSING on one side is left out on the other (UNPAIRED), as assemble_v30.sh; a Dynamatic route that
#     landed without an edge (BUILD-FAILED: test_memory_18 s2's placer bug) is a lost route on its side only (table38.py:
#     each side's mean over the routes it has), as in the headline.
#   - calls.tsv: calls per kernel (Dynamatic's result lines' calls=, the same vector file both sides run) for table38.py's
#     diagnostic column.
#   - refusals.txt: the kernels with no ratio, each with its reason (README "The 21 on today's flow", "matrix"; expint /
#     modul64 from the routes).
#   - summary.txt: for the set and for the 37, side by side: geomean, median, faster / slower count, kernels above 1.5x,
#     the geomean without the four biggest wins (the four smallest ratios); form-matched and faster-form.
# Writes research/data/validation/table/{ours_val.tsv, dyn_all.tsv, dyn_vals.tsv, dyn_valbest.tsv, calls.tsv,
# table_vals.txt, table_valbest.txt, refusals.txt, summary.txt}.
set -uo pipefail
cd "$(dirname "$0")/../../.."; V=research/data/validation; T=$V/table; H=research/data/headline38; mkdir -p $T
HS=${1:-$H/table_v30s.txt}; HB=${2:-$H/table_v30best.txt}
git fetch -q origin claude/cluster 2>/dev/null
VAL_DYN=${VAL_DYN:-"val_dyn_s1m val_dyn_s1r val_dyn_s2n val_dyn_s3n val_dyn_s4n val_dyn_pr"} python3 - <<'PY' || exit 1
import os, re, subprocess
V, T, REF = "research/data/validation", "research/data/validation/table", "origin/claude/cluster"
RQ = "research/cluster/requests"

def show(p):
    r = subprocess.run(["git", "show", "%s:%s" % (REF, p)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None

def arr(req):
    m = re.search(r"^#CLUSTER array=(\S+)", open("%s/%s.sh" % (RQ, req)).read(), re.M)
    s = set()
    for part in m.group(1).split(","):
        a, _, b = part.partition("-")
        s.update(range(int(a), int(b or a) + 1))
    return s

def lines(f):
    return [l.split() for l in open(f) if l.strip() and not l.startswith("#")]

def resline(req, n):
    t = show("results/%s/%d/result.txt" % (req, n))
    if t is None:
        return None
    L = [x for x in t.splitlines() if "status=" in x]
    return L[-1] if L else None

# ours
E = lines(V + "/edge_tasks.txt")
reqs = sorted(f[:-3] for f in os.listdir(RQ) if re.match(r"val_edge_\w+\.sh$", f))
holder = {}
for q in reqs:
    for n in arr(q):
        holder[n] = q
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs kwin kwtail kwin_edge".split()   # kwin (ship's) / kwtail / kwin_edge: the kernel window (ps; research/data/kwin), NA before it
hdr = ["part", "task"] + keys + ["form", "spec"]
ours = []
for n, (f, k, s) in enumerate(E, 1):
    q = holder.get(n)
    ln = resline(q, n) if q else None
    d = dict(re.findall(r"(\w+)=(\S+)", ln)) if ln else {"status": "MISSING"}
    d["kernel"], d["seed"] = k, s
    if q is None:
        d["status"] = "MISSING"
    ours.append(dict({x: d.get(x, "NA") for x in keys}, part=q or "-", task=str(n), form=f,
                     spec="%s/specs/%s/%s_s%s.spec" % (V, f, k, s)))
with open(T + "/ours_val.tsv", "w") as o:
    o.write("\t".join(hdr) + "\n")
    for r in ours:
        o.write("\t".join(r[h] for h in hdr) + "\n")

# Dynamatic
D = lines(V + "/tasks_dyn.txt")
dh = "kernel seed status sta_ps edge_ps first_fail_ps ratio cycles nextpnr_ps sta_dyncorner_ps negctl flipctl runs sim_wall_s".split()
got, filed = {}, set()
for q in os.environ["VAL_DYN"].split():
    filed |= arr(q)
    for n in sorted(arr(q)):
        ln = resline(q, n)
        if ln:
            got[n] = (q, ln)
dyn = []
for n, (k, s, f) in enumerate(D, 1):
    q, ln = got.get(n, ("-", ""))
    d = dict(re.findall(r"(\w+)=(\S+)", ln)) if ln else {"status": "MISSING" if n in filed else "NOT-FILED"}
    neg = re.search(r"negctl_(\w+)", ln); fl = re.search(r"flip_(\w+)", ln)
    r = dict(kernel=k, seed=s, status=d.get("status", "?"), sta_ps=d.get("sta_gls_ps", "-"), edge_ps=d.get("edge_ps", "-"),
             first_fail_ps=d.get("first_fail_ps", "-"), ratio=d.get("ratio", "-"), cycles=d.get("cycles", "-"),
             nextpnr_ps=d.get("nextpnr_ps", "-"), sta_dyncorner_ps=d.get("sta_meas_ps", "-"),
             negctl=neg.group(1) if neg else "-", flipctl=fl.group(1) if fl else "-", runs=d.get("runs", "-"),
             sim_wall_s=d.get("sim_wall_s", "-"), form=f, calls=d.get("calls", "-"), req=q, task=str(n))
    if ln and d.get("kernel", k) != k:
        raise SystemExit("assemble_val: %s task %d is kernel %s, tasks_dyn.txt says %s" % (q, n, d.get("kernel"), k))
    dyn.append(r)
with open(T + "/dyn_all.tsv", "w") as o:
    h2 = dh + ["form", "calls", "req", "task"]
    o.write("\t".join(h2) + "\n")
    for r in dyn:
        o.write("\t".join(r[h] for h in h2) + "\n")
by = {}
for r in dyn:
    by.setdefault((r["kernel"], r["seed"]), {})[r["form"]] = r
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r["status"] == "OK" else float("inf")
miss = lambda k, s: dict({h: "NA" for h in dh}, kernel=k, seed=s, status="MISSING")
ds, db, picks = [], [], []
for r in ours:
    ks = (r["kernel"], r["seed"]); fs = by.get(ks, {})
    m = fs.get(r["form"]) or miss(*ks)
    ds.append(m)
    ok = [x for x in fs.values() if x["status"] == "OK"]
    b = min(ok, key=cost) if ok else m
    db.append(b)
    if b is not m:
        picks.append("%s_s%s:%s" % (ks[0], ks[1], b["form"]))
for name, rs in (("dyn_vals.tsv", ds), ("dyn_valbest.tsv", db)):
    with open(T + "/" + name, "w") as o:
        o.write("\t".join(dh) + "\n")
        for r in rs:
            o.write("\t".join(r.get(h, "NA") for h in dh) + "\n")
calls = {}
for r in dyn:
    if r["calls"] != "-":
        calls.setdefault(r["kernel"], set()).add(r["calls"])
bad = {k: v for k, v in calls.items() if len(v) != 1}
if bad:
    raise SystemExit("assemble_val: calls differ across a kernel's tasks: %s" % bad)
with open(T + "/calls.tsv", "w") as o:
    o.write("# calls per kernel in the call set both sides run: Dynamatic's result lines' calls= (exp38.py), made by assemble_val.sh\n")
    for k in sorted(calls):
        o.write("%s\t%s\n" % (k, next(iter(calls[k]))))
for k in {r["kernel"] for r in ours} - set(calls):
    with open(T + "/calls.tsv", "a") as o:
        o.write("%s\t0\n" % k)   # no Dynamatic row landed yet: the diagnostic column only (table38.py)
oursk = {r["kernel"] for r in ours}
# refusals: the kernels with no ratio, each with its reason (static ones from the README; the routed ones from the data)
WHY = {"test_constant_array": "bdc refuses it: its parser has no handshake.ram (the constant array as a ROM); neither side built",
       "matvec": "bdc refuses it: m[100][100] is 16384 words of address space, one bd_mem is 1024; neither side built",
       "complexdiv": "Dynamatic's frontend refuses it (Not implemented llvm intrinsic function handling); neither side builds",
       "external_integration": "Dynamatic's frontend refuses it (Not implemented llvm intrinsic function handling); neither side builds",
       "matrix": "not measurable by the headline's harness: one call is 27000 multiply-adds (~1.35 ms), over the GLS judge's"
                 " 1.2 ms batch bound (README 'matrix', PREDICTION 08:40 held)"}
rt = {}
for l in open(V + "/specs/routes.tsv"):
    q, t, f, k, s, st, lat = (l.rstrip("\n").split("\t") + [""] * 7)[:7]
    rt.setdefault(k, []).append("s%s %s %s" % (s, f, st))
dk = {r["kernel"] for r in dyn}
with open(T + "/refusals.txt", "w") as o:
    for k in ["test_constant_array", "matvec", "complexdiv", "external_integration"]:
        o.write("%s\tno row\t%s\n" % (k, WHY[k]))
    for k in sorted({b[0] for b in lines(V + "/tasks_build.txt")}):
        if k in oursk and k in dk:
            continue
        if k not in oursk:
            dd = "; ".join("s%s %s %s" % (r["seed"], r["form"], r["status"]) for r in dyn if r["kernel"] == k) or "none filed"
            o.write("%s\tno row\t%s. Ours: %s. Dynamatic: %s\n" % (k, WHY.get(k, "no shipped route on our side"),
                    ", ".join(sorted(rt.get(k, []))), dd))
        else:
            o.write("%s\tours only\tDynamatic refuses it (dynamatic-opt fails on an i128 constant LLVM makes from the 64-bit"
                    " funnel shift); our edges are in ours_val.tsv, outside every ratio\n" % k)
nm = sum(r["status"] == "MISSING" for r in ours)
print("assemble_val: ours %d rows (%d MISSING) on %d kernels; Dynamatic %d tasks (%d MISSING); form-matched %d MISSING;"
      " faster form differs from the form-matched on %d: %s" % (len(ours), nm, len(oursk), len(dyn),
      sum(r["status"] == "MISSING" for r in dyn), sum(r["status"] == "MISSING" for r in ds), len(picks), " ".join(picks) or "-"))
PY
# pairing, as assemble_v30.sh: a (kernel, seed) MISSING on one side is UNPAIRED on the other; a kernel with no Dynamatic
# task (modul64: Dynamatic refuses it) is left out of the table (refusals.txt says so)
TD=$(mktemp -d)
for v in s best; do
  D=$T/dyn_val$v.tsv
  python3 - $T/ours_val.tsv $D $TD/ours.tsv $TD/dyn.tsv $V/tasks_dyn.txt <<'PY'
import sys
def load(p):
    L = open(p).read().rstrip("\n").split("\n"); h = L[0].split("\t")
    return h, [l.split("\t") for l in L[1:]]
ho, O = load(sys.argv[1]); hd, D = load(sys.argv[2])
dk = {l.split()[0] for l in open(sys.argv[5]) if l.strip() and not l.startswith("#")}
ko = lambda r: (r[ho.index("kernel")], r[ho.index("seed")]); kd = lambda r: (r[hd.index("kernel")], r[hd.index("seed")])
O = [r for r in O if r[ho.index("kernel")] in dk]
mo = {ko(r) for r in O if r[ho.index("status")] == "MISSING"}; md = {kd(r) for r in D if r[hd.index("status")] == "MISSING"}
for p, h, R, k, other in ((sys.argv[3], ho, O, ko, md), (sys.argv[4], hd, D, kd, mo)):
    with open(p, "w") as f:
        f.write("\t".join(h) + "\n")
        for r in R:
            if k(r) in other and r[h.index("status")] != "MISSING":
                r = list(r); r[h.index("status")] = "UNPAIRED"
            f.write("\t".join(r) + "\n")
PY
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $T/ours_val.tsv | wc -l); nd=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $D | wc -l)
  { echo "VALIDATION SET (research/data/validation/README.md): beside the headline's 37, never merged into it; flow v30, $(date -u +%FT%TZ)"
    [ $((no + nd)) -gt 0 ] && echo "PARTIAL: $no of ours, $nd of Dynamatic's rows not landed (status MISSING; their other side left out)"
    [ $v = best ] && echo "NOT THE HEADLINE'S COLUMN: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/ours.tsv $TD/dyn.tsv --same "" --calls $T/calls.tsv
    echo; echo "No ratio (refusals.txt):"; sed 's/^/  /' $T/refusals.txt; } > $T/table_val$v.txt
done
rm -rf "$TD"
# the set beside the 37: the per-kernel ratios read back from each table38.py table
python3 - $T/table_vals.txt $T/table_valbest.txt "$HS" "$HB" > $T/summary.txt <<'PY'
import math, re, statistics as st, sys
def ratios(p):
    r = {}
    for l in open(p):
        m = re.match(r"\| (\S+) \| [^|]+ \| [^|]+ \| [^|]+ \| \*\*([0-9.]+)\*\*", l)
        if m:
            r[m.group(1)] = float(m.group(2))
    return r
def stats(r):
    v = sorted(r.values()); g = lambda x: math.exp(sum(map(math.log, x)) / len(x)) if x else float("nan")
    return dict(n=len(v), geo=g(v), med=st.median(v) if v else float("nan"), fast=sum(x < 1 for x in v),
                slow=sum(x > 1 for x in v), even=sum(x == 1 for x in v),
                above=", ".join(k for k in sorted(r) if r[k] > 1.5) or "-", geo4=g(v[4:]),
                wins=", ".join("%s %.3f" % (k, r[k]) for k in sorted(r, key=r.get)[:4]))
print("ours / Dynamatic, both at the GLS edge (geomean of the per-kernel mean over seeds; table38.py). The set's rows are in")
print("table_vals.txt / table_valbest.txt; the 37's are the headline's. Never merged.\n")
print("| column | set | kernels | geomean | median | faster / slower | above 1.5x | geomean without the 4 biggest wins | the 4 biggest wins |")
print("|---|---|---|---|---|---|---|---|---|")
for col, (a, b) in (("form-matched (the headline's)", (sys.argv[1], sys.argv[3])), ("Dynamatic's faster form", (sys.argv[2], sys.argv[4]))):
    for name, p in (("validation", a), ("the 37", b)):
        s = stats(ratios(p))
        print("| %s | %s | %d | **%.3f** | %.3f | %d / %d%s | %s | %.3f | %s |" % (col, name, s["n"], s["geo"], s["med"], s["fast"],
              s["slow"], (" (%d at 1.000)" % s["even"]) if s["even"] else "", s["above"], s["geo4"], s["wins"]))
for p in sys.argv[1:3]:
    h = [l.strip() for l in open(p) if l.startswith("PARTIAL")]
    if h:
        print("\n%s: %s" % (p.split("/")[-1], h[0]))
PY
cat $T/summary.txt
