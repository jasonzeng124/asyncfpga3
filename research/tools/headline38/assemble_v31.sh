#!/bin/bash
# assemble_v31.sh -- flow v31's rows (DRAFT by helper v31prep, 2026-12-22; research/data/v31/README.md "Assembly"):
# flow v31 = v30 + M3 (fcb428e871) + ffm (research/data/ffmem/ffm.patch). Only the (kernel, form) pairs whose netlist v31
# changes are re-timed (research/data/v31/changed.tsv: every kernel with a memory port, 21 of the 37 and 8 of the 21);
# every other row is v30's, unchanged (same netlist, same route).
#   - ours, the 37 (ours_v31.tsv): ours_v30.tsv with each (kernel, seed) of a changed group-h37 kernel replaced by OUR GLS
#     edge on v31's shipped route: research/data/v31/edge_tasks.txt (part set form kernel seed spec), the result of the
#     request whose "PART=" names the line's part and whose #CLUSTER array holds its number (research/cluster/requests/
#     v31e*.sh; origin/claude/cluster results/REQ/N/result.txt; of two requests holding the same part and line, the later
#     in file-name order counts: a rerun, e.g. v31e2_v_r1). No spec (the build did not PASS clean) or not landed:
#     status MISSING (its Dynamatic side UNPAIRED), as assemble_v30.sh.
#   - Dynamatic, the 37: form-matched dyn_v31s.tsv = dyn_v30s.tsv (ffm / M3 change bdc only, never the input MLIR); a
#     replaced row whose shipped form differs from v30's has no form-matched row here: the script stops (assemble that
#     pair by hand from dyn_p8.tsv / dyn_v29s.tsv). dyn_v31best.tsv = dyn_v30best.tsv.
#   - the 21 (research/data/v31/val21/: NOT the validation table, which stays flow v30 and is never re-scored, owner 02:05):
#     ours_val21_v31.tsv = research/data/validation/table/ours_val.tsv with the changed group-val kernels' rows replaced the
#     same way; dyn_val21_v31s.tsv = the form-matched row of research/data/validation/table/dyn_all.tsv (by v31's form);
#     dyn_val21_v31best.tsv by assemble_val.sh's faster-form rule. table_val21_v31{s,best}.txt as assemble_val.sh makes its tables. These are
#     the inputs of the full-suite table (research/tools/headline38/assemble_full_v31.sh, after the validation merge).
#   - rows_v31.tsv (research/data/v31/): every replaced (kernel, seed), v30's row beside v31's: lat_edge v31 / v30.
# V31_SELFTEST=1: every replaced row is taken from v30's own TSVs instead of the farm: the tables must then equal v30's
# (table_v30s / best, table_vals / best) line for line -- printed as SELFTEST SAME / DIFFERS (exit 1 on DIFFERS).
# V31_SELFTEST=neg: the same with each group's first replaced row's lat_edge doubled: every table must print DIFFERS.
# Writes research/data/headline38/{ours_v31.tsv, dyn_v31s.tsv, dyn_v31best.tsv, table_v31s.txt, table_v31best.txt} and
# research/data/v31/{rows_v31.tsv, val21/*} (under V31_SELFTEST, everything goes to $V31_OUT, default a temp dir).
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; V=research/data/v31; T=research/data/validation/table
ST=${V31_SELFTEST:-0}
if [ "$ST" != 0 ]; then OH=${V31_OUT:-$(mktemp -d)}; OV=$OH; else OH=$H; OV=$V; fi
mkdir -p "$OV/val21"
[ "$ST" = 0 ] && git fetch -q origin claude/cluster 2>/dev/null
python3 - "$OH" "$OV" "$ST" <<'PY' || exit 1
import csv, os, re, subprocess, sys
OH, OV, ST = sys.argv[1:4]
H, V, T, RQ = "research/data/headline38", "research/data/v31", "research/data/validation/table", "research/cluster/requests"
def load(p):
    with open(p) as f:
        rd = csv.DictReader(f, delimiter="\t"); return list(rd.fieldnames), list(rd)
def save(p, h, rows):
    with open(p, "w") as o:
        o.write("\t".join(h) + "\n")
        for r in rows:
            o.write("\t".join(r.get(x, "NA") for x in h) + "\n")
def show(p):
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
# the changed kernels, by group (changed.tsv: re-timed rows only)
chg = {"h37": set(), "val": set()}
hd = None
for l in open(V + "/changed.tsv"):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        hd = f; continue
    r = dict(zip(hd, f))
    if r["group"] in chg and r["tried_by_v30"] == "yes" and r["built_v31"] not in ("none needed", "see fixture v"):
        chg[r["group"]].add(r["kernel"])
# edge lines and the request holding each
lines = [l.rstrip("\n").split("\t") for l in open(V + "/edge_tasks.txt") if l.strip() and not l.startswith("#")]
bypart = {}
for pt, st_, fm, k, s, sp in lines:
    bypart.setdefault(pt, []).append((st_, fm, k, s, sp))
holder = {}
for fn in sorted(os.listdir(RQ)):
    if not re.match(r"v31e\w*\.sh$", fn):
        continue
    txt = open(os.path.join(RQ, fn)).read()
    mp = re.search(r"^PART=(\S+)", txt, re.M); ma = re.search(r"^#CLUSTER array=(\S+)", txt, re.M)
    if not (mp and ma):
        continue
    for part in ma.group(1).split(","):
        a, _, b = part.partition("-")
        for n in range(int(a), int(b or a) + 1):
            holder[(mp.group(1), n)] = fn[:-3]
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
v31 = {}   # (kernel, seed) -> (row fields, form, spec, req, task)
for pt, L in bypart.items():
    for n, (st_, fm, k, s, sp) in enumerate(L, 1):
        q = holder.get((pt, n))
        txt = show("results/%s/%d/result.txt" % (q, n)) if q else None
        ln = [x for x in (txt or "").splitlines() if "status=" in x]
        d = dict(re.findall(r"(\w+)=(\S+)", ln[-1])) if ln else {"status": "MISSING"}
        if ln and (d.get("kernel"), d.get("seed")) != (k, s):
            raise SystemExit("assemble_v31: %s/%d is %s s%s, edge_tasks.txt says %s s%s" % (q, n, d.get("kernel"), d.get("seed"), k, s))
        v31[(k, s)] = (d, fm, sp, q or "-", str(n))
ho, O = load(H + "/ours_v30.tsv")
hv, OVAL = load(T + "/ours_val.tsv")
neg_done = [False]
def replace(rows, group, h, formmap):
    out, rep = [], []; neg_done[0] = False   # neg: the first row of each group
    for r in rows:
        ks = (r["kernel"], r["seed"])
        if r["kernel"] not in chg[group]:
            out.append(r); continue
        if ST != "0":                                    # self-test: v30's own row stands in for v31's
            n = dict(r)
            if ST == "neg" and not neg_done[0] and n["lat_edge"] not in ("NA", ""):
                n["lat_edge"] = str(2 * int(float(n["lat_edge"]))); neg_done[0] = True
        elif ks in v31:
            d, fm, sp, q, t = v31[ks]
            n = dict({x: "NA" for x in h}, part=q, task=t, form=formmap.get(fm, fm), spec=sp, **{x: d.get(x, "NA") for x in keys})
            n["kernel"], n["seed"] = ks
        else:                                            # no spec: the v31 build of this (kernel, seed) did not PASS clean
            n = dict({x: "NA" for x in h}, part="-", task="-", form="NA", spec="-", status="MISSING", kernel=ks[0], seed=ks[1])
        out.append(n); rep.append((group, r, n))
    return out, rep
O31, rep37 = replace(O, "h37", ho, {"u4": "x4"})
V31, repv = replace(OVAL, "val", hv, {})
save(OH + "/ours_v31.tsv", ho, O31)
save(OV + "/val21/ours_val21_v31.tsv", hv, V31)
# Dynamatic, the 37: v30's rows; a form switch stops the script
hds, DS = load(H + "/dyn_v30s.tsv"); hdb, DB = load(H + "/dyn_v30best.tsv")
for g, r, n in rep37:
    if n["status"] != "MISSING" and n["form"] != r["form"]:
        raise SystemExit("assemble_v31: %s s%s ships %s under v31, %s under v30: no form-matched Dynamatic row here" % (r["kernel"], r["seed"], n["form"], r["form"]))
save(OH + "/dyn_v31s.tsv", hds, DS); save(OH + "/dyn_v31best.tsv", hdb, DB)
# Dynamatic, the 21: assemble_val.sh's rule, unchanged, on dyn_all.tsv with ours' (v31) form: form-matched = the row of
# the form ours ships; faster form = of the (kernel, seed)'s OK rows the smallest edge_ps x cycles, none OK: form-matched
_, DA = load(T + "/dyn_all.tsv"); dh, _ = load(T + "/dyn_vals.tsv")
by = {}
for r in DA:
    by.setdefault((r["kernel"], r["seed"]), {})[r["form"]] = r
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r["status"] == "OK" else float("inf")
ds, db = [], []
for r in V31:
    fs = by.get((r["kernel"], r["seed"]), {})
    m = fs.get(r["form"]) or dict({x: "NA" for x in dh}, kernel=r["kernel"], seed=r["seed"], status="MISSING")
    ok = [x for x in fs.values() if x["status"] == "OK"]
    ds.append(m); db.append(min(ok, key=cost) if ok else m)
save(OV + "/val21/dyn_val21_v31s.tsv", dh, ds); save(OV + "/val21/dyn_val21_v31best.tsv", dh, db)
with open(OV + "/rows_v31.tsv", "w") as o:
    o.write("group\tkernel\tseed\tform_v30\tform_v31\tstatus_v31\tlat_edge_v30\tlat_edge_v31\tv31_over_v30\tlat_ship_v30\tlat_ship_v31\treq_task_v31\tspec_v31\n")
    for g, r, n in rep37 + repv:
        try:
            q = "%.3f" % (float(n["lat_edge"]) / float(r["lat_edge"]))
        except (ValueError, ZeroDivisionError):
            q = "NA"
        o.write("\t".join([g, r["kernel"], r["seed"], r["form"], n["form"], n["status"], r["lat_edge"], n["lat_edge"], q,
                           r["lat_ship"], n["lat_ship"], "%s/%s" % (n.get("part", "-"), n.get("task", "-")), n.get("spec", "-")]) + "\n")
print("assemble_v31: replaced %d rows of the 37 (%d MISSING) and %d of the 21 (%d MISSING)%s" % (
    len(rep37), sum(n["status"] == "MISSING" for _, _, n in rep37), len(repv), sum(n["status"] == "MISSING" for _, _, n in repv),
    "" if ST == "0" else " [SELFTEST %s: v30's rows stand in]" % ST))
PY
# pairing and tables, as assemble_v30.sh (the 37) and assemble_val.sh (the 21)
TD=$(mktemp -d); trap 'rm -rf "$TD"' EXIT
pair() {  # OURS DYN OUT_OURS OUT_DYN [TASKS_DYN: keep only kernels with a Dynamatic task]
  python3 - "$@" <<'PY'
import sys
def load(p):
    L = open(p).read().rstrip("\n").split("\n"); h = L[0].split("\t")
    return h, [l.split("\t") for l in L[1:]]
ho, O = load(sys.argv[1]); hd, D = load(sys.argv[2])
if len(sys.argv) > 5:
    dk = {l.split()[0] for l in open(sys.argv[5]) if l.strip() and not l.startswith("#")}
    O = [r for r in O if r[ho.index("kernel")] in dk]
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
}
if [ "$ST" != 0 ]; then OH2=$OH; OV2=$OV; else OH2=$H; OV2=$V; fi
rc=0
for v in s best; do
  pair $OH2/ours_v31.tsv $OH2/dyn_v31$v.tsv $TD/o.tsv $TD/d.tsv
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $OH2/ours_v31.tsv | wc -l)
  { [ $no -gt 0 ] && echo "PARTIAL: $no of ours not landed (status MISSING; their Dynamatic side left out), $(date -u +%FT%TZ)"
    echo "FLOW v31 = v30 + M3 + ffm: the 21 memory kernels' rows re-timed (research/data/v31/rows_v31.tsv), the other 16 are v30's"
    [ $v = best ] && echo "NOT THE HEADLINE: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/o.tsv $TD/d.tsv; } > $OH2/table_v31$v.txt
  pair $OV2/val21/ours_val21_v31.tsv $OV2/val21/dyn_val21_v31$v.tsv $TD/o.tsv $TD/d.tsv research/data/validation/tasks_dyn.txt
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $OV2/val21/ours_val21_v31.tsv | wc -l)
  { echo "THE 21 UNDER FLOW v31 (not the validation table, which is flow v30 and never re-scored): input of the full-suite table, $(date -u +%FT%TZ)"
    [ $no -gt 0 ] && echo "PARTIAL: $no of ours not landed (status MISSING; their Dynamatic side left out)"
    [ $v = best ] && echo "NOT THE HEADLINE'S COLUMN: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/o.tsv $TD/d.tsv --same "" --calls $T/calls.tsv; } > $OV2/val21/table_val21_v31$v.txt
  if [ "$ST" != 0 ]; then   # the self-test: same rows as v30's -> same tables
    body() { grep -E '^\| |^geomean|^diagnostic|^kernels above' "$1"; }
    for pr in "$OH2/table_v31$v.txt:$H/table_v30$v.txt" "$OV2/val21/table_val21_v31$v.txt:$T/table_val$v.txt"; do
      a=${pr%%:*}; b=${pr#*:}
      if cmp -s <(body $a) <(body $b); then echo "SELFTEST SAME: $a vs $b ($(body $b | wc -l) lines)"; else echo "SELFTEST DIFFERS: $a vs $b"; rc=1; fi
    done
  fi
done
grep -h '^geomean' $OH2/table_v31s.txt $OH2/table_v31best.txt $OV2/val21/table_val21_v31s.txt $OV2/val21/table_val21_v31best.txt
exit $rc
