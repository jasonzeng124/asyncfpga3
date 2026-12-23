#!/usr/bin/env python3
"""dead_vs_fasm.py TREE ROUTED_JSON FASM TILEGRID [--broken]: check ceret_dead.patch's dead_lut_arcs() against the BITSTREAM.
For every arc the patch cuts (cell, physical pin Aj, output O5/O6), read the cell's LUT from the FASM (the physical 64-bit
INIT at the cell's NEXTPNR_BEL, indexed by physical A6..A1) and test whether the output really does not depend on Aj:
O6: INIT[a] == INIT[a ^ bit] for all 64 addresses (A6 as routed: if A6 is tied to a constant only that half is checked);
O5: INIT[0:32] indexed A5..A1.  Prints counts: cut arcs CONFIRMED dead in the bits, LIVE in the bits (a wrong cut), and
not checkable; plus how many bit-dead arcs the patch leaves uncut (missed, i.e. conservative).
--broken: NEG -- replace the patch's X_ORIG_PORT mapping by the identity (logical Ik -> A(k+1)), to show LIVE cuts are seen."""
import sys, json, re, collections
tree, rj, fasm, tg = sys.argv[1:5]
broken = "--broken" in sys.argv
sys.path.insert(0, tree + "/research/tools")
import ce_return
cells = json.load(open(rj))["modules"]["top"]["cells"]
if broken:
    for c in cells.values():
        a = c.get("attributes", {})
        for k in range(1, 7):
            a.pop("X_ORIG_PORT_A%d" % k, None)
        for k in range(6):
            a["X_ORIG_PORT_A%d" % (k + 1)] = "I%d" % k
dead = ce_return.dead_lut_arcs(cells)
# site -> fasm prefix
grid = json.load(open(tg))
pref = {}
for tile, t in grid.items():
    ss = [s for s in t.get("sites", {}) if s.startswith("SLICE_")]
    ss.sort(key=lambda s: int(re.match(r"SLICE_X(\d+)Y", s).group(1)))
    for i, s in enumerate(ss):
        pref[s] = "%s.%s_X%d" % (tile, t["sites"][s], i)
init = {}
for ln in open(fasm):
    m = re.match(r"(\S+)\.([A-D])LUT\.INIT\[63:0\]\s*=\s*64'b([01]{64})", ln)
    if m:
        init[(m.group(1), m.group(2))] = m.group(3)
    else:
        m = re.match(r"(\S+)\.([A-D])LUT\.INIT\[(\d+)\]$", ln.strip())
        if m:   # single-bit form
            k = (m.group(1), m.group(2)); s = list(init.get(k, "0" * 64)); s[63 - int(m.group(3))] = "1"; init[k] = "".join(s)
def phys_init(cell):
    bel = cells[cell].get("attributes", {}).get("NEXTPNR_BEL", "")
    m = re.match(r"(SLICE_X\d+Y\d+)/([A-D])([56])LUT", bel)
    if not m or m.group(1) not in pref: return None, None
    return init.get((pref[m.group(1)], m.group(2)), "0" * 64), m.group(3)
drv = {}
for cn, c in cells.items():
    for p, bl in c["connections"].items():
        if bl and c.get("port_directions", {}).get(p) == "output": drv[bl[0]] = c["type"]
def a6_const(cell):            # A6 tied to VCC/GND (a fractured LUT6_2 site: A6 = 1) -> only that half reaches O6
    bl = cells[cell]["connections"].get("A6")
    if not bl: return None
    if bl[0] in ("1", 1): return 1
    if bl[0] in ("0", 0): return 0
    t = drv.get(bl[0], "")
    return 1 if "VCC" in t else 0 if "GND" in t else None
def depends(bits, j, out, cell=None):     # bits: MSB-first 64-char; j: physical pin 1..6
    b = lambda a: bits[63 - a]
    a6 = a6_const(cell) if cell else None
    rng = range(32) if out == "O5" else range(32, 64) if a6 == 1 else range(32) if a6 == 0 else range(64)
    if out == "O5" and j == 6: return False
    return any(b(a) != b(a ^ (1 << (j - 1))) for a in rng)
st = collections.Counter(); live = []
for cell, pin, o in sorted(dead):
    bits, h = phys_init(cell)
    if bits is None: st["uncheckable"] += 1; continue
    j = int(pin[1:])
    if depends(bits, j, o, cell): st["LIVE"] += 1; live.append((cell, pin, o))
    else: st["confirmed_dead"] += 1
# missed: bit-dead (pin connected to a non-constant net) arcs the patch keeps
missed = 0; nlut = 0
for cell, c in cells.items():
    if not c.get("attributes", {}).get("NEXTPNR_BEL", "").endswith("LUT"): continue
    bits, h = phys_init(cell)
    if bits is None: continue
    nlut += 1
    outs = [p for p in c["connections"] if p in ("O5", "O6")]
    for p in c["connections"]:
        if re.match(r"A[1-6]$", p):
            for o in outs:
                if not depends(bits, int(p[1:]), o, cell) and (cell, p, o) not in dead: missed += 1
print("dead_vs_fasm%s: %d cut arcs: %s; LUT cells checked %d; bit-dead arcs NOT cut by the patch: %d" % (
    " (BROKEN mapping NEG)" if broken else "", len(dead), dict(st), nlut, missed))
for x in live[:10]: print("  LIVE cut:", x)
