#!/usr/bin/env python3
"""fast_scale.py SDF BASE F1 [F2 ...]: corner_audit's CA_FAST path as main() runs it (base run in-process, then one
forked verify run per factor with BASE's chain arcs scaled); prints rule A rows of every udiv* cell."""
import os, sys, json
R = os.environ["SHARED"] + "/helpers/divack3/wt"
sdf, base_name, facs = sys.argv[1], sys.argv[2], [float(x) for x in sys.argv[3:]]
sys.argv = [sys.argv[0]]
sys.path.insert(0, R + "/research/tools")
import corner_audit as CA
assert CA.FAST, "set CA_FAST=1"
spec = {"a_frac": 0.03, "a_min": 50, "glo": 0.9, "ghi": 1.1, "drop_const": True, "rule_a_link": True,
        "osc": [], "cut": [], "drop": []}
def show(tag, out):
    for k, c in sorted(out["constraints"].items()):
        if k.startswith("A ") and ".udiv" in k and k.count(".") == 2:
            print(tag, k, c["margin"], c.get("text", "")[:160], flush=True)
b = CA.run_worker(sdf, {**spec, "chains": True, "keep_logs": True})
show("base", b)
for f in facs:
    v = CA.run_worker(sdf, {**spec, "scale": {base_name: f}, "keep_logs": True})
    show("f=%g" % f, v)
    if os.environ.get("FS_DUMP"):
        json.dump({k: c["margin"] for k, c in v["constraints"].items()}, open("%s_f%g.json" % (os.environ["FS_DUMP"], f), "w"), indent=0, sort_keys=True)
