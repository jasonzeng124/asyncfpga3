#!/usr/bin/env python3
"""area.py ROUTED_JSON [ROUTED_JSON ...] -- LUT count of the collatz kernel (bridge_i.udut) by role, from a routed
nextpnr-xilinx JSON, for the two-phase vs four-phase area comparison (research/data/twophase/README.md).

Counts SLICE_LUTX cells (one per LUT output: a fractured LUT6_2 is two cells on one LUT6 site) and LUT6 sites (distinct
SLICE / letter pairs from the placed bel).  Roles, by instance path under bridge_i.udut:
  delay    uloop.udly                 the one matched delay (as built: an overbuilt chain counts every element)
  ring     ulink_a/b/c minus .lat, uloop's arbiter / uor (four-phase), umerge, ucond_br0 (two-phase: the merge, steer,
           Mousetrap ctl incl. uen / uq; four-phase: C-elements, ack lines, rdly pads, arbiter, steer)
  storage  ulink_a/b/c .lat            the data latches
  logic    uloop minus the above       header mux, step, exit test
  call     ufork0, ujoin0, ulink_e, ux42, ux24, anything else
"""
import collections, json, re, sys

ROLES = ("ring", "delay", "storage", "logic", "call")


def role(path):
    p = path[len("bridge_i.udut."):]
    if p.startswith("uloop.udly"):
        return "delay"
    if p.startswith("uloop.uarb") or p.startswith("uloop.uor"):
        return "ring"
    if p.startswith("uloop."):
        return "logic"
    m = re.match(r"ulink_[abc]\.(\w+)", p)
    if m:
        return "storage" if m.group(1) == "lat" else "ring"
    if p.startswith("umerge") or p.startswith("ucond_br0"):
        return "ring"
    return "call"


def count(fn):
    j = json.load(open(fn))
    top = next(iter(j["modules"].values()))
    cells, sites = collections.Counter(), collections.defaultdict(set)
    for n, c in top["cells"].items():
        if not n.startswith("bridge_i.udut.") or c["type"] != "SLICE_LUTX":
            continue
        r = role(n)
        cells[r] += 1
        bel = c.get("attributes", {}).get("NEXTPNR_BEL", "")
        m = re.match(r"(SLICE_X\d+Y\d+)/([A-D])[56]LUT", bel)
        sites[r].add(m.groups() if m else (n, ""))
    return cells, {r: len(s) for r, s in sites.items()}


print("%-48s %s" % ("route", "  ".join("%9s" % r for r in ROLES + ("total",))))
for fn in sys.argv[1:]:
    c, s = count(fn)
    row = ["%4d/%-4d" % (c[r], s.get(r, 0)) for r in ROLES]
    row.append("%4d/%-4d" % (sum(c.values()), sum(s.values())))
    print("%-48s %s" % (fn.split("/hw/")[-1].split("/")[0], "  ".join("%9s" % x for x in row)))
print("(each cell: SLICE_LUTX cells / LUT6 sites; a fractured LUT6_2 is 2 cells on 1 site)")
