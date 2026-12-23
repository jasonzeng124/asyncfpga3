#!/usr/bin/env python3
"""out0_drivers.py ROUTED_JSON -- auditor c4: the cells driving o_data_pl[*] and core_o_req / o_req_pl in a routed JSON,
and the sinks of those nets (which bench flops / LUTs read them)."""
import json, sys, collections
m = list(json.load(open(sys.argv[1]))["modules"].values())[0]
nets, cells = m["netnames"], m["cells"]
drv, sinks = {}, collections.defaultdict(list)
for n, c in cells.items():
    for p, d in c.get("port_directions", {}).items():
        for b in c["connections"].get(p, []):
            if not isinstance(b, int): continue
            if d == "output": drv[b] = (n, p, c["type"])
            else: sinks[b].append((n, p, c["type"]))
def show(name):
    if name not in nets: print("  no net", name); return
    b = nets[name]["bits"][0]
    d = drv.get(b)
    other = [k for k, v in nets.items() if v["bits"] and v["bits"][0] == b and k != name][:4]
    print("%-28s driver %s  | aliases %s" % (name, d, other))
    for s in sinks[b][:8]: print("      sink", s)
for nm in ["core_o_req", "bridge_i.o_req_pl"] + ["bridge_i.o_data_pl[%d]" % i for i in (0, 1, 31)]:
    show(nm)
