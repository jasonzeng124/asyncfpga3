# Recompute the GLS sample from my own extraction: per kernel and algorithm, among its reps (selA.tsv), the most
# FIFO_BREAK_NONE buffers, then most buffers, then smallest CP, then front name (mkreq.py's written rule).
import re, sys, collections
raw, sel, routes = sys.argv[1], sys.argv[2], sys.argv[3:]
info = {}
for l in open(raw):
    kf, a, mt, hw, line = l.rstrip("\n").split("\t")
    m = re.search(r"\| ok \| buffers (\d+) \[([^]]*)\]", line)
    if m:
        cen = dict((x.split(":")[0], int(x.split(":")[1])) for x in m.group(2).split())
        info[(kf, a)] = (int(m.group(1)), cen.get("FIFO_BREAK_NONE", 0))
best = {}
for l in open(sel):
    kf, kind, alg, a, hw = l.rstrip("\n").split("\t")
    if kind != "rep": continue
    k, front = kf.split("@")
    nb, nf = info[(kf, a)]
    key = (-nf, -nb, float(a.split("_", 1)[1]), front)
    if (k, alg) not in best or key < best[(k, alg)][0]:
        best[(k, alg)] = (key, "front_milp/%s__%s" % (front, a))
mine = {(k, {"fpga20": "f20", "fpl22": "f22"}[alg], v[1]) for (k, alg), v in best.items()}
filed = set()
for f in routes:
    w = "f20" if "f20" in f else "f22"
    for l in open(f):
        if l.startswith("#"): continue
        x = l.rstrip("\n").split("\t")
        if x[9].endswith(",gls"): filed.add((x[1], w, x[4]))
print("mine %d filed %d; only mine %s; only filed %s" % (len(mine), len(filed), sorted(mine - filed), sorted(filed - mine)))
# how many GLS-sample rows have nfifo == 0 (the criterion degenerates to 'most buffers')
z = sum(1 for (k, alg), v in best.items() if v[0][0] == 0)
print("sample rows with 0 FIFO_BREAK_NONE (falls to most buffers):", z, "of", len(best))
