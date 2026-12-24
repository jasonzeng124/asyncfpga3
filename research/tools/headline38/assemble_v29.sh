#!/bin/bash
# assemble_v29.sh -- flow v29's headline row (PROGRAM: ours / Dynamatic per-call time, both at the GLS edge, same input;
# form-matched: an x4 route against Dynamatic built from the same x4 input). Flow v29 = c42537904d (trip fusion, the lap
# cut, the sink-class split, x4 by measurement; research/data/tripfuse/README.md "Flow v29 declared").
#
# Ours: one row per (kernel, seed) of the 38 kernels x 4 seeds, the edge of the route flow v29 ships there, chosen as
# research/data/tripfuse/edge_comp.py chooses it: the composition's own route's edge (parts comp*: tripsplit3_a's
# image_resize / share_test_2, x4all_*'s x4-shipped routes, comprest_a's digitdiv / digitsum / single_loop), else the
# arm + cut's (parts cut*: tripcut_a's routes, which =3 and X4_ALWAYS leave alone; for an x4 kernel only where
# x4all_*'s sdf is tripcut_a's). Rows from origin/claude/cluster results/tfedge_PART/T/result.txt (edge_tasks.txt order).
# Two extra columns: form (x4 when the route's spec builds from cloud/fixtures/frontend_u4, else x2) and spec.
#
# Dynamatic, form-matched (dyn_v29s.tsv): dyn_v26s.tsv (x2 rows; x4 rows for countloop / xorshift / twoloops / quadrec
# from dynedge38_u4s), with each (kernel, seed) where ours is x4 and dyn_v26s is x2 replaced by its dynedge38_u4b row
# (research/data/dynsame/k_u4b.txt). Checked: every x4 row of ours has an x4 Dynamatic row and no x2 row of ours an x4 one.
# Dynamatic, its faster form (dyn_v29best.tsv; NOT the headline, the sensitivity dynedge38_u4b's header promises): per
# (kernel, seed), of its x2 row (dyn_v24.tsv for the 4 u4s kernels, else dyn_v26s.tsv) and its x4 row where one exists,
# the smaller edge_ps x cycles.
# A farm task with no result may be taken from its local rerun (LOCAL below). A row not landed is status MISSING (table38.py leaves it out); the tables then say PARTIAL at their head.
# Writes research/data/headline38/{ours_v29.tsv, dyn_v29s.tsv, dyn_v29best.tsv, table_v29s.txt, table_v29best.txt}.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38
git fetch -q origin claude/cluster 2>/dev/null
# Dynamatic tasks the farm never reported, run locally (request body at a later commit): research/data/dynsame/local_u4b/K_sS/
# (collect38.sh's local-root form). Listed first, so a farm row for the same (kernel, seed) replaces it.
research/tools/dyn38/collect38.sh $( [ -d research/data/dynsame/local_u4b ] && echo research/data/dynsame/local_u4b ) \
  origin/claude/cluster:results/dynedge38_u4b origin/claude/cluster:results/dynedge38_u4bc \
  > $H/dynedge38_u4b.tsv 2> $H/dynedge38_u4b.sum
# dynedge38_u4bc (2026-12-22) continued u4b's fold64 s2 / s3 / s4 (tasks 2-4, the same k_u4b.txt lines); listed last, so
# its rows replace u4b's MISSING ones.
python3 - <<'PY' || exit 1
import collections, csv, os, re, subprocess, sys
H = "research/data/headline38"
X4 = {"countloop", "fold64", "horner", "iterative_sqrt", "lfsrfind", "quadrec", "twoloops", "varshift", "xorshift"}
S3 = {"image_resize", "share_test_2"}
U4S = {"countloop", "xorshift", "twoloops", "quadrec"}
# farm tasks with no result, rerun locally (the request's body at a later commit; research/JOURNAL.md says why)
LOCAL = {("comp2", 1): "research/data/tripfuse/local_comp2_t1/result.txt",   # fold64 s1 x4: preempted, then TIMEOUT
         ("comp4", 1): "research/data/tripfuse/local_comp4_t1/result.txt"}   # digitdiv s1: insurance, farm task near its limit
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()


def show(path):
    return subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True).stdout


def kv(text):
    l = [x for x in text.splitlines() if "status=" in x]
    return dict(re.findall(r"(\w+)=(\S+)", l[0])) if l else None


def side(p):
    for s in ("v28", "cut", "comp"):
        if p.startswith(s):
            return s
    return "arm"


# every (kernel, seed)'s comp / cut entries: (part, task, spec, result dict or None)
ent, n = collections.defaultdict(dict), collections.Counter()
for l in open("research/data/tripfuse/edge_tasks.txt"):
    if l.startswith("#") or not l.strip():
        continue
    p, spec, _ = l.rstrip("\n").split("\t")
    n[p] += 1
    if side(p) not in ("cut", "comp"):
        continue
    k, s = re.search(r"/([a-z0-9_]+)_s(\d)\.spec$", spec).groups()
    d = kv(show("results/tfedge_%s/%d/result.txt" % (p, n[p])))
    if (p, n[p]) in LOCAL and not (d and d.get("status")) and os.path.exists(LOCAL[(p, n[p])]):
        d = kv(open(LOCAL[(p, n[p])]).read())       # a farm task with no result, rerun locally
    ent[(k, int(s))][side(p)] = (p, n[p], spec, d)


def first_sdf(r):
    m = re.search(r"sdf=([0-9a-f]+)", r)
    return m.group(1) if m else None


def choose(k, s, v):
    """(entry, why) as edge_comp.py's comp_row; entry None when flow v29's route has no edge part yet"""
    if "comp" in v:
        return v["comp"], "own"
    if k in S3:
        return None, "own route's edge part missing"
    if k not in X4:
        return v.get("cut"), "= arm + cut"
    spec = v.get("cut", (None, None, "", None))[2]
    t = re.search(r"farm results tripcut_a/(\d+)", open(spec).read()) if spec else None
    for q in ("x4all_a", "x4all_b"):
        r = show("results/%s/%s/result.txt" % (q, t.group(1))) if t else ""
        if "status=" in r:
            if first_sdf(r) and first_sdf(r) == first_sdf(show("results/tripcut_a/%s/result.txt" % t.group(1))):
                return v.get("cut"), "= arm + cut (same sdf)"
            return None, "own route (%s) in no comp part" % q
    return None, "x4all row not landed"


ours, form, bad = [], {}, []
for (k, s), v in sorted(ent.items()):
    e, why = choose(k, s, v)
    if e is None:
        bad.append("%s s%d: %s" % (k, s, why)); continue
    p, t, spec, d = e
    f = "x4" if re.search(r"^MLIR=cloud/fixtures/frontend_u4/", open(spec).read(), re.M) else "x2"
    form[(k, str(s))] = f
    d = dict(d) if d and d.get("status") else {"status": "MISSING"}
    if d.get("kernel", k) != k:
        sys.exit("assemble_v29: tfedge_%s task %d is %s, not %s" % (p, t, d.get("kernel"), k))
    d["kernel"], d["seed"] = k, str(s)
    ours.append([p, str(t)] + [d.get(x, "NA") for x in keys] + [f, spec])
if bad:
    sys.exit("assemble_v29: no edge part for: " + "; ".join(bad))
with open(H + "/ours_v29.tsv", "w") as o:
    o.write("\t".join(["part", "task"] + keys + ["form", "spec"]) + "\n")
    for r in ours:
        o.write("\t".join(r) + "\n")


def rows(p):
    with open(p) as f:
        return list(csv.DictReader(f, delimiter="\t"))


v26, v24, u4b = rows(H + "/dyn_v26s.tsv"), rows(H + "/dyn_v24.tsv"), rows(H + "/dynedge38_u4b.tsv")
hdr = list(v26[0].keys())
want = [tuple(l.split()) for l in open("research/data/dynsame/k_u4b.txt") if l.strip() and not l.startswith("#")]
byks = lambda rs: {(r["kernel"], r["seed"]): r for r in rs}
B26, B24, BU = byks(v26), byks(v24), byks(u4b)
missing = lambda k, s: dict({h: "NA" for h in hdr}, kernel=k, seed=s, status="MISSING")
dform = {ks: ("x4" if ks[0] in U4S else "x2") for ks in B26}
matched = []
for r in v26:
    ks = (r["kernel"], r["seed"])
    if ks in want:
        matched.append(BU.get(ks) or missing(*ks)); dform[ks] = "x4"
    else:
        matched.append(r)
err = ["%s s%s: ours %s, Dynamatic %s" % (k, s, f, dform.get((k, s))) for (k, s), f in sorted(form.items())
       if dform.get((k, s)) != f]
if err:
    sys.exit("assemble_v29: forms do not match: " + "; ".join(err))
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r.get("status") == "OK" else float("inf")
best, pick = [], collections.Counter()
for r in v26:
    ks = (r["kernel"], r["seed"])
    x2 = B24.get(ks) if ks[0] in U4S else r
    x4 = r if ks[0] in U4S else BU.get(ks)
    c = [(cost(x), f, x) for f, x in (("x2", x2), ("x4", x4)) if x]
    c = [x for x in c if x[0] < float("inf")]
    if not c:
        best.append(missing(*ks)); continue
    b = min(c, key=lambda x: x[0]); best.append(b[2])
    if x4 is not None:
        pick["%s %s" % (ks[0], b[1])] += 1
for name, rs in (("dyn_v29s.tsv", matched), ("dyn_v29best.tsv", best)):
    with open(H + "/" + name, "w") as o:
        o.write("\t".join(hdr) + "\n")
        for r in rs:
            o.write("\t".join(r.get(h, "NA") for h in hdr) + "\n")
nx4 = sum(f == "x4" for f in form.values())
print("assemble_v29: ours %d rows (%d x4, %d MISSING); Dynamatic form-matched %d rows (%d MISSING); faster form picks: %s"
      % (len(ours), nx4, sum(r[2] == "MISSING" for r in ours), len(matched),
         sum(r["status"] == "MISSING" for r in matched), ", ".join("%s %d" % kv for kv in sorted(pick.items())) or "-"))
PY
# While rows are MISSING, a (kernel, seed) missing on one side is left out on the other too (status UNPAIRED in the
# copies table38.py reads): table38.py means each side over its own rows, so a kernel with x4 seeds not landed on one
# side would compare x2-only means against all seeds. With nothing MISSING the copies equal the files (table38's method).
TD=$(mktemp -d)
for v in s best; do
  D=$H/dyn_v29$v.tsv
  python3 - $H/ours_v29.tsv $D $TD/ours.tsv $TD/dyn.tsv <<'PY'
import sys
def load(p):
    L = open(p).read().rstrip("\n").split("\n"); h = L[0].split("\t")
    return h, [l.split("\t") for l in L[1:]]
ho, O = load(sys.argv[1]); hd, D = load(sys.argv[2])
ko = lambda r: (r[ho.index("kernel")], r[ho.index("seed")]); kd = lambda r: (r[hd.index("kernel")], r[hd.index("seed")])
mo = {ko(r) for r in O if r[ho.index("status")] == "MISSING"}; md = {kd(r) for r in D if r[hd.index("status")] == "MISSING"}
for p, h, R, k, other in ((sys.argv[3], ho, O, ko, md), (sys.argv[4], hd, D, kd, mo)):
    with open(p, "w") as f:
        f.write("\t".join(h) + "\n")
        for r in R:
            if k(r) in other and r[h.index("status")] != "MISSING":
                r = list(r); r[h.index("status")] = "UNPAIRED"
            f.write("\t".join(r) + "\n")
PY
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $H/ours_v29.tsv | wc -l); nd=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $D | wc -l)
  { [ $((no + nd)) -gt 0 ] && echo "PARTIAL: $no of ours, $nd of Dynamatic's rows not landed (status MISSING; their other side left out), $(date -u +%FT%TZ)"
    [ $v = best ] && echo "NOT THE HEADLINE: Dynamatic at its faster form per (kernel, seed) (x2 or x4), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/ours.tsv $TD/dyn.tsv; } > $H/table_v29$v.txt
done
rm -rf "$TD"
tail -3 $H/table_v29s.txt | head -1; tail -3 $H/table_v29best.txt | head -1
