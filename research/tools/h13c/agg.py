#!/usr/bin/env python3
"""agg.py OUTDIR ROUTES.tsv GAPBREAK.tsv TABLE.tsv ROUTES_OUT.tsv [--neg-execs-x K]
ROUTES.tsv rows: side kernel seed floor_json time_ns nextpnr fasm_or_sdf cyc_file(or -)
F (ns) = sum over loops of F_iter * execs (header executions over the call set).  time = ours: kernel window at
slow max (kwin_smax); dyn: pick_cycles * sta_so_crpr_u.  CHECK B: F <= time on every route."""
import sys, os, json, csv, statistics, collections, re
outdir, routes, gap, table, rout = sys.argv[1:6]
NEGX = float(sys.argv[sys.argv.index("--neg-execs-x") + 1]) if "--neg-execs-x" in sys.argv else 1.0
gb = {r["kernel"]: r for r in csv.DictReader(open(gap), delimiter="\t")}
KT = sys.argv[sys.argv.index("--kt") + 1] if "--kt" in sys.argv else None
kt = {r["kernel"]: r for r in csv.DictReader(open(KT), delimiter="\t") if r.get("in_best") == "True"} if KT else {}
rows = []
for l in open(routes):
    if l.startswith("#") or not l.strip():
        continue
    f_ = l.rstrip("\n").split("\t")
    side, k, s, fj, tns, npnr, md5, cyc = f_[:8]
    sta = float(f_[8]) if len(f_) > 8 and f_[8] not in ("", "-") else None
    r = json.load(open(fj))
    loops = r.get("loops", {})
    F, Fc, parts, st = 0.0, 0.0, [], []
    for h, L in sorted(loops.items(), key=lambda x: int(x[0])):
        if L.get("F_iter") is None:
            st.append("loop%s:%s" % (h, L["status"]))
            continue
        e = L["execs"] * NEGX
        if str(L.get("status", "")).startswith("NO-CYCLE"):
            # no 1-token cycle outside inner loops' headers: counted 0 (a floor stays a lower bound), noted
            parts.append("L%s:0x%g(no-cycle)" % (h, e))
            continue
        F += L["F_iter"] * e / 1000.0
        # ours: the floor with the branch-condition path into the steer counted too (side report, not the floor)
        Fc += max(L["F_iter"], L.get("F_iter_cond") or 0.0) * e / 1000.0
        parts.append("L%s:%.0fx%g" % (h, L["F_iter"], e))
        if L.get("tokens") != 1:
            st.append("loop%s:tokens=%s" % (h, L.get("tokens")))
        if L.get("check_A") != "PASS":
            st.append("loop%s:A=%s" % (h, L.get("check_A")))
        if L.get("check_C") != "PASS":
            st.append("loop%s:C=%s" % (h, L.get("check_C")))
    t = float(tns)
    chkB = "PASS" if F <= t else "FAIL"
    # CHECK D (Dynamatic): every arc of a critical cycle is one register-to-register path, so it fits in dyn_sta's
    # slow-max period (an independent tool on the same SDF)
    def arcw(L, c):
        # an arc composed through a RAM read spans several clock stages: each leg is one register-to-register path
        lg = L.get("legs", {}).get("%s|%s|%d" % (c[0], c[1], c[3]))
        return max(x[2] for x in lg) if lg else c[2]
    amax = max([arcw(L, c) for L in loops.values() for c in L.get("cycle", [])] +
               [c[2] for L in loops.values() if isinstance(L.get("cycle_cond"), list) for c in L["cycle_cond"]
                if " via " not in c[4]] or [0.0])
    if sta is not None and amax > sta:
        st.append("D:arc %.0f > sta_smax %.0f" % (amax, sta))
    if r.get("unsorted_pins"):
        st.append("unsorted=%d" % r["unsorted_pins"])
    split = {}
    if cyc != "-" and cyc.strip() != "-":
        txt = open(cyc.strip()).read()
        m = re.search(r"TOTAL chain (\d+)\s+inter-wire (\d+)\s+other (\d+)\s+= (\d+)", txt)
        if m:
            split = dict(zip(("chain", "inter", "other", "P"), map(int, m.groups())))
    # the dominant loop (largest share of F) at the measured band, for the event-graph split
    dom = max(loops.items(), key=lambda x: (x[1].get("F_iter") or 0) * x[1]["execs"])[0] if loops else None
    fm = fmc = None
    mj = fj.replace(".json", "_meas.json")
    cd = None
    if side == "ours" and dom is not None and os.path.exists(mj):
        mjj = json.load(open(mj))
        fm = mjj["loops"].get(dom, {}).get("F_iter")
        fmc = mjj["loops"].get(dom, {}).get("F_iter_cond")
        fmc = max(fm or 0, fmc) if isinstance(fmc, (int, float)) else fm
        cd = mjj.get("evcyc_chain_data_ps")
    rows.append(dict(side=side, kernel=k, seed=s, F=F, Fc=Fc, time=t, ratio=t / F if F else float("nan"), B=chkB, dom=dom, Fmeas=fm, Fcmeas=fmc, cdata=cd,
                     loops=" ".join(parts), status=";".join(st) or "OK", nextpnr=npnr, md5=md5, split=split,
                     F_iter_max=max([L["F_iter"] for L in loops.values() if L.get("F_iter")] or [0])))
with open(rout, "w") as f:
    f.write("side\tkernel\tseed\tF_ns\ttime_ns\ttime_over_F\tcheck_B\tloops\tstatus\tnextpnr\troute_md5\tevcyc_P_meas\t"
            "evcyc_chain\tevcyc_inter\tevcyc_other\tdom_loop\tdom_F_iter_meas\tF_cond_ns\n")
    for x in rows:
        sp = x["split"]
        f.write("%s\t%s\t%s\t%.1f\t%.1f\t%.3f\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%.1f\n" % (
            x["side"], x["kernel"], x["seed"], x["F"], x["time"], x["ratio"], x["B"], x["loops"], x["status"],
            x["nextpnr"], x["md5"], sp.get("P", "-"), sp.get("chain", "-"), sp.get("inter", "-"), sp.get("other", "-"),
            x["dom"], "%.0f" % x["Fmeas"] if x["Fmeas"] else "-", x["Fc"]))
by = collections.defaultdict(list)
for x in rows:
    by[(x["kernel"], x["side"])].append(x)


def ms(v):
    return statistics.mean(v), min(v), max(v)


ks = sorted(set(x["kernel"] for x in rows))
cols = ["kernel", "ours_form", "dyn_pick", "n_ours", "n_dyn", "F_ours_ns", "F_ours_range", "time_ours_ns",
        "ours_over_Fours", "ours_over_Fours_range", "F_dyn_ns", "F_dyn_range", "time_dyn_ns", "dyn_over_Fdyn",
        "dyn_over_Fdyn_range", "Fours_over_Fdyn", "ours_over_dyn", "gap_ours_over_dyn42", "gap_cycles_ratio",
        "gap_period_ratio", "gap_factor", "evcyc_P_meas", "evcyc_chain", "evcyc_inter", "evcyc_other",
        "evcyc_chain_data", "dom_F_iter_meas", "P_over_Fmeas", "P_minus_F", "chain_minus_F", "checks", "nextpnr_ours", "nextpnr_dyn",
        "F_ours_cond_ns", "ours_over_Fours_cond", "F_dyn_cond_ns", "dyn_over_Fdyn_cond", "dom_Fcond_meas", "P_over_Fcond_meas"]
with open(table, "w") as f:
    f.write("\t".join(cols) + "\n")
    for k in ks:
        o, d = by.get((k, "ours"), []), by.get((k, "dyn"), [])
        g = gb.get(k, {})
        def rr(xs, key):
            if not xs:
                return ("NA", "NA")
            m, lo, hi = ms([x[key] for x in xs])
            return ("%.3f" % m if key == "ratio" else "%.1f" % m), ("%.3f-%.3f" % (lo, hi) if key == "ratio" else "%.1f-%.1f" % (lo, hi))
        Fo, Fo_r = rr(o, "F")
        Ro, Ro_r = rr(o, "ratio")
        Fd, Fd_r = rr(d, "F")
        Rd, Rd_r = rr(d, "ratio")
        To = "%.1f" % statistics.mean([x["time"] for x in o]) if o else "NA"
        Td = "%.1f" % statistics.mean([x["time"] for x in d]) if d else "NA"
        fo_fd = "%.3f" % (float(Fo) / float(Fd)) if o and d else "NA"
        od = "%.3f" % (float(To) / float(Td)) if o and d else "NA"
        sp = [x for x in o if x["split"]]
        def avg(key):
            return "%.0f" % statistics.mean([x["split"][key] for x in sp]) if sp else "NA"
        fms = [x["Fmeas"] for x in o if x["Fmeas"]]
        fmeas = "%.0f" % statistics.mean(fms) if fms else "NA"
        pof = "%.2f" % (statistics.mean([x["split"]["P"] / x["Fmeas"] for x in sp if x["Fmeas"]])) if sp and fms else "NA"
        pmf = "%.0f" % (statistics.mean([x["split"]["P"] - x["Fmeas"] for x in sp if x["Fmeas"]])) if sp and fms else "NA"
        cmf = "%.0f" % (statistics.mean([x["split"]["chain"] - x["Fmeas"] for x in sp if x["Fmeas"]])) if sp and fms else "NA"
        chk = []
        for x in o + d:
            if x["B"] != "PASS" or x["status"] != "OK":
                chk.append("%s_s%s:B=%s,%s" % (x["side"], x["seed"], x["B"], x["status"]))
        f.write("\t".join([k, kt.get(k, {}).get("ours_form", "?"), g.get("form", "?") + ":" + g.get("pick", "?"), str(len(o)), str(len(d)), Fo, Fo_r, To, Ro, Ro_r,
                           Fd, Fd_r, Td, Rd, Rd_r, fo_fd, od, g.get("ours_over_dyn42", "NA"), g.get("cycles_ratio", "NA"),
                           g.get("period_ratio", "NA"), g.get("factor", "NA"), avg("P"), avg("chain"), avg("inter"),
                           avg("other"), ("%.0f" % statistics.mean([x["cdata"] for x in sp if x["cdata"] is not None])
                                          if [x for x in sp if x["cdata"] is not None] else "NA"), fmeas, pof, pmf, cmf,
                           ";".join(chk) or "PASS",
                           ",".join(sorted(set(x["nextpnr"] for x in o))), ",".join(sorted(set(x["nextpnr"] for x in d))),
                           ("%.1f" % statistics.mean([x["Fc"] for x in o])) if o else "NA",
                           ("%.3f" % statistics.mean([x["time"] / x["Fc"] for x in o if x["Fc"]])) if o else "NA",
                           ("%.1f" % statistics.mean([x["Fc"] for x in d])) if d else "NA",
                           ("%.3f" % statistics.mean([x["time"] / x["Fc"] for x in d if x["Fc"]])) if d else "NA",
                           ("%.0f" % statistics.mean([x["Fcmeas"] for x in o if x["Fcmeas"]])) if [x for x in o if x["Fcmeas"]] else "NA",
                           ("%.2f" % statistics.mean([x["split"]["P"] / x["Fcmeas"] for x in sp if x["Fcmeas"]]))
                           if [x for x in sp if x["Fcmeas"]] else "NA"]) + "\n")
# per loop: header executions and F_iter (mean, range over seeds) per side
LP = sys.argv[sys.argv.index("--loops-out") + 1] if "--loops-out" in sys.argv else None
if LP:
    per = collections.defaultdict(list)
    for x in rows:
        for part in x["loops"].split():
            h, rest = part.split(":")
            fi, e = rest.replace("(no-cycle)", "").split("x")
            per[(x["kernel"], h, x["side"])].append((float(fi), float(e)))
    with open(LP, "w") as f:
        f.write("kernel\tloop\tside\tn\texecs\tF_iter_ps_mean\tF_iter_ps_min\tF_iter_ps_max\tF_loop_ns_mean\n")
        for (k, h, sd), v in sorted(per.items()):
            fi = [a for a, b in v]
            f.write("%s\t%s\t%s\t%d\t%g\t%.0f\t%.0f\t%.0f\t%.1f\n" % (k, h, sd, len(v), v[0][1], statistics.mean(fi),
                    min(fi), max(fi), statistics.mean(a * b for a, b in v) / 1000.0))
nB = sum(1 for x in rows if x["B"] != "PASS")
nS = sum(1 for x in rows if x["status"] != "OK")
print("routes %d (ours %d, dyn %d); check B (F <= time) FAIL on %d; other status not OK on %d; neg_execs_x %g" % (
    len(rows), sum(1 for x in rows if x["side"] == "ours"), sum(1 for x in rows if x["side"] == "dyn"), nB, nS, NEGX))


def gm(v):
    import math
    return math.exp(sum(math.log(x) for x in v) / len(v))


ro = [statistics.mean([x["ratio"] for x in by[(k, "ours")]]) for k in ks if by.get((k, "ours"))]
rd = [statistics.mean([x["ratio"] for x in by[(k, "dyn")]]) for k in ks if by.get((k, "dyn"))]
if ro:
    print("geomean ours/F_ours over its %d kernels %.3f" % (len(ro), gm(ro)))
if rd:
    print("geomean dyn/F_dyn over its %d kernels %.3f" % (len(rd), gm(rd)))
kb = [k for k in ks if by.get((k, "ours")) and by.get((k, "dyn"))]
if kb:
    mo = lambda k, key, sd: statistics.mean([x[key] for x in by[(k, sd)]])
    print("paired over %d kernels (%s): ours/F_ours %.3f, dyn/F_dyn %.3f, F_ours/F_dyn %.3f, ours/dyn %.3f, ours/F_ours_cond %.3f" % (
        len(kb), ",".join(kb), gm([mo(k, "ratio", "ours") for k in kb]), gm([mo(k, "ratio", "dyn") for k in kb]),
        gm([mo(k, "F", "ours") / mo(k, "F", "dyn") for k in kb]), gm([mo(k, "time", "ours") / mo(k, "time", "dyn") for k in kb]),
        gm([statistics.mean([x["time"] / x["Fc"] for x in by[(k, "ours")]]) for k in kb])))
