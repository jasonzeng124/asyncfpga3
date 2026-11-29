#!/usr/bin/env python3
"""T191 point 1: formal's band_1129.json / pin_band.py against the board numbers (as the auditor reproduced them).
usage: band_check.py BAND.json UNPINNED_NET PINNED_NET"""
import json, re, sys, collections
B = json.load(open(sys.argv[1])); N = json.load(open(sys.argv[2])); P = json.load(open(sys.argv[3]))
board = {"s1": {"x": (0.233, 0.003), "yc": (0.37, 0.01), "yf": (0.32, 0.01)},
         "s2": {"x": (0.228, 0.003), "yc": (0.36, 0.01), "yf": (0.32, 0.01)}}
ring = 0.9229; aug_x = 0.288
for key, c in (("x", "lutwire"), ("yc", "carry"), ("yf", "muxf7")):
    lo = min(v[key][0] - 2 * v[key][1] for v in board.values()); hi = max(v[key][0] + 2 * v[key][1] for v in board.values())
    print("%-7s board +-2 sigma union [%.3f, %.3f]; json tonight %s; json august %s" % (c, lo, hi, B["classes"][c]["tonight"], B["classes"][c]["august"]))
print("august_factor %.4f; 1/0.9229 = %.6f; research's August LUT fit %.3f (json lutwire august %s)" % (B["august_factor"], 1 / ring, aug_x, B["classes"]["lutwire"]["august"]))
cnt = collections.Counter(g["kind"] + ("." + g["name"].rsplit(".", 1)[-1] if g["kind"] == "muxf" else "") for g in N["gates"])
print("gate kinds:", dict(cnt))
# exact recomputation with 1/0.9229 (formal: 1.0835) and the json's own positions
F = 1 / ring; bad = collections.Counter(); worst = 0.0
for g, h in zip(N["gates"], P["gates"]):
    k = "L" if g["kind"] in ("lut5", "lut6", "pip", "hop") else "C" if g["kind"] == "carry" else \
        "F7" if g["kind"] == "muxf" and re.search(r"\.F7[AB]$", g["name"]) else None
    for e, f in zip(g["arcs"], h["arcs"]):
        a, b = e["fmin"], e["smax"]; d = lambda p: a + p * (b - a)
        if k is None:
            ok = (f["fmin"], f["fmax"], f["smin"], f["smax"]) == (a, b, a, b); ex = 0
        else:
            lo = d({"L": 0.222, "C": 0.34, "F7": 0.30}[k]); hi = d(0.294) if k == "L" else F * d({"C": 0.39, "F7": 0.34}[k])
            ok = f["fmin"] == f["fmax"] and f["smin"] == f["smax"] and f["fmin"] <= lo < f["fmin"] + 1 and f["smax"] >= hi - 1e-9
            ex = hi - f["smax"]
        if not ok:
            bad[k] += 1; worst = max(worst, ex)
print("pinned arcs that do not contain the exact window (exact factor 1/0.9229): %s, by at most %.3f ps" % (dict(bad), worst))
