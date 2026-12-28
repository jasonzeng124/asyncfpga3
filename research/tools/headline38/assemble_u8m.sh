#!/bin/bash
# assemble_u8m.sh -- the u8m candidate's headline row and adoption rule (research/data/unroll8/README.md "u8m", written
# 2026-12-20 15:11 UTC before the data): flow v30 + the x8 form (FE_UNROLL_N=8) tried by measurement after x4, as
# suite_x4.sh tries x4 / p8. Only the unroll8 kernels can differ from v30 (countloop, fold64, quadrec, varshift: part u8;
# horner, iterative_sqrt, lfsrfind, twoloops, xorshift: part u8b), so the row is v30's with those (kernel, seed) replaced:
#   - U8 = the (kernel, seed) where x8 ships: its route PASSES, is rule-clean where v30's shipped route is, and its
#     lat_call_sum_ns is strictly smaller than v30's shipped route's (= v29's for these kernels: control_v29.txt for u8,
#     control_u8b.txt for u8b). Routes: research/data/unroll8/{local,farm}/{tT,u8b_tT}/result.txt (local and farm runs of
#     one task gave the same route, 5 / 5 checked on 12-20). BUILD-FAILED / TIMEOUT / FAIL / no result: x8 does not ship.
#   - ours: for (kernel, seed) in U8, our GLS edge on the x8 route (research/tools/ouredge/edge_task.sh on
#     research/data/unroll8/specs/K_sS.spec; results edge_local/K_sS or farm/edge_K_sS), form u8; else v30's row.
#   - Dynamatic, form-matched (dyn_u8ms.tsv): for (kernel, seed) in U8, Dynamatic built from the same x8 input
#     (dyn_local/ or dyn_farm/ u8_K_sS / u8b_K_sS); else v30's form-matched row (dyn_v30s.tsv).
#   - Dynamatic at its faster form (dyn_u8mbest.tsv; NOT the headline): v30's faster-form row, replaced by its x8 row
#     where that has the smaller edge_ps x cycles (whether or not our x8 ships there).
# A row not landed is MISSING and its other side UNPAIRED, as assemble_v30.sh does; the tables then say PARTIAL.
# Rule (README u8m): (1) every x8 route that ships PASSES 4 / 4 rule-clean EQUIVALENT; (2) on the shipping pairs where
# both our edges exist, our x8 edge < our x4 (v30) edge on >= 80 %; (3) the form-matched geomean <= 0.804 (v30 0.829).
# Writes research/data/headline38/{ours_u8m.tsv, dyn_u8m.tsv, dyn_u8ms.tsv, dyn_u8mbest.tsv, table_u8ms.txt,
# table_u8mbest.txt, u8m_rule.txt}.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; U=research/data/unroll8
TD=$(mktemp -d)
# Dynamatic's x8 runs as a run38.sh-style root (K_sS/result.txt) for collect38.sh; a later dyn_farm copy wins
for d in $U/dyn_local/* $U/dyn_farm/*; do [ -f "$d/result.txt" ] || continue
  n=$(basename "$d"); n=${n#u8b_}; n=${n#u8_}; rm -f "$TD/$n"; ln -s "$(readlink -f "$d")" "$TD/$n"; done
mkdir -p $TD/root && mv $TD/*_s* $TD/root/ 2>/dev/null
research/tools/dyn38/collect38.sh $TD/root > $H/dyn_u8m.tsv 2> $TD/dyn.sum
python3 - "$TD" <<'PY' || exit 1
import csv, glob, math, os, re, sys
H, U, TD = "research/data/headline38", "research/data/unroll8", sys.argv[1]
KU8 = ("countloop", "fold64", "quadrec", "varshift"); KU8B = ("horner", "iterative_sqrt", "lfsrfind", "twoloops", "xorshift")
ctl = {}
for f in ("control_v29.txt", "control_u8b.txt"):
    for l in open("%s/%s" % (U, f)):
        m = re.match(r"(\S+) (\d) \S+ :: (.*)", l)
        if m:
            ctl[(m.group(1), m.group(2))] = dict(re.findall(r"(\w+)=(\S+)", m.group(3)))
x8, src = {}, {}
for d in sorted(glob.glob(U + "/local/*")) + sorted(glob.glob(U + "/farm/t*")) + sorted(glob.glob(U + "/farm/u8b_t*")):
    try:
        L = [x for x in open(d + "/result.txt").read().splitlines() if "status=" in x]
    except OSError:
        continue
    if not L:
        continue
    m = re.match(r"(\S+) (\d+) (.*)", L[-1])
    if not m or m.group(1) not in KU8 + KU8B:
        continue
    x8[(m.group(1), m.group(2))] = dict(re.findall(r"(\w+)=(\S+)", m.group(3))); src[(m.group(1), m.group(2))] = d


def load(p):
    with open(p) as f:
        rd = csv.DictReader(f, delimiter="\t")
        r = list(rd)
    return list(rd.fieldnames), r


ho, O = load(H + "/ours_v30.tsv")
rule_v30 = {}     # v30's shipped route's rule status: the control lines carry no rule field; v29 / v30 ship rule-clean routes
u8, why, rows = set(), [], []
for k in KU8 + KU8B:
    for s in "1234":
        ks, d, c = (k, s), x8.get((k, s)), ctl.get((k, s))
        if c is None:
            continue
        if d is None:
            why.append("%s s%s: no x8 result" % ks); continue
        ok = d.get("status") == "PASS" and d.get("rule") == "clean" and d.get("bits") == "EQUIVALENT" \
            and d.get("draws") == "4/4" and float(d.get("lat_call_sum_ns", "inf")) < float(c["lat_call_sum_ns"])
        g = "%+.1f%%" % (100 * (float(d["lat_call_sum_ns"]) / float(c["lat_call_sum_ns"]) - 1)) if "lat_call_sum_ns" in d else "-"
        rows.append("%s s%s x8 %s %s (%s) against v30 %s %s: %s" % (k, s, d.get("status"), d.get("lat_call_sum_ns", "-"), g,
                    c.get("form"), c["lat_call_sum_ns"], "SHIPS" if ok else "no"))
        if ok:
            u8.add(ks)
        else:
            why.append("%s s%s: %s" % (k, s, d.get("status") if d.get("status") != "PASS" else "slower"))
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
out, pairs = [], []
for r in O:
    ks = (r["kernel"], r["seed"])
    if ks in u8:
        d = {"status": "MISSING"}; p = None
        for f in ("%s/farm/edge_%s_s%s/result.txt" % (U, ks[0], ks[1]), "%s/edge_local/%s_s%s/result.txt" % (U, ks[0], ks[1])):
            if os.path.exists(f):
                L = [x for x in open(f).read().splitlines() if "status=" in x]
                if L:
                    d = dict(re.findall(r"(\w+)=(\S+)", L[-1])); p = f; break
        d["kernel"], d["seed"] = ks
        x4e = r.get("lat_edge")
        if d.get("status") == "EDGE" and x4e not in (None, "NA") and r.get("status") == "EDGE":
            pairs.append((ks, int(d["lat_edge"]), int(x4e)))
        r = dict({h: "NA" for h in ho}, part="u8m", task="-", form="u8",
                 spec="%s/specs/%s_s%s.spec" % (U, ks[0], ks[1]), **{x: d.get(x, "NA") for x in keys})
    out.append(r)
with open(H + "/ours_u8m.tsv", "w") as o:
    o.write("\t".join(ho) + "\n")
    for r in out:
        o.write("\t".join(r[h] for h in ho) + "\n")
hd, DS = load(H + "/dyn_v30s.tsv")
_, DB = load(H + "/dyn_v30best.tsv")
_, D8 = load(H + "/dyn_u8m.tsv")
B8 = {(r["kernel"], r["seed"]): r for r in D8}
missing = lambda k, s: dict({h: "NA" for h in hd}, kernel=k, seed=s, status="MISSING")
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r and r.get("status") == "OK" else float("inf")
ds, db, picks = [], [], 0
for r, b in zip(DS, DB):
    ks = (r["kernel"], r["seed"])
    assert ks == (b["kernel"], b["seed"])
    ds.append((B8.get(ks) or missing(*ks)) if ks in u8 else r)
    if ks in B8 and cost(B8[ks]) < cost(b):
        db.append(B8[ks]); picks += 1
    else:
        db.append(b)
for name, rs in (("dyn_u8ms.tsv", ds), ("dyn_u8mbest.tsv", db)):
    with open(H + "/" + name, "w") as o:
        o.write("\t".join(hd) + "\n")
        for r in rs:
            o.write("\t".join(r.get(h, "NA") for h in hd) + "\n")
nwin = sum(1 for _, a, b in pairs if a < b)
with open(H + "/u8m_rule.txt", "w") as o:
    o.write("u8m (README research/data/unroll8 'u8m'), assembled by research/tools/headline38/assemble_u8m.sh\n")
    o.write("x8 ships on %d (kernel, seed): %s\n" % (len(u8), " ".join("%s_s%s" % x for x in sorted(u8))))
    o.write("not shipped: %s\n" % ("; ".join(why) or "-"))
    o.write("per (kernel, seed), x8 at ship against v30's shipped route (lat_call_sum_ns):\n")
    for l in rows:
        o.write("  " + l + "\n")
    o.write("rule (1): every shipping x8 route PASS 4/4 rule-clean EQUIVALENT: %s (by the selection above)\n" % ("holds" if u8 else "vacuous"))
    o.write("rule (2): our x8 edge < our x4 edge on %d of %d shipping pairs with both edges (%s); need >= 80 %%: %s; "
            "pairs without our x8 edge yet: %d\n" % (nwin, len(pairs), " ".join("%s_s%s %d/%d" % (k[0], k[1], a, b) for k, a, b in pairs),
            "holds" if pairs and nwin >= 0.8 * len(pairs) else "FAILS" if pairs else "no data", len(u8) - len(pairs)))
print("assemble_u8m: x8 ships on %d (kernel, seed); ours %d rows (%d MISSING); Dynamatic form-matched %d MISSING; faster form "
      "takes x8 on %d" % (len(u8), len(out), sum(r["status"] == "MISSING" for r in out), sum(r["status"] == "MISSING" for r in ds), picks))
PY
# a (kernel, seed) MISSING on one side is left out on the other (UNPAIRED), as in assemble_v30.sh
for v in s best; do
  D=$H/dyn_u8m$v.tsv
  python3 - $H/ours_u8m.tsv $D $TD/ours.tsv $TD/dyn.tsv <<'PY'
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
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $H/ours_u8m.tsv | wc -l); nd=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $D | wc -l)
  { [ $((no + nd)) -gt 0 ] && echo "PARTIAL: $no of ours, $nd of Dynamatic's rows not landed (status MISSING; their other side left out), $(date -u +%FT%TZ)"
    [ $v = best ] && echo "NOT THE HEADLINE: Dynamatic at its faster form per (kernel, seed) (x2, x4, K = 8 or x8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/ours.tsv $TD/dyn.tsv; } > $H/table_u8m$v.txt
done
rm -rf "$TD"
G=$(grep -i "geomean" $H/table_u8ms.txt | head -1)
echo "rule (3): form-matched $(echo "$G" | grep -o 'both at the GLS edge: [0-9.]*' || echo "$G"); need <= 0.804 (v30 0.829)$(grep -q PARTIAL $H/table_u8ms.txt && echo ' -- PARTIAL table')" >> $H/u8m_rule.txt
cat $H/u8m_rule.txt; grep -i "geomean\|above 1.5" $H/table_u8ms.txt | head -3; grep -i "geomean" $H/table_u8mbest.txt | head -1
