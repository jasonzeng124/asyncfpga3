#!/usr/bin/env python3
"""mk_table.py SCANDIR > table16.tsv -- research/data/v32/scan/table16.tsv from the combination scan's raw outputs
(research/data/v32/README.md "The combination check"):
  SCANDIR/fescan_{base,if,em,all}.txt  every kernel of the 125 through bdc/frontend.sh of HEAD (base), HEAD + ifconv (+ formal's
                                       fix), HEAD + exitmerge (FE_EXITMERGE=1), HEAD + all four in landing order, forms x2 / u4 / p8
                                       ("TREE K F md5=..."; fescan.sh);
  SCANDIR/em_committed.txt             the 172 committed inputs of research/data/v31/scan/fxlist.txt through bdc of flow v30
                                       (8b5a9d81c4), HEAD, HEAD + divack, HEAD + storeonly, HEAD + all ("tag v30:md5 base:md5 dv:md5 so:md5 all:md5");
  SCANDIR/em_fe.txt                    every fixture a frontend variant makes that differs from HEAD's frontend output, through
                                       the same bdc trees but v30 ("FE.F_K base:.. dv:.. so:.. all:..");
  SCANDIR/fxlist.txt                   path tag of the committed inputs.
Columns: kernel form fx group tried path v30 S:<subset>... FX:<frontend variant>...
  S:<subset> = md5 of kernel.v (less line 1) under HEAD + that subset of {if, dv, em, so} ('-' = HEAD itself), FAIL = refused,
               '-' = the form does not exist under that subset's frontend;
  FX:<variant> = md5 (8) of the fixture (handshake_transformed.mlir) of that form under the frontend variant (-, if, em, if+em).
"""
import itertools, os, sys

SD = sys.argv[1]
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../.."))
ORDER = ["if", "dv", "em", "so"]
FE = {"-": "base", "if": "if", "em": "em", "if+em": "all"}           # frontend variant -> fescan tree
BDC = {"-": "base", "dv": "dv", "so": "so", "dv+so": "all"}          # bdc variant -> emission tree
def skey(ks):
    ks = [k for k in ORDER if k in ks]; return "+".join(ks) if ks else "-"
SUBSETS = [skey(c) for n in range(5) for c in itertools.combinations(ORDER, n)]

fe = {}       # (tree, K, F) -> md5 or FAIL
for t in FE.values():
    for l in open(os.path.join(SD, "fescan_%s.txt" % t)):
        f = l.split()
        if len(f) >= 4 and f[3].startswith("md5="):
            fe[(f[0], f[1], f[2])] = f[3][4:]
def kv(line):
    f = line.split(); return f[0], dict(x.split(":", 1)[0:2] for x in f[1:] if ":" in x and x.split(":", 1)[0] in ("v30", "base", "dv", "so", "all"))
emc = dict(kv(l) for l in open(os.path.join(SD, "em_committed.txt")) if l.strip())
emf = dict(kv(l) for l in open(os.path.join(SD, "em_fe.txt")) if l.strip())
for d in (emc, emf):
    for t in d:
        for x in d[t]:
            d[t][x] = d[t][x].split("(")[0]
fx = [l.split() for l in open(os.path.join(SD, "fxlist.txt")) if l.strip()]
H = {l.split("\t")[3] for l in open(os.path.join(R, "research/data/headline38/ours_v30.tsv")).read().splitlines()[1:]}
V = {l.split("\t")[3] for l in open(os.path.join(R, "research/data/validation/table/ours_val.tsv")).read().splitlines()[1:]}
SU = {l.strip() for l in open(os.path.join(R, "research/tools/suite/kernels.txt")) if l.strip() and not l.startswith("#")}
def group(K):
    return "h37" if K in H else "val" if K in V else "suite" if K in SU else "none"
import hashlib
def md8(p):
    return hashlib.md5(open(os.path.join(R, p), "rb").read()).hexdigest()[:8]

rows = {}
for path, tag in fx:
    pre, K = tag.split("_", 1)
    if pre == "rw":
        F, o = "rw", "rw"
    else:
        F, o = pre[:2], ("v" if pre.endswith("v") else "c")
    rows[(K, F, o)] = dict(path=path.replace("//", "/"), tag=tag)
# which frontend variant changes which kernel (any form), and the forms it then has (gen_fx.sh's rule: x2, and u4 / p8 where
# they differ from that variant's x2)
def changes(var, K):
    if var == "-":
        return False
    return any(fe.get((FE[var], K, F)) != fe.get(("base", K, F)) for F in ("x2", "u4", "p8")
               if (FE[var], K, F) in fe and ("base", K, F) in fe)
def forms_under(var, K, o):
    if not changes(var, K):
        return {F for (k, F, oo) in rows if k == K and oo == o and F != "rw"}
    x2 = fe.get((FE[var], K, "x2"))
    return {"x2"} | {F for F in ("u4", "p8") if fe.get((FE[var], K, F)) not in (None, "FAIL", x2)}
kernels = {(K, o) for (K, F, o) in rows if o in ("c", "v")}
for var in FE:
    for K, o in kernels:
        for F in forms_under(var, K, o):
            base_ = "research/data/validation/fixtures" if o == "v" else "cloud/fixtures"
            rows.setdefault((K, F, o), dict(path="%s/frontend%s/%s/comp/handshake_transformed.mlir" % (base_, "" if F == "x2" else "_" + F, K),
                                            tag="(new form under %s)" % var, new=True))
cols = ["kernel", "form", "fx", "group", "tried", "path", "v30"] + ["S:" + s for s in SUBSETS] + ["FX:" + v for v in FE]
print("# research/data/v32/scan/table16.tsv -- made by research/data/v32/scan/mk_table.py from the raw scan files in research/data/v32/scan/ (README 'The combination check')")
print("\t".join(cols))
warn = []
for (K, F, o) in sorted(rows):
    r = rows[(K, F, o)]
    out = dict(kernel=K, form=F, fx=o, group=group(K), tried="no" if F == "u8" else "yes", path=r["path"])
    out["v30"] = emc.get(r["tag"], {}).get("v30", "-")
    for var in FE:
        if F == "rw":
            out["FX:" + var] = "rw"; continue
        if F not in forms_under(var, K, o):
            out["FX:" + var] = "-"; continue
        if not changes(var, K):
            out["FX:" + var] = md8(r["path"]) if not r.get("new") else "-"
        else:
            out["FX:" + var] = fe[(FE[var], K, F)]
    # base check: HEAD's frontend remakes the committed fixture
    if F in ("x2", "u4", "p8") and not r.get("new") and fe.get(("base", K, F)) not in (None, "FAIL") and o in ("c", "v"):
        same_x2 = fe.get(("base", K, F)) == fe.get(("base", K, "x2"))
        if md8(r["path"]) != fe[("base", K, F)][:8]:
            warn.append("%s %s %s: committed %s, HEAD's frontend %s" % (K, F, o, md8(r["path"]), fe[("base", K, F)]))
    for s in SUBSETS:
        ks = s.split("+") if s != "-" else []
        var = skey([k for k in ks if k in ("if", "em")]); var = var if var in FE else "-"
        b = skey([k for k in ks if k in ("dv", "so")]); bt = BDC[b]
        if F == "rw":
            out["S:" + s] = emc.get(r["tag"], {}).get(bt, "?"); continue
        if out["FX:" + var] == "-":
            out["S:" + s] = "-"; continue
        if not changes(var, K):
            out["S:" + s] = emc.get(r["tag"], {}).get(bt, "?")
        else:
            out["S:" + s] = emf.get("%s.%s_%s" % (FE[var], F, K), {}).get(bt, "?")
    print("\t".join(out[c] for c in cols))
for w in warn:
    print("# WARNING base frontend vs committed fixture: " + w)
