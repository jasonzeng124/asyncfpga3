#!/usr/bin/env python3
"""netpeek.py ROUTED_JSON CELL_SUBSTR... -- for each cell whose name contains a substring: type, INIT, X_ORIG_PORT map,
and each input pin's net driver (cell/port).  Read-only."""
import json, sys
j = json.load(open(sys.argv[1]))
mods = j["modules"]; top = [m for m in mods.values() if m.get("cells")][0] if len(mods) > 1 else list(mods.values())[0]
top = max(mods.values(), key=lambda m: len(m.get("cells", {})))
drv = {}
for cn, c in top["cells"].items():
    for p, bits in c["connections"].items():
        if c.get("port_directions", {}).get(p) == "output":
            for b in bits: drv[b] = (cn, p)
for sub in sys.argv[2:]:
    for cn, c in top["cells"].items():
        if sub not in cn: continue
        pa = c.get("parameters", {}); at = c.get("attributes", {})
        print("CELL", cn, c["type"], "INIT", pa.get("INIT", "")[-64:])
        print("   orig", {k: v for k, v in at.items() if k.startswith("X_ORIG_PORT")})
        for p, bits in sorted(c["connections"].items()):
            d = c.get("port_directions", {}).get(p)
            for b in bits:
                print("   %-4s %-6s net %-8s drv %s" % (p, d, b, drv.get(b, "?") if d == "input" else ""))
