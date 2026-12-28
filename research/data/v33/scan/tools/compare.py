#!/usr/bin/env python3
"""compare.py REPO -- (land4gh; emland's compare.py) the two frontend lanes (base = HEAD 5636d4ccfe, v33 = HEAD + the v33
landing code; tools/fe1.sh outputs in $T/fe/LANE/K_F) against each other and against the committed fixture the flow
reads for (K, F) in REPO: cloud/fixtures/frontend[_F]/K/comp or research/data/validation/fixtures/frontend[_F]/K/comp
(a form dir exists only where the form's handshake differs from x2's; without one, the form reads nothing).
One TSV row per (K, F):
K F rc_base rc_v33 hs_base hs_v33 pf em fx_where fx_md5 fx=base fx=v33 formdir_base formdir_v33 files_differing
pf: R (4g rewrote a loop) / N / - (no line); em: R (4h gave a loop one exit) / A (A110 fallback ran) / N / -;
formdir_LANE: 'x2' for x2; for a form, 'own' if the lane's form handshake differs from the lane's x2 (a form dir is
needed), 'same' if equal; files_differing: comp files present in both lanes whose bytes differ (clang.opt.ll less line 1)."""
import hashlib, os, sys
T = "/tmp/bot/tmp/land4gh_tmp/fe"; R = sys.argv[1]
ks = [l.strip() for l in open("/tmp/bot/tmp/land4gh_tmp/k125.txt") if l.strip()]
def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()[:8] if os.path.isfile(p) else "none"
def rc(L, K, F):
    p = "%s/%s/%s_%s/rc" % (T, L, K, F)
    return open(p).read().split()[0] if os.path.isfile(p) else "?"
def st(L, K, F, name, rew):
    p = "%s/%s/%s_%s/comp/%s" % (T, L, K, F, name)
    if not os.path.isfile(p): return "-"
    s = open(p).read()
    return "A" if "refused after lowering" in s else "R" if rew in s else "N"
def same(a, b, name):
    x, y = open(a, "rb").read(), open(b, "rb").read()
    if name == "clang.opt.ll":
        return x.split(b"\n", 1)[1:] == y.split(b"\n", 1)[1:]
    return x == y
def hs(L, K, F):
    return "%s/%s/%s_%s/comp/handshake_transformed.mlir" % (T, L, K, F)
def fixture(K, F):
    for root in ("cloud/fixtures", "research/data/validation/fixtures"):
        d = "%s/%s/frontend%s/%s/comp/handshake_transformed.mlir" % (R, root, "" if F == "x2" else "_" + F, K)
        if os.path.isfile(d): return d, d[len(R) + 1:]
    return None, "-"
print("\t".join("K F rc_base rc_v33 hs_base hs_v33 pf em fx_where fx_md5 fx=base fx=v33 formdir_base formdir_v33 files_differing".split()))
for F in ("x2", "u4", "p8", "u8"):
    for K in ks:
        row = [K, F, rc("base", K, F), rc("v33", K, F), md5(hs("base", K, F)), md5(hs("v33", K, F)),
               st("v33", K, F, "prefetch.txt", "loop(s) rewritten"), st("v33", K, F, "exitmerge.txt", "given one exit")]
        fp, fw = fixture(K, F)
        row += [fw, md5(fp) if fp else "-"]
        for L in ("base", "v33"):
            row.append("-" if not fp else ("=" if os.path.isfile(hs(L, K, F)) and same(fp, hs(L, K, F), "") else "DIFF"))
        for L in ("base", "v33"):
            if F == "x2": row.append("x2"); continue
            a, b = hs(L, K, F), hs(L, K, "x2")
            row.append("?" if not (os.path.isfile(a) and os.path.isfile(b)) else ("same" if same(a, b, "") else "own"))
        b, v = "%s/base/%s_%s/comp" % (T, K, F), "%s/v33/%s_%s/comp" % (T, K, F)
        if os.path.isdir(b) and os.path.isdir(v):
            d = [f for f in sorted(os.listdir(b)) if os.path.isfile(os.path.join(v, f)) and not same(os.path.join(b, f), os.path.join(v, f), f)]
            row.append(",".join(d) or "same")
        else:
            row.append("nocomp")
        print("\t".join(row))
