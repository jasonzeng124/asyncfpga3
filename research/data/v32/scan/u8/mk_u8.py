#!/usr/bin/env python3
"""mk_u8.py > u8_forms.tsv -- the x8 form (u8m) under each frontend tree and bdc tree of the combination scan, from the raw
files beside this script (README): every kernel that has an x8 form in some tree, its x2 / x4 / x8 fixture md5s per tree, whether
x8 is a form there (fe8.sh's census rule: the x8 fixture differs from the x4 one, and from x2), and the md5 of the x8 fixture's
kernel.v (less line 1; em1.sh = v32_code.sh's v32_emit) under bdc of v30, HEAD (base), HEAD + divack (dv), HEAD + storeonly
(so), HEAD + all four (all, used as the dv + so bdc tree)."""
import os, re
H = os.path.dirname(os.path.abspath(__file__)); S = os.path.dirname(H); R = os.path.abspath(os.path.join(H, "../../../../.."))
fx = {}                    # (tree, K, form) -> md5
src = {}                   # (tree, K) -> the raw file the x8 md5 came from
for t in ("base", "if", "all"):
    for l in open(os.path.join(S, "fescan_%s.txt" % t)):
        f = l.split()
        if len(f) > 3 and f[3].startswith("md5="):
            fx[(f[0], f[1], {"u4": "u4", "x2": "x2", "p8": "p8"}[f[2]])] = f[3][4:]
for l in open(os.path.join(H, "fe.txt")):          # the 10 committed x8 fixtures, trees base / if / all / all5
    m = re.match(r"(\S+) (\S+) u8 rc=\d+ md5=(\S+) committed=(\S+)", l)
    if m:
        fx[(m.group(1), m.group(2), "u8")] = m.group(3); src[(m.group(1), m.group(2))] = "fe.txt (x2 / u4: fescan)"
for f_ in ("fe3.txt", "fe4.txt"):                  # x2 / u4 / u8 per tree (the 9 kernels a frontend candidate changes; em; brhash / nest3)
    for l in open(os.path.join(H, f_)):
        m = re.match(r"(\S+) (\S+) x2=(\S*) u4=(\S*) u8=(\S*)", l)
        if m:
            for i, F in ((3, "x2"), (4, "u4"), (5, "u8")):
                fx[(m.group(1), m.group(2), F)] = m.group(i)
            src[(m.group(1), m.group(2))] = f_
em = {}                    # fixture md5 -> {tree: netlist md5}
def emline(l, fxmd5):
    d = dict(x.split(":", 1) for x in l.split()[1:] if ":" in x)
    em.setdefault(fxmd5, {}).update({k: v.split("(")[0] for k, v in d.items()})
for f_ in ("em.txt", "em2.txt"):
    for l in open(os.path.join(H, f_)):
        K = l.split()[0][3:]
        emline(l, [v for (t, k, F), v in fx.items() if (t, k, F) == ("base", K, "u8")][0])
for l in open(os.path.join(H, "em4.txt")):
    emline(l, fx[("if", "brhash", "u8")])
# the validation x8 fixtures: table16 (same under every variant and subset)
T = [l.rstrip("\n").split("\t") for l in open(os.path.join(S, "table16.tsv")) if not l.startswith("#")]
hd = T[0]; T = [dict(zip(hd, r)) for r in T[1:]]
grp = {}
for p, g in (("research/data/headline38/ours_v30.tsv", "h37"), ("research/data/validation/table/ours_val.tsv", "val")):
    for l in open(os.path.join(R, p)).read().splitlines()[1:]:
        grp[l.split("\t")[3]] = g
suite = {l.strip() for l in open(os.path.join(R, "research/tools/suite/kernels.txt")) if l.strip() and not l.startswith("#")}
rows = []
TREES = ("base", "if", "em", "all", "all5")
for K in sorted({k for (t, k, F) in fx if F == "u8"}):
    for t in TREES:
        if (t, K, "u8") not in fx:
            continue
        x2 = fx.get((t, K, "x2")) or fx.get(("base", K, "x2")); u4 = fx.get((t, K, "u4")) or fx.get(("base", K, "u4")); u8 = fx[(t, K, "u8")]
        e = em.get(u8, {})
        rows.append([K, grp.get(K, "suite" if K in suite else "none"), t, x2, u4, u8, "yes" if u8 not in (u4, x2) else "no"] +
                    [e.get(b, "-") for b in ("v30", "base", "dv", "so", "all")] + [src[(t, K)], "cloud/fixtures/frontend_u8/%s/comp/handshake_transformed.mlir" % K])
for r in T:
    if r["form"] == "u8" and r["fx"] == "v":
        K = r["kernel"]; u4 = [x for x in T if x["kernel"] == K and x["form"] == "u4" and x["fx"] == "v"]
        x2 = [x for x in T if x["kernel"] == K and x["form"] == "x2" and x["fx"] == "v"]
        for t in ("base", "if", "em", "all"):
            v = {"base": "-", "if": "if", "em": "em", "all": "if+em"}[t]
            u8 = r["FX:" + v]; u4m = u4[0]["FX:" + v] if u4 else "-"; x2m = x2[0]["FX:" + v] if x2 else "-"
            rows.append([K, r["group"], t, x2m, u4m, u8, "yes" if u8 not in (u4m, x2m) else "no", r["v30"], r["S:-"], r["S:dv"], r["S:so"],
                         r["S:dv+so"], "table16 (validation fixture)", r["path"]])
print("# research/data/v32/scan/u8/u8_forms.tsv -- made by scan/u8/mk_u8.py from the raw files in scan/u8/ (research/data/v32/README.md section 0)")
print("\t".join(["kernel", "group", "tree", "x2", "u4", "u8", "form", "emit_v30", "emit_base", "emit_dv", "emit_so", "emit_all", "source", "path"]))
for r in rows:
    print("\t".join(r))
