#!/usr/bin/env python3
"""mk_case.py ROUTED_JSON NEXTPNR_SDF LUT_SUBSTR CARRY4_SUBSTR OUTDIR -- extract a two-cell case from a real route:
one x5LUT whose O5 drives a CARRY4's DI0 (the CY0 mux from O5) and that CARRY4, with nextpnr's SDF blocks for both
cells and the ONE INTERCONNECT O5 -> DI0.  No net reaches the CARRY4's S / CIN / CYINIT in the case, so the only
path LUT/A* -> CARRY4/CO* is through DI0.  Also writes a variant whose DI0 net's route takes the CY0 mux from the AX
bypass pin (ROUTING rewritten: SITEPIP/<site>/ACY0/AX) and one with no CY0 pip in the route (source unknown).
Writes OUTDIR/case_o5_routed.json, case_x_routed.json, case_unk_routed.json, case.sdf, case.txt."""
import json, re, sys, os
rj, sdf, lsub, csub, od = sys.argv[1:6]
os.makedirs(od, exist_ok=True)
d = json.load(open(rj)); top = d["modules"]["top"]; cells = top["cells"]
g = [k for k in cells if lsub in k and cells[k]["type"] == "SLICE_LUTX"]; c4 = [k for k in cells if csub in k and cells[k]["type"] == "CARRY4"]
assert len(g) == 1 and len(c4) == 1, (g, c4)
g, c4 = g[0], c4[0]
assert cells[g]["connections"]["O5"] == cells[c4]["connections"]["DI0"], "the LUT's O5 is not the CARRY4's DI0"
keep = {g: cells[g], c4: cells[c4]}
bits = {b for c in keep.values() for v in c["connections"].values() for b in v if isinstance(b, int)}
nets = {n: v for n, v in top["netnames"].items() if v["bits"] and v["bits"][0] in bits}
dibits = {cells[c4]["connections"][p][0] for p in ("DI0", "DI1", "DI2", "DI3") if cells[c4]["connections"].get(p)}
nets = {n: (v if v["bits"][0] in dibits else dict(v, attributes={})) for n, v in nets.items()}   # only DI nets keep a route
def esc(s):
    return re.sub(r'([$\[\]:\\])', r'\\\1', s)
lines = open(sdf).read().split("\n")
def block(inst):
    e = "(INSTANCE %s)" % esc(inst)
    i = [k for k, l in enumerate(lines) if l.strip() == e]
    assert len(i) == 1, (inst, len(i))
    a = i[0] - 2; b = a
    depth = 0
    while True:
        depth += lines[b].count("(") - lines[b].count(")")
        b += 1
        if depth <= 0: break
    return lines[a:b]
ic = [l for l in lines if "(INTERCONNECT" in l and l.split()[1] == esc(g) + "/O5" and l.split()[2] == esc(c4) + "/DI0"]
assert len(ic) == 1, ic
out = lines[:7] + ['  (CELL', '    (CELLTYPE "top")', '    (INSTANCE )', '    (DELAY', '      (ABSOLUTE', ic[0], '      )', '    )', '    )']
out += block(c4) + block(g) + [")"]
open(os.path.join(od, "case.sdf"), "w").write("\n".join(out) + "\n")
site = cells[c4]["attributes"]["NEXTPNR_BEL"].split("/")[0]
di0 = cells[c4]["connections"]["DI0"][0]
dn = [n for n, v in nets.items() if v["bits"][0] == di0][0]
r0 = nets[dn]["attributes"]["ROUTING"]
assert "SITEPIP/%s/ACY0/A5LUT_O5" % site in r0, r0
for tag, r in (("o5", r0), ("x", r0.replace("SITEPIP/%s/ACY0/A5LUT_O5" % site, "SITEPIP/%s/ACY0/AX" % site)),
               ("unk", r0.replace("SITEWIRE/%s/ACY0_OUT;SITEPIP/%s/ACY0/A5LUT_O5;1;" % (site, site), ""))):
    nn = json.loads(json.dumps(nets)); nn[dn]["attributes"]["ROUTING"] = r
    m = {"creator": d.get("creator", ""), "modules": {"top": {"settings": {}, "attributes": {}, "ports": {}, "cells": keep, "netnames": nn}}}
    json.dump(m, open(os.path.join(od, "case_%s_routed.json" % tag), "w"), indent=1)
open(os.path.join(od, "case.txt"), "w").write("lut %s\ncarry4 %s\nsite %s\nlut_in %s\nsdf_lines %d\nfrom %s\n" % (
    g, c4, site, [p for p in cells[g]["connections"] if p.startswith("A") and cells[g]["connections"][p]], len(out), rj))
print("case: %s -> %s at %s; %d SDF lines; nets %d" % (g, c4, site, len(out), len(nets)))
