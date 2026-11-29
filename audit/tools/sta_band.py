#!/usr/bin/env python3
"""Audit's own static timing of a synchronous routed netlist, from its SDF, at any corner or band.

    sta_band.py SDF [--corner nextpnr|min|max|band] [--band 0.288] [--cell CARRY4=1,SELMUX2_1=1,...] [--paths 3]

Written for the Dynamatic matched-corner check (audit T187), independent of research's tools.
Timing graph: every IOPATH (inside a cell) and INTERCONNECT (cell pin to cell pin) arc of the SDF.
  - delay of an arc: the SDF triple (a:b:c); --corner min = a, max = c, nextpnr = c (nextpnr writes a = b = c),
    band = a + band * (c - a), the band of an IOPATH arc taken from --cell by CELLTYPE when listed (the
    GLS_SDF_BAND_CELL convention of cells/gls/gen.py), every other arc (INTERCONNECT included) at --band.
    Of the two parenthesised groups the larger is used (both are equal in nextpnr's and xray_delay's SDFs).
  - launch: an IOPATH from a clock pin (a pin that is the clock of a SETUPHOLD in its cell, or CK / CLK / C);
    the clock tree itself is not timed (no skew), as a single-clock period figure.
  - capture: every pin with a SETUPHOLD; path = arrival + setup (setup column picked like an arc's).
  - a combinational cycle is broken at the edge that closes it (DFS back edge) and the count reported.
Prints the period (max over capture pins of arrival + setup), the critical path's arcs, and counts.
"""
import argparse
import collections
import re
import sys

RE_TRIPLE = r"\((-?\d*\.?\d*):(-?\d*\.?\d*):(-?\d*\.?\d*)\)"


def unesc(s):
    return s.replace("\\", "")


def split_pin(s):
    # last '/' not escaped by a backslash separates instance and pin
    i = len(s) - 1
    while i >= 0:
        if s[i] == "/" and (i == 0 or s[i - 1] != "\\"):
            return unesc(s[:i]), s[i + 1:]
        i -= 1
    return "", unesc(s)


def trip(groups):
    vals = []
    for g in groups:
        a, b, c = (float(x) if x not in ("", None) else None for x in g)
        vals.append((a, b, c))
    # larger of the two groups, column by column
    return tuple(max(v[i] for v in vals if v[i] is not None) for i in range(3))


def parse(path):
    arcs = []          # (src, dst, triple, kind, celltype)
    setup = {}         # pin -> (triple, clockpin)
    clk_pins = set()
    ct = inst = None
    for ln in open(path):
        s = ln.strip()
        if s.startswith("(CELLTYPE"):
            ct = s.split('"')[1]
        elif s.startswith("(INSTANCE"):
            inst = unesc(s[len("(INSTANCE"):].rstrip(")").strip())
        elif s.startswith("(IOPATH"):
            m = re.match(r"\(IOPATH\s+(\(\w+\s+)?(\S+?)\)?\s+(\S+)\s+(.*)\)$", s)
            frm, to = m.group(2), m.group(3)
            tr = trip(re.findall(RE_TRIPLE, m.group(4)))
            arcs.append((inst + "/" + frm, inst + "/" + to, tr, "io", ct))
        elif s.startswith("(INTERCONNECT"):
            parts = s.split()
            src, dst = parts[1], parts[2]
            tr = trip(re.findall(RE_TRIPLE, s[s.index(dst) + len(dst):]))
            si, sp = split_pin(src)
            di, dp = split_pin(dst)
            arcs.append((si + "/" + sp, di + "/" + dp, tr, "ic", ct))
        elif s.startswith("(SETUPHOLD"):
            m = re.match(r"\(SETUPHOLD\s+\((?:posedge|negedge)\s+(\S+)\)\s+\((?:posedge|negedge)\s+(\S+)\)\s+" + RE_TRIPLE, s)
            if m:
                d, c = m.group(1), m.group(2)
                tr = tuple(float(x) for x in m.group(3, 4, 5))
                k = inst + "/" + d
                old = setup.get(k)
                if old is None or tr[2] > old[0][2]:
                    setup[k] = (tr, inst + "/" + c, ct)
                clk_pins.add(inst + "/" + c)
    return arcs, setup, clk_pins


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sdf")
    ap.add_argument("--corner", default="nextpnr", choices=["nextpnr", "min", "max", "band"])
    ap.add_argument("--band", type=float, default=0.288)
    ap.add_argument("--cell", default="")
    ap.add_argument("--setup-band", default="arc", help="'arc' = setup like the cell's arcs; or a number")
    ap.add_argument("--quiet", action="store_true")
    ap.add_argument("--extra", default="", help="dsp_extra.py output: launch / arc / setup lines added to the graph")
    a = ap.parse_args()
    cellb = {k: float(v) for k, v in (kv.split("=") for kv in filter(None, a.cell.split(",")))}
    arcs, setup, clk_pins = parse(a.sdf)
    extra_launch = []
    if a.extra:
        for ln in open(a.extra):
            f = ln.split()
            if not f or f[0].startswith("#"):
                continue
            if f[0] == "launch":
                extra_launch.append((f[1], tuple(float(x) for x in f[2:5])))
            elif f[0] == "arc":
                arcs.append((f[1], f[2], tuple(float(x) for x in f[3:6]), "io", "DSP48E1_DSP48E1"))
            elif f[0] == "setup":
                tr = tuple(float(x) for x in f[2:5])
                old = setup.get(f[1])
                if old is None or tr[2] > old[0][2]:
                    setup[f[1]] = (tr, f[1].rsplit("/", 1)[0] + "/CLK", "DSP48E1_DSP48E1")

    def val(tr, ct, kind):
        lo, mid, hi = tr
        if a.corner in ("nextpnr", "max"):
            return hi
        if a.corner == "min":
            return lo
        b = cellb.get(ct, a.band) if kind == "io" else a.band
        return lo + b * (hi - lo)

    def is_clk(pin):
        if pin in clk_pins:
            return True
        return pin.rsplit("/", 1)[1] in ("CK", "CLK", "C")

    succ = collections.defaultdict(list)
    launch = {}
    n_launch_arcs = 0
    for src, dst, tr, kind, ct in arcs:
        d = val(tr, ct, kind)
        if kind == "io" and is_clk(src):
            launch[dst] = max(launch.get(dst, -1e18), d)
            n_launch_arcs += 1
            continue
        if is_clk(dst) and kind == "ic":
            continue  # clock tree: not timed
        succ[src].append((dst, d, kind, ct))
    for pin, tr in extra_launch:
        launch[pin] = max(launch.get(pin, -1e18), val(tr, "DSP48E1_DSP48E1", "io"))
        n_launch_arcs += 1
    # longest arrival from launch points, iterative DFS with back-edge cut
    arr = dict(launch)
    pred = {}
    # topological order by DFS over nodes reachable from launch points
    order, state, back = [], {}, 0
    for s0 in launch:
        if state.get(s0):
            continue
        stack = [(s0, iter(succ.get(s0, ())))]
        state[s0] = 1
        while stack:
            n, it = stack[-1]
            nxt = next(it, None)
            if nxt is None:
                state[n] = 2
                order.append(n)
                stack.pop()
                continue
            m = nxt[0]
            st = state.get(m, 0)
            if st == 0:
                state[m] = 1
                stack.append((m, iter(succ.get(m, ()))))
            elif st == 1:
                back += 1
    order.reverse()
    backedges = set()
    pos = {n: i for i, n in enumerate(order)}
    for n in order:
        if n not in arr:
            continue
        for m, d, kind, ct in succ.get(n, ()):
            if pos.get(m, -1) <= pos[n]:
                backedges.add((n, m))
                continue
            t = arr[n] + d
            if t > arr.get(m, -1e18):
                arr[m] = t
                pred[m] = (n, d, kind, ct)
    # capture
    best = []
    for pin, (tr, ck, ct) in setup.items():
        if pin not in arr:
            continue
        if a.setup_band == "arc":
            su = val(tr, ct, "io")
        else:
            lo, mid, hi = tr
            su = lo + float(a.setup_band) * (hi - lo)
        best.append((arr[pin] + su, pin, su))
    best.sort(reverse=True)
    if not best:
        print("no timed path")
        return 1
    P, pin, su = best[0]
    print("PERIOD_PS %.1f  corner %s band %s cell %s  endpoint %s (setup %.0f)  arcs %d launch %d capture %d timed-capture %d back-edges %d" % (
        P, a.corner, a.band if a.corner == "band" else "-", a.cell or "-", pin, su, len(arcs), len(launch), len(setup), len(best), len(backedges)))
    if not a.quiet:
        path = []
        n = pin
        while n in pred:
            p, d, kind, ct = pred[n]
            path.append((p, n, d, kind, ct))
            n = p
        path.reverse()
        print("  launch %s  %.0f" % (n, launch.get(n, 0)))
        tot = launch.get(n, 0)
        for p, m, d, kind, ct in path:
            tot += d
            print("  %-2s %-10s %6.0f  %8.0f  %s -> %s" % (kind, ct if kind == "io" else "", d, tot, p[-60:], m[-60:]))
        print("  setup %.0f -> %.0f" % (su, tot + su))
    return 0


if __name__ == "__main__":
    sys.exit(main())
