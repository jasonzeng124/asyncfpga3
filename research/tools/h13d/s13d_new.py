#!/usr/bin/env python3
"""s13d_new.py GRAPHDIR SIZES_VH JSON_IN JSON_OUT -- helper h13d: the NEW-emission row "new_all0" on one graph, after
s13d_storage.py: the recurrence split (as split_all0) PLUS a pipeline split of every long fused cell OFF the recurrence
whose own handshake binds after the storage bound, then the storage bound again.

WHY.  A bundled-data fused region (bdc_fused_*: one bd_join, one matched line, falls fast) takes one token per pass of
its line: rise + fall + its input / output link handshakes.  When the region is off the recurrence (a store value, a
product that feeds the accumulator) storage around it cannot raise that rate -- only cutting the region into two cells
with a latch between can (each half's line is half as long).  bdc/emit.py's sink-class split never cuts a region of
one sink kind, so this is NEW emission (a depth split of a region longer than the loop's target), not a knob.

MODEL (pipesplit).  The cell's matched line is scaled by 1/2 (its chain arcs, both edges); two new stages go on the
cell's output channel (z_req / z_ack): LA, the first half's output latch, and behind it LB, whose rising input arc
carries the other half of the cell's rising line on a cycle through it (as routed): the second half's line between LA
and LB, so the first half takes its next token while the second computes (each latch's own line is 1 element).  Then bound() (s13d_storage.py: greedy single / pair edits and
FIFO slots at 100 ps steps, all sites, wire 0).  Up to 3 rounds: a long fused cell (rise >= 30 % of the period, not on
the worst rising-only cycle) on the new binding cycle joins the split list for the next round (each cell split once).
Output: JSON_IN's dict with the row appended (rows[-1] = new_all0) and "pipe_splits".
"""
import sys, os, json, re
sys.argv_in = list(sys.argv)
sys.argv = [sys.argv[0]]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import s13d_storage as S  # noqa: E402
from whatif import G, polarity_floor  # noqa: E402
import whatif  # noqa: E402

LONG = 0.30


def long_off_ring(g, cyc):
    """fused cells on the cycle whose rise is >= LONG of the period and which are not on the worst rising-only cycle"""
    lam = g.period()[0]
    fl = polarity_floor(g)["R"][1]
    ring = {g.nodes[a["u"]]["inst"] for a in fl} | {g.nodes[a["v"]]["inst"] for a in fl}
    rows, _, _ = S.describe(g, cyc)
    return [k for k, t, r, f in rows if t.startswith("bdc_fused_") and r >= LONG * lam and k not in ring]


def cell_rise(g, inst):
    """the cell's rising line on a cycle through it (the binding cycle if it passes the cell, else the cell's own
    local cycle), as routed"""
    cyc = cyc_through(g, inst)
    return sum(g.arcs[i]["w"] for i in cyc if g.nodes[g.arcs[i]["v"]]["inst"] == inst
               and whatif.CHAIN.search(g.nodes[g.arcs[i]["v"]].get("cell", "")) and g.nodes[g.arcs[i]["v"]]["edge"] == "R")


def pipesplit(g, inst, rise):
    for a in g.arcs:
        v = g.nodes[a["v"]]
        if v["inst"] == inst and whatif.CHAIN.search(v.get("cell", "")):
            a["w"] = int(round(a["w"] * 0.5))
    p = g.verilog()[inst][2]
    net, ack = p["z_req"][0], p["z_ack"][0]
    tag = "S[%s]" % net
    if any(n.get("name") == tag + ".c" for n in g.nodes):
        raise ValueError("pipesplit: %s already has a stage on %s" % (inst, net))
    g.stage(net, ack, 1, 1, True)           # LA: the first half's output latch (no line in front of it)
    S.deepen(g, tag)                         # LB: the second half's output latch, its line in front of it
    tag = tag + "+1"
    sR = [n["id"] for n in g.nodes if n.get("name") == tag + ".c" and n["edge"] == "R"][0]
    m = int(round(0.5 * rise))
    for a in g.arcs:
        if a["v"] == sR and a.get("kind") == "edit" and g.nodes[a["u"]]["edge"] == "R":
            a["w"] += m
    return rise, m


def main():
    d, sizes, jin, jout = sys.argv_in[1:5]
    out = json.load(open(jin))
    base_P = out["P_graph"]
    argv = ["--all-sites", "--wire", "0"]
    s = S.load_search(argv)
    # the starting point: the recurrence split of split_all0 (if any), and the cells to pipeline from the binding cycle of
    # split_all0 (or fifo_all0 when no split applies)
    ref = {r["row"]: r for r in out["rows"]}
    start = ref.get("split_all0") or ref.get("fifo_all0")
    names = [c[0] for c in start["cycle"]]
    splits, log = [], []
    todo = []
    for rnd in range(3):
        g = G(d); g.use_aliases = True
        fz = S.fused_on_ring(g)
        eds = []
        for inst, ring, off, n_el in fz:
            k = min(n_el, S.ring_keep(g, inst, ring)); S.unfuse(g, inst, off, n_el, k); eds.append("split:%s:keep%d/%d" % (inst, k, n_el))
        g.stage_wire = 0
        if rnd == 0:
            lam, cyc = g.period()
            cand = [n for n in names if S.cell_type(g, n).startswith("bdc_fused_")]
            fl = polarity_floor(g)["R"][1]
            ring = {g.nodes[a["u"]]["inst"] for a in fl} | {g.nodes[a["v"]]["inst"] for a in fl}
            todo = [c for c in cand if c not in ring and any(x[0] == c and x[2] >= LONG * start["period"] for x in start["cycle"])]
        if not todo:
            break
        splits = []
        for inst in todo:
            gc = G(d); gc.use_aliases = True          # the cell's rise measured on the graph as routed
            rise, m = pipesplit(g, inst, cell_rise(gc, inst))
            splits.append("%s: rise %d -> 2 x %d (round %d)" % (inst, rise, m, rnd + 1))
            eds.append("pipe:%s" % inst)
        g2, e2 = S.bound(s, g.copy(), sizes, argv, log)
        lam, cyc = g2.period()
        more = [c for c in long_off_ring(g2, cyc) if c not in todo]
        log.append("round %d: split %s -> %.0f; long off-ring cells now binding: %s" % (rnd + 1, todo, lam, more))
        if not more:
            break
        todo = todo + more
    if not todo:
        out["pipe_splits"] = []; out["pipe_note"] = "no long off-ring fused cell on the binding cycle: new_all0 = split_all0"
        r = dict(start, row="new_all0")
    else:
        r = S.row(g2, "new_all0", eds + e2, s.to_env(g, [e for e in e2 if e.startswith("stage:")]), base_P)
        r["log"] = log
        out["pipe_splits"] = splits
    out["rows"] = [x for x in out["rows"] if x["row"] != "new_all0"] + [r]
    json.dump(out, open(jout, "w"), indent=1, default=str)
    print("graph %s new_all0 %.0f ps %.3fx (split_all0/fifo_all0 %.0f) pipe %s cls %s | %s" % (
        d, r["period"], r["gain"], start["period"], splits, r["cls"],
        ", ".join("%s(%s) %d/%d" % (x[0], x[1].replace("bdc_", "").replace("bd_", ""), x[2], x[3]) for x in r["cycle"])[:400]))
    for l in log: print("  " + l)


def cyc_through(g, inst):
    """arcs of the binding cycle if it passes inst, else of the cell's own handshake: the arcs of the max-ratio cycle of
    the graph with every other cell's chain arcs zeroed (the cell's local cycle as routed)"""
    lam, cyc = g.period()
    if any(g.nodes[g.arcs[i]["v"]]["inst"] == inst for i in cyc):
        return cyc
    g2 = g.copy()
    for a in g2.arcs:
        v = g2.nodes[a["v"]]
        if v["inst"] != inst and whatif.CHAIN.search(v.get("cell", "")):
            a["w"] = 0
    return g2.period()[1]


if __name__ == "__main__":
    main()
