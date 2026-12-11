#!/usr/bin/env python3
"""foldcheck.py RESEARCH_WORKTREE GRAPH_DIR [OUT_DIR] -- audit T261: research's fold_stride.py (the thing under test,
imported from the worktree) against the audit's own reading of its spec and the audit's own cycle-ratio solver
(mcr_own.py, not maxplus.py).
Prints:
  unfolded   S, P (check.txt), the unfolded graph's max cycle ratio lam_S and lam_S / S
  theirs     fold_stride.fold's output: nodes, arcs, dropped, its max cycle ratio lam_f (own solver)
  own        the audit's fold from the docstring (copy k = phase rank // r, slot = rank % r; short nets k from producers;
             o' = S*o + k_v - k_u; parallel arcs max weight): identical to theirs? (node keys, arc keys + weights)
  keep       the same fold with the o' < 0 arcs KEPT (offsets may be negative: maxplus.normalize and mcr_own accept them):
             lam_keep.  lam_keep != lam_f means a dropped arc was binding.
  dropped    each dropped arc: u / v (name, edge, k, copies), o, o', w, the unfolded arc's slack
  bound      lam_f >= lam_S / S must hold when no dropped arc lies on every critical cycle (each unfolded cycle maps to a
             closed walk with S x its tokens and at least its weight)
OUT_DIR (optional): writes the keep-variant fold there (for search.py)."""
import collections, os, re, shutil, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mcr_own

W = sys.argv[1]; GD = sys.argv[2]; OUTK = sys.argv[3] if len(sys.argv) > 3 else None
sys.path.insert(0, os.path.join(W, "research/tools/eventgraph"))
import fold_stride  # the thing under test

chk = open(os.path.join(GD, "check.txt")).read()
m = re.search(r"period P = (\d+) ps per iteration \(auto stride (\d+):", chk)
P, S = int(m.group(1)), int(m.group(2))
(lamS, cycS), N, A = mcr_own.graph_mcr(GD)
print("unfolded\tS %d\tP %d\tnodes %d\tarcs %d\tlam_S %.1f\tlam_S/S %.1f\tP*S %d\tcheck %s" % (
    S, P, len(N), len(A), lamS, lamS / S, P * S, re.search(r"CHECK period equal: (\w+)", chk).group(1) if "CHECK" in chk else "-"))

tmp = tempfile.mkdtemp(prefix="foldchk_")
out = os.path.join(tmp, "theirs")
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()) as so:
    fold_stride.fold(GD, out)
(lamF, cycF), FN, FA = mcr_own.graph_mcr(out)
fchk = open(os.path.join(out, "check.txt")).read()
drop = int(re.search(r"dropped \(o' < 0\) (\d+)", fchk).group(1))
print("theirs\tnodes %d\tarcs %d\tdropped %d\tlam_f %.1f\tlam_f/(lam_S/S) %.4f\tlam_f/P %.4f\t(their line: %s)" % (
    len(FN), len(FA), drop, lamF, lamF / (lamS / S), lamF / P, so.getvalue().strip()[:90]))

# ---- the audit's own fold, from the docstring ----
grp = collections.defaultdict(list)
for n in N: grp[(n["name"], n["edge"])].append(n)
k, slot, short = {}, {}, []
for key, v in grp.items():
    v = sorted(v, key=lambda n: int(n["phase_ps"]))
    if len(v) % S == 0:
        r = len(v) // S
        for j, n in enumerate(v): k[int(n["id"])] = j // r; slot[int(n["id"])] = j % r
    else:
        short.append(key)
        for j, n in enumerate(v): slot[int(n["id"])] = j
ins = collections.defaultdict(list)
for a in A: ins[int(a["v"])].append(a)
for _ in range(S + 2):
    for key in short:
        for n in grp[key]:
            i = int(n["id"])
            c = [k[int(a["u"])] - S * int(a["offset"]) for a in ins[i] if int(a["u"]) in k]
            k[i] = min(max(c + [0]), S - 1)
for n in N: k.setdefault(int(n["id"]), 0)
fkey = lambda i: (N[i]["name"], N[i]["edge"], slot[i])
rep = {}
for n in N:
    i = int(n["id"]); fk = fkey(i)
    if fk not in rep or k[i] < k[rep[fk]]: rep[fk] = i
order = sorted(rep, key=lambda fk: rep[fk]); fid = {fk: j for j, fk in enumerate(order)}
def own_arcs(keep_neg):
    best, neg = {}, []
    for a in A:
        u, v = int(a["u"]), int(a["v"]); op = S * int(a["offset"]) + k[v] - k[u]
        if op < 0:
            neg.append((a, op))
            if not keep_neg: continue
        key = (fid[fkey(u)], fid[fkey(v)], op, a["pin"])
        if key not in best or int(a["w_ps"]) > best[key]: best[key] = int(a["w_ps"])
    return best, neg
own, neg = own_arcs(False)
# compare with theirs by (name#slot, edge) keys
tname = {int(n["id"]): (n["name"], n["edge"]) for n in FN}
oname = {}
for fk, j in fid.items():
    oname[j] = (fk[0] + ("#%d" % fk[2] if fk[2] else ""), fk[1])
tset = {(tname[int(a["u"])], tname[int(a["v"])], int(a["offset"]), a["pin"], int(a["w_ps"])) for a in FA}
oset = {(oname[u], oname[v], o, p, w) for (u, v, o, p), w in own.items()}
tph = {tname[int(n["id"])]: int(n["phase_ps"]) for n in FN}
oph = {oname[fid[fk]]: int(N[rep[fk]]["phase_ps"]) - k[rep[fk]] * P for fk in fid}
print("own\tnodes %d\tarcs %d\tdropped %d\tidentical to theirs: nodes %s, arcs %s, phases %s" % (
    len(fid), len(own), len(neg), set(tname.values()) == set(oname.values()), tset == oset, tph == oph))
if tset != oset:
    print("  only theirs: %s\n  only own: %s" % (sorted(tset - oset)[:5], sorted(oset - tset)[:5]))

# ---- keep the o' < 0 arcs ----
keep, _ = own_arcs(True)
U = [u for (u, v, o, p) in keep]; V = [v for (u, v, o, p) in keep]; Wt = [keep[x] for x in keep]; O = [x[2] for x in keep]
lamK, cycK = mcr_own.mcr(len(fid), U, V, Wt, O)
print("keep\tarcs %d\tlam_keep %.1f\tlam_keep - lam_f %.1f\tlam_keep/(lam_S/S) %.4f" % (len(keep), lamK, lamK - lamF, lamK / (lamS / S)))
for a, op in neg:
    u, v = int(a["u"]), int(a["v"])
    print("dropped\t%s %s k=%d (copies %d, short %s) -> %s %s k=%d (copies %d, short %s)\to %s o' %d w %s slack %s kind %s pin %s" % (
        N[u]["name"][len("bridge_i.udut."):], N[u]["edge"], k[u], len(grp[(N[u]["name"], N[u]["edge"])]),
        (N[u]["name"], N[u]["edge"]) in short,
        N[v]["name"][len("bridge_i.udut."):], N[v]["edge"], k[v], len(grp[(N[v]["name"], N[v]["edge"])]),
        (N[v]["name"], N[v]["edge"]) in short, a["offset"], op, a["w_ps"], a["slack_ps"], a["kind"], a["pin"]))
print("bound\tlam_f >= lam_S/S: %s (%.1f vs %.1f)\tlam_keep >= lam_S/S: %s" % (lamF >= lamS / S - 0.5, lamF, lamS / S, lamK >= lamS / S - 0.5))
if OUTK:
    if os.path.exists(OUTK): shutil.rmtree(OUTK)
    shutil.copytree(out, OUTK)
    with open(os.path.join(OUTK, "arcs.tsv")) as f: ah = f.readline().rstrip("\n").split("\t")
    with open(os.path.join(OUTK, "arcs.tsv"), "w") as f:
        f.write("\t".join(ah) + "\n")
        # theirs' arcs + the kept negative ones mapped onto their node ids
        tid = {v: kk for kk, v in tname.items()}
        for a in FA: f.write("\t".join(a[c] for c in ah) + "\n")
        for a, op in neg:
            u, v = int(a["u"]), int(a["v"]); b = dict(a)
            b["u"], b["v"], b["offset"] = str(tid[oname[fid[fkey(u)]]]), str(tid[oname[fid[fkey(v)]]]), str(op)
            f.write("\t".join(b[c] for c in ah) + "\n")
shutil.rmtree(tmp)
