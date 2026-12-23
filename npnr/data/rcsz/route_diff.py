#!/usr/bin/env python3
"""route_diff.py SIZER_DIR -- per round r >= 2: nets whose ROUTING attribute (the route as net->wires lists it, the
order the C++ cache keys on) differs from round r-1's, or that are new; of those, how many have the same set of
(wire, pip) pairs in another order.  The C++ cache rebuilds exactly the nets with a differing (or new) route that a
round's INTERCONNECT arcs use (routed, not $PACKER_*): a cross-check of its 'rebuilt' counts."""
import json, os, re, sys

def routes(fn):
    j = json.load(open(fn))
    m = next(iter(j["modules"].values()))
    out = {}
    for n, v in m["netnames"].items():
        r = v.get("attributes", {}).get("ROUTING", "")
        if r:
            out[n] = r
    return out

d = sys.argv[1]
rs = sorted(int(x[1:]) for x in os.listdir(d) if re.fullmatch(r"r\d+", x))
prev = None
for r in rs:
    cur = routes(os.path.join(d, f"r{r}", "routed.json"))
    if prev is not None:
        ch = [n for n, v in cur.items() if not n.startswith("$PACKER_") and prev.get(n) != v]
        new = sum(1 for n in ch if n not in prev)
        reord = 0
        for n in ch:
            if n in prev:
                a = prev[n].split(";"); b = cur[n].split(";")
                pa = set(zip(a[0::3], a[1::3])); pb = set(zip(b[0::3], b[1::3]))
                reord += pa == pb
        print(f"round {r}: routed nets {sum(1 for n in cur if not n.startswith('$PACKER_'))}, route differs or new "
              f"{len(ch)} (new {new}, same pairs in another order {reord}, changed {len(ch) - new - reord})")
    prev = cur
