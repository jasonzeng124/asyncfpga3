"""edge_all.py PICK_PY PLACEMENTS ARMS_ALL -- runs pick.py's own edge() (extracted by ast, the code under test) on EVERY
MILP placement of the real placements.tsv, against (a) an oracle written from README_all's rule text, (b) the property:
per (kernel/front, algo), the placement holding the LOWEST ok CP is flagged low-edge unless a lower CP was tried (any
status), and the one holding the HIGHEST tried CP is flagged high-edge."""
import ast, collections, sys
src = open(sys.argv[1]).read()
tree = ast.parse(src)
fn = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == "edge"][0]
ns = {"collections": collections}
plc = {}
for l in open(sys.argv[2]):
    if l.startswith("#") or not l.strip():
        continue
    k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = l.rstrip("\n").split("\t")
    col = front if rep == "om" else "front_milp/" + staged
    plc[(k, col)] = dict(kernel=k, front=front, alg=alg, cp=cp, arms=arms, rep=rep)
tried = collections.defaultdict(set); okc = collections.defaultdict(set); st = {}
for l in open(sys.argv[3]):
    if l.startswith("#") or not l.strip():
        continue
    p = l.rstrip("\n").split("\t")
    if p[4] in ("fpga20", "fpl22") and p[5] != "-":
        tried[(p[0], p[1], p[4])].add(float(p[5])); st[(p[0], p[1], p[4], float(p[5]))] = p[6]
        if p[6] == "ok":
            okc[(p[0], p[1], p[4])].add(float(p[5]))
ns.update(plc=plc, tried=tried)
exec(compile(ast.Module([fn], []), "edge", "exec"), ns)
edge = ns["edge"]
def oracle_ref(pl):
    sp = [float(a.split("_")[-1]) for a in pl["arms"].split(",") if a.split("_")[0] == pl["alg"]]
    lo, hi = min(sp), max(sp); t = tried[(pl["kernel"], pl["front"], pl["alg"])] | set(sp)
    b = sorted(c for c in t if c < lo); a = sorted(c for c in t if c > hi); r = []
    if b and lo / b[-1] > 1.5: r.append((lo + b[-1]) / 2)
    if a and a[0] / hi > 1.5: r.append((hi + a[0]) / 2)
    return r
def oracle(pl):
    sp = [float(a.split("_")[-1]) for a in pl["arms"].split(",") if a.split("_")[0] == pl["alg"]]
    lo, hi = min(sp), max(sp); t = tried[(pl["kernel"], pl["front"], pl["alg"])] | set(sp)
    b = sorted(c for c in t if c < lo); a = sorted(c for c in t if c > hi); out = []
    out += ["LO"] if not b else (["RL"] if lo / b[-1] > 1.5 else [])
    out += ["HI"] if not a else (["RH"] if a[0] / hi > 1.5 else [])
    return out
bad = 0; n = 0; prop = collections.Counter(); lst = []
for key, pl in sorted(plc.items()):
    if pl["rep"] == "om":
        continue
    n += 1
    txt, cps = edge(key)
    got = (["LO"] if "edge" in txt and any(float(c) < float(pl["cp"]) for c in cps if "edge" in txt) and
           any(float(c) < min(float(a.split("_")[-1]) for a in pl["arms"].split(",")) * 0.76 for c in cps) else [])
    o = oracle(pl)
    lo_o, hi_o = "LO" in o, "HI" in o
    ecps = [float(c) for c in txt.split("edge: may improve: CP ")[1].split(";")[0].split()] if "edge: may improve" in txt else []
    spn = [float(a.split("_")[-1]) for a in pl["arms"].split(",") if a.startswith(pl["alg"] + "_")]
    lo_g = any(abs(c - 0.75 * min(spn)) < 0.01 for c in ecps)
    hi_g = any(abs(c - 1.5 * max(spn)) < 0.01 for c in ecps)
    rcps = [float(c) for c in txt.split("refine: CP ")[1].split()] if "refine: CP" in txt else []
    ro = sorted(round(x, 2) for x in oracle_ref(pl)); rg = sorted(rcps)
    if ro != rg:
        bad += 1; lst.append((key, txt, o, "refine", ro))
    if (lo_o, hi_o) != (lo_g, hi_g):
        bad += 1; lst.append((key, txt, o))
    g = (pl["kernel"], pl["front"], pl["alg"])
    sp = [float(a.split("_")[-1]) for a in pl["arms"].split(",") if a.startswith(pl["alg"] + "_")]
    if min(okc[g]) in sp:
        prop["holds lowest ok CP"] += 1
        lower = [c for c in tried[g] if c < min(sp)]
        prop["  lowest-ok holder flagged LO" if lo_g else ("  not flagged, lower CP tried: " + ",".join(sorted({st[g + (c,)] for c in lower})) if lower else "  NOT flagged, nothing lower (BUG)")] += 1
    if max(tried[g]) in sp:
        prop["holds highest tried CP"] += 1
        prop["  highest holder flagged HI" if hi_g else "  NOT flagged (BUG)"] += 1
    elif max(okc[g]) in sp:
        prop["holds highest ok CP but a higher CP was tried (status %s)" % st[g + (max(tried[g]),)]] += 1
print("MILP placements checked %d; pick.py edge() vs oracle mismatches %d" % (n, bad))
for x in lst[:10]:
    print("  MISMATCH", x)
for k2, v in sorted(prop.items()):
    print("%-70s %d" % (k2, v))
grids = collections.Counter(tuple(sorted(v)) for v in tried.values())
print("distinct tried grids per (kernel/front, algo): %d" % len(grids))
for gr, c in grids.most_common():
    print("  %3d x %s" % (c, " ".join("%g" % x for x in gr)))
