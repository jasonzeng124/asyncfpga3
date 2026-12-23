# gen.py's read_sdf (the GLS's only reader of the prjxray SDF) on HEAD's SDF and on the FAST_MAX-patched SDF, in each
# GLS_SDF_FIELD mode: the parsed tables must be identical (then annot.sdf and netlist_baked.v are too).
import os, sys, importlib, json, hashlib
tree, a, b = sys.argv[1:4]
sys.path.insert(0, os.path.join(tree, "cells", "gls"))
for field in ("min", "typ", "max", "band"):
    os.environ["GLS_SDF_FIELD"] = field
    if "gen" in sys.modules:
        del sys.modules["gen"]
    import gen
    h = []
    for p in (a, b):
        r = gen.read_sdf(p)
        h.append(hashlib.md5(json.dumps(r, sort_keys=True, default=str).encode()).hexdigest()[:12])
    print(field, "HEAD", h[0], "patched", h[1], "IDENTICAL" if h[0] == h[1] else "DIFFERS")
