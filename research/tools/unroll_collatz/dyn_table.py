#!/usr/bin/env python3
"""dyn_table.py FRONT_ROOT ROOT [KERNEL...] -- the per-route table of Dynamatic on the predicated collatz sources
(PROGRAM 2026-12-04 16:00 item 3) from research/tools/dyn38/run38.sh's output (ROOT/K_sS/: result.txt, edge/edge.txt,
route/route.txt, gls/provenance.txt) and research/tools/unroll_collatz/dyn_front.sh's estimator runs (FRONT_ROOT/K/
est.txt: per-call cycles, every result checked against the C; the GLS judge checks the same cycles, wrong_cycles=0).

  cycles per iteration: least squares of per-call cycles on the call's Collatz steps (the C's result), over col18's
      17 calls -- an iteration is one source step, as our side's vec_slope.py counts it;
  ns per iteration at the edge = GLS edge x cycles per iteration;
  call-set total at the edge = the 17 calls' cycles summed x GLS edge (ns), the counterpart of our side's
      lat_call_sum_ns (which also carries the bench's fixed part per call, in 12 ns host cycles).
A route without result.txt is shown with its current bracket from edge/sweep/sweep.tsv (edge.sh's definitions).
Prints markdown; --tsv writes one row per route.
"""
import collections
import glob
import hashlib
import os
import re
import statistics
import sys


def fit(est):
    rows = re.findall(r"^\s*call\s+\S+\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+(\S+)\s+ok", open(est).read(), re.M)
    x = [int(r[1], 16) for r in rows]
    y = [int(r[0]) for r in rows]
    n = len(x)
    mx, my = sum(x) / n, sum(y) / n
    b = sum((a - mx) * (c - my) for a, c in zip(x, y)) / sum((a - mx) ** 2 for a in x)
    trips = re.search(r"cycles per iteration: ([0-9.]+)", open(est).read())
    return dict(cpi=b, c0=my - b * mx, cyc=sum(y), steps=sum(x), calls=n, cpt=float(trips.group(1)) if trips else None)


def bracket(sw):
    ok = collections.defaultdict(lambda: True)
    n = 0
    for ln in open(sw):
        f = ln.split("\t")
        ok[int(f[0])] &= (f[2] == "PASS")
        n += 1
    e = ff = None
    for p in sorted(ok, reverse=True):
        if ok[p]:
            e = p
        else:
            ff = p
            break
    return e, ff, n


def main():
    fr, rt = sys.argv[1], sys.argv[2]
    ks = [a for a in sys.argv[3:] if not a.startswith("--")]
    tsv = "--tsv" in sys.argv
    dirs = sorted(glob.glob(os.path.join(rt, "*_s*")))
    if ks:
        dirs = [d for d in dirs if re.sub(r"_s\d+$", "", os.path.basename(d)) in ks]
    out, per = [], collections.defaultdict(list)
    for d in dirs:
        if not os.path.isdir(d):
            continue
        k, s = re.match(r"(.*)_s(\d+)$", os.path.basename(d)).groups()
        f = fit(os.path.join(fr, k, "est.txt"))
        r = dict(k=k, s=int(s), **f)
        rr = open(os.path.join(d, "result.txt")).read() if os.path.exists(os.path.join(d, "result.txt")) else ""
        kv = dict(re.findall(r"(\w+)=(\S+)", rr))
        r["status"] = kv.get("status", "running")
        rt_ = open(os.path.join(d, "route", "route.txt")).read() if os.path.exists(os.path.join(d, "route", "route.txt")) else ""
        m = re.search(r"period ([0-9.]+) ns", rt_)
        r["pn"] = float(m.group(1)) if m else None
        fa = os.path.join(d, "route", "dynsil_top.fasm")   # the route's identity (the .bit header carries the path / date)
        r["bit"] = hashlib.md5(open(fa, "rb").read()).hexdigest()[:8] if os.path.exists(fa) else "-"
        sta = os.path.join(d, "edge", "sta.txt")
        m = re.search(r"meas \(GLS band\) ([0-9.]+)", open(sta).read()) if os.path.exists(sta) else None
        r["sta"] = float(m.group(1)) if m else None
        r["neg"] = next((x for x in rr.split() if x.startswith("negctl_")), "-")
        r["flip"] = next((x for x in rr.split() if x.startswith("flip_")), "-")
        sw = os.path.join(d, "edge", "sweep", "sweep.tsv")
        if r["status"] == "OK" or r["status"] == "CONTROL-FAILED":
            r["edge"], r["ff"], r["runs"] = int(kv["edge_ps"]), kv["first_fail_ps"], int(kv["runs"])
            if int(kv["cycles"]) != f["cyc"]:
                sys.exit("%s s%s: edge row cycles %s != est.txt %d" % (k, s, kv["cycles"], f["cyc"]))
        elif os.path.exists(sw) and os.path.getsize(sw):
            e, ff, n = bracket(sw)
            r["edge"], r["ff"], r["runs"] = e, ff, n
        else:
            r["edge"], r["ff"], r["runs"] = None, None, 0
        if r["edge"]:
            r["nsi"] = r["edge"] * f["cpi"] / 1000.0
            r["nst"] = r["edge"] * (f["cpt"] or 0) / 1000.0
            r["tot"] = r["edge"] * f["cyc"] / 1000.0
        out.append(r)
        if r["status"] == "OK":
            per[k].append(r)
    if tsv:
        print("kernel\tseed\tstatus\tnextpnr_ns\tsta_gls_ps\tedge_ps\tfirst_fail_ps\tedge_over_sta\tnegctl\tflip\truns\t"
              "cycles_sum\tcycles_per_iter\tcycles_per_trip\tns_per_iter\tns_per_trip\tcallset_ns\tfasm_md5")
        for r in out:
            print("\t".join(str(x) for x in (
                r["k"], r["s"], r["status"], r["pn"], r["sta"], r["edge"], r["ff"],
                "%.3f" % (r["edge"] / r["sta"]) if r["edge"] and r["sta"] else "NA", r["neg"], r["flip"], r["runs"],
                r["cyc"], "%.4f" % r["cpi"], r["cpt"], "%.3f" % r["nsi"] if r.get("nsi") else "NA",
                "%.3f" % r["nst"] if r.get("nst") else "NA", "%.0f" % r["tot"] if r.get("tot") else "NA", r["bit"])))
        return
    print("| kernel | seed | status | nextpnr period (ns) | STA at the GLS band (ps) | GLS edge (ps) | first fail (ps) | "
          "edge / STA | 0.5 x STA | flip | runs | cycles (call set, summed) | cycles / iter | cycles / trip | ns / iter at edge | "
          "ns / trip | call-set total at edge (ns) |")
    print("|---" * 17 + "|")
    for r in out:
        st = r["status"] if r["status"] != "running" else "RUNNING (bracket so far)"
        print("| %s | %d | %s | %s | %s | %s | %s | %s | %s | %s | %d | %d | %.4f | %s | %s | %s | %s |" % (
            r["k"], r["s"], st, "%.3f" % r["pn"] if r["pn"] else "-", "%.1f" % r["sta"] if r["sta"] else "-",
            r["edge"] or "-", r["ff"] or "-", "%.3f" % (r["edge"] / r["sta"]) if r["edge"] and r["sta"] else "-",
            r["neg"].replace("negctl_", ""), r["flip"].replace("flip_", ""), r["runs"], r["cyc"], r["cpi"],
            "%.3f" % r["cpt"] if r["cpt"] else "-", "%.3f" % r["nsi"] if r.get("nsi") else "-",
            "%.3f" % r["nst"] if r.get("nst") else "-", "%.0f" % r["tot"] if r.get("tot") else "-"))
    print()
    for k, rs in sorted(per.items()):
        def mr(key, fmt):
            v = [r[key] for r in rs]
            return (fmt + " (" + fmt + "-" + fmt + ")") % (statistics.mean(v), min(v), max(v))
        print("%s: %d routes OK; nextpnr %s ns; STA %s ps; edge %s ps; edge/STA %.3f; ns/iter %s; ns/trip %s; "
              "call-set total %s ns; cycles/iter %.4f" % (
                  k, len(rs), mr("pn", "%.3f"), mr("sta", "%.1f"), mr("edge", "%.0f"),
                  statistics.mean(r["edge"] / r["sta"] for r in rs), mr("nsi", "%.3f"), mr("nst", "%.3f"),
                  mr("tot", "%.0f"), rs[0]["cpi"]))


if __name__ == "__main__":
    main()
