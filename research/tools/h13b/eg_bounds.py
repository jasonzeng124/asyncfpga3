#!/usr/bin/env python3
"""eg_bounds.py GRAPHDIR... -- per-option bounds on a loop kernel's period from its timed event graph (helper h13b,
PROGRAM 13 b), each a whole-graph re-timing (maxplus over the edited graph, so a next cycle that takes over counts):
  A   item 14's decoupled controller: helper dctl's `dctl:CELL` edit (September's bd_link_dctl, BROAD=1, and BROAD=0
      'early', which is illegal where a Muller reader follows: an upper bound) on EVERY link stage of the graph, one at a
      time; the best period.
  B   fast fall where it is off: every link request line (bd_link DELAY = rdly of a single link or a pipe's last stage)
      and every mux / merge line (udly of umux* / ucontrol_merge* / umerge*) falls in one element (the first element
      keeps its cost, the rest follow the input: whatif.fastfall's model), DACK and SDELAY untouched (slow by design).
  Bm  bd_mem's own lines fall in one element too (whatif.memfastfall; B plus this): reference, the flow's
      BDC_MEM_FASTFALL may already have them fast (then Bm = B).
  Cw  (ESTIMATE, option C) every FREE wire capped at the median hop inside one matched-delay / DACK / memory chain of
      the same graph (what the placer gives a hop it is told to keep short), cell arcs unchanged.  Free = not inside a
      chain and not a rising arc on a forward request path (eg_cls.matched, and rising arcs into a line / uor / memory
      line / link padding): those are matched against data, which launches when the source stage's C rises, so a
      shorter control wire there only makes the sizer add elements.  Cw_all caps every wire not inside a chain (upper
      reference, ignoring that re-sizing).  Cw1: the Cw edit on the wires into the base critical cycle's instances only
      (a box around the one binding channel): what boxing the critical channel alone could buy.
  2P  every falling arc 0 (whatif nofall: two-phase signalling; owner-excluded, reference only).
  R   the rising-only floor (whatif report's 'floor, R-only cycles').
Prints base P and each bound as P_edited and the fraction removed."""
import os, re, statistics as stt, sys
if "--tools" in sys.argv:          # the eventgraph tools (maxplus.py, whatif.py): --tools DIR, default the repo's
    _i = sys.argv.index("--tools"); TOOLS = sys.argv[_i + 1]; del sys.argv[_i:_i + 2]
else:
    TOOLS = "research/tools/eventgraph"
sys.path.insert(0, TOOLS)
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import whatif  # noqa: E402
import whatif_dctl  # noqa: E402
from eg_cls import klass, stage_of, matched  # noqa: E402

CH = re.compile(r"\.(udly|rdly|uack|us)\.chain\.g\[(\d+)\]")


def cyc_seq(g, cyc):
    """the cycle as instance runs with their ps (+ rising, - falling)."""
    seq = []
    for i in cyc:
        v = g.nodes[g.arcs[i]["v"]]
        k = (v["inst"], v["edge"])
        if not seq or seq[-1][0] != k:
            seq.append([k, 0])
        seq[-1][1] += g.arcs[i]["w"]
    return " ".join("%s%s%d" % (k[0], "+" if k[1] == "R" else "-", w) for k, w in seq)


def capw(g, d, free_only, insts=None):
    """Cw edit: arcs.tsv's wire_ps / arc_ps (same row order as whatif.G's arcs)."""
    last = {}
    for nd in g.nodes:
        k = stage_of(nd.get("cell", ""))
        if k is not None:
            last[nd["inst"]] = max(last.get(nd["inst"], 0), k)
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "arcs.tsv"))]
    h = rows[0]; wi, ai = h.index("wire_ps"), h.index("arc_ps")
    wa = [(int(r[wi]), int(r[ai])) for r in rows[1:]]
    assert len(wa) == len(g.arcs)
    inch = []
    for a, (w, x) in zip(g.arcs, wa):
        mu, mv = CH.search(g.nodes[a["u"]].get("cell", "")), CH.search(g.nodes[a["v"]].get("cell", ""))
        a["_in"] = bool(mu and mv and g.nodes[a["u"]]["inst"] == g.nodes[a["v"]]["inst"] and mu.group(1) == mv.group(1))
        if a["_in"]:
            inch.append(w)
    med = stt.median(inch)
    n = 0
    for a, (w, x) in zip(g.arcs, wa):
        nu, nv = g.nodes[a["u"]], g.nodes[a["v"]]
        cv, cu = klass(nv.get("cell", ""), last), klass(nu.get("cell", ""), last)
        req = nv["edge"] == "R" and (cv in ("line", "uor", "memline", "linkdelay") or matched(cv, "R", cu))
        if free_only and req:
            continue
        if insts is not None and nv["inst"] not in insts:
            continue
        if not a["_in"] and w > med and a["w"] == w + x:
            a["w"] = x + int(med); n += 1
    return g, med, n


def ffB(g):
    n = 0
    last = {}
    for nd in g.nodes:
        m = re.search(r"stage\[(\d+)\]", nd.get("cell", ""))
        if m:
            last[nd["inst"]] = max(last.get(nd["inst"], 0), int(m.group(1)))
    for a in g.arcs:
        nu, nv = g.nodes[a["u"]], g.nodes[a["v"]]
        mv, mu = CH.search(nv.get("cell", "")), CH.search(nu.get("cell", ""))
        if not (mv and mu and nv["edge"] == "F" and nu["inst"] == nv["inst"] and mu.group(1) == mv.group(1)):
            continue
        kind, inst = mv.group(1), nv["inst"]
        ok = False
        if kind == "rdly":
            st_ = re.search(r"stage\[(\d+)\]", nv["cell"])
            ok = st_ is None or int(st_.group(1)) == last.get(inst, 0)
        elif kind == "udly":
            ok = inst.startswith(("umux", "ucontrol_merge", "umerge"))
        if ok:
            a["w"] = 0
            n += 1
    return g, n


tab = []
for d in sys.argv[1:]:
    g = whatif_dctl.G2(d)
    base, cyc = g.period()
    res = {}
    g2 = g.copy(); g2.__class__ = whatif_dctl.G2
    g2, nb = ffB(g2)
    pB, cB = g2.period()
    onB = sorted({g2.nodes[g2.arcs[i]["v"]]["inst"] for i in cB if g2.arcs[i]["w"] == 0 and g2.nodes[g2.arcs[i]["v"]]["edge"] == "F"
                  and CH.search(g2.nodes[g2.arcs[i]["v"]].get("cell", ""))})
    res["B"] = (pB, "%d falling line arcs set to 0 (graph-wide)" % nb)
    seqs = {"base": cyc_seq(g, cyc), "B": cyc_seq(g2, cB)}
    try:
        g2.memfastfall(); res["Bm"] = (g2.period()[0], "")
    except ValueError as e:
        res["Bm"] = (pB, "(%s)" % e)
    g4 = g.copy()
    g4, med, ncap = capw(g4, d, True)
    p4, c4 = g4.period()
    res["Cw"] = (p4, "(ESTIMATE) %d free wires capped at the median in-chain hop %d ps" % (ncap, med))
    g6 = g.copy()
    g6, med6, ncap6 = capw(g6, d, True, {g.nodes[g.arcs[i]["v"]]["inst"] for i in cyc})
    p6, c6 = g6.period()
    res["Cw1"] = (p6, "(ESTIMATE) %d free wires into the critical cycle's own instances only" % ncap6)
    g5 = g.copy()
    g5, med5, ncap5 = capw(g5, d, False)
    res["Cw_all"] = (g5.period()[0], "(reference) %d wires capped, request paths too" % ncap5)
    g2 = g.copy(); g2.nofall()
    p2, c2 = g2.period()
    res["2P"] = (p2, "")
    seqs["2P"] = cyc_seq(g2, c2)
    seqs["Cw"] = cyc_seq(g4, c4)
    seqs["Cw1"] = cyc_seq(g6, c6)
    stages = sorted(g.stage_cells())
    oncyc = {g.nodes[g.arcs[i]["v"]].get("cell", "") for i in cyc}
    best = {}
    per_on = []
    for mode in ("broad", "early"):
        bp, bc = base, "-"
        nerr = 0
        for c in stages:
            g3 = g.copy(); g3.__class__ = whatif_dctl.G2
            try:
                g3.apply("dctl:%s%s" % (c, "" if mode == "broad" else ":early"))
                p = g3.period()[0]
            except Exception:
                nerr += 1
                continue
            if p < bp:
                bp, bc = p, c
            if c in oncyc:
                per_on.append("%s %s %+.1f%%" % (c.replace("bridge_i.udut.", "").replace(".ctl.u.u", ""), mode,
                                                  100 * (p - base) / base))
        best[mode] = (bp, bc.replace("bridge_i.udut.", ""), nerr)
    print("== %s  base P %.0f ps (check.txt %d)" % (os.path.basename(d.rstrip("/")), base, g.P))
    print("   A  dctl BROAD=1 on any one of %d link stages: best %.0f ps (%+.1f %%) at %s (%d not in the periodic graph: they do not toggle every iteration, so are on no cycle)" %
          (len(stages), best["broad"][0], 100 * (best["broad"][0] - base) / base, best["broad"][1], best["broad"][2]))
    print("   A' dctl BROAD=0 (upper bound): best %.0f ps (%+.1f %%) at %s" %
          (best["early"][0], 100 * (best["early"][0] - base) / base, best["early"][1]))
    print("   A on the critical cycle's own link stages: " + ("; ".join(per_on) or "none"))
    for k in ("B", "Bm", "Cw", "Cw1", "Cw_all", "2P"):
        print("   %-6s %.0f ps (%+.1f %%) %s" % (k, res[k][0], 100 * (res[k][0] - base) / base, res[k][1]))
    print("   B: zeroed falling line elements on the edited graph's critical cycle in: %s" % (", ".join(onB) or "none"))
    for k in ("base", "B", "Cw", "Cw1", "2P"):
        print("   cycle %-4s %s" % (k, seqs[k]))
    tab.append(dict(A=100 * (best["broad"][0] - base) / base, Ae=100 * (best["early"][0] - base) / base,
                    **{k: 100 * (res[k][0] - base) / base for k in res}))
if len(tab) > 1:
    print("== MEAN [range] over %d graphs, %% change of P: " % len(tab) + "; ".join(
        "%s %.1f [%.1f..%.1f]" % (k, stt.mean(r[k] for r in tab), min(r[k] for r in tab), max(r[k] for r in tab))
        for k in ("A", "Ae", "B", "Bm", "Cw", "Cw1", "Cw_all", "2P")))
