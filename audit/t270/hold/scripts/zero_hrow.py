#!/usr/bin/env python3
"""zero_hrow.py CRPR_JSON ARCS_TSV OUT_CRPR OUT_ARCS -- sensitivity input for hold_fast.py --crpr: every clock-tree
element whose intrinsic FAST tuple is (0, 190) ps -- prjxray-db's CLK_HROW_CK_HCLK_OUT_* ->> CLK_HROW_CK_BUFHCLK_* pip,
4-tuple [0.000, 0.190, 0.000, 0.000], the only pip in zynq7 whose FAST_MAX exceeds its SLOW_MAX -- is taken at
FAST_MAX = 0 (= its SLOW_MAX). The BUFG->pin IC rows of the arcs TSV lose the same amount from fast_max_ps."""
import json, sys

cj = json.load(open(sys.argv[1]))
hit = [i for i, e in enumerate(cj["elements"]) if e[0] == 0 and e[1] == 190]
for i in hit:
    cj["elements"][i][1] = 0
cut = {}
for k, s in cj["sinks"].items():
    c = 190 * sum(1 for i in s["path"] if i in set(hit))
    s["fast_max_ps"] -= c
    cut[k] = c
json.dump(cj, open(sys.argv[3], "w"))
n = 0
with open(sys.argv[2]) as f, open(sys.argv[4], "w") as g:
    h = f.readline()
    g.write(h)
    ix = {k: i for i, k in enumerate(h.rstrip("\n").split("\t"))}
    for line in f:
        r = line.rstrip("\n").split("\t")
        if r[ix["kind"]] == "IC" and r[ix["src"]] == cj["bufg"] + "/O" and r[ix["dst"]] in cut:
            r[ix["fast_max_ps"]] = str(int(r[ix["fast_max_ps"]]) - cut[r[ix["dst"]]])
            n += 1
        g.write("\t".join(r) + "\n")
print("zero_hrow: %d elements (0,190) zeroed; %d sinks; %d BUFG->pin rows cut; cut per sink %s" % (
    len(hit), len(cut), n, sorted(set(cut.values()))))
