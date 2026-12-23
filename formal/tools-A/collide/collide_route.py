#!/usr/bin/env python3
"""collide_route.py REPO CORNER_SDF [--top bridge_i.udut.] -- formal A120 Q2, the route side (untrusted Python).

The RAMB18 collision race on bdc's two-port memory (bd_mem2p, t2p.patch's tree and the landed LS pair): a LOWER bound on
port A's clock edge -> port B's clock edge for a same-word load / store pair, at the corner of CORNER_SDF (research's
corner_sdf.py output, one value per arc; band 0 = FAST_MIN). The chain and its terms are Formal/Signoff/Collide.lean's:

  per RAM i of every bd_mem2p (an instance with a usetup_b line or a gplain_b.ubuf):
    DCO  rise of port A's uco line: ubuf_A/O -> uco.g[0] -> ... -> uco tail/O through each element's I0 (the pin the
         previous element drives), IOPATH + INTERCONNECT, no FASTFALL side arc (Collide.line_rise)
    SU   rise of usetup + ubuf_A: usetup head pin -> ... -> ubuf_A/O (same walk)
    SUB  rise of usetup_b + ubuf_b
    G1   shortest walk over EVERY arc of the raw graph (tighten.parse_sdf, before prune_dead: A116) from the ack (uco
         tail/O) to usetup's head pin: the next port-A request (Ix.chain_bound, given a waiting chain; A118's R0 facts)
    G2   the same from the ack to usetup_b's head pin: the store's request after the load's completion
    WA   INTERCONNECT ubuf_A/O -> the RAM's CLKARDCLK pin (taken on the LATE side)
    WB   INTERCONNECT ubuf_B/O -> CLKBWRCLK (early side)
  tree  (t2p: a same-word load, then a whole port-A access, then the store):  2 DCO + G1 + SU + G2 + SUB + WB - WA
  lines (the same with G1 = G2 = 0: the order only, no walk):                  2 DCO + SU + SUB + WB - WA
  pair  (the landed LS pair: the same-word load is the store's own token):     DCO + G2 + SUB + WB - WA
  guarded: skew.py's residual guards, GUARD_LO on every early term, GUARD_HI on WA.
  ANY: the same chain with every term a shortest walk over EVERY arc of the raw graph, FASTFALL side arcs included:
         Sd = cA -> ack, Sa = ack -> cA (G1 + SU in one walk), Sb = ack -> cB (G2 + SUB in one walk)
  tree_any = 2 Sd + Sa + Sb + WB - WA ;  pair_any = Sd + Sb + WB - WA
  A FASTFALL element's rise waits on BOTH pins (Ix.delay_waits), so the side arcs are waiting arcs of the rise and the
  walk is a lower bound with no line-rise argument: it needs no premise about how long a line's input stayed low
  (silicon's pulse filtering, outside the pin-delay model, could let a line whose input was low too briefly rise after
  fewer elements: that premise is needed by tree / lines / pair, not by the _any bounds). drain = the longest input ->
  element -> output arc of each line (how long its input must stay low to clear it), for reference.
"""
import argparse, importlib, pathlib, re, sys

ap = argparse.ArgumentParser()
ap.add_argument("repo")
ap.add_argument("sdf")
ap.add_argument("--top", default="bridge_i.udut.")
args = ap.parse_args()
sys.path.insert(0, str(pathlib.Path(args.repo) / "cells" / "verify"))
T = importlib.import_module("tighten")
skew = importlib.import_module("skew")
GLO, GHI = skew.GUARD_LO, skew.GUARD_HI

edges, _, _, _ = T.parse_sdf(pathlib.Path(args.sdf))      # raw arcs (A116: no ignored-pin pruning)
back = T.back_map(edges)
inst = lambda pin: T.pin_split(pin)[0]
chains = T.find_chains(edges)
pins_of = {}
for p in list(edges) + list(back):
    pins_of.setdefault(inst(p), set()).add(p)


def outs(i):
    return sorted(p for p in pins_of.get(i, ()) if T.is_output(p) and p in edges)


def ins(i):
    return sorted(p for p in pins_of.get(i, ()) if not T.is_output(p))


def arc(a, b):
    ws = [w for d, w in edges.get(a, ()) if d == b]
    if not ws:
        raise KeyError(f"no arc {a} -> {b}")
    return min(ws)


def iopath(i, pin_in):
    """the cell's arc from pin_in to its (one) output reached from it"""
    o = [(d, w) for d, w in edges.get(pin_in, ()) if inst(d) == i]
    if len(o) != 1:
        raise KeyError(f"{i}: {len(o)} outputs from {pin_in}")
    return o[0]


def line(base, start_pin, end_buf):
    """rise of a FASTFALL line through each element's I0, from start_pin (an input pin of g[0]) to end_buf's output
    (or to the line tail's output if end_buf is None). -> (ps, number of elements, head pin, tail out)"""
    els = chains.get(base, [])
    t, cur = 0, start_pin
    for k, e in enumerate(els):
        if k > 0:
            nxt = [d for d, _ in edges.get(cur, ()) if inst(d) == e]
            if len(nxt) != 1:
                raise KeyError(f"{e}: {len(nxt)} pins driven by {cur}")
            t += arc(cur, nxt[0])
            cur = nxt[0]
        o, w = iopath(e, cur)
        t += w
        cur = o
    if end_buf is not None:
        nxt = [d for d, _ in edges.get(cur, ()) if inst(d) == end_buf]
        if len(nxt) != 1:
            raise KeyError(f"{end_buf}: {len(nxt)} pins driven by {cur}")
        t += arc(cur, nxt[0])
        o, w = iopath(end_buf, nxt[0])
        t += w
        cur = o
    return t, len(els), cur


def head_pin(base, buf):
    """the pin the line's input enters: g[0]'s input, or the buffer's input when the line has no element (N = 0)"""
    els = chains.get(base, [])
    if els:
        p = ins(els[0])
        assert len(p) == 1, (els[0], p)
        return p[0]
    p = ins(buf)
    assert len(p) == 1, (buf, p)
    return p[0]


def drain(base, src_driver):
    """FASTFALL: the input's fall reaches every element directly; the time until every element's output is low"""
    worst = 0
    for e in chains.get(base, []):
        for p in ins(e):
            if src_driver in back.get(p, ()):
                o, w = iopath(e, p)
                worst = max(worst, arc(src_driver, p) + w)
    return worst


def driver(pin):
    b = sorted(back.get(pin, ()))
    assert len(b) == 1, (pin, b)
    return b[0]


mems = sorted({b[:-len(".usetup_b")] for b in chains if b.endswith(".usetup_b")} |
              {inst(p)[:-len(".gplain_b.ubuf")] for p in edges if inst(p).endswith(".gplain_b.ubuf")})
print(f"# collide_route.py on {args.sdf}; guards GUARD_LO {GLO} GUARD_HI {GHI}; {len(mems)} two-port RAM(s)")
hdr = ("ram", "DCO", "nDCO", "SU", "nSU", "SUB", "nSUB", "G1", "G2", "WA", "WB", "Sd", "Sa", "Sb",
       "tree_any", "pair_any", "tree", "lines", "pair", "tree_any_g", "pair_any_g", "tree_g", "lines_g", "pair_g",
       "drainA", "drainS", "drainSB")
print("\t".join(hdr))
for m in mems:
    ubA, ubB, ram = m + ".gplain.ubuf", m + ".gplain_b.ubuf", m + ".uram"
    cA = outs(ubA); cB = outs(ubB)
    assert len(cA) == 1 and len(cB) == 1, (m, cA, cB)
    cA, cB = cA[0], cB[0]
    clka = [d for d, _ in edges[cA] if d.startswith(ram + "/") and "CLKARDCLK" in d]
    clkb = [d for d, _ in edges[cB] if d.startswith(ram + "/") and "CLKBWRCLK" in d]
    assert len(clka) == 1 and len(clkb) == 1, (m, clka, clkb)
    WA, WB = arc(cA, clka[0]), arc(cB, clkb[0])
    uco0 = chains[m + ".uco"][0]
    start = [d for d, _ in edges[cA] if inst(d) == uco0]
    assert len(start) == 1, (m, start)
    dco, nd, ack = line(m + ".uco", start[0], None)
    DCO = arc(cA, start[0]) + dco
    hA, hB = head_pin(m + ".usetup", ubA), head_pin(m + ".usetup_b", ubB)
    SU, ns, endA = line(m + ".usetup", hA, ubA) if chains.get(m + ".usetup") else (iopath(ubA, hA)[1], 0, cA)
    SUB, nsb, endB = line(m + ".usetup_b", hB, ubB) if chains.get(m + ".usetup_b") else (iopath(ubB, hB)[1], 0, cB)
    assert endA == cA and endB == cB, (m, endA, cA, endB, cB)
    G1 = T.shortest_to(edges, ack, hA)
    G2 = T.shortest_to(edges, ack, hB)
    Sd = T.shortest_to(edges, cA, ack)
    Sa = T.shortest_to(edges, ack, cA)
    Sb = T.shortest_to(edges, ack, cB)
    tree_any = 2 * Sd + Sa + Sb + WB - WA
    pair_any = Sd + Sb + WB - WA
    tree = 2 * DCO + G1 + SU + G2 + SUB + WB - WA
    lines = 2 * DCO + SU + SUB + WB - WA
    pair = DCO + G2 + SUB + WB - WA
    g = lambda b: round(GLO * (b + WA) - GHI * WA)
    drA = drain(m + ".uco", cA)
    drS, drSB = drain(m + ".usetup", driver(hA)), drain(m + ".usetup_b", driver(hB))
    row = (m[len(args.top):] if m.startswith(args.top) else m, DCO, nd, SU, ns, SUB, nsb, G1, G2, WA, WB, Sd, Sa, Sb,
           tree_any, pair_any, tree, lines, pair, g(tree_any), g(pair_any), g(tree), g(lines), g(pair), drA, drS, drSB)
    print("\t".join(str(x) for x in row))
