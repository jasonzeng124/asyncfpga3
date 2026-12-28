#!/usr/bin/env python3
"""compare.py -- (emland helper) the three frontend lanes (base = HEAD 91c8d404a9, v1, v2; tools/fe1.sh outputs in
/tmp/bot/tmp/emland/fe/LANE/K_F) against each other and against every committed fixture the flow reads:
cloud/fixtures/frontend[_u4|_p8]/K/comp, research/data/validation/fixtures/frontend[_u4|_p8|_u8]/K/comp,
research/data/unroll8/fixtures/K.mlir (u8). Writes one TSV row per (K, F) to stdout:
K F rc_base rc_v1 rc_v2 hs_base hs_v1 hs_v2 em_v1 em_v2 fixture_where fix_vs_base fix_vs_v1 fix_vs_v2 files_v1 files_v2
where emX = R (4h rewrote: "given one exit"), A (A110 fallback ran), N (nothing rewritten), - (no line),
files_vX = the comp files (common to base and vX) that differ, clang.opt.ll compared less its line 1."""
import hashlib, os, sys
T = "/tmp/bot/tmp/emland/fe"; R = sys.argv[1]   # the repo checkout with the committed fixtures (HEAD)
ks = [l.strip() for l in open("/tmp/bot/tmp/emland/k125.txt") if l.strip()]
def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()[:8] if os.path.isfile(p) else "none"
def rc(L, K, F):
    p = "%s/%s/%s_%s/rc" % (T, L, K, F)
    return open(p).read().split()[0] if os.path.isfile(p) else "?"
def emst(L, K, F):
    p = "%s/%s/%s_%s/comp/exitmerge.txt" % (T, L, K, F)
    if not os.path.isfile(p): return "-"
    s = open(p).read()
    return "A" if "refused after lowering" in s else "R" if "given one exit" in s else "N"
def same_file(a, b, name):
    if name == "clang.opt.ll":
        x, y = open(a, "rb").read().split(b"\n", 1), open(b, "rb").read().split(b"\n", 1)
        return x[1:] == y[1:]
    return open(a, "rb").read() == open(b, "rb").read()
def fixture(K, F):
    """the committed handshake the flow reads for (K, F), or None; plus where"""
    c = []
    for root in ("cloud/fixtures", "research/data/validation/fixtures"):
        d = "%s/%s/frontend%s/%s/comp/handshake_transformed.mlir" % (R, root, "" if F == "x2" else "_" + F, K)
        if os.path.isfile(d): c.append((d, d[len(R) + 1:]))
    if F == "u8":
        d = "%s/research/data/unroll8/fixtures/%s.mlir" % (R, K)
        if os.path.isfile(d): c.append((d, d[len(R) + 1:]))
    return c
print("\t".join("K F rc_base rc_v1 rc_v2 hs_base hs_v1 hs_v2 em_v1 em_v2 fixture fix=base fix=v1 fix=v2 files_v1 files_v2".split()))
for F in ("x2", "u4", "p8", "u8"):
    for K in ks:
        hs = {L: "%s/%s/%s_%s/comp/handshake_transformed.mlir" % (T, L, K, F) for L in ("base", "v1", "v2")}
        row = [K, F] + [rc(L, K, F) for L in ("base", "v1", "v2")] + [md5(hs[L]) for L in ("base", "v1", "v2")]
        row += [emst("v1", K, F), emst("v2", K, F)]
        fx = fixture(K, F)
        if fx:
            row.append(",".join(w for _, w in fx))
            for L in ("base", "v1", "v2"):
                row.append(",".join(("=" if os.path.isfile(hs[L]) and open(p, "rb").read() == open(hs[L], "rb").read() else "DIFF") for p, _ in fx))
        else:
            row += ["-", "-", "-", "-"]
        for L in ("v1", "v2"):
            b, v = "%s/base/%s_%s/comp" % (T, K, F), "%s/%s/%s_%s/comp" % (T, L, K, F)
            if not (os.path.isdir(b) and os.path.isdir(v)):
                row.append("nocomp"); continue
            d = [f for f in sorted(os.listdir(b)) if os.path.isfile(os.path.join(v, f)) and not same_file(os.path.join(b, f), os.path.join(v, f), f)]
            row.append(",".join(d) or "same")
        print("\t".join(row))
