#!/usr/bin/env python3
"""final_table.py -- step 4's table (helper dyncol 12-24): per kernel with a Dynamatic route, the seed-1 pick at v34.1b
(config B = pass 2 + dynfair's restart parts) beside the old pre-v34.1b pick (config O), each with form / arm / figure;
figure = cycles_sum x sta_so_slow / 1000 (ns per suite call set; SLOW_MAX setup sign-off, no CRPR, before U, pick.py's);
figU = cycles_sum x sta_so_crpr_u / 1000 (CRPR + U 3 %, the sign-off headline variant); om_form = the best on-merges
seed-1 figure IN THE PICK'S FORM (both wrappers); factor = fig / om_form; old_pick_now = the old pick's placement at v34.1b."""
import csv, sys
P = "/tmp/bot/tmp/dc/"
plc = {}
for l in open(P + "p3/placements_joined.tsv"):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t"); col = f[1] if f[14] == "om" else "front_milp/" + f[5]
    plc[(f[0], col)] = dict(form=f[2], cyc=int(f[10]), rep=f[14])
def load(cols, pbs):
    per = {}
    for fn in cols:
        for d in csv.DictReader(open(P + fn), delimiter="\t"): per[(d["kernel"], d["front"], d["seed"])] = d
    for fn in pbs:
        for d in csv.DictReader(open(P + fn), delimiter="\t"): per[(d["kernel"], d["front"] + "+portb", d["seed"])] = d
    return per
NEW = load(["p3/cols_p1r.tsv"], ["p3/cols_pbb.tsv"]); OLD = load(["pold/cols_p1.tsv"], ["pold/cols_pb.tsv"])
def fig(per, k, col, c="sta_so_slow"):
    d = per.get((k, col, "1")); b = col.replace("+portb", "")
    try: return plc[(k, b)]["cyc"] * float(d[c]) / 1000
    except: return None
def omf(per, k, form):
    v = [(fig(per, k, c), c) for (kk, c0), p in plc.items() if kk == k and p["rep"] == "om" and p["form"] == form for c in (c0, c0 + "+portb") if fig(per, k, c) is not None]
    return min(v) if v else (None, "-")
T = {r["kernel"]: r for r in csv.DictReader(open(P + "p3/pick_all.tsv"), delimiter="\t")}
reason = {}
for l in open(P + "reasons.tsv"):
    if l.strip() and not l.startswith("#"): k, why = l.rstrip("\n").split("\t", 1); reason[k] = why
print("kernel\told_form\told_arm\told_fig_ns\tnew_form\tnew_arm\tcycles\tso_slow_ps\tnew_fig_ns\tnew_figU_ns\tchange_pct\told_pick_now_ns\tom_form_col\tom_form_fig_ns\tfactor\tpass2_alone_pick\tmissing_seed1\tnote")
for k in sorted(T):
    r = T[k]
    if r["B_pick"] == "NONE":
        print("\t".join([k] + ["-"] * 16 + [reason.get(k, "no OK seed-1 route (refusals stay as rows)")])); continue
    col = r["B_pick"]; base = col.replace("+portb", ""); p = plc[(k, base)]
    nf = fig(NEW, k, col); nu = fig(NEW, k, col, "sta_so_crpr_u"); of = float(r["O_fig_ns"]) if r["O_fig_ns"] != "-" else None
    opn = fig(NEW, k, r["O_pick"]) if r["O_pick"] != "NONE" else None
    om, omc = omf(NEW, k, p["form"])
    ch = 100 * (nf / of - 1) if of else None
    print("\t".join(map(str, [k, r["O_form"], r["O_arm"], r["O_fig_ns"], r["B_form"], r["B_arm"], p["cyc"], NEW[(k, col, "1")]["sta_so_slow"], "%.1f" % nf, "%.1f" % nu,
          "%+.1f" % ch if ch is not None else "-", "%.1f" % opn if opn else "refused/none", omc, "%.1f" % om if om else "-", "%.3f" % (nf / om) if om else "-",
          "same" if r["A_pick"] == col else "%s %s %s" % (r["A_form"], r["A_arm"], r["A_fig_ns"]), r["B_missing"], reason.get(k, "-")])))
