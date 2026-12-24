#!/usr/bin/env python3
"""clock_crpr.py ROUTED_JSON --out CRPR_JSON [--arcs ARCS_TSV] -- the clock net's prjxray delay tree, per clock pin,
for common-path pessimism removal (CRPR) in research/tools/static/hold_fast.py (AUDIT_ASK Q17).

xray_delay.py (cells/gls/fid, imported here UNCHANGED: same database, same RC-tree model, same per-sink sum) gives one
arc per clock source-to-sink, so two clock pins' shared spine cannot be told apart from their own legs. This script
rebuilds the BUFGCTRL output net's RC tree with xray_delay.py's own NetTiming and writes, per clock pin, the list of
the tree's elements from the BUFG to the pin (prjxray's Inpin.get_delays(): Buffer / PassTransistor pips, the RC
wires between them, the sink pin), each element's intrinsic FAST_MIN / FAST_MAX, and the pin's totals.

CRPR credit of a (launch pin, capture pin) pair = the sum, over the elements the two lists share as a common prefix
(the same physical element: identity in the tree), of FAST_MAX - FAST_MIN; the RC part of a shared element is the same
number in every column (one R, one C per element), so it cancels. The PS7 -> BUFG net and the BUFGCTRL are common to
every pin and are credited in hold_fast.py itself.

CHECK (can fail): every pin's FAST_MIN / FAST_MAX total here must equal xray_delay.py's arc for that pin (--arcs TSV of
the same route, to the ps); a mismatch stops the script (exit 2).
Caveat stated by xray_delay.py itself: prjxray's model was compared against Vivado to +/-1.5 % EXCEPT clock nets.
"""
import argparse
import collections
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "cells", "gls", "fid"))
import xray_delay as xd  # noqa: E402

CLOCK_PORTS = {"CK", "CLK", "C", "CLKARDCLK", "CLKBWRCLK"}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("routed")
    ap.add_argument("--out", required=True)
    ap.add_argument("--arcs", default=None, help="xray_delay.py --arcs TSV of the same route (the totals check)")
    a = ap.parse_args()
    xdb = xd.XrayDb()
    xd.CELLARCS = xd.CellArcs(xdb)
    xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
    top = json.load(open(a.routed))["modules"]["top"]
    cells = top["cells"]
    routes, netname = {}, {}
    for name, nn in top["netnames"].items():
        r = nn.get("attributes", {}).get("ROUTING")
        if nn["bits"]:
            netname.setdefault(nn["bits"][0], name)
        if r and nn["bits"]:
            routes.setdefault(nn["bits"][0], r)
    bufgs = [(n, c) for n, c in cells.items() if c["type"] == "BUFGCTRL"]
    if len(bufgs) != 1:
        sys.exit("clock_crpr: %d BUFGCTRL cells (one expected)" % len(bufgs))
    bname, bufg = bufgs[0]
    bit = bufg["connections"]["O"][0]
    if bit not in routes:
        sys.exit("clock_crpr: the BUFG output net has no ROUTING")
    stats = collections.Counter()
    nt = xd.NetTiming(xdb, xd.parse_routing(routes[bit]), None, stats)
    elem_ix, elems = {}, []
    sinks, skipped = {}, collections.Counter()
    for cn, c in cells.items():
        if cn == bname:
            continue
        for port, bits in c["connections"].items():
            if bit not in bits or port not in CLOCK_PORTS:
                if bit in bits:
                    skipped["non-clock port %s.%s" % (c["type"], port)] += 1
                continue
            w = xd.sink_wire(c, port, nt.par, nt.children)
            arr = nt.arrive.get(w) if w is not None else None
            if arr is None or arr[0] in (None, "tile"):
                skipped["no sink element"] += 1
                continue
            el, extra, npips = arr
            path = []
            for e in el.get_delays():
                k = id(e)
                if k not in elem_ix:
                    i4 = xd.d4(e.get_intrinsic_delays())
                    elem_ix[k] = len(elems)
                    elems.append([xd.ps(i4[0]), xd.ps(i4[1]), type(e).__name__])
                path.append(elem_ix[k])
            tot, rc, _, _, _ = nt.delay_to(w)
            sinks["%s/%s" % (cn, port)] = {"path": path, "fast_min_ps": xd.ps(tot[0] + rc),
                                           "fast_max_ps": xd.ps(tot[1] + rc),
                                           "extra_fast_ps": [xd.ps(extra[0]), xd.ps(extra[1])]}
    if not sinks:
        sys.exit("clock_crpr: no clock pin resolved")
    bad = 0
    if a.arcs:
        ref = {}
        with open(a.arcs) as f:
            h = f.readline().rstrip("\n").split("\t")
            ix = {k: i for i, k in enumerate(h)}
            for line in f:
                r = line.rstrip("\n").split("\t")
                if r[ix["kind"]] == "IC" and r[ix["src"]] == bname + "/O":
                    ref[r[ix["dst"]]] = (int(r[ix["fast_min_ps"]]), int(r[ix["fast_max_ps"]]))
        for k, s in sinks.items():
            rv = ref.get(k)
            if rv is None or abs(rv[0] - s["fast_min_ps"]) > 1 or abs(rv[1] - s["fast_max_ps"]) > 1:
                bad += 1
                if bad <= 5:
                    sys.stderr.write("clock_crpr: MISMATCH %s: here %s / %s, arcs %s\n"
                                     % (k, s["fast_min_ps"], s["fast_max_ps"], rv))
        missing = len(set(ref) - set(sinks))
        sys.stderr.write("clock_crpr: %d clock pins, %d checked against --arcs, %d mismatched, %d arcs-only pins\n"
                         % (len(sinks), len(ref), bad, missing))
    # how much of each pin's spread is shared with the pin that shares the least / the most with it
    spread = [e[1] - e[0] for e in elems]
    tot_sp = [sum(spread[i] for i in s["path"]) for s in sinks.values()]
    json.dump({"routed": a.routed, "bufg": bname, "net": netname.get(bit, ""), "elements": elems, "sinks": sinks,
               "skipped": dict(skipped), "unresolved": nt.unresolved},
              open(a.out, "w"))
    print("clock_crpr: %s net %s: %d clock pins, %d tree elements, per-pin intrinsic FAST spread %d..%d ps; "
          "skipped %s; unresolved %d; totals check: %s"
          % (bname, netname.get(bit, ""), len(sinks), len(elems), min(tot_sp), max(tot_sp), dict(skipped) or "none",
             nt.unresolved, ("%d mismatches" % bad) if a.arcs else "not run (no --arcs)"))
    return 2 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
