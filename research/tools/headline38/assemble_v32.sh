#!/bin/bash
# assemble_v32.sh -- flow v32's rows (DRAFT by helper retime, 2026-12-22; research/data/v32/README.md "Assembly"): flow v32 =
# v30 + the x8 form (u8m, adopted 42f9e2f848) + M3 (fcb428e871) + the candidates of research/data/v32/ADOPTED.
# research/tools/headline38/assemble_v31.sh with v31 -> v32, two changes:
#   - the BASE rows are u8m's (V32_BASE, default u8m: ours_u8m.tsv, dyn_u8ms.tsv, dyn_u8mbest.tsv, made by assemble_u8m.sh),
#     not v30's: v30's rows with the (kernel, seed) where x8 ships replaced by its x8 rows (ours and Dynamatic's, same x8
#     input). The 21 start from the validation table (ours_val.tsv / dyn_all.tsv), whose x8 rows (fibcall / usqrt / crcu8,
#     research/data/validation/README.md) join it when they land. V32_BASE=v30 gives the pre-u8m draft (ours_v30.tsv ...).
#     Nothing in research/data/v32/scan/u8/ changes an x8 fixture or netlist, so u8m's x8 rows are v32's (mk_v32.py
#     stops if an adopted set changes one);
#   - the Dynamatic side of an input a frontend candidate changed:
#   - ours (ours_v32.tsv, val21/ours_val21_v32.tsv): BASE's rows with each (kernel, seed) of a kernel in research/data/v32/
#     changed.tsv (groups h37 / val) replaced by OUR GLS edge on v32's shipped route: research/data/v32/edge_tasks.txt, the
#     result of the request whose "PART=" names the line's part and whose #CLUSTER array holds its number (research/cluster/
#     requests/v32e*.sh; of two holding the same line, the later in file-name order). Not landed / no spec: MISSING.
#   - Dynamatic, form-matched: where changed.tsv says dyn_rebuild = yes (an adopted frontend step changed the kernel's input),
#     the (kernel, seed)'s row is Dynamatic's edge on v32's input at the form ours ships: research/data/v32/dyn_tasks.txt,
#     the result of the request whose "RQ=" body is v32_dyn.sh and whose array holds the line (research/cluster/requests/
#     v32d*.sh), parsed as research/tools/dyn38/collect38.sh parses it; none landed: MISSING (UNPAIRED on both sides). Every
#     other kernel keeps BASE's Dynamatic row (bdc / rule candidates never touch the input), and as in v31 a replaced row of
#     ours whose form differs from BASE's then stops the script (no form-matched row).
#     Faster form (dyn_v32best / val21 best): for a rebuilt input, the fastest OK row among v32's Dynamatic rows of that
#     (kernel, seed) (BASE's rows are on another input and never mix in); else BASE's row as before.
#   - the 21 go to research/data/v32/val21/ (NOT the validation table, which stays flow v30 and is never re-scored).
#   - rows_v32.tsv: every replaced (kernel, seed), ours and Dynamatic, BASE beside v32.
# V32_SELFTEST=1: every replaced row (ours AND Dynamatic) is BASE's own: the tables must equal BASE's (table_u8ms.txt /
# table_u8mbest.txt; the 21: the validation table) line for line (SAME);
# V32_SELFTEST=neg: each group's first replaced row of ours doubled: every table must DIFFER.
# V32_NOFETCH=1: do not fetch origin/claude/cluster first.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; V=research/data/v32; T=research/data/validation/table
ST=${V32_SELFTEST:-0}; BASE=${V32_BASE:-u8m}
case $BASE in u8m|v30) ;; *) echo "assemble_v32: V32_BASE=$BASE (u8m or v30)"; exit 1;; esac
if [ "$ST" != 0 ]; then OH=${V32_OUT:-$(mktemp -d)}; OV=$OH; else OH=$H; OV=$V; fi
mkdir -p "$OV/val21"
[ "$ST" = 0 ] && [ -z "${V32_NOFETCH:-}" ] && git fetch -q origin claude/cluster 2>/dev/null
python3 - "$OH" "$OV" "$ST" "$BASE" <<'PY' || exit 1
import csv, os, re, subprocess, sys
OH, OV, ST, BASE = sys.argv[1:5]
H, V, T, RQ = "research/data/headline38", "research/data/v32", "research/data/validation/table", "research/cluster/requests"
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
chg = {"h37": set(), "val": set()}; dynre = set()
hd = None
for l in open(V + "/changed.tsv"):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        hd = f; continue
    r = dict(zip(hd, f))
    if r["group"] in chg:
        chg[r["group"]].add(r["kernel"])
        if r["dyn_rebuild"] == "yes":
            dynre.add(r["kernel"])
# edge lines and the request holding each
lines = [l.rstrip("\n").split("\t") for l in (open(V + "/edge_tasks.txt") if os.path.exists(V + "/edge_tasks.txt") else []) if l.strip() and not l.startswith("#")]   # no specs yet: every replaced row MISSING
bypart = {}
for pt, st_, fm, k, s, sp in lines:
    bypart.setdefault(pt, []).append((st_, fm, k, s, sp))
holder = {}
for fn in sorted(os.listdir(RQ)):
    if not re.match(r"v32e\w*\.sh$", fn):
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
v32 = {}   # (kernel, seed) -> (row fields, form, spec, req, task)
for pt, L in bypart.items():
    for n, (st_, fm, k, s, sp) in enumerate(L, 1):
        q = holder.get((pt, n))
        txt = show("results/%s/%d/result.txt" % (q, n)) if q else None
        ln = [x for x in (txt or "").splitlines() if "status=" in x]
        d = dict(re.findall(r"(\w+)=(\S+)", ln[-1])) if ln else {"status": "MISSING"}
        if ln and (d.get("kernel"), d.get("seed")) != (k, s):
            raise SystemExit("assemble_v32: %s/%d is %s s%s, edge_tasks.txt says %s s%s" % (q, n, d.get("kernel"), d.get("seed"), k, s))
        v32[(k, s)] = (d, fm, sp, q or "-", str(n))
ho, O = load(H + "/ours_%s.tsv" % BASE)
hv, OVAL = load(T + "/ours_val.tsv")
neg_done = [False]
def replace(rows, group, h, formmap):
    out, rep = [], []; neg_done[0] = False   # neg: the first row of each group
    for r in rows:
        ks = (r["kernel"], r["seed"])
        if r["kernel"] not in chg[group]:
            out.append(r); continue
        if ST != "0":                                    # self-test: BASE's own row stands in for v32's
            n = dict(r)
            if ST == "neg" and not neg_done[0] and n["lat_edge"] not in ("NA", ""):
                n["lat_edge"] = str(2 * int(float(n["lat_edge"]))); neg_done[0] = True
        elif ks in v32:
            d, fm, sp, q, t = v32[ks]
            n = dict({x: "NA" for x in h}, part=q, task=t, form=formmap.get(fm, fm), spec=sp, **{x: d.get(x, "NA") for x in keys})
            n["kernel"], n["seed"] = ks
        else:                                            # no spec: the v32 build of this (kernel, seed) did not PASS clean
            n = dict({x: "NA" for x in h}, part="-", task="-", form="NA", spec="-", status="MISSING", kernel=ks[0], seed=ks[1])
        out.append(n); rep.append((group, r, n))
    return out, rep
O32, rep37 = replace(O, "h37", ho, {"u4": "x4"})
V32, repv = replace(OVAL, "val", hv, {})
save(OH + "/ours_v32.tsv", ho, O32)
save(OV + "/val21/ours_val21_v32.tsv", hv, V32)
# Dynamatic on v32's input (dyn_tasks.txt lines held by v32d*.sh requests): (kernel, seed, form) -> collect38's row
dkeys = "kernel seed status sta_ps edge_ps first_fail_ps ratio cycles nextpnr_ps sta_dyncorner_ps negctl flipctl runs sim_wall_s".split()
dl = [l.split() for l in (open(V + "/dyn_tasks.txt") if os.path.exists(V + "/dyn_tasks.txt") else []) if l.strip() and not l.startswith("#")]
dholder = {}
for fn in sorted(os.listdir(RQ)):
    if not re.match(r"v32d\w*\.sh$", fn):
        continue
    txt = open(os.path.join(RQ, fn)).read(); ma = re.search(r"^#CLUSTER array=(\S+)", txt, re.M)
    if not (ma and "v32_dyn.sh" in txt):
        continue
    for part in ma.group(1).split(","):
        a, _, c = part.partition("-")
        for n in range(int(a), int(c or a) + 1):
            dholder[n] = fn[:-3]
dyn32 = {}
for n, (k, s, fm, g, fx) in enumerate(dl, 1):
    q = dholder.get(n); txt = show("results/%s/%d/result.txt" % (q, n)) if (q and ST == "0") else None
    ln = [x for x in (txt or "").splitlines() if "status=" in x]
    if not ln:
        continue
    d = dict(re.findall(r"(\w+)=(\S+)", ln[-1])); neg = re.search(r"negctl_(\w+)", ln[-1]); fl = re.search(r"flip_(\w+)", ln[-1])
    if (d.get("kernel"), d.get("seed")) != (k, s):
        raise SystemExit("assemble_v32: %s/%d is %s s%s, dyn_tasks.txt says %s s%s" % (q, n, d.get("kernel"), d.get("seed"), k, s))
    dyn32[(k, s, fm)] = dict(kernel=k, seed=s, status=d.get("status", "?"), sta_ps=d.get("sta_gls_ps", "-"), edge_ps=d.get("edge_ps", "-"),
                            first_fail_ps=d.get("first_fail_ps", "-"), ratio=d.get("ratio", "-"), cycles=d.get("cycles", "-"),
                            nextpnr_ps=d.get("nextpnr_ps", "-"), sta_dyncorner_ps=d.get("sta_meas_ps", "-"),
                            negctl=neg.group(1) if neg else "-", flipctl=fl.group(1) if fl else "-", runs=d.get("runs", "-"),
                            sim_wall_s=d.get("sim_wall_s", "-"), form=fm, calls=d.get("calls", "-"), req=q, task=str(n))
cost = lambda r: float(r["edge_ps"]) * float(r["cycles"]) if r.get("status") == "OK" else float("inf")
def dyn_new(k, s, form, h, old):
    """Dynamatic's row on v32's input at ours' form (SELFTEST: BASE's own row stands in)"""
    if ST != "0":
        return old
    r = dyn32.get((k, s, {"x4": "u4", "x8": "u8"}.get(form, form)))
    return dict({x: "NA" for x in h}, **r) if r else dict({x: "NA" for x in h}, kernel=k, seed=s, status="MISSING")
def dyn_best(k, s, h, old):
    if ST != "0":
        return old
    ok = [r for (kk, ss, f), r in dyn32.items() if (kk, ss) == (k, s) and r["status"] == "OK"]
    return dict({x: "NA" for x in h}, **min(ok, key=cost)) if ok else dict({x: "NA" for x in h}, kernel=k, seed=s, status="MISSING")
# Dynamatic, the 37: BASE's rows, but v32's input where it changed; a form switch on an unchanged input stops the script
hds, DS = load(H + "/dyn_%ss.tsv" % BASE); hdb, DB = load(H + "/dyn_%sbest.tsv" % BASE)
ours37 = {(n["kernel"], n["seed"]): n for _, _, n in rep37}
drep = []
for g, r, n in rep37:
    if r["kernel"] not in dynre and n["status"] != "MISSING" and n["form"] != r["form"]:
        raise SystemExit("assemble_v32: %s s%s ships %s under v32, %s under %s: no form-matched Dynamatic row here" % (r["kernel"], r["seed"], n["form"], r["form"], BASE))
DS2, DB2 = [], []
for r in DS:
    ks = (r["kernel"], r["seed"])
    if r["kernel"] in dynre and ks in ours37:
        nr = dyn_new(r["kernel"], r["seed"], ours37[ks]["form"] if ours37[ks]["status"] != "MISSING" else "x2", hds, r); DS2.append(nr); drep.append(("h37", r, nr))
    else:
        DS2.append(r)
for r in DB:
    ks = (r["kernel"], r["seed"])
    DB2.append(dyn_best(r["kernel"], r["seed"], hdb, r) if (r["kernel"] in dynre and ks in ours37) else r)
save(OH + "/dyn_v32s.tsv", hds, DS2); save(OH + "/dyn_v32best.tsv", hdb, DB2)
# Dynamatic, the 21: assemble_val.sh's rule on dyn_all.tsv with ours' (v32) form; a rebuilt input reads v32's rows instead
_, DA = load(T + "/dyn_all.tsv"); dh, _ = load(T + "/dyn_vals.tsv")
by = {}
for r in DA:
    by.setdefault((r["kernel"], r["seed"]), {})[r["form"]] = r
ds, db = [], []
for r in V32:
    fs = by.get((r["kernel"], r["seed"]), {})
    m = fs.get(r["form"]) or dict({x: "NA" for x in dh}, kernel=r["kernel"], seed=r["seed"], status="MISSING")
    ok = [x for x in fs.values() if x["status"] == "OK"]
    b0 = min(ok, key=cost) if ok else m
    if r["kernel"] in dynre:
        if ST != "0":
            mm, bb = m, b0
        else:
            mm = dyn_new(r["kernel"], r["seed"], r["form"] if r["status"] != "MISSING" else "x2", dh, m); bb = dyn_best(r["kernel"], r["seed"], dh, b0)
        drep.append(("val", m, mm)); ds.append(mm); db.append(bb)
    else:
        ds.append(m); db.append(b0)
save(OV + "/val21/dyn_val21_v32s.tsv", dh, ds); save(OV + "/val21/dyn_val21_v32best.tsv", dh, db)
with open(OV + "/rows_v32.tsv", "w") as o:
    o.write("# base = %s's rows (V32_BASE)\n" % BASE)
    o.write("group\tkernel\tseed\tform_base\tform_v32\tstatus_v32\tlat_edge_base\tlat_edge_v32\tv32_over_base\tlat_ship_base\tlat_ship_v32\treq_task_v32\tspec_v32\n")
    for g, r, n in rep37 + repv:
        try:
            q = "%.3f" % (float(n["lat_edge"]) / float(r["lat_edge"]))
        except (ValueError, ZeroDivisionError):
            q = "NA"
        o.write("\t".join([g, r["kernel"], r["seed"], r["form"], n["form"], n["status"], r["lat_edge"], n["lat_edge"], q,
                           r["lat_ship"], n["lat_ship"], "%s/%s" % (n.get("part", "-"), n.get("task", "-")), n.get("spec", "-")]) + "\n")
    for g, r, n in drep:
        o.write("\t".join(["dyn_" + g, r["kernel"], r["seed"], r.get("form", "x2"), n.get("form", "NA"), n["status"], r.get("edge_ps", "NA"), n.get("edge_ps", "NA"), "-", r.get("cycles", "NA"), n.get("cycles", "NA"), "%s/%s" % (n.get("req", "-"), n.get("task", "-")), "dyn_tasks.txt"]) + "\n")
print("assemble_v32: replaced %d rows of the 37 (%d MISSING) and %d of the 21 (%d MISSING); %d Dynamatic rows on v32's input (%d MISSING)%s" % (
    len(rep37), sum(n["status"] == "MISSING" for _, _, n in rep37), len(repv), sum(n["status"] == "MISSING" for _, _, n in repv), len(drep), sum(n["status"] == "MISSING" for _, _, n in drep),
    "" if ST == "0" else " [SELFTEST %s: %s's rows stand in]" % (ST, BASE)))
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
  pair $OH2/ours_v32.tsv $OH2/dyn_v32$v.tsv $TD/o.tsv $TD/d.tsv
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $OH2/ours_v32.tsv | wc -l)
  { [ $no -gt 0 ] && echo "PARTIAL: $no of ours not landed (status MISSING; their Dynamatic side left out), $(date -u +%FT%TZ)"
    echo "FLOW v32 = v30 + $([ $BASE = u8m ] && echo "x8 form (u8m) + ")M3 + $(head -1 research/data/v32/ADOPTED): the rows of research/data/v32/changed.tsv re-timed (research/data/v32/rows_v32.tsv), every other row is $BASE's"
    [ $v = best ] && echo "NOT THE HEADLINE: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/o.tsv $TD/d.tsv; } > $OH2/table_v32$v.txt
  pair $OV2/val21/ours_val21_v32.tsv $OV2/val21/dyn_val21_v32$v.tsv $TD/o.tsv $TD/d.tsv research/data/validation/tasks_dyn.txt
  no=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $OV2/val21/ours_val21_v32.tsv | wc -l)
  { echo "THE 21 UNDER FLOW v32 (not the validation table, which is flow v30 and never re-scored): input of the full-suite table, $(date -u +%FT%TZ)"
    [ $no -gt 0 ] && echo "PARTIAL: $no of ours not landed (status MISSING; their Dynamatic side left out)"
    [ $v = best ] && echo "NOT THE HEADLINE'S COLUMN: Dynamatic at its faster form per (kernel, seed) (x2, x4 or K = 8), ours as shipped"
    python3 research/tools/headline38/table38.py $TD/o.tsv $TD/d.tsv --same "" --calls $T/calls.tsv; } > $OV2/val21/table_val21_v32$v.txt
  if [ "$ST" != 0 ]; then   # the self-test: same rows as BASE's -> same tables
    body() { grep -E '^\| |^geomean|^diagnostic|^kernels above' "$1"; }
    for pr in "$OH2/table_v32$v.txt:$H/table_$BASE$v.txt" "$OV2/val21/table_val21_v32$v.txt:$T/table_val$v.txt"; do
      a=${pr%%:*}; b=${pr#*:}
      if cmp -s <(body $a) <(body $b); then echo "SELFTEST SAME: $a vs $b ($(body $b | wc -l) lines)"; else echo "SELFTEST DIFFERS: $a vs $b"; rc=1; fi
    done
  fi
done
grep -h '^geomean' $OH2/table_v32s.txt $OH2/table_v32best.txt $OV2/val21/table_val21_v32s.txt $OV2/val21/table_val21_v32best.txt
exit $rc
