#!/usr/bin/env python3
"""dyn_sta.py SDF [--band B] [--cell CT=b,...] [--json OUT] [--paths N] -- static timing of a synchronous route
(Dynamatic's circuit in cells/hw/dyn_wrap.py's I/O-bound wrapper, routed by research/tools/suite/dyn_route.sh) at ONE
delay corner, read from an SDF: the clock period the route needs, as nextpnr's "Max frequency for clock 'clk'" computes
it, but with the arc delays of any corner.

Why (PROGRAM.md, owner 2026-11-29): nextpnr-xilinx's chipdb charges every arc max(SLOW_MIN, SLOW_MAX), so Dynamatic's
routed periods are SLOW_MAX figures, while our own column is simulated at the fitted band.  To put both sides at one
corner, Dynamatic's routes are re-timed here with the same prjxray delay calculator our simulation uses
(cells/gls/fid/xray_delay.py, triples FAST_MIN : SLOW_MIN : SLOW_MAX per arc).

What it computes (nextpnr's method, timing.cc, posedge -> posedge on the one clock):
  period = max over flop-to-flop paths of  clk->Q (IOPATH CK Q of the launching cell)
                                          + every INTERCONNECT and IOPATH arc along the path
                                          + setup (the first value of the capturing pin's SETUPHOLD)
  * launch: every IOPATH whose input pin is a clock pin (CK / CLK / CLKARDCLK ...) -- slice flops, and the registered
    outputs of DSP48E1 / RAMB if a route has them;  capture: every pin with a SETUPHOLD check against a clock pin;
  * the clock network's own delay is NOT added (nextpnr's report starts at the launching flop's Q: no skew);
  * combinational loops (Dynamatic's handshake has some; dyn_route.sh routes with --ignore-loops): the timing graph is
    sorted topologically and every pin that cannot be sorted (on a loop, or downstream of one) is left out, which is
    what nextpnr does with --ignore-loops.  The count of such pins is printed;
  * the band of an arc: v = FAST_MIN + b * (SLOW_MAX - FAST_MIN) on the SDF's (FAST_MIN : SLOW_MIN : SLOW_MAX) triple,
    with b = --band for INTERCONNECT and for IOPATH of cell types not named in --cell, and the named type's b for its
    IOPATH arcs (research/tools/corner_sdf.py's rule; cells/gls/gen.py GLS_SDF_BAND / GLS_SDF_BAND_CELL).  On an SDF
    whose triples are v:v:v (nextpnr's own) every band gives v, so the same command re-derives nextpnr's figure from
    nextpnr's SDF -- the check that this tool computes what nextpnr computes;
  * SETUPHOLD values are taken as written (xray_delay.py copies nextpnr's, which are single numbers).
Prints: period_ps, the endpoints analysed / left out, and the critical path (arc by arc) unless --paths 0.
--json OUT writes {"period_ps", "crit": [...], "n_launch", "n_capture", "n_unsorted"}.
"""
import argparse
import collections
import json
import re
import sys

RE_TRI = re.compile(r"\((-?\d+(?:\.\d+)?)(?::(-?\d+(?:\.\d+)?):(-?\d+(?:\.\d+)?))?\)")
CLOCK_PINS = re.compile(r"^(CK|CLK|C|CLKARDCLK|CLKBWRCLK|CLKARDCLKL|CLKARDCLKU|CLKBWRCLKL|CLKBWRCLKU|REGCLKARDRCLK)$")


def tokenize(text):
    """SDF -> nested lists of tokens (atoms are strings); backslash escapes kept inside atoms."""
    out, stack, i, n = [], [], 0, len(text)
    cur = out
    while i < n:
        c = text[i]
        if c == "(":
            new = []
            cur.append(new)
            stack.append(cur)
            cur = new
            i += 1
        elif c == ")":
            cur = stack.pop()
            i += 1
        elif c.isspace():
            i += 1
        elif c == '"':
            j = text.index('"', i + 1)
            cur.append(text[i:j + 1])
            i = j + 1
        else:
            j = i
            while j < n and not text[j].isspace() and text[j] not in "()":
                j += 2 if text[j] == "\\" else 1
            cur.append(text[i:j])
            i = j
    return out


def split_pin(ref):
    """'inst/pin' with backslash escapes -> (inst, pin), split at the last UNESCAPED '/'."""
    k = len(ref) - 1
    while k >= 0:
        if ref[k] == "/" and (k == 0 or ref[k - 1] != "\\"):
            return ref[:k], ref[k + 1:]
        k -= 1
    return "", ref


def tri_value(lst, band):
    """[FAST_MIN, SLOW_MIN, SLOW_MAX] (or one value) -> the band's delay; list form from the tokenizer: ['a:b:c']."""
    if not lst:
        return None              # "()": no value in this column
    s = "(" + " ".join(lst) + ")"
    m = RE_TRI.match(s.replace(" ", ""))
    if not m:
        raise ValueError("bad triple %r" % s)
    a = float(m.group(1))
    if m.group(2) is None:
        return a
    c = float(m.group(3))
    return a + band * (c - a)


def maxv(vals):
    vals = [v for v in vals if v is not None]
    return max(vals) if vals else 0.0


def parse_sdf(path, band, cell_band):
    tree = tokenize(open(path).read())
    df = tree[0]
    assert df[0] == "DELAYFILE", "not an SDF"
    arcs = []          # (src_node, dst_node, delay, kind)
    launch = {}        # node -> clk->Q delay (max over clock pins)
    setup = {}         # node -> setup (max over edges)
    ctypes = {}
    for item in df[1:]:
        if not isinstance(item, list) or not item or item[0] != "CELL":
            continue
        ctype = inst = None
        for sub in item[1:]:
            if sub[0] == "CELLTYPE":
                ctype = sub[1].strip('"')
            elif sub[0] == "INSTANCE":
                inst = sub[1] if len(sub) > 1 else ""
        if inst:
            ctypes[inst] = ctype
        for sub in item[1:]:
            if sub[0] == "DELAY":
                for ab in sub[1:]:
                    if ab[0] != "ABSOLUTE":
                        continue
                    for a in ab[1:]:
                        if a[0] == "INTERCONNECT":
                            src, dst = a[1], a[2]
                            d = maxv(tri_value(x, band) for x in a[3:5])
                            arcs.append((split_pin(src), split_pin(dst), d, "net"))
                        elif a[0] == "IOPATH":
                            pin_in, pin_out = a[1], a[2]
                            if isinstance(pin_in, list):         # (posedge CK)
                                pin_in = pin_in[-1]
                            b = cell_band.get(ctype, band)
                            d = maxv(tri_value(x, b) for x in a[3:5])
                            if CLOCK_PINS.match(pin_in):
                                node = (inst, pin_out)
                                launch[node] = max(launch.get(node, -1e18), d)
                            else:
                                arcs.append(((inst, pin_in), (inst, pin_out), d, "cell"))
            elif sub[0] == "TIMINGCHECK":
                for t in sub[1:]:
                    if t[0] != "SETUPHOLD":
                        continue
                    dpin = t[1][-1] if isinstance(t[1], list) else t[1]
                    cpin = t[2][-1] if isinstance(t[2], list) else t[2]
                    if not CLOCK_PINS.match(cpin):
                        continue
                    su = tri_value(t[3], 1.0)    # written as single values (nextpnr's)
                    node = (inst, dpin)
                    setup[node] = max(setup.get(node, -1e18), su)
    return arcs, launch, setup, ctypes


def sta(arcs, launch, setup):
    succ = collections.defaultdict(list)
    indeg = collections.Counter()
    nodes = set(launch) | set(setup)
    for s, d, w, k in arcs:
        succ[s].append((d, w, k))
        indeg[d] += 1
        nodes.add(s)
        nodes.add(d)
    # a launch node (a flop's Q) starts paths: its incoming arcs (none for a flop output) do not block it
    arr = {}
    pred = {}
    q = collections.deque(n for n in nodes if indeg[n] == 0)
    done = 0
    for n in q:
        arr[n] = launch.get(n, None)
    order = []
    while q:
        u = q.popleft()
        order.append(u)
        done += 1
        au = arr.get(u)
        for v, w, k in succ[u]:
            if au is not None:
                cand = au + w
                if arr.get(v) is None or cand > arr[v]:
                    arr[v] = cand
                    pred[v] = (u, w, k)
            indeg[v] -= 1
            if indeg[v] == 0:
                if v in launch:      # a launch pin with a combinational input too: the later of the two
                    lv = launch[v]
                    if arr.get(v) is None or lv > arr[v]:
                        arr[v] = lv
                        pred.pop(v, None)
                q.append(v)
    unsorted = len(nodes) - done
    best, bend = None, None
    n_cap = 0
    sorted_nodes = set(order)
    for n, su in setup.items():
        a = arr.get(n)
        if a is None or n not in sorted_nodes:
            continue
        n_cap += 1
        t = a + su
        if best is None or t > best:
            best, bend = t, n
    path = []
    if bend is not None:
        n = bend
        path.append((n, setup[bend], "setup"))
        while n in pred:
            u, w, k = pred[n]
            path.append((n, w, k))
            n = u
        path.append((n, launch.get(n, 0.0), "clk->Q"))
        path.reverse()
    return best, path, unsorted, n_cap


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("sdf")
    ap.add_argument("--band", type=float, default=1.0)
    ap.add_argument("--cell", default="", help="CELLTYPE=b[,CELLTYPE=b...] (IOPATH only)")
    ap.add_argument("--json", default=None)
    ap.add_argument("--paths", type=int, default=1)
    a = ap.parse_args()
    cb = {}
    for kv in filter(None, a.cell.split(",")):
        k, v = kv.split("=")
        cb[k] = float(v)
    arcs, launch, setup, ctypes = parse_sdf(a.sdf, a.band, cb)
    period, path, unsorted, n_cap = sta(arcs, launch, setup)
    print("period_ps %.1f  (band %.4f, cells %s)  launch %d  capture analysed %d of %d  unsorted pins %d" % (
        period if period is not None else float("nan"), a.band, a.cell or "-", len(launch), n_cap, len(setup), unsorted))
    if a.paths and path:
        tot = 0.0
        for (inst, pin), w, k in path:
            tot += w
            print("  %8.1f %8.1f  %-6s %s/%s  [%s]" % (w, tot, k, inst[-70:], pin, ctypes.get(inst, "?")))
    if a.json:
        json.dump({"period_ps": period, "n_launch": len(launch), "n_capture": n_cap, "n_setup": len(setup),
                   "n_unsorted": unsorted, "band": a.band, "cell": a.cell,
                   "crit": [[i, p, w, k] for (i, p), w, k in path]}, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    sys.exit(main())
