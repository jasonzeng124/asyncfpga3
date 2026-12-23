#!/usr/bin/env python3
"""ffclass.py ROUTED_JSON FASM [CELL ...] -- the input class of slice flops (my classifier, same rules as hold_mine.py):
BEL from nextpnr's routed json, the slice's xFFMUX / x5FFMUX value from the fasm, nextpnr's site pip on the D net, the
D net's driver. LUT = O6/O5/IN_A, bypass = AX..DX/IN_B, carry = XOR/CY, F7F8. No CELL: every SLICE_FFX."""
import collections, json, os, re, sys
rj = json.load(open(sys.argv[1])); top = rj["modules"]["top"]; cells = top["cells"]
tg = json.load(open(os.path.join(os.environ["XRAY_DB"], "xc7z010", "tilegrid.json")))
site2 = {}
for tile, tv in tg.items():
    ss = sorted([s for s, ty in tv.get("sites", {}).items() if ty in ("SLICEL", "SLICEM")],
                key=lambda s: int(re.match(r"SLICE_X(\d+)Y", s).group(1)))
    for i, s in enumerate(ss):
        site2[s] = (tile, "%s_X%d" % (tv["sites"][s], i), tv["sites"][s])
feats = collections.defaultdict(set)
for line in open(sys.argv[2]):
    f = line.strip().split(" ")[0].split("[")[0].split(".")
    if len(f) >= 4 and "FFMUX" in f[2]:
        feats[(f[0], f[1], f[2])].add(f[3])
bit2net, drivers = {}, {}
for nm, v in top["netnames"].items():
    for b in v["bits"]:
        if isinstance(b, int):
            bit2net.setdefault(b, (nm, v.get("attributes", {}).get("ROUTING", "")))
for cn, c in cells.items():
    for p, bits in c["connections"].items():
        if c["port_directions"].get(p) == "output":
            for b in bits:
                drivers[b] = (cn, p)
want = sys.argv[3:] or [n for n, c in cells.items() if c["type"] == "SLICE_FFX"]
for inst in want:
    c = cells[inst]; bel = c["attributes"]["NEXTPNR_BEL"]; site, b = bel.split("/")
    tile, sx, sty = site2[site]
    mux = ("%s5FFMUX" if b.endswith("5FF") else "%sFFMUX") % b[0]
    fm = feats.get((tile, sx, mux), set())
    d = c["connections"]["D"][0]; net, routing = bit2net.get(d, ("?", ""))
    sp = ",".join("%s/%s" % x for x in re.findall(r"SITEPIP/%s/(%s)/(\w+)" % (re.escape(site), mux), routing)) or "-"
    drv = drivers.get(d)
    cls = ("LUT" if fm & {"O6", "O5", "IN_A"} else "bypass" if fm & {"AX", "BX", "CX", "DX", "IN_B"} else
           "carry" if fm & {"XOR", "CY"} else "F7F8" if fm & {"F7", "F8"} else "unknown")
    print("%s\t%s\t%s.%s.%s=%s\tsitepip %s\tdriver %s\t%s" % (inst, bel, tile, sx, mux, ",".join(sorted(fm)) or "(none)", sp,
          "%s/%s@%s" % (drv[0], drv[1], cells[drv[0]]["attributes"].get("NEXTPNR_BEL", "?")) if drv else "-", cls))
