#!/usr/bin/env python3
"""gapbreak.py TABLE_ALL KERNEL_TABLE_TSV -- weekly review 12-24 part 2: per kernel, Dynamatic's best-clock factor (pick /
on-merges, held-out, pick.py's column) split into cycles x period: factor = (pick_cycles / om_cycles) x (P_pick / P_om),
P = held-out ns / cycles. Also ours / Dynamatic 4.2 (kernel_table.tsv ratio_best) and ours / Dynamatic om (ours_smax /
om_ns). Prints a TSV and a summary."""
import csv, math, sys
def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if l.strip() and not l.startswith("#")), delimiter="\t"))
def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None
ta = {r["kernel"]: r for r in rows(sys.argv[1]) if r["row"] == "pick"}
kt = {r["kernel"]: r for r in rows(sys.argv[2])}
out = []
for k, r in sorted(ta.items()):
    pc, oc, pn, on, n = num(r["pick_cycles"]), num(r["om_cycles"]), num(r["pick_ns_heldout"]), num(r["om_ns_heldout"]), num(r["n_pick"])
    if None in (pc, oc, pn, on) or not n or n < 4 or r["status"] != "OK":
        continue
    cyc, fac = pc / oc, pn / on
    per = fac / cyc
    share = math.log(cyc) / math.log(fac) if abs(math.log(fac)) > 1e-9 else float("nan")
    K = kt.get(k, {})
    osm = num(K.get("ours_smax_ns"))
    rb = num(K.get("ratio_best"))
    out.append(dict(kernel=k, form=r["form"], pick=r["pick"].split("/")[-1], factor=fac, cycles_ratio=cyc, period_ratio=per,
                    cyc_logshare=share, P_om_ns=on / oc, P_pick_ns=pn / pc, om_cycles=oc, pick_cycles=pc,
                    ours_over_dyn42=rb, ours_over_dynom=(osm / on) if osm else None, status=K.get("status", "-")))
H = ["kernel", "form", "pick", "factor", "cycles_ratio", "period_ratio", "cyc_logshare", "P_om_ns", "P_pick_ns", "om_cycles",
     "pick_cycles", "ours_over_dyn42", "ours_over_dynom", "status"]
print("\t".join(H))
for o in out:
    print("\t".join(("%.4f" % o[h]) if isinstance(o[h], float) else str(o[h] if o[h] is not None else "NA") for h in H))
g = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
gain = [o for o in out if o["factor"] < 0.9]
print("# n=%d held-out picks; geomean factor %.3f, cycles ratio %.3f, period ratio %.3f" % (
    len(out), g([o["factor"] for o in out]), g([o["cycles_ratio"] for o in out]), g([o["period_ratio"] for o in out])), file=sys.stderr)
print("# factor < 0.9: %d kernels; of them cycles ratio < factor (period ratio > 1): %d; period ratio < 0.9: %d" % (
    len(gain), sum(1 for o in gain if o["cycles_ratio"] < o["factor"]), sum(1 for o in out if o["period_ratio"] < 0.9)), file=sys.stderr)
print("# period ratio < 0.9: %s" % ", ".join("%s %.2f (cyc %.2f)" % (o["kernel"], o["period_ratio"], o["cycles_ratio"]) for o in out if o["period_ratio"] < 0.9), file=sys.stderr)
print("# factor > 0.9: %d: %s" % (sum(1 for o in out if o["factor"] > 0.9), ", ".join(o["kernel"] for o in out if o["factor"] > 0.9)), file=sys.stderr)
big = [o for o in out if o["ours_over_dyn42"] and o["ours_over_dyn42"] > 2.5]
print("# ours / Dyn 4.2 > 2.5: %d: %s" % (len(big), ", ".join("%s %.2f (cyc %.2f, per %.2f)" % (o["kernel"], o["ours_over_dyn42"], o["cycles_ratio"], o["period_ratio"]) for o in big)), file=sys.stderr)
