#!/bin/bash
# assemble_full_v30.sh -- the headline over the full suite (owner, PROGRAM 2026-12-22 02:05 UTC: "the headline is reported
# over the full suite, with the 37's figure beside it for continuity"), from FLOW v30 DATA that already exists; nothing is
# routed or re-scored here:
#   - the 37 (research/tools/headline38/suite_full.txt group h37): research/data/headline38/ours_v30.tsv, dyn_v30s.tsv,
#     dyn_v30best.tsv, as assemble_v30.sh wrote them;
#   - the 21 (group val): research/data/validation/table/ours_val.tsv, dyn_vals.tsv, dyn_valbest.tsv, as assemble_val.sh
#     wrote them (flow v30 frozen). That validation table is never re-scored (owner 02:05); this reads its rows as they are.
# Each group is paired by its own assembler's rule, unchanged (a (kernel, seed) MISSING on one side is UNPAIRED on the
# other; the validation's rows of a kernel with no Dynamatic task are left out), then the rows are put together and
# research/tools/headline38/table38.py makes ONE table over the full suite (--same digitsum:digitdiv, calls from
# research/data/dynsil/k38_calls.tsv + the validation's table/calls.tsv). Kernels with no ratio are listed with their
# reasons from suite_full.txt (refusals: rows, never dropped).
# Checks, printed and kept in CHECKS.txt: each group's own table (table38.py on that group's rows, with its own
# assembler's options) is the committed table_v30s / table_v30best / table_vals / table_valbest line for line (the
# kernel rows and the geomean lines; research/tools/headline38/bodycmp.py); every kernel of the TSVs is in suite_full.txt
# and the reverse.
# Writes research/data/headline38/full_v30/{ours.tsv, dyn_s.tsv, dyn_best.tsv, table_s.txt, table_best.txt, summary.txt,
# CHECKS.txt}.
set -uo pipefail
cd "$(dirname "$0")/../../.."
H=research/data/headline38; T=research/data/validation/table; L=research/tools/headline38/suite_full.txt
O=$H/full_v30; mkdir -p $O
TD=$(mktemp -d); trap 'rm -rf "$TD"' EXIT
grep -hv '^#' research/data/dynsil/k38_calls.tsv $T/calls.tsv > $TD/calls.tsv
: > $O/CHECKS.txt
for v in s best; do
  python3 - $L $H/ours_v30.tsv $H/dyn_v30$v.tsv $T/ours_val.tsv $T/dyn_val$v.tsv research/data/validation/tasks_dyn.txt $TD $v <<'PY' || exit 1
import sys
L, o37, d37, ov, dv, tdyn, td, v = sys.argv[1:]
def load(p):
    R = open(p).read().rstrip("\n").split("\n"); h = R[0].split("\t")
    return h, [r.split("\t") for r in R[1:]]
def pair(ho, O, hd, D):
    # assemble_v30.sh's / assemble_val.sh's pairing, unchanged
    ko = lambda r: (r[ho.index("kernel")], r[ho.index("seed")]); kd = lambda r: (r[hd.index("kernel")], r[hd.index("seed")])
    mo = {ko(r) for r in O if r[ho.index("status")] == "MISSING"}; md = {kd(r) for r in D if r[hd.index("status")] == "MISSING"}
    out = []
    for h, R, k, other in ((ho, O, ko, md), (hd, D, kd, mo)):
        rr = []
        for r in R:
            if k(r) in other and r[h.index("status")] != "MISSING":
                r = list(r); r[h.index("status")] = "UNPAIRED"
            rr.append(r)
        out.append(rr)
    return out
lst = {}
for l in open(L):
    if l.strip() and not l.startswith("#"):
        k, g, row, why = l.rstrip("\n").split("\t")
        lst[k] = (g, row, why)
H37 = load(o37), load(d37)
VAL = load(ov), load(dv)
def project(src, want, what):
    # assemble_val.sh's ours_val.tsv carries kwin / kwtail / kwin_edge since the kwin landing (a9a2960867); assemble_v30.sh's
    # ours_v30.tsv does not.  Drop a validation column the 37's header lacks ONLY if every value in it is NA (research
    # 2026-12-23, at the suitejoin3 landing); anything else still fails below.
    h, R = src
    extra = [c for c in h if c not in want]
    if not extra or sorted(c for c in h if c in want) != sorted(want):
        return src
    for c in extra:
        i = h.index(c)
        assert all(r[i] == "NA" for r in R), "%s: column %s is not all NA; cannot drop it" % (what, c)
    print("assemble_full_v30: dropped all-NA validation column(s) %s from %s" % (",".join(extra), what), file=sys.stderr)
    return want, [[r[h.index(c)] for c in want] for r in R]
VAL = project(VAL[0], H37[0][0], "ours_val.tsv"), project(VAL[1], H37[1][0], "dyn_val%s.tsv" % v)
assert H37[0][0] == VAL[0][0] and H37[1][0] == VAL[1][0], "headers differ between the 37's and the validation's TSVs"
ho, hd = H37[0][0], H37[1][0]
dk = {l.split()[0] for l in open(tdyn) if l.strip() and not l.startswith("#")}
p37 = pair(ho, H37[0][1], hd, H37[1][1])
pv = pair(ho, [r for r in VAL[0][1] if r[ho.index("kernel")] in dk], hd, VAL[1][1])
# audit T274 C1-11: this assembler declares no rerun, so each (kernel, seed) is ONE row per side and group; a duplicate row,
# identical or conflicting, stops it (before, the first row silently won). Test: research/tools/headline38/test_assemble_dup.sh
dup = []
for g, (O, D) in (("h37", p37), ("val", pv)):
    for name, h, R in (("ours", ho, O), ("dyn", hd, D)):
        seen = {}
        for r in R:
            k = (r[h.index("kernel")], r[h.index("seed")])
            if k in seen:
                dup.append("%s %s %s s%s (%s)" % (g, name, k[0], k[1], "identical" if seen[k] == r else "conflicting"))
            seen[k] = r
if dup:
    raise SystemExit("assemble_full_v30: duplicate (kernel, seed) rows (no rerun rule here): " + "; ".join(dup))
bad = []
for g, (O, D) in (("h37", p37), ("val", pv)):
    for h, R in ((ho, O), (hd, D)):
        for r in R:
            k = r[h.index("kernel")]
            if k not in lst or lst[k][0] != g:
                bad.append("%s (group %s, list %s)" % (k, g, lst.get(k, ("absent",))[0]))
    for name, h, R in (("ours", ho, O), ("dyn", hd, D)):
        with open("%s/%s_%s_%s.tsv" % (td, g, name, v), "w") as f:
            f.write("\t".join(h) + "\n"); f.writelines("\t".join(r) + "\n" for r in R)
inrows = {r[ho.index("kernel")] for r in p37[0] + pv[0]} | {r[hd.index("kernel")] for r in p37[1] + pv[1]}
for k, (g, row, why) in lst.items():
    if k not in inrows and row != "refused" and not (g == "val" and row == "ours-only"):
        bad.append("%s: listed (%s %s), no row in the TSVs" % (k, g, row))
if bad:
    raise SystemExit("assemble_full_v30: list / rows disagree: " + "; ".join(sorted(set(bad))))
for name, h, a, b in (("ours", ho, p37[0], pv[0]), ("dyn", hd, p37[1], pv[1])):
    with open("%s/full_%s_%s.tsv" % (td, name, v), "w") as f:
        f.write("\t".join(["group"] + h) + "\n")
        f.writelines("\t".join(["h37"] + r) + "\n" for r in a)
        f.writelines("\t".join(["val"] + r) + "\n" for r in b)
PY
  cp $TD/full_ours_$v.tsv $O/ours.tsv; cp $TD/full_dyn_$v.tsv $O/dyn_$v.tsv
  # each group's own table, with its own assembler's table38.py options, against the committed one
  python3 research/tools/headline38/table38.py $TD/h37_ours_$v.tsv $TD/h37_dyn_$v.tsv > $TD/h37_table_$v.txt
  python3 research/tools/headline38/table38.py $TD/val_ours_$v.tsv $TD/val_dyn_$v.tsv --same "" --calls $T/calls.tsv > $TD/val_table_$v.txt
  for g in h37:$H/table_v30$v.txt val:$T/table_val$v.txt; do
    tb=${g#*:}; body() { grep -E '^\| |^geomean|^diagnostic|^kernels above' "$1"; }
    # line for line; a table committed before table38.py's handshake column (a9a2960867) is compared without it, once
    # bodycmp.py has checked that column is the headline ratio on every row (bodycmp.py's docstring)
    r=$(python3 research/tools/headline38/bodycmp.py $TD/${g%%:*}_table_$v.txt $tb)
    echo "check: group ${g%%:*} ($v): table38.py on its rows here vs $tb: $r ($(body $tb | wc -l) lines: kernel rows + geomean lines)" | tee -a $O/CHECKS.txt
  done
  { echo "FULL SUITE, FLOW v30 DATA (no new route): the 37's rows from research/data/headline38/{ours_v30,dyn_v30$v}.tsv (assemble_v30.sh),"
    echo "the validation's from research/data/validation/table/{ours_val,dyn_val$v}.tsv (assemble_val.sh); groups and refusals from"
    echo "research/tools/headline38/suite_full.txt. ours on nextpnr 8eb763d9512916cd (npnr_a18), Dynamatic on 6e5d224472232d5d. $(date -u +%FT%TZ)"
    grep -h '^PARTIAL' $H/table_v30$v.txt | sed 's/^/the 37: /'; grep -h '^PARTIAL' $T/table_val$v.txt | sed 's/^/validation: /'
    [ $v = best ] && echo "NOT THE HEADLINE'S COLUMN: Dynamatic at its faster form per (kernel, seed), ours as shipped"
    python3 research/tools/headline38/table38.py $O/ours.tsv $O/dyn_$v.tsv --calls $TD/calls.tsv
    echo; echo "No ratio (research/tools/headline38/suite_full.txt; routed detail: research/data/validation/table/refusals.txt):"
    grep -v '^#' $L | awk -F'\t' '$3 != "ratio" {printf "  %s\t%s\t%s\n", $1, $3, $4}'; } > $O/table_$v.txt
  cp $TD/h37_table_$v.txt $O/sub_h37_table_$v.txt; cp $TD/val_table_$v.txt $O/sub_val_table_$v.txt
done
# the full suite beside its two groups: per-kernel ratios read back from the full tables (as assemble_val.sh's summary)
python3 - $O/table_s.txt $O/table_best.txt $L $O > $O/summary.txt <<'PY'
import math, re, statistics as st, sys
grp = {}
for l in open(sys.argv[3]):
    if l.strip() and not l.startswith("#"):
        k, g, row, why = l.rstrip("\n").split("\t"); grp[k] = g
def ratios(p):
    r = {}
    for l in open(p):
        m = re.match(r"\| (\S+) \| [^|]+ \| [^|]+ \| [^|]+ \| \*\*([0-9.]+)\*\*", l)
        if m:
            r[m.group(1)] = float(m.group(2))
    return r
def line(p):
    m = re.search(r"geomean over (\d+) kernels .*both at the GLS edge: ([0-9.]+)\*\*", open(p).read())
    return int(m.group(1)), m.group(2)
O = sys.argv[4]
def stats(r):
    v = sorted(r.values()); g = lambda x: math.exp(sum(map(math.log, x)) / len(x)) if x else float("nan")
    return dict(n=len(v), geo=g(v), med=st.median(v) if v else float("nan"), fast=sum(x < 1 for x in v),
                slow=sum(x > 1 for x in v), even=sum(x == 1 for x in v),
                above=", ".join(k for k in sorted(r) if r[k] > 1.5) or "-", geo4=g(v[4:]),
                wins=", ".join("%s %.3f" % (k, r[k]) for k in sorted(r, key=r.get)[:4]))
print("ours / Dynamatic, both at the GLS edge, FLOW v30 DATA (no new route): geomean of the per-kernel mean over seeds")
print("(table38.py). The full suite = the 37 + the validation kernels with a ratio; the 37's figure beside it for continuity")
print("(owner 02:05). Per-kernel rows: table_s.txt / table_best.txt. The table38.py line is the figure; the columns below are")
print("from the per-kernel ratios as printed (3 decimals), as assemble_val.sh's summary.\n")
print("| column | set | kernels | geomean (table38.py line) | geomean (printed ratios) | median | faster / slower | above 1.5x | without the 4 biggest wins | the 4 biggest wins |")
print("|---|---|---|---|---|---|---|---|---|---|")
for col, p, v in (("form-matched (the headline's)", sys.argv[1], "s"), ("Dynamatic's faster form", sys.argv[2], "best")):
    r = ratios(p)
    for name, sel, tp in (("full suite", lambda k: True, p), ("the 37", lambda k: grp.get(k) == "h37", "%s/sub_h37_table_%s.txt" % (O, v)),
                          ("validation (the 21's rows)", lambda k: grp.get(k) == "val", "%s/sub_val_table_%s.txt" % (O, v))):
        s = stats({k: x for k, x in r.items() if sel(k)}); n, gl = line(tp)
        print("| %s | %s | %d | %s | **%.3f** | %.3f | %d / %d%s | %s | %.3f | %s |" % (
            col, name, s["n"], "**%s** (%d)" % (gl, n), s["geo"], s["med"],
            s["fast"], s["slow"], (" (%d at 1.000)" % s["even"]) if s["even"] else "", s["above"], s["geo4"], s["wins"]))
PY
cat $O/summary.txt
for f in $O/sub_h37_table_s.txt $O/sub_h37_table_best.txt $O/sub_val_table_s.txt $O/sub_val_table_best.txt; do echo "$f: $(grep '^geomean' $f)"; done
if grep -q DIFFERS $O/CHECKS.txt; then echo "assemble_full_v30: a group's own table differs from its committed one (CHECKS.txt): not the same rows"; exit 1; fi
