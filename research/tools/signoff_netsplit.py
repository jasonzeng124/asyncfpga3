#!/usr/bin/env python3
"""signoff_netsplit.py ROUTED_JSON CANDS_JSON OUT_JSON -- exact CRPR inside a net, for research/tools/signoff_audit.py
(PROGRAM 2026-12-23 CRPR note, audit Q17; helper sta's research/tools/static/clock_crpr.py, generalised from the clock
net to any net).

prjxray gives one SDF arc per net SINK (source pin -> sink pin), so two legs that leave one output pin on different
sinks share the net's trunk, and the SDF cannot say how much. xray_delay.py's own NetTiming (imported unchanged: same
database, same RC tree, same per-sink sum) can: per sink, the list of the tree's elements from the driver to that pin
(prjxray Inpin.get_delays(): buffered / pass-transistor pips, the RC wires between them, the sink pin). Two sinks
share the common prefix of their lists (the same physical element: identity in the tree). Credit of the pair at a
corner = sum over the shared elements of (intrinsic MAX - intrinsic MIN) at that corner (SLOW: SLOW_MAX - SLOW_MIN,
FAST: FAST_MAX - FAST_MIN); an element's RC part is one number in every column (one R, one C), so it cancels.

CANDS_JSON: [[driver_pin, sink_a, sink_b], ...] (SDF pin names: cell/port). OUT_JSON: {"driver|a|b": {"slow": ps,
"fast": ps, "shared": n, "of": [len_a, len_b], "note": ...}}. A pair that cannot be resolved (no ROUTING, a pin not in
the JSON, a sink wire with no element list) gets credit 0 and the reason (the pessimistic split)."""
import collections, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "cells", "gls", "fid"))
import xray_delay as xd  # noqa: E402


def main():
    routed, cands_p, out_p = sys.argv[1:4]
    cands = json.load(open(cands_p))
    xdb = xd.XrayDb()
    xd.CELLARCS = xd.CellArcs(xdb)
    xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
    top = json.load(open(routed))["modules"]["top"]
    cells = top["cells"]
    routes = {}
    for name, nn in top["netnames"].items():
        r = nn.get("attributes", {}).get("ROUTING")
        if r and nn["bits"]:
            routes.setdefault(nn["bits"][0], r)
    nets = {}
    stats = collections.Counter()
    out = {}

    def split(pin):
        """SDF pin -> (routed-JSON cell, port). tighten folds a bd_c2n_split pair (cells/rtl/bd_ce.v: X$LUT6 + X$LUT5
        in one LUT6_2) into X; its O6 is X$LUT6's, an input pin is the site pin both halves share."""
        c, _, p = pin.rpartition("/")
        if c not in cells:
            for suf in (("$LUT5",) if p == "O5" else ("$LUT6", "$LUT5")):
                if c + suf in cells and p in cells[c + suf]["connections"]:
                    return c + suf, p
        return c, p

    for drv, a, b in cands:
        key = "%s|%s|%s" % (drv, a, b)
        dc, dp = split(drv)
        c = cells.get(dc)
        if c is None or dp not in c["connections"]:
            out[key] = {"slow": 0, "fast": 0, "shared": 0, "note": "driver not in the routed JSON"}
            continue
        bit = c["connections"][dp][0]
        if bit not in routes:
            out[key] = {"slow": 0, "fast": 0, "shared": 0, "note": "net has no ROUTING"}
            continue
        if bit not in nets:
            nets[bit] = xd.NetTiming(xdb, xd.parse_routing(routes[bit]), None, stats)
        nt = nets[bit]
        lists = []
        for s in (a, b):
            sc, sp = split(s)
            cs = cells.get(sc)
            if cs is None or bit not in cs["connections"].get(sp, []):
                alt = [sc + x for x in ("$LUT6", "$LUT5") if sc + x in cells
                       and bit in cells[sc + x]["connections"].get(sp, [])]
                if not alt:
                    lists.append(None)
                    continue
                sc, cs = alt[0], cells[alt[0]]
            w = xd.sink_wire(cs, sp, nt.par, nt.children)
            arr = nt.arrive.get(w) if w is not None else None
            if arr is None or arr[0] in (None, "tile"):
                lists.append(None)
                continue
            lists.append(list(arr[0].get_delays()))
        if None in lists:
            out[key] = {"slow": 0, "fast": 0, "shared": 0, "note": "a sink's element list not found"}
            continue
        n = 0
        for x, y in zip(*lists):
            if x is not y:
                break
            n += 1
        sl = fa = 0
        for e in lists[0][:n]:
            i4 = xd.d4(e.get_intrinsic_delays())
            sl += i4[3] - i4[2]
            fa += i4[1] - i4[0]
        out[key] = {"slow": xd.ps(sl), "fast": xd.ps(fa), "shared": n, "of": [len(lists[0]), len(lists[1])],
                    "note": "exact (the net's RC tree)"}
    json.dump(out, open(out_p, "w"), indent=0)
    print("signoff_netsplit: %d pair(s), %d net(s); credit > 0 on %d; unresolved %d"
          % (len(cands), len(nets), sum(1 for v in out.values() if v["slow"] > 0 or v["fast"] > 0),
             sum(1 for v in out.values() if not v["note"].startswith("exact"))))
    return 0


if __name__ == "__main__":
    sys.exit(main())
