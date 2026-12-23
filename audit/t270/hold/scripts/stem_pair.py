#!/usr/bin/env python3
"""stem_pair.py ROUTED_JSON DRIVER_CELL SINK_A SINK_B... -- shared part of the driver's O6 net between SINK_A and each
SINK_B ('cell/port'), its elements with prjxray 4-tuples (ps), and the shared spread at each corner."""
import collections, json, sys
sys.path.insert(0, "/tmp/bot/t270/hold/wt1/cells/gls/fid")
import xray_delay as xd  # noqa: E402
routed, drv, sa = sys.argv[1:4]
top = json.load(open(routed))["modules"]["top"]
cells = top["cells"]
bit = cells[drv]["connections"]["O6"][0]
r = [nn["attributes"]["ROUTING"] for nn in top["netnames"].values() if nn["bits"] and nn["bits"][0] == bit
     and nn.get("attributes", {}).get("ROUTING")][0]
xdb = xd.XrayDb(); xd.CELLARCS = xd.CellArcs(xdb); xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
par = xd.parse_routing(r)
nt = xd.NetTiming(xdb, par, None, collections.Counter())
def path(k):
    cn, port = k.rsplit("/", 1)
    w = xd.sink_wire(cells[cn], port, nt.par, nt.children)
    a = nt.arrive[w]
    tot, rc, _, _, _ = nt.delay_to(w)
    return a[0].get_delays(), tot, rc
pa, ta, rca = path(sa)
print("A %s: arc FAST_MIN..SLOW_MAX %.0f..%.0f ps" % (sa, 1e3 * (ta[0] + rca), 1e3 * (ta[3] + rca)))
for sb in sys.argv[4:]:
    pb, tb, rcb = path(sb)
    sh = []
    for x, y in zip(pa, pb):
        if x is not y:
            break
        sh.append(x)
    d = [xd.d4(e.get_intrinsic_delays()) for e in sh]
    s = sum(v[3] - v[2] for v in d); f = sum(v[1] - v[0] for v in d)
    print("B %s: arc %.0f..%.0f ps; shared %d of %d/%d elements: %s; shared spread slow %.0f ps, fast %.0f ps" % (
        sb, 1e3 * (tb[0] + rcb), 1e3 * (tb[3] + rcb), len(sh), len(pa), len(pb),
        " ".join("%s(%s)" % (type(e).__name__, ",".join("%.0f" % (1e3 * x) for x in v)) for e, v in zip(sh, d)),
        1e3 * s, 1e3 * f))
