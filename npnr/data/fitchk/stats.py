#!/usr/bin/env python3
"""stats.py TSV... : residuals of a21's placer estimate A against the judge (resid.py's tables), per route and subset.
err = A - judge (ps); bias = mean err (> 0: A over); |err| median / p90; rms; r (Pearson); R^2 = 1 - SSE / SST (A taken
as the prediction, no refit: can be < 0)."""
import csv, math, sys
from collections import defaultdict

def st(rows):
    n = len(rows)
    if n < 2:
        return None
    e = [float(r["est"]) for r in rows]; j = [float(r["judge"]) for r in rows]
    err = [a - b for a, b in zip(e, j)]
    ae = sorted(abs(x) for x in err)
    me, mj = sum(e) / n, sum(j) / n
    se = math.sqrt(sum((x - me) ** 2 for x in e) / n); sj = math.sqrt(sum((x - mj) ** 2 for x in j) / n)
    cov = sum((a - me) * (b - mj) for a, b in zip(e, j)) / n
    r = cov / (se * sj) if se > 0 and sj > 0 else float("nan")
    sse = sum(x * x for x in err); sst = sum((x - mj) ** 2 for x in j)
    return dict(n=n, mj=mj, me=me, bias=sum(err) / n, med=ae[n // 2], p90=ae[min(n - 1, int(0.9 * n))],
                rms=math.sqrt(sse / n), r=r, r2=1 - sse / sst if sst > 0 else float("nan"))

def pin_class(r):
    st_, sp = r["stype"], r["sport"]
    if r["branch"] != "slice":
        if "DSP" in st_ or "DSP" in r["dtype"]:
            return "DSP48E1 end"
        if "RAMB" in st_ or "RAMB" in r["dtype"]:
            return "RAMB18 end"
        return "other non-slice end"
    if st_ == "SLICE_LUTX":
        return "LUT A1-A6"
    if st_ == "SLICE_FFX":
        return "FF D" if sp == "D" else "FF CE/SR"
    if st_ == "CARRY4":
        return "CARRY4 CIN" if sp == "CIN" else "CARRY4 DI/S/CYINIT"
    if st_ == "SELMUX2_1":
        return "MUXF7/F8"
    return "other"

def main():
    rows = []
    for f in sys.argv[1:]:
        rows += list(csv.DictReader(open(f), delimiter="\t"))
    routes = []
    for r in rows:
        if r["route"] not in routes:
            routes.append(r["route"])
    ok = [r for r in rows if r["judge"] != "" and r["est"] != "" and r["const"] == "0" and r["global"] == "0"]
    hdr = "| route | subset | n | judge mean | A mean | bias (A - judge) | median abs err | p90 abs err | rms | r | R^2 |"
    print(hdr); print("|" + "---|" * (hdr.count("|") - 1))
    def line(rt, name, sub):
        s = st(sub)
        if s is None:
            print("| %s | %s | %d | - | - | - | - | - | - | - | - |" % (rt, name, len(sub))); return
        print("| %s | %s | %d | %.0f | %.0f | %+.0f | %.0f | %.0f | %.0f | %.3f | %.3f |" % (
            rt, name, s["n"], s["mj"], s["me"], s["bias"], s["med"], s["p90"], s["rms"], s["r"], s["r2"]))
    groups = []
    for rt in routes:
        R = [r for r in ok if r["route"] == rt]
        K = [r for r in R if r["kernel"] == "1"]
        KS = [r for r in K if r["branch"] == "slice"]
        groups.append((rt, R, K, KS))
        KL = [r for r in KS if r["stype"] == "SLICE_LUTX"]
        line(rt, "**kernel s->s, LUT A1-A6 sinks (the fit's domain)**", KL)
        if KL:
            thr = sorted(float(r["judge"]) for r in KL)[int(0.9 * len(KL))]
            line(rt, "kernel s->s LUT sinks, top 10 %% by judge (>= %.0f ps)" % thr, [r for r in KL if float(r["judge"]) >= thr])
        KW = [r for r in KS if float(r["jmax"]) > 0]
        line(rt, "kernel s->s, every sink with a routed wire", KW)
        if KW:
            thr = sorted(float(r["judge"]) for r in KW)[int(0.9 * len(KW))]
            line(rt, "kernel s->s routed, top 10 %% by judge (>= %.0f ps)" % thr, [r for r in KW if float(r["judge"]) >= thr])
        line(rt, "kernel, every placed arc with a routed wire (incl. DSP / RAM ends)", [r for r in K if float(r["jmax"]) > 0])
        RW = [r for r in R if float(r["jmax"]) > 0]
        line(rt, "whole route, routed (no const / global nets)", RW)
        if RW:
            thr = sorted(float(r["judge"]) for r in RW)[int(0.9 * len(RW))]
            line(rt, "whole route, top 10 %% by judge (>= %.0f ps)" % thr, [r for r in RW if float(r["judge"]) >= thr])
        C = [r for r in R if r["crit"] == "1"]
        if C:
            line(rt, "nextpnr's critical path, clk (last report)", C)
    print()
    print("By class (kernel arcs; Dynamatic: nets named dut.*; ours: bridge_i.udut.* cells at both ends)")
    print(hdr); print("|" + "---|" * (hdr.count("|") - 1))
    for rt, R, K, KS in groups:
        cls = defaultdict(list)
        for r in K:
            if float(r["jmax"]) <= 0:
                cls["site-internal / dedicated (judge 0)"].append(r)
                continue
            cls[pin_class(r)].append(r)
            if r["branch"] == "slice":
                if r["same"] == "1":
                    cls["s->s same slice"].append(r)
                elif int(r["dx"]) == 0 and int(r["dy"]) == 0:
                    cls["s->s same CLB"].append(r)
                elif int(r["dx"]) + int(r["dy"]) <= 3:
                    cls["s->s 1-3 CLB/rows apart"].append(r)
                elif int(r["dx"]) + int(r["dy"]) <= 10:
                    cls["s->s 4-10 apart"].append(r)
                else:
                    cls["s->s > 10 apart"].append(r)
                nu = int(r["nusers"])
                cls["s->s fanout 1" if nu == 1 else "s->s fanout 2-8" if nu <= 8 else "s->s fanout 9-32" if nu <= 32 else
                    "s->s fanout > 32"].append(r)
        order = ["site-internal / dedicated (judge 0)", "LUT A1-A6", "FF D", "FF CE/SR", "CARRY4 CIN", "CARRY4 DI/S/CYINIT", "MUXF7/F8", "DSP48E1 end",
                 "RAMB18 end", "other non-slice end", "other", "s->s same slice", "s->s same CLB", "s->s 1-3 CLB/rows apart",
                 "s->s 4-10 apart", "s->s > 10 apart", "s->s fanout 1", "s->s fanout 2-8", "s->s fanout 9-32",
                 "s->s fanout > 32"]
        for k in order:
            if cls.get(k):
                line(rt, k, cls[k])

if __name__ == "__main__":
    main()
