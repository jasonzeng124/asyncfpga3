"""bbs.py FORM KERNEL CYC: the basic blocks of the ops / channel producers on a cycle (is the cycle the loop?)."""
import os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import classify, mlir
form, k, cyc = sys.argv[1:4]
g = classify.Graph(classify.fixture(form, k))
rows, P, total = classify.read_cycle(cyc)
bbs = {}
for (u, ch, el, w, ot) in rows:
    if u.startswith("ulink_"):
        p = g.prod.get(mlir.channel_ref(u))
    else:
        p = re.sub(r'_(j|f|rlink|olink|fo)$', '', u[1:])
    bb = g.ops[p]["bb"] if p in g.ops else "?"
    bbs[bb] = bbs.get(bb, 0) + ch + w + ot
print(" ".join("bb%s:%.0f%%" % (b, 100.0 * v / total) for b, v in sorted(bbs.items(), key=lambda x: str(x[0]))))
