#!/usr/bin/env python3
"""table_c.py -- round 2 (helper dyncol, 2026-12-24): pick/TABLE.md with config C (alt wave joined: main's decision, PROGRAM
4.2) as the pick column and config B (round 1's, alt left out) beside it as the sensitivity. Run from the top of the tree.
Reads: pick/TABLE.md as landed at c512a2063bf (old column, notes, R marks) via `git show`, research/data/dynbuf/picks.txt
(config C, pass2.py + pick.py), cols_p1.tsv / cols_pb.tsv, placements.tsv + restart/rolled_stage2/placements.tsv, routes_alt.tsv (the alt row
of each moved pick), pick/pick_all.tsv (the B columns). Writes round2/table_C.tsv and the new pick/TABLE.md (stdout: md)."""
import csv, subprocess, sys
D = "research/data/dynbuf/"
K = D + "dyncol/"
plc = {}
for l in [x for f in (D + "placements.tsv", K + "restart/rolled_stage2/placements.tsv") for x in open(f)]:   # the join pick.py read
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    col = f[1] if f[14] == "om" else "front_milp/" + f[5]
    plc[(f[0], col)] = dict(form=f[2], cyc=int(f[10]), rep=f[14], arm=f[6] if f[14] != "om" else "on-merges")
per = {}
for fn, pb in ((D + "cols_p1.tsv", False), (D + "cols_pb.tsv", True)):
    for d in csv.DictReader(open(fn), delimiter="\t"):
        per[(d["kernel"], d["front"] + ("+portb" if pb else ""), d["seed"])] = d


def fig(k, col, c="sta_so_slow"):
    d = per.get((k, col, "1"))
    try:
        return plc[(k, col.replace("+portb", ""))]["cyc"] * float(d[c]) / 1000
    except (TypeError, KeyError, ValueError):
        return None


def omf(k, form):
    v = [(fig(k, c), c) for (kk, c0), p in plc.items() if kk == k and p["rep"] == "om" and p["form"] == form
         for c in (c0, c0 + "+portb") if fig(k, c) is not None]
    return min(v) if v else (None, "-")


B = {r["kernel"]: r for r in csv.DictReader(open(K + "pick/pick_all.tsv"), delimiter="\t")}
altrow = {}
for l in open(D + "routes_alt.tsv"):
    if not l.startswith("#") and l.strip():
        f = l.rstrip("\n").split("\t")
        if f[2] == "1":
            altrow[(f[1], f[4])] = f[0]
# the landed table (round 1): old column, notes, R marks
old_md = subprocess.run(["git", "show", "c512a2063bf:" + K + "pick/TABLE.md"], stdout=subprocess.PIPE,
                        universal_newlines=True, check=True).stdout.splitlines()
rows = {}
for l in old_md:
    c = [x.strip() for x in l.strip().strip("|").split("|")]
    if len(c) == 9 and c[0] not in ("kernel",) and not c[0].startswith("---"):
        rows[c[0].replace(" R", "")] = dict(R=c[0].endswith(" R"), oldpick=c[1], oldfig=c[2], bpick=c[3], bfig=c[4],
                                            bfigu=c[5], bchange=c[6], bfactor=c[7], note=c[8])


def label(k, col):
    if col in ("NONE", "-", None):
        return "-"
    p = plc[(k, col.replace("+portb", ""))]
    arm = "on-merges" if p["rep"] == "om" else p["arm"]
    if p["form"] == "rolled":
        return "rolled " + arm + ("+portb" if col.endswith("+portb") else "")
    return "%s %s%s" % (p["form"], arm, "+portb" if col.endswith("+portb") else "")


# C picks: picks.txt names MILP picks only; on-merges picks (and the rolled om) come from the decision lines
cpick = {}
for l in open(D + "picks_decision.txt"):
    if ": pick " in l:
        k, rest = l.split(": pick ", 1)
        cpick[k] = rest.split(" ", 1)[0]
tsv = ["kernel\tR\told_pick\told_fig_ns\tC_pick\tC_cycles\tC_so_slow_ps\tC_fig_ns\tC_figU_ns\tC_change_vs_old_pct\tC_om_form_fig_ns"
       "\tC_factor\tC_alt_row\tB_pick\tB_fig_ns\tC_vs_B_pct\tnote"]
md = []
moved = []
for k in sorted(rows):
    r = rows[k]
    name = k + (" R" if r["R"] else "")
    if k not in cpick:
        md.append("| %s | %s | %s | - | - | - | - | - | %s | %s | %s |" % (name, r["oldpick"], r["oldfig"], r["bpick"], r["bfig"], r["note"]))
        tsv.append("\t".join([k, "R" if r["R"] else "-", r["oldpick"], r["oldfig"]] + ["-"] * 9 + [r["bpick"], r["bfig"], "-", r["note"]]))
        continue
    col = cpick[k]
    bcol = B[k]["B_pick"]
    cf, cu = fig(k, col), fig(k, col, "sta_so_crpr_u")
    om, _ = omf(k, plc[(k, col.replace("+portb", ""))]["form"])
    of = float(r["oldfig"]) if r["oldfig"] not in ("-", "") else None
    bf = fig(k, bcol)
    ar = altrow.get((k, col)) if plc[(k, col.replace("+portb", ""))]["rep"] == "alt" else None
    note = r["note"]
    if "which pass 2 does not collect" in note:   # round 1's wording, before alt joined
        dflt = col.replace("+portb", "")
        note = note.replace("which pass 2 does not collect", "a candidate under C too: its default-wrapper seed-1 figure %s"
                            % ("%.1f" % fig(k, dflt) if fig(k, dflt) else "missing"))
    if col != bcol:
        moved.append((k, label(k, bcol), bf, label(k, col), cf, ar))
        note = ("C: PICK MOVED %s %.1f -> %s %.1f (%+.1f %%), an alt placement (its seed 1 = alt wave row %s, routes_alt.tsv)%s" % (
            label(k, bcol), bf, label(k, col), cf, 100 * (cf / bf - 1), ar, ("; B: " + note) if note else ""))
    chg = "%+.1f %%" % (100 * (cf / of - 1)) if of else "-"
    md.append("| %s | %s | %s | %s | %.1f | %.1f | %s | %s | %s | %s | %s |" % (
        name, r["oldpick"], r["oldfig"], label(k, col), cf, cu, chg, "%.3f" % (cf / om) if om else "-",
        "= C" if col == bcol else r["bpick"], "= C" if col == bcol else "%.1f" % bf, note))
    tsv.append("\t".join(map(str, [k, "R" if r["R"] else "-", r["oldpick"], r["oldfig"], col, plc[(k, col.replace("+portb", ""))]["cyc"],
                                   per[(k, col, "1")]["sta_so_slow"], "%.1f" % cf, "%.1f" % cu, chg.replace(" %", ""),
                                   "%.1f" % om if om else "-", "%.3f" % (cf / om) if om else "-", ar or "-", bcol, "%.1f" % bf,
                                   "%+.1f" % (100 * (cf / bf - 1)), note or "-"])))
open(K + "round2/table_C.tsv", "w").write("\n".join(tsv) + "\n")
for m in moved:
    sys.stderr.write("moved %s: B %s %.1f -> C %s %.1f (%+.1f %%), alt row %s\n" % (m[0], m[1], m[2], m[3], m[4], 100 * (m[4] / m[2] - 1), m[5]))
print("\n".join(md))
