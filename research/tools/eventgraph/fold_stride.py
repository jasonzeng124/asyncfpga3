#!/usr/bin/env python3
"""fold_stride.py GRAPH_DIR OUT_DIR -- a stride-S event graph folded to one iteration, for search.py / whatif.G.

WHY.  eventgraph.py builds a graph of S iterations when they alternate (its auto stride: check.txt says "auto stride 2:
2 iterations = ... the graph's period"), e.g. a loop whose counter bit 0 makes every other iteration's add slower.  Such a
graph has S nodes per (net, edge), and whatif.G.node_of wants exactly one, so every candidate raised and search.py
modelled none: on suite_v26 21 of 154 search runs (branchloop, fir, sumi3_mem: all 4 seeds; dot2 3; memsum s2;
share_test_1 s4; xorshift's u4 form, stride 3) never searched, while memsum's stride-1 seeds shipped 1.07-1.17x faster
routes from the search.

THE FOLD.  Copy k of a (net, edge) (k = 0..S-1 by phase inside the S-iteration window) is iteration k of the window.  An
arc u -> v with token offset o (in windows) becomes an arc between the folded nodes with offset
    o' = S*o + k_v - k_u              (in iterations: the k terms cancel around a cycle, so a cycle of the S-iteration
                                       graph with T tokens folds to closed walks with S*T)
and phase phi = phase - k*P (P = the per-iteration period), so phi_v + o'*P >= phi_u + w holds exactly when the unfolded
arc's constraint does.  Parallel copies of one folded arc keep the LARGEST weight (the slower iteration), so the folded
period is >= the per-iteration mean: an upper bound on the model's side, never a promise -- the flow builds what
search picks and ships it only if its measured P is lower (auto_size.sh search_phase).  A (net, edge) with fewer than S
copies (a data bit that toggles once per window) takes its k from its producers (the largest k_u - S*o over its in-arcs,
so its in-arcs get o' >= 0); the node's phase is its one copy's.  A (net, edge) with r*S copies (it fires r times an
iteration: a memory port read twice, sumi3_mem) folds to r nodes, one per slot: copy j is iteration j // r, slot j % r
(a per-slot constant shift of the true iteration if the window starts mid-iteration, so cycle sums still hold); the
first slot keeps the net's name and the others get "#<slot>" appended to theirs, so whatif.node_of still finds one node
an edge under the name.  Any other count: each copy its own node, k from its producers as for a short one.  Arcs that would still fold to o' < 0 are dropped and
counted in check.txt (a negative offset is not a causal arc of one iteration).  Audit T261 Q2 (2026-12-12): the only
drops seen (sumi3_mem s2, fir s3: 2 each, fold_v28a) are a phase-rank wrap on a real binding arc (the memory
controller's g1 -> m_addr[1], slack 0); keeping them there changes nothing (maxplus normalises negative offsets; same
period, same search).  A drop can only make the model optimistic; keeping one can close a zero-token cycle through the
merged copies (a folded node stands for all its copies), which makes this fail and the flow search the unfolded graph
(no model).  Either way only search's proposal moves: the flow ships a searched route only if its measured P is lower.
Kept as is until a graph shows a drop that matters.

OUT_DIR gets nodes.tsv, arcs.tsv, check.txt ("period P = <per-iteration P>", the folded graph's own period, the counts),
and every other file of GRAPH_DIR (kernel.v, ...) copied.  A stride-1 graph is copied unchanged.  Exit 0 and prints
"fold: stride S ..." on success.
"""
import collections, os, re, shutil, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maxplus  # noqa: E402


def read_tsv(p):
    rows = [l.rstrip("\n").split("\t") for l in open(p)]
    return rows[0], [dict(zip(rows[0], r)) for r in rows[1:]]


def fold(gdir, out):
    chk = open(os.path.join(gdir, "check.txt")).read()
    m = re.search(r"period P = (\d+) ps per iteration \(auto stride (\d+):", chk) or \
        re.search(r"period P = (\d+) ps per iteration \(stride (\d+)", chk)
    if os.path.abspath(gdir) != os.path.abspath(out):
        if os.path.exists(out):
            shutil.rmtree(out)
        shutil.copytree(gdir, out)
    if not m or int(m.group(2)) == 1:
        print("fold: stride 1 (copied)")
        return 1
    P, S = int(m.group(1)), int(m.group(2))
    nh, N = read_tsv(os.path.join(gdir, "nodes.tsv"))
    ah, A = read_tsv(os.path.join(gdir, "arcs.tsv"))
    grp = collections.defaultdict(list)
    for n in N:
        grp[(n["name"], n["edge"])].append(n)
    k, slot = {}, {}
    short = []
    for key, v in grp.items():
        v.sort(key=lambda n: int(n["phase_ps"]))
        if len(v) % S == 0:
            r = len(v) // S
            for i, n in enumerate(v):
                k[int(n["id"])], slot[int(n["id"])] = i // r, i % r
        else:
            short.append(key)
            for i, n in enumerate(v):
                slot[int(n["id"])] = i
    ins = collections.defaultdict(list)
    for a in A:
        ins[int(a["v"])].append(a)
    # producers first: a short node may read another short node; iterate to a fixed point (S passes are plenty)
    for _ in range(S + 2):
        for key in short:
            for n in grp[key]:
                i = int(n["id"])
                c = [k[int(a["u"])] - S * int(a["offset"]) for a in ins[i] if int(a["u"]) in k]
                k[i] = min(max(c + [0]), S - 1)
    for n in N:
        k.setdefault(int(n["id"]), 0)
    # one folded node per (net, edge, slot): its copy with the smallest k
    rep, fid = {}, {}
    for key, v in grp.items():
        for n in v:
            fk = key + (slot[int(n["id"])],)
            if fk not in rep or k[int(n["id"])] < k[int(rep[fk]["id"])]:
                rep[fk] = n
    order = sorted(rep, key=lambda fk: int(rep[fk]["id"]))
    for j, fk in enumerate(order):
        fid[fk] = j
    nodes = []
    for fk in order:
        r = dict(rep[fk])
        r["id"] = str(fid[fk])
        r["phase_ps"] = str(int(r["phase_ps"]) - k[int(rep[fk]["id"])] * P)
        if fk[2]:
            r["name"] += "#%d" % fk[2]
        nodes.append(r)
    best, neg = {}, 0
    for a in A:
        u, v = int(a["u"]), int(a["v"])
        op = S * int(a["offset"]) + k[v] - k[u]
        if op < 0:
            neg += 1
            continue
        nu, nv = N[u], N[v]
        assert int(nu["id"]) == u and int(nv["id"]) == v
        fu, fv = fid[(nu["name"], nu["edge"], slot[u])], fid[(nv["name"], nv["edge"], slot[v])]
        key = (fu, fv, op, a["pin"])
        if key not in best or int(a["w_ps"]) > int(best[key]["w_ps"]):
            b = dict(a)
            b["u"], b["v"], b["offset"] = str(fu), str(fv), str(op)
            best[key] = b
    arcs = list(best.values())
    ph = {int(n["id"]): int(n["phase_ps"]) for n in nodes}
    for b in arcs:                     # slack against the folded phases (the slower copy's weight)
        b["slack_ps"] = str(ph[int(b["v"])] + int(b["offset"]) * P - ph[int(b["u"])] - int(b["w_ps"]))
    with open(os.path.join(out, "nodes.tsv"), "w") as f:
        f.write("\t".join(nh) + "\n")
        for r in nodes:
            f.write("\t".join(r[c] for c in nh) + "\n")
    with open(os.path.join(out, "arcs.tsv"), "w") as f:
        f.write("\t".join(ah) + "\n")
        for b in arcs:
            f.write("\t".join(b[c] for c in ah) + "\n")
    lam, cyc = maxplus.mcr(len(nodes), [dict(u=int(b["u"]), v=int(b["v"]), w=int(b["w_ps"]), o=int(b["offset"]))
                                        for b in arcs], lenient=True)
    with open(os.path.join(out, "check.txt"), "w") as f:
        f.write("folded by research/tools/eventgraph/fold_stride.py from %s: stride %d -> 1; period P = %d ps per "
                "iteration (the measured one); folded graph's own period (max cycle ratio) %.0f ps\n" % (gdir, S, P, lam))
        f.write("nodes %d (of %d; %d (net, edge) short of %d copies), arcs %d (of %d), dropped (o' < 0) %d\n" %
                (len(nodes), len(N), len(short), S, len(arcs), len(A), neg))
        f.write("--- the stride-%d graph's check.txt ---\n" % S + chk)
    print("fold: stride %d -> 1; P %d ps per iteration, folded period %.0f ps; nodes %d of %d (%d short), arcs %d of %d, "
          "dropped %d" % (S, P, lam, len(nodes), len(N), len(short), len(arcs), len(A), neg))
    return S


if __name__ == "__main__":
    fold(sys.argv[1], sys.argv[2])
