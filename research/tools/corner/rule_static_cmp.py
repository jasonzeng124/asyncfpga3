#!/usr/bin/env python3
"""rule_static_cmp.py BASE.vh VARIANT.vh [...] [--graph EVENTGRAPH_DIR] [--name K] -- compare sizing-rule proposals
(research/tools/corner/rule_static.sh's OUT/o/rule_0.vh, one per rule variant) line by line, and, given the route's timed
event graph at some corner (research/tools/corner/p_corner.sh's WORK/eventgraph), say which changed lines sit on its
critical cycle and what they would take off the period there.

Per variant: total elements, elements changed, and -- with --graph -- dP_cyc: the sum over changed lines on the critical
cycle of (elements removed) x (that line's measured ps per element on the cycle: the arcs into its chain elements, wire
included, divided by its element count).  dP_cyc is what the CURRENT critical cycle loses; the period cannot fall by
more than that (another cycle may bind first), so it is an upper bound on the gain at that corner, before any re-route
(a re-route moves every wire: research/data/converge/notes.txt, ~0.5 ns sd).  Line names: BD_SZ_BRIDGE_I_UDUT_<INST>
sizes <inst>'s udly / rdly chain, <INST>_UACK its uack chain, <INST>_SDELAY a pipe's internal request delays."""
import argparse, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "eventgraph"))

RE_DEF = re.compile(r"^`define\s+BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")
CH = re.compile(r"^bridge_i\.udut\.(.+?)\.(udly|rdly|uack|us|sdly)\.chain\.g\[(\d+)\]")


def sizes(p):
    d = {}
    for l in open(p):
        m = RE_DEF.match(l)
        if m:
            d[m.group(1)] = int(m.group(2))
    return d


RE_STAGE = re.compile(r"^(.+)\.many\.stage\[(\d+)\]\.u$")


def line_of(inst, kind, last=None):
    """the size macro (without BD_SZ_BRIDGE_I_UDUT_) a chain element belongs to.  A pipe (bd_pipe, N stages:
    <inst>.many.stage[i].u) has DELAY on its last stage's request (<INST>), SDELAY on every internal one
    (<INST>_SDELAY) and DACK on every stage's acknowledge (<INST>_UACK); LAST maps a pipe to its last stage index."""
    m = RE_STAGE.match(inst)
    if m:
        base = m.group(1).upper().replace(".", "_")
        if kind == "uack":
            return base + "_UACK"
        return base if last is not None and int(m.group(2)) == last.get(m.group(1), -1) else base + "_SDELAY"
    base = inst.upper().replace(".", "_")
    if kind == "uack":
        return base + "_UACK"
    if kind in ("us", "sdly"):
        return base + "_SDELAY"
    return base


def cycle_lines(gdir):
    """{line: (elements on the critical cycle, ps on the cycle)} and P"""
    import maxplus
    from cycle_wire import load
    nodes, arcs, P = load(gdir)
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    last = {}
    for nd in nodes:
        m = CH.match(nd["cell"])
        mm = RE_STAGE.match(m.group(1)) if m else None
        if mm:
            last[mm.group(1)] = max(last.get(mm.group(1), -1), int(mm.group(2)))
    out = {}
    for i in cyc:
        a = arcs[i]
        m = CH.match(nodes[a["v"]]["cell"])
        if not m:
            continue
        ln = line_of(m.group(1), m.group(2), last)
        e, ps = out.get(ln, (0, 0))
        out[ln] = (e + 1, ps + a["wire"] + a["arc"])
    return out, P


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("files", nargs="+")
    ap.add_argument("--graph", default="")
    ap.add_argument("--name", default="")
    a = ap.parse_args()
    base = sizes(a.files[0])
    cyc, P = (cycle_lines(a.graph) if a.graph else ({}, None))
    tb = sum(base.values())
    print("# %s base %s: %d lines, %d elements%s" % (a.name, a.files[0], len(base), tb,
          "; P %d ps, critical cycle through %d lines (%d elements)" % (P, len(cyc), sum(v[0] for v in cyc.values()))
          if a.graph else ""))
    for f in a.files[1:]:
        v = sizes(f)
        ch = sorted(k for k in set(base) | set(v) if base.get(k) != v.get(k))
        dp = 0.0
        parts = []
        for k in ch:
            b, n = base.get(k, 0), v.get(k, 0)
            tag = ""
            if k in cyc and b > 0:
                e, ps = cyc[k]
                per = ps / e
                # elements removed from the line: the cycle passes through its whole chain once per lap
                dp += (b - n) * per
                tag = "*cyc %.0fps/el" % per
            parts.append("%s %d->%d%s" % (k, b, n, tag))
        tv = sum(v.values())
        print("%s\t%s\telements %d -> %d (%+d)\tchanged %d\tdP_cyc %s\t%s" % (
            a.name, f, tb, tv, tv - tb, len(ch),
            ("%+.0f ps (%+.1f %% of P)" % (-dp, -100.0 * dp / P)) if a.graph and P else "-", "; ".join(parts)))


if __name__ == "__main__":
    sys.exit(main())
