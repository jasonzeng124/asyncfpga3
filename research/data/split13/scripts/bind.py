#!/usr/bin/env python3
"""bind.py GRAPHDIR [GRAPHDIR...] -- the binding cycle of a routed timed event graph (eventgraph.py's nodes / arcs /
kernel.v), with helper h13d's own functions (research/tools/h13d/s13d_storage.py: describe, classify, polarity floor,
l_iter): period, class, floorR, the cycle's top instances by rise + fall, its composition by cell category.  A stride-2
graph is folded first (research/tools/eventgraph/fold_stride.py, as auto_size.sh's search phase does)."""
import os, sys, subprocess, tempfile
EG = os.environ.get("EG", "/tmp/bot/tmp/wt_split13/research/tools/eventgraph")
os.environ["EG"] = EG
sys.path.insert(0, "/tmp/bot/tmp/wt_split13/research/tools/h13d")
import s13d_storage as S  # noqa: E402

for d in sys.argv[1:]:
    gd = d
    chk = open(os.path.join(d, "check.txt")).read()
    if "stride 2" in chk or "stride=2" in chk:
        gd = tempfile.mkdtemp(prefix="fold_", dir="/tmp/bot/tmp/sp13_t/eg")
        subprocess.run([sys.executable, os.path.join(EG, "fold_stride.py"), d, gd], check=True,
                       stdout=subprocess.DEVNULL)
    g = S.G(gd); g.use_aliases = True
    lam, cyc = g.period()
    rows, fl, tok = S.describe(g, cyc)
    fr = S.polarity_floor(g)["R"][0]
    L, end = S.l_iter(g)
    top = sorted(rows, key=lambda r: -(r[2] + r[3]))[:4]
    comp = S.composition(rows)
    print("%s P %.0f cls %s floorR %.0f L_iter %s Fu %s tok %d | top %s | comp %s" % (
        d, lam, S.classify(g, rows, fl), fr, L, ("%.2f" % (L / lam)) if L else "-", tok,
        ", ".join("%s(%s) %d/%d" % (k, t.replace("bdc_", ""), r, f) for k, t, r, f in top),
        " ".join("%s %d" % kv for kv in comp.items())))
