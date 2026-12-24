#!/usr/bin/env python3
"""lost_arcs.py SAN_ROUTED.json SDF FASM_ROUTED.json -- the SDF CELL blocks fasm2net.py's rekey_sdf counts as "cell
arcs for a bel this netlist does not have" (same parse as rekey_sdf), each with its routed-JSON cell: type, bel, its
loads (cells reading its outputs) and whether fasm_equiv's dead_cells() calls it dead; plus the decoded netlist's
cells on the same site."""
import json, re, sys, os
sys.path.insert(0, os.path.join(os.environ.get("R", "."), "cells/gls/fid"))
sys.path.insert(0, os.path.join(os.environ.get("R", "."), "cells/gls"))
import fasm_equiv
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+(\(.*)$")
top = json.load(open(sys.argv[1]))["modules"]["top"]
cells = top["cells"]
bel = {cn: ("$VCC" if c["type"] == "PSEUDO_VCC" else "$GND" if c["type"] == "PSEUDO_GND" else c["attributes"].get("NEXTPNR_BEL", "")) for cn, c in cells.items()}
fj = json.load(open(sys.argv[3]))["modules"]["top"]["cells"]
blocks, cur = [], None
for line in open(sys.argv[2]):
    if RE_IC.search(line):
        continue
    m = RE_CT.search(line)
    if m:
        cur = [m.group(1), None, []]
        blocks.append(cur)
    m = RE_INST.search(line)
    if m and cur is not None:
        cur[1] = m.group(1).replace("\\", "")
        continue
    if cur is not None and ("IOPATH" in line or "SETUPHOLD" in line or "SETUP" in line or "HOLD" in line):
        cur[2].append(line.strip())
loads = fasm_equiv.json_loads(cells)
dead = fasm_equiv.dead_cells(cells, loads)
n = 0
for ct, inst, lines in blocks:
    if not inst or ct == "top":
        continue
    b = bel.get(inst)
    if b in fj:
        continue
    n += 1
    c = cells.get(inst)
    print("LOST: celltype %s instance %s" % (ct, inst))
    print("  arcs: %s" % " | ".join(lines[:6]))
    if c is None:
        print("  no routed-JSON cell of that name")
        continue
    print("  json type %s bel %s dead_cells=%s loads=%s" % (c["type"], b, inst in dead, sorted(loads[inst])[:8]))
    print("  params %s" % {k: v for k, v in c.get("parameters", {}).items()})
    print("  attrs %s" % {k: v for k, v in c.get("attributes", {}).items() if k in ("NEXTPNR_BEL", "X_ORIG_TYPE", "src")})
    print("  conns %s" % {p: (c["port_directions"].get(p), bl) for p, bl in c["connections"].items()})
    site = b.split("/")[0]
    print("  decoded cells on %s: %s" % (site, sorted(k for k in fj if k.split("/")[0] == site)))
    print("  json cells on %s: %s" % (site, sorted("%s=%s" % (bel[k], cells[k]["type"]) for k in cells if bel[k].split("/")[0] == site)))
print("lost blocks: %d of %d" % (n, len([x for x in blocks if x[1] and x[0] != "top"])))
