#!/usr/bin/env python3
"""portdone_route.py REPO CORNER_SDF -- formal A105 (PORT DONE, research's (3)): the orders the port model
(portdone_model.py) leaves to timing, on one routed BDC_MEM_PORTDONE=1 build, at one corner.

Reads tighten.py's graph of the corner SDF (REPO's cells/verify/tighten.py routed_graph; one value per arc) and the
port's cells by name (default: test_memory_12's umem_controller1_uport, two RAMB18s umem0 / umem1).  Every number is
a sum of named arcs along one stated path (rise through a delay line = every stage in order; fall through bd_mem's
gated lines = the gate arc into the last stage), so a path is what the circuit does, not the graph's shortest walk.
 1. ram_clk HIGH phase at RAM i, lower bound: ubuf_i -> uco_i (rise, every stage) -> uackj -> uportdone O6 (k_ack)
    -> its own I2 (feedback) -> O5 (m_req falls) -> usetup_i (fall: the gate arc into the last stage) -> ubuf_i.
    (m_ack is the C-join of both RAMs' acks, so the other RAM's ack can only make the phase longer.)
 2. ram_clk LOW phase at RAM i, lower bound: ubuf_i (fall) -> uco_i (fall: gate arc into the last stage) -> uackj ->
    uportdone O6 (k_ack falls; R0 already low) -> the root arbiter's A0 pin -> ustate O6 (q flips: a client of the
    other subtree waits) -> its own pin -> ustate O5 (R0 rises) -> uportdone O5 (m_req rises) -> usetup_i (rise,
    every stage) -> ubuf_i.
    Both against the RAMB18's clock pulse width: DS187 v1.21 Table 65 gives no pulse-width row, only F_MAX 388.20 MHz
    (-1); half its period, 1288 ps, is used as a PROXY (not a datasheet number).
 3. Hold after each edge at RAM i: earliest change at each ADDR / WE / DI pin from ubuf_i's rise, through the graph
    without stops (a lower bound on any causal chain), minus (ubuf_i -> CLK pin + the SDF's own SETUPHOLD hold value
    for that pin).
 Guarded figures: skew.py's GUARD_LO on the early side's delays, GUARD_HI on the late side's (the check values and the
 proxy are not scaled).
 4. The next DOADO change after a station's done (CAPTURE's race, for a load on this port): uportdone O6's fall
    reached from the station's claim, then ustate O6 -> O5 -> uportdone O5 -> usetup_i (rise) -> ubuf_i -> CLK ->
    DOADO; each leg the graph's earliest walk without stops (a lower bound).  The capture side (done -> ucapen ->
    the latch's enable, two arcs) is not on test_memory_12 (its four stations are stores).
Untrusted: Python over the SDF.  No Lean.
"""
import heapq, importlib, pathlib, re, sys

repo, sdf = sys.argv[1], sys.argv[2]
P = sys.argv[3] if len(sys.argv) > 3 else "bridge_i.udut.umem_controller1_uport."
ROOT = sys.argv[4] if len(sys.argv) > 4 else "uarb0"
sys.path.insert(0, str(pathlib.Path(repo) / "cells" / "verify"))
T = importlib.import_module("tighten")
skew = importlib.import_module("skew")
GL, GH = skew.GUARD_LO, skew.GUARD_HI
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
inst = lambda p: T.pin_split(p)[0]
PROXY = 1e6 / 388.20 / 2


def arc(u, v):
    w = [w for d, w in edges.get(u, ()) if d == v]
    if not w:
        raise KeyError((u, v))
    return w[0]


def out(c):
    o = [p for p in edges if inst(p) == P + c and T.is_output(p)]
    assert len(o) == 1, (c, o)
    return o[0]


def into(src, c):
    """src -> the pin of cell c it feeds (one), and the arc."""
    d = [(d, w) for d, w in edges.get(src, ()) if inst(d) == P + c]
    assert len(d) == 1, (src, c, d)
    return d[0]


def through(src, c):
    """src -> c's input pin -> c's output: wire + IOPATH."""
    pin, w = into(src, c)
    o = out(c)
    return o, w + arc(pin, o)


def stages(line):
    st = sorted({inst(p) for p in back if inst(p).startswith(P + line + ".chain.g[")},
                key=lambda x: int(re.search(r"g\[(\d+)\]", x).group(1)))
    return [s[len(P):] for s in st]


def rise_line(src, line):
    t, x = 0, src
    for s in stages(line):
        x, w = through(x, s)
        t += w
    return x, t


def fall_line(src, line):
    return through(src, stages(line)[-1])


def earliest(srcs, goal=None):
    dist = {s: 0 for s in srcs}
    h = [(0, s) for s in srcs]
    while h:
        d, u = heapq.heappop(h)
        if d > dist.get(u, 1e18):
            continue
        if goal is not None and goal(u):
            return d, u
        for v, w in edges.get(u, ()):
            if d + w < dist.get(v, 1e18):
                dist[v] = d + w
                heapq.heappush(h, (d + w, v))
    return (None, None) if goal is not None else dist


def hold_value(pin):
    """The SDF's (HOLD pin (posedge CLK...) (v)) for this RAM pin, from the corner SDF's text (max of the triple)."""
    return HOLDS.get(pin)


# the SDF's timing checks of the RAMs
HOLDS = {}
txt = pathlib.Path(sdf).read_text()
for m in re.finditer(r"\(INSTANCE ([^)]+)\)(.*?)(?=\(CELL|\Z)", txt, re.S):
    if ".uram" not in m.group(1):
        continue
    name = m.group(1).replace("\\", "")
    for h in re.finditer(r"\(SETUPHOLD \((?:pos|neg)edge (\w+)\) \(posedge (\w+)\) \(([-\d.:]+)\) \(([-\d.:]+)\)\)",
                         m.group(2)):
        hv = max(float(x) for x in h.group(4).split(":") if x)
        key = (name, h.group(1), h.group(2))
        HOLDS[key] = max(HOLDS.get(key, -1e9), hv)

print("# corner SDF %s; port %s; root arbiter %s; pulse-width proxy %.0f ps (half of 1 / 388.20 MHz, DS187 -1 F_MAX)"
      % (sdf, P, ROOT, PROXY))
rams = sorted({inst(p)[len(P):].split(".")[0] for p in edges if re.match(re.escape(P) + r"umem\d+\.uram/", p)})
ack = out("uackj.genblk1.g2.u.u") if any(inst(p) == P + "uackj.genblk1.g2.u.u" for p in edges) else None
k6, k5 = out("uportdone$LUT6"), out("uportdone$LUT5")
q6, r5 = out(ROOT + ".ustate$LUT6"), out(ROOT + ".ustate$LUT5")
for r in rams:
    buf = out(r + ".gplain.ubuf")
    clkpin = [d for d, w in edges[buf] if d.endswith("/CLKARDCLK")][0]
    # 1. HIGH
    x, t1 = rise_line(buf, r + ".uco")
    if ack:
        p, w = into(x, "uackj.genblk1.g2.u.u"); t1 += w + arc(p, ack); x = ack
    p, w = into(x, "uportdone$LUT6"); t1 += w + arc(p, k6)
    p, w = into(k6, "uportdone$LUT5"); tfb = w + arc(p, k5)
    x, w = fall_line(k5, r + ".usetup")
    p, w2 = into(x, r + ".gplain.ubuf")
    high = t1 + tfb + w + w2 + arc(p, buf)
    # 2. LOW
    x, t2 = fall_line(buf, r + ".uco")
    if ack:
        p, w = into(x, "uackj.genblk1.g2.u.u"); t2 += w + arc(p, ack); x = ack
    p, w = into(x, "uportdone$LUT6"); t2 += w + arc(p, k6)
    p, w = into(k6, ROOT + ".ustate$LUT6"); t2 += w + arc(p, q6)
    p, w = into(q6, ROOT + ".ustate$LUT5"); t2 += w + arc(p, r5)
    p, w = into(r5, "uportdone$LUT5"); t2 += w + arc(p, k5)
    x, w = rise_line(k5, r + ".usetup"); t2 += w
    p, w = into(x, r + ".gplain.ubuf"); low = t2 + w + arc(p, buf)
    print("%s: HIGH >= %5.0f ps (proxy margin %+5.0f, guarded %+5.0f; of it uco rise %.0f)   LOW >= %5.0f ps (proxy "
          "margin %+5.0f, guarded %+5.0f)" % (r, high, high - PROXY, GL * high - PROXY, rise_line(buf, r + ".uco")[1],
                                             low, low - PROXY, GL * low - PROXY))
    # 3. HOLD
    tclk = arc(buf, clkpin)
    dist = earliest([buf])
    rows = []
    for pin in sorted(p for p in back if inst(p) == P + r + ".uram"):
        nm = pin.split("/")[-1]
        hv = HOLDS.get((P + r + ".uram", nm, "CLKARDCLK"))
        if hv is None or pin not in dist:
            continue
        rows.append((dist[pin] - tclk - hv, nm, dist[pin], hv, GL * dist[pin] - GH * tclk - hv))
    rows.sort()
    for m_, nm, d, hv, g in rows[:3]:
        print("   hold %-14s earliest change %5.0f after ubuf, CLK pin %4.0f, HOLD %4.0f: margin %+6.0f ps, guarded %+6.0f"
              % (nm, d, tclk, hv, m_, g))
    print("   (%d pins with a HOLD check reached; the 3 thinnest shown)" % len(rows))
    # 4. next DOADO after a station's done
    do = [d for d, w in edges[clkpin] if "/DOADO" in d]
    tco = min(arc(clkpin, d) for d in do)
    x, w = rise_line(k5, r + ".usetup"); p, w2 = into(x, r + ".gplain.ubuf"); setup = w + w2 + arc(p, buf)
    p, w = into(k6, ROOT + ".ustate$LUT6"); t = w + arc(p, q6)
    p, w = into(q6, ROOT + ".ustate$LUT5"); t += w + arc(p, r5)
    p, w = into(r5, "uportdone$LUT5"); t += w + arc(p, k5)
    for st in sorted({inst(p)[len("bridge_i.udut."):].split(".")[0] for p in edges if ".udone$LUT" in p}):
        dn = [p for p in edges if inst(p) == "bridge_i.udut." + st + ".udone$LUT6" and T.is_output(p)]
        if not dn:
            continue
        d0, _ = earliest(dn, lambda u: u == k6)
        if d0 is None:
            continue
        tot = d0 + t + setup + tclk + tco
        print("   next DOADO at %s after %s's done >= %5.0f ps (done -> k_ack fall %4.0f, -> m_req rise %4.0f, DSETUP line "
              "+ ubuf %4.0f, CLK pin %4.0f, CLK->DO %4.0f)" % (r, st, tot, d0, t, setup, tclk, tco))
