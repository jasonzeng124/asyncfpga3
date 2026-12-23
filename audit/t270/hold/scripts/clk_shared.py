#!/usr/bin/env python3
"""clk_shared.py ROUTED_JSON PIN_A PIN_B -- the BUFG->pin clock paths of two clock pins ('cell/port'), by pip name,
with prjxray 4-tuples (ps), and the shared part's spread at each corner (what common-path removal returns)."""
import collections, json, sys
sys.path.insert(0, "/tmp/bot/t270/hold/wt1/cells/gls/fid")
import xray_delay as xd  # noqa: E402
top = json.load(open(sys.argv[1]))["modules"]["top"]
cells = top["cells"]
routes = {nn["bits"][0]: nn["attributes"]["ROUTING"] for nn in top["netnames"].values()
          if nn["bits"] and nn.get("attributes", {}).get("ROUTING")}
bname = [n for n, c in cells.items() if c["type"] == "BUFGCTRL"][0]
bit = cells[bname]["connections"]["O"][0]
xdb = xd.XrayDb(); xd.CELLARCS = xd.CellArcs(xdb); xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
par = xd.parse_routing(routes[bit])
nt = xd.NetTiming(xdb, par, None, collections.Counter())
def path(k):
    cn, port = k.rsplit("/", 1)
    w = xd.sink_wire(cells[cn], port, nt.par, nt.children)
    a = nt.arrive[w]
    return a[0].get_delays()
pa, pb = path(sys.argv[2]), path(sys.argv[3])
sh = []
for x, y in zip(pa, pb):
    if x is not y:
        break
    sh.append(x)
d = [xd.d4(e.get_intrinsic_delays()) for e in sh]
print("shared %d of %d / %d elements" % (len(sh), len(pa), len(pb)))
print("shared spread: FAST %.0f ps, SLOW %.0f ps" % (1e3 * sum(v[1] - v[0] for v in d), 1e3 * sum(v[3] - v[2] for v in d)))
for nm, p in (("A", pa), ("B", pb)):
    dd = [xd.d4(e.get_intrinsic_delays()) for e in p]
    print("%s leg spread: FAST %.0f ps, SLOW %.0f ps" % (nm, 1e3 * sum(v[1] - v[0] for v in dd), 1e3 * sum(v[3] - v[2] for v in dd)))
