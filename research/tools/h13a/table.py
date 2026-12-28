#!/usr/bin/env python3
"""table.py DESIGNS_TSV RUN_DIR CENSUS_GAIN_TSV OUT_DIR -- PROGRAM 13 a (helper h13a): where Dynamatic's om -> pick
cycle cut goes, per kernel and loop, from loops.py's JSON (RUN_DIR/<k>.om.json, <k>.pick.json).

Per loop (header bb), each design D: II_D = mean back-edge interval (cycles; an outer loop's includes its inner loops),
IIx_D = cycles the loop owns / back edges (its inner loops' back-edge intervals excluded), Lat_D = mean clock edges from
an iteration's header firing to its last transfer, F_D = max(1, Lat_D / II_D) (iterations in flight, Little's law),
RR_D = mean ring registers of the blocks each iteration ran (loops.py), capped at II_D.
Kernel k: l_k = ln(om_cycles / pick_cycles); a loop L takes w_L = l_k x (owned_om - owned_pick) / (om - pick), the
out-of-loop cycles the rest (exact: the per-call partition is exact). An innermost loop's w_L splits as
ln(IIx_om / IIx_pick) = (i) ln(RR_om / RR_pick) + (ii) ln(F_pick / F_om) + (iii) the rest [stalls / waiting inside an
iteration], each class taking w_L x its log / ln(IIx_om / IIx_pick). An outer loop that owns under half of its back-edge
intervals' cycles (its inner loops dominate) puts its owned cycles (its own body + its inner loops' entries and exits) in
class (iv), as are the out-of-loop cycles; one that owns most of its time (an inner loop in a rarely taken arm) splits
like an innermost loop.
Alternative split (ii') = ln F_pick (all of the pick's overlap, om's own overlap credited to (iii')).
Shares over the kernels = sum of class logs / sum of l_k (gapbreak's log shares).

CHECKS (exit 1 if any fails): C1 every call's cycles = est.txt (loops.py est_equal); C2 sum of calls = table_all's
om_cycles / pick_cycles (designs.tsv); C3 per call: owned cycles of the loops + out = the call's cycles; C4 om and pick
have the same loops and, per call, the same header executions and back edges per loop; C5 the class logs of a kernel
sum to l_k (1e-9); C6 an innermost loop owns exactly its back-edge intervals' cycles; C7 per loop, (i) + (ii) + (iii)
= ln(IIx_om / IIx_pick) (the identity IIx = D x s / Fu). --neg-backs K / --neg-swap K plant
a wrong iteration count (+1 back edge on K's first loop in the pick) / swap K's first two loops' records in the pick:
C4 must fail."""
import csv
import json
import math
import os
import sys

a = sys.argv[1:]
neg_backs = neg_swap = None
if "--neg-backs" in a:
    i = a.index("--neg-backs"); neg_backs = a[i + 1]; del a[i:i + 2]
if "--neg-swap" in a:
    i = a.index("--neg-swap"); neg_swap = a[i + 1]; del a[i:i + 2]
DES, RUN, CEN, OUT = a
os.makedirs(OUT, exist_ok=True)
census = {}
with open(CEN) as f:
    for r in csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"):
        census[r["kernel"]] = r


def agg(js):
    L = {}
    for c in js["calls"]:
        for h, v in c["loops"].items():
            A = L.setdefault(h, dict.fromkeys(("execs", "backs", "entries", "excl", "incl", "lat_sum", "lat_n",
                                               "rr_sum", "chans_used", "chans_dropped"), 0))
            for k in A:
                A[k] += v[k]
    return L, sum(c["out"] for c in js["calls"]), sum(c["cycles"] for c in js["calls"])


def q(A, inner, depth=None):
    b = A["backs"]
    if not b:
        return None
    II = A["incl"] / b
    IIx = A["excl"] / b
    lat = A["lat_sum"] / A["lat_n"] if A["lat_n"] else 0.0
    F = max(1.0, lat / II) if II > 0 else 1.0
    RR = A["rr_sum"] / A["lat_n"] if A["lat_n"] else float("nan")
    D = max(depth or 0, RR)                    # registers per iteration: path or ring, whichever is longer
    Fu = max(1.0, D / IIx) if IIx > 0 else 1.0  # iterations in flight
    st = max(1.0, IIx / D) if D > 0 else 1.0   # cycles per iteration beyond D, iterations not overlapping
    return dict(II=II, IIx=IIx, Lat=lat, F=F, Fu=Fu, D=D, s=st, RR=RR, RRc=min(RR, IIx), rr_gt_ii=RR > IIx + 1e-9)


fails = []
krows, lrows = [], []
C = ("i", "ii", "iii", "iv_outer", "iv_out", "ring", "iiL", "iiiL", "iiA", "iiiA")
for line in open(DES):
    if line.startswith("#"):
        continue
    k, omd, pkd, omc, pkc = line.rstrip("\n").split("\t")
    J = {t: json.load(open(os.path.join(RUN, "%s.%s.json" % (k, t)))) for t in ("om", "pick")}
    if neg_backs == k:
        h0 = sorted(J["pick"]["loops"], key=int)[0]
        J["pick"]["calls"][0]["loops"][h0]["backs"] += 1
    if neg_swap == k:
        hh = sorted(J["pick"]["loops"], key=int)[:2]
        for c in J["pick"]["calls"]:
            c["loops"][hh[0]], c["loops"][hh[1]] = c["loops"][hh[1]], c["loops"][hh[0]]
    # C1-C4
    for t in J:
        if not J[t]["est_equal"]:
            fails.append("C1 %s %s" % (k, t))
        for c in J[t]["calls"]:
            if sum(v["excl"] for v in c["loops"].values()) + c["out"] != c["cycles"]:
                fails.append("C3 %s %s" % (k, t))
    Lo, out_o, To = agg(J["om"])
    Lp, out_p, Tp = agg(J["pick"])
    if To != int(omc) or Tp != int(pkc):
        fails.append("C2 %s: om %d vs %s, pick %d vs %s" % (k, To, omc, Tp, pkc))
    same = set(J["om"]["loops"]) == set(J["pick"]["loops"]) and all(
        J["om"]["loops"][h]["body"] == J["pick"]["loops"][h]["body"] for h in J["om"]["loops"])
    for co, cp in zip(J["om"]["calls"], J["pick"]["calls"]):
        for h in set(co["loops"]) | set(cp["loops"]):
            x, y = co["loops"].get(h, {}), cp["loops"].get(h, {})
            if (x.get("execs"), x.get("backs")) != (y.get("execs"), y.get("backs")):
                same = False
    if not same or len(J["om"]["calls"]) != len(J["pick"]["calls"]):
        fails.append("C4 %s" % k)
    lk = math.log(To / Tp)
    dT = To - Tp
    cls = dict.fromkeys(C, 0.0)
    hs = sorted(Lo, key=int)
    for h in hs:
        inner = Lo[h]["incl"] == Lo[h]["excl"] and Lp[h]["incl"] == Lp[h]["excl"]
        depth = J["om"]["loops"][h]["depth"]
        nested_in = any(g != h and int(g) in J["om"]["loops"][h]["body"] for g in hs)
        if not nested_in and not inner:
            fails.append("C6 %s h%s" % (k, h))
        # an outer loop whose own cycles are under half its back-edge intervals' (its inner loops' time dominates) is
        # class (iv); one that mostly owns its time (branchloop's rarely entered inner loop) splits like the rest
        has_inner = nested_in and Lo[h]["excl"] < 0.5 * Lo[h]["incl"]
        qo = q(Lo[h], inner, J["om"]["loops"][h]["iter_depth"])
        qp = q(Lp[h], inner, J["pick"]["loops"][h]["iter_depth"])
        dC = Lo[h]["excl"] - Lp[h]["excl"]
        w = lk * dC / dT if dT else 0.0
        row = dict(kernel=k, header=h, depth=depth, has_inner=int(has_inner), iters=Lo[h]["backs"],
                   execs=Lo[h]["execs"], owned_om=Lo[h]["excl"], owned_pick=Lp[h]["excl"], w=w)
        part = dict.fromkeys(C, 0.0)
        if qo and qp:
            for t, qq in (("om", qo), ("pick", qp)):
                for kk in ("II", "IIx", "Lat", "F", "D", "Fu", "s", "RR"):
                    row["%s_%s" % (kk, t)] = qq[kk]
                if qq["rr_gt_ii"]:
                    row["note"] = row.get("note", "") + "RR>II(%s) " % t
            row["rr_static_om"] = J["om"]["loops"][h]["ring_regs"]
            row["rr_static_pick"] = J["pick"]["loops"][h]["ring_regs"]
            row["depth_om"] = J["om"]["loops"][h]["iter_depth"]
            row["depth_pick"] = J["pick"]["loops"][h]["iter_depth"]
            row["slots_pick"] = ",".join("%s%d" % (x, n) for x, n in sorted(J["pick"]["loops"][h]["slots"].items()))
            row["slots_om"] = ",".join("%s%d" % (x, n) for x, n in sorted(J["om"]["loops"][h]["slots"].items()))
            if has_inner:
                part["iv_outer"] = w
            else:
                A = math.log(qo["IIx"] / qp["IIx"])
                # exact identity IIx = D x s / Fu (one of s, Fu is 1): (i) + (ii) + (iii) = A
                ai = math.log(qo["D"] / qp["D"])
                aii = math.log(qp["Fu"] / qo["Fu"])
                aiii = math.log(qo["s"] / qp["s"])
                aring = math.log(qo["RRc"] / qp["RRc"])     # of (i): the loop-carried ring's own registers (info)
                aiiL = math.log(qp["F"] / qo["F"])           # PREDICTION's method: Little's law from the header firing
                aiiA = math.log(qp["Fu"])                    # the pick run one iteration at a time
                row.update(a_i=ai, a_ii=aii, a_iii=aiii, a_ring=aring)
                if abs(ai + aii + aiii - A) > 1e-9:
                    fails.append("C7 %s h%s: identity %.6f vs %.6f" % (k, h, ai + aii + aiii, A))
                if abs(A) > 1e-12:
                    part.update(i=w * ai / A, ii=w * aii / A, iii=w * aiii / A, ring=w * aring / A,
                                iiL=w * aiiL / A, iiiL=w * (A - aring - aiiL) / A, iiA=w * aiiA / A,
                                iiiA=w * (A - ai - aiiA) / A)
                else:
                    part["iii"] = part["iiiL"] = part["iiiA"] = w
        else:
            part["iv_outer" if has_inner else "iii"] = w
            if not has_inner:
                part["iiiL"] = part["iiiA"] = w
        for x in C:
            row["c_" + x] = part[x]
            cls[x] += part[x]
        cen = census.get(k, {})
        row["census"] = cen.get("multi_iter", "-")
        lrows.append(row)
    w_out = lk * (out_o - out_p) / dT if dT else 0.0
    cls["iv_out"] += w_out
    out4 = cls["iv_outer"] + cls["iv_out"]
    for a1, a2, a3 in (("i", "ii", "iii"), ("ring", "iiL", "iiiL"), ("i", "iiA", "iiiA")):
        if abs(out4 + cls[a1] + cls[a2] + cls[a3] - lk) > 1e-9:
            fails.append("C5 %s %s: %.6f vs %.6f" % (k, a2, out4 + cls[a1] + cls[a2] + cls[a3], lk))
    krows.append(dict(kernel=k, om_cycles=To, pick_cycles=Tp, cyc_ratio=Tp / To, l=lk, out_om=out_o, out_pick=out_p,
                      **{"c_" + x: cls[x] for x in C}, census=census.get(k, {}).get("multi_iter", "-"),
                      om=os.path.relpath(omd, os.path.dirname(os.path.dirname(omd.rstrip("/")))),
                      pick=pkd.split("/dyn38/")[-1]))


def fmt(v):
    if isinstance(v, float):
        return "%.4f" % v
    return str(v)


LH = ["kernel", "header", "depth", "has_inner", "iters", "execs", "owned_om", "owned_pick", "II_om", "II_pick", "IIx_om",
      "IIx_pick", "Lat_om", "Lat_pick", "F_om", "F_pick", "D_om", "D_pick", "Fu_om", "Fu_pick", "s_om", "s_pick",
      "RR_om", "RR_pick", "rr_static_om", "rr_static_pick", "depth_om", "depth_pick", "slots_om", "slots_pick", "a_i",
      "a_ii", "a_iii", "a_ring", "w"] + ["c_" + x for x in C] + ["census", "note"]
with open(os.path.join(OUT, "loops.tsv"), "w") as f:
    f.write("\t".join(LH) + "\n")
    for r in lrows:
        f.write("\t".join(fmt(r.get(h, "-")) for h in LH) + "\n")
KH = ["kernel", "om_cycles", "pick_cycles", "cyc_ratio", "l", "out_om", "out_pick"] + ["c_" + x for x in C] + [
    "census", "pick"]
with open(os.path.join(OUT, "kernels.tsv"), "w") as f:
    f.write("\t".join(KH) + "\n")
    for r in krows:
        f.write("\t".join(fmt(r.get(h, "-")) for h in KH) + "\n")
L = sum(r["l"] for r in krows)
S = {x: sum(r["c_" + x] for r in krows) for x in C}
n = len(krows)
with open(os.path.join(OUT, "summary.txt"), "w") as f:
    p = lambda *x: print(*x, file=f)
    p("# table.py over %d kernels; geomean om / pick cycles = %.4f (sum of ln = %.4f)" % (n, math.exp(L / n), L))
    p("# split of ln(om / pick) over the kernels (log shares of the sum of ln); per loop IIx = D x s / Fu exactly:")
    for x, name in (("i", "(i)   fewer registers per iteration  ln(D_om/D_pick)"),
                    ("ring", "        of which on the loop-carried ring ln(RR_om/RR_pick) (info)"),
                    ("ii", "(ii)  more iterations in flight      ln(Fu_pick/Fu_om), Fu = max(1, D/II)"),
                    ("iii", "(iii) fewer stalls                   ln(s_om/s_pick), s = max(1, II/D)"),
                    ("iv_outer", "(iv)  outer loops' own cycles (inner entries / exits)"),
                    ("iv_out", "(iv)  out-of-loop cycles (call entry / exit, code between loops)")):
        p("%-74s %7.3f  share %6.1f %%  factor %.3f" % (name, S[x], 100 * S[x] / L, math.exp(S[x] / n)))
    p("# variant L (PREDICTION's method): (i) = ring, (ii) = ln(F_pick/F_om), F = Little's law from the header"
      " control_merge's firing: (i) %.1f %%, (ii) %.1f %%, (iii) %.1f %%" % (100 * S["ring"] / L, 100 * S["iiL"] / L,
                                                                         100 * S["iiiL"] / L))
    p("# variant A (against the pick run one iteration at a time): (ii) = ln Fu_pick: (ii) %.1f %%, (iii) %.1f %%" % (
        100 * S["iiA"] / L, 100 * S["iiiA"] / L))
    for grp, test in (("census YES (work off the recurrences)", lambda r: r["census"].startswith("YES")),
                      ("census no / partly", lambda r: not r["census"].startswith("YES"))):
        rs = [r for r in krows if test(r)]
        Lg = sum(r["l"] for r in rs)
        p("#   %s: %d kernels, sum ln %.3f (%.1f %% of all): %s" % (grp, len(rs), Lg, 100 * Lg / L, ", ".join(
            "%s %.1f%%" % (x, 100 * sum(r["c_" + x] for r in rs) / L) for x in ("i", "ii", "iii", "iv_outer", "iv_out"))))
    p("# checks: %s" % ("C1-C7 PASS" if not fails else "FAIL: " + "; ".join(fails)))
print(open(os.path.join(OUT, "summary.txt")).read(), end="")
sys.exit(1 if fails else 0)
