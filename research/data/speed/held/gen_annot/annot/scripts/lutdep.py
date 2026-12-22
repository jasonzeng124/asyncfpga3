#!/usr/bin/env python3
# lutdep.py WORK NETLIST -- prototype: LUT outputs whose INIT depends on a driven, non-constant input with no TA<k>O<n>
import sys, os, re, collections
sys.path.insert(0, "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/research/data/speed/gen")
sys.argv, W, NL = [sys.argv[0]], sys.argv[1], sys.argv[2]
import annot_gate as ag
sim = ag.parse_netlist(os.path.join(W, NL))
const = {}
for i, (t, pd, pt) in sim.items():
    if t in ("PSEUDO_VCC", "PSEUDO_GND"):
        for v in pt.values():
            const[v] = 1 if t == "PSEUDO_VCC" else 0
for i, (t, pd, pt) in sim.items():
    if t == "ICBUF" and pt.get("I") in const:
        const[pt.get("O")] = const[pt.get("I")]
n = collections.Counter(); ex = []
for i, (t, pd, pt) in sim.items():
    if t != "SLICE_LUTX":
        continue
    init = int(pd["INIT"].split("h")[-1], 16)
    for o, nb, ks in (("O6", 64, range(1, 7)), ("O5", 32, range(1, 6))):
        if o not in pt:
            continue
        fix = {k: const[pt["A%d" % k]] for k in ks if pt.get("A%d" % k) in const}
        ok = [j for j in range(nb) if all(((j >> (k - 1)) & 1) == v for k, v in fix.items())]
        for k in ks:
            b = 1 << (k - 1)
            p = "A%d" % k
            if k in fix or p not in pt:
                n["const/unconnected pin"] += 1; continue
            dep = any(((init >> j) & 1) != ((init >> (j | b)) & 1) for j in ok if not j & b)
            if not dep:
                n["indep"] += 1; continue
            if "TA%d%s" % (k, o) in pd:
                n["dep, arc"] += 1
            else:
                n["dep, NO ARC"] += 1; ex.append("%s %s %s %s" % (i, o, p, pd.get("INIT")))
print(dict(n)); print("\n".join(ex[:5]))
