#!/bin/bash
# assemble_v30.sh -- flow v30's headline row (PROGRAM: ours / Dynamatic per-call time, both at the GLS edge, same input;
# form-matched). Flow v30 = flow v29 + p8 (predicated loops at K = 8) tried by measurement + fusion caps 128
# (research/data/pred8v29/README.md "Flow v30 declared"). Only the kernels with a p8 form can differ from v29, so the row
# is v29's with those (kernel, seed) replaced:
#   - P8 = the (kernel, seed) where v30 ships p8, by suite_x4.sh's rule on the A/B (research/data/pred8v29/
#     results_local.txt against control_v29.txt, v29's routes): the K = 8 route PASSES, is rule-clean (v29's are), and
#     its lat_call_sum_ns is strictly smaller. The cap-dependent kernels' K = 8 rows are part pred8c128's (caps 128 =
#     v30's default), the others pred8_v29's. Kernels outside the headline (isprime, gcd) are not in v29's rows.
#   - ours: for (kernel, seed) in P8, our edge on the K = 8 route (research/tools/ouredge/edge_task.sh on
#     research/data/pred8v29/specs/K_sS.spec; results research/data/pred8v29/ours_local/K_sS/result.txt), form p8;
#     else v29's row (ours_v29.tsv).
#   - Dynamatic, form-matched (dyn_v30s.tsv): for (kernel, seed) in P8, Dynamatic built from the same K = 8 input
#     (research/tools/dyn38/run38.sh on $SHARED/dyn38/front_p8; results research/data/pred8v29/dyn_local/K_sS/, read by
#     collect38.sh); else v29's form-matched row (dyn_v29s.tsv).
#   - Dynamatic at its faster form (dyn_v30best.tsv; NOT the headline): v29's faster-form row (x2 / x4), replaced by its
#     K = 8 row where that has the smaller edge_ps x cycles.
# A row not landed is status MISSING, and its other side UNPAIRED (left out), as assemble_v29.sh does; the tables then
# say PARTIAL at their head. Writes research/data/headline38/{ours_v30.tsv, dyn_p8.tsv, dyn_v30s.tsv, dyn_v30best.tsv,
# table_v30s.txt, table_v30best.txt}.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; P=research/data/pred8v29
research/tools/dyn38/collect38.sh $P/dyn_local > $H/dyn_p8.tsv 2> $H/dyn_p8.sum
python3 - <<'PY' || exit 1
import csv, re, sys
H, P = "research/data/headline38", "research/data/pred8v29"
CAPDEP = {"collatz", "collatz64", "gcd", "ipow", "isprime", "sqrtsub"}   # K = 8 emission depends on the caps (v30_adopt/checks.txt)
ctl = {}
for l in open(P + "/control_v29.txt"):
    m = re.match(r"(\S+) (\d) \S+ :: (.*)", l)
    if m:
        ctl[(m.group(1), m.group(2))] = dict(re.findall(r"(\w+)=(\S+)", m.group(3)))
k8 = {}
for l in open(P + "/results_local.txt"):
    m = re.match(r"(\S+) (\d+) :: (\S+) (\d) (.*)", l)
    if not m:
        continue
    part, t, k, s, rest = m.groups()
    if k == "isprime" and int(t) >= 33:       # the K = 4 control tasks
        continue
    if (k in CAPDEP) != (part == "pred8c128"):
        continue
    k8[(k, s)] = dict(re.findall(r"(\w+)=(\S+)", rest))
p8, why = set(), []
for ks, d in sorted(k8.items()):
    c = ctl.get(ks)
    if c is None:
        continue
    ok = d.get("status") == "PASS" and (c.get("rule") != "clean" or d.get("rule") == "clean") \
        and float(d.get("lat_call_sum_ns", "inf")) < float(c["lat_call_sum_ns"])
    if ok:
        p8.add(ks)
    else:
        why.append("%s s%s: %s" % (ks[0], ks[1], d.get("status") if d.get("status") != "PASS" else "slower"))


def load(p):
    with open(p) as f:
        rd = csv.DictReader(f, delimiter="\t")
        r = list(rd)
    return list(rd.fieldnames), r


_, D8 = load(H + "/dyn_p8.tsv")
B8 = {(r["kernel"], r["seed"]): r for r in D8}
# A (kernel, seed) in P8 whose Dynamatic K = 8 route landed without an edge (BUILD-FAILED, GLS-FAILED, ...; not a run
# still going, which is absent = MISSING) has no same-input pair: it is compared both without p8 (PROGRAM), i.e. v29's
# pair for that seed on both sides. (v29's rule, which leaves a failed Dynamatic route out of Dynamatic's mean only,
# would average our K = 8 routes against Dynamatic's other-form routes once a kernel's forms differ by seed: ipow.)
# Decided 2026-12-17 02:5x UTC on ipow s1 / s2, before ipow s4 landed.
nodyn = sorted(ks for ks in p8 if ks in B8 and B8[ks]["status"] not in ("OK", "MISSING"))
p8 -= set(nodyn)
with open(H + "/p8_bothwithout.txt", "w") as o:
    for ks in nodyn:
        o.write("%s s%s (Dynamatic's K = 8 %s)\n" % (ks[0], ks[1], B8[ks]["status"]))
ho, O = load(H + "/ours_v29.tsv")
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
out = []
for r in O:
    ks = (r["kernel"], r["seed"])
    if ks in p8:
        f = "%s/ours_local/%s_s%s/result.txt" % (P, ks[0], ks[1])
        try:
            d = dict(re.findall(r"(\w+)=(\S+)", [x for x in open(f).read().splitlines() if "status=" in x][-1]))
        except (OSError, IndexError):
            d = {"status": "MISSING"}
        d["kernel"], d["seed"] = ks
        r = dict({h: "NA" for h in ho}, part="p8loc", task="-", form="p8",
                 spec="%s/specs/%s_s%s.spec" % (P, ks[0], ks[1]), **{x: d.get(x, "NA") for x in keys})
    out.append(r)
with open(H + "/ours_v30.tsv", "w") as o:
    o.write("\t".join(ho) + "\n")
    for r in out:
        o.write("\t".join(r[h] for h in ho) + "\n")
hd, DS = load(H + "/dyn_v29s.tsv")
_, DB = load(H + "/dyn_v29best.tsv")
missing = lambda k, s: dict({h: "NA" for h in hd}, kernel=k, seed=s, status="MISSING")
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r and r.get("status") == "OK" else float("inf")
ds, db, picks = [], [], 0
for r, b in zip(DS, DB):
    ks = (r["kernel"], r["seed"])
    assert ks == (b["kernel"], b["seed"])
    ds.append((B8.get(ks) or missing(*ks)) if ks in p8 else r)
    if ks in B8 and cost(B8[ks]) < cost(b):
        db.append(B8[ks]); picks += 1
    else:
        db.append(b)
for name, rs in (("dyn_v30s.tsv", ds), ("dyn_v30best.tsv", db)):
    with open(H + "/" + name, "w") as o:
        o.write("\t".join(hd) + "\n")
        for r in rs:
            o.write("\t".join(r.get(h, "NA") for h in hd) + "\n")
print("assemble_v30: p8 ships on %d (kernel, seed) of the headline: %s" % (len(p8), " ".join("%s_s%s" % x for x in sorted(p8))))
print("assemble_v30: p8 not shipped: %s" % ("; ".join(why) or "-"))
print("assemble_v30: both without p8 (v29's pair; Dynamatic's K = 8 route has no edge): %s"
      % (" ".join("%s_s%s" % x for x in nodyn) or "-"))
print("assemble_v30: ours %d rows (%d MISSING); Dynamatic form-matched %d MISSING; faster form takes K = 8 on %d"
      % (len(out), sum(r["status"] == "MISSING" for r in out), sum(r["status"] == "MISSING" for r in ds), picks))
PY
# a (kernel, seed) MISSING on one side is left out on the other (UNPAIRED), as in assemble_v29.sh
TD=$(mktemp -d)
for v in s best; do
  D=$H/dyn_v30$v.tsv
  python3 - $H/ours_v30.tsv $D $TD/ours.tsv $TD/dyn.tsv <<'PY'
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
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $H/ours_v30.tsv | wc -l); nd=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $D | wc -l)
  { [ $((no + nd)) -gt 0 ] && echo "PARTIAL: $no of ours, $nd of Dynamatic's rows not landed (status MISSING; their other side left out), $(date -u +%FT%TZ)"
    [ -s $H/p8_bothwithout.txt ] && echo "BOTH WITHOUT p8 (v29's pair on both sides; Dynamatic's K = 8 route of the same input has no edge): $(tr '\n' ';' < $H/p8_bothwithout.txt | sed 's/;$//; s/;/; /g')"
    [ $v = best ] && echo "NOT THE HEADLINE: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/ours.tsv $TD/dyn.tsv; } > $H/table_v30$v.txt
done
rm -rf "$TD"
grep -i "geomean" $H/table_v30s.txt | head -2; grep -i "geomean" $H/table_v30best.txt | head -2
