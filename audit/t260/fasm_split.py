#!/usr/bin/env python3
"""fasm_split.py ROUTED_JSON FASM [TILEGRID] -- audit T260: every bd_c2n_split pair in a routed design, checked against the
BITSTREAM's FASM with this file's own decode (not research's fasm_equiv / fasm2net).  Per pair <C>$LUT6 / <C>$LUT5:
  - both halves on one site, one LUT letter (xLUT6 / xLUT5), the same physical pin for each logical pin
  - h = the O5 net: read by exactly the two halves' h pin and nothing else; q = the O6 net: never by its own site's pins
  - the FASM's xLUT.INIT[63:0] of that site, evaluated on the physical pins (O6 = INIT[A6..A1], O5 = INIT[A5..A1]),
    with every constant pin at its net's value and every unconnected pin at BOTH values, gives on O6 AND on O5:
        rst = 1 -> 0;  a & ~b -> 1;  ~a & b -> 0;  else h          (bd_c2n: C(a, ~b), I0 = a, I1 = b, I2 = h, I3 = rst)
Prints a summary and every failing pair.  Exit 1 on any failure."""
import json, re, sys, itertools
J, F = sys.argv[1], sys.argv[2]
TG = sys.argv[3] if len(sys.argv) > 3 else "/home/afpga/dev2/lib/xray/prjxray-db/zynq7/xc7z010/tilegrid.json"
top = list(json.load(open(J))["modules"].values())[0]
cells, nets = top["cells"], top["netnames"]
const = {}
for nn, v in nets.items():
    for b in v["bits"]:
        if isinstance(b, int):
            if "VCC" in nn.upper(): const[b] = 1
            elif "GND" in nn.upper(): const[b] = 0
readers = {}
for cn, c in cells.items():
    for p, d in c.get("port_directions", {}).items():
        if d == "input":
            for b in c["connections"].get(p, []):
                readers.setdefault(b, []).append((cn, p))
# site -> (tile, SLICEx_X0/X1)
tg = json.load(open(TG))
site2 = {}
for tn, t in tg.items():
    ss = sorted([(int(re.search(r"X(\d+)Y", s).group(1)), s, ty) for s, ty in t.get("sites", {}).items() if s.startswith("SLICE_")])
    for k, (_, s, ty) in enumerate(ss):
        site2[s] = (tn, "%s_X%d" % (ty, k))
init = {}
for line in open(F):
    m = re.match(r"^(\S+)\.(SLICE[LM]_X[01])\.([A-D])LUT\.INIT\[63:0\]\s*=\s*64'b([01]{64})", line)
    if m:
        init[(m.group(1), m.group(2), m.group(3))] = int(m.group(4), 2)
    elif re.match(r"^\S+\.SLICE[LM]_X[01]\.[A-D]LUT\.INIT\[", line):
        print("UNPARSED INIT line:", line.strip()); sys.exit(2)
def want(a, b, h, rst):
    return 0 if rst else 1 if (a and not b) else 0 if (b and not a) else h
pairs = sorted({n[:-5] for n in cells if re.search(r"\.ctl\.u\.u\$LUT[56]$", n)})
ok, bad = 0, []
for C in pairs:
    c6, c5 = cells.get(C + "$LUT6"), cells.get(C + "$LUT5")
    if not c6 or not c5: bad.append((C, "half missing")); continue
    b6, b5 = c6["attributes"]["NEXTPNR_BEL"], c5["attributes"]["NEXTPNR_BEL"]
    s6, l6 = b6.split("/"); s5, l5 = b5.split("/")
    if s6 != s5 or l6 != l6[0] + "6LUT" or l5 != l6[0] + "5LUT": bad.append((C, "bels", b6, b5)); continue
    orig = lambda c: {c["attributes"][k]: k[len("X_ORIG_PORT_"):] for k in c["attributes"] if k.startswith("X_ORIG_PORT_A")}
    o6, o5 = orig(c6), orig(c5)
    if o6 != o5: bad.append((C, "pin maps differ", o6, o5)); continue
    pin_of = o6                                    # logical I0.. -> physical A..
    q = c6["connections"]["O6"][0]; h = c5["connections"]["O5"][0]
    hr = sorted(readers.get(h, [])); want_hr = sorted([(C + "$LUT6", pin_of["I2"]), (C + "$LUT5", pin_of["I2"])])
    if hr != want_hr: bad.append((C, "h readers", hr)); continue
    if any(r[0] in (C + "$LUT6", C + "$LUT5") for r in readers.get(q, [])): bad.append((C, "q read by own site")); continue
    for L in ("I0", "I1", "I3"):
        if c6["connections"][pin_of[L]] != c5["connections"][pin_of[L]]: bad.append((C, "net differs", L))
    tile, sx = site2[s6]; key = (tile, sx, l6[0])
    if key not in init: bad.append((C, "no INIT in FASM", key)); continue
    INIT = init[key]
    phys = {}                                      # physical pin -> fixed value or None (free)
    for k in range(1, 7):
        p = "A%d" % k; con = c6["connections"].get(p)
        logical = [L for L, pp in pin_of.items() if pp == p]
        if logical and logical[0] in ("I0", "I1", "I2", "I3"): continue
        if con and con[0] in const: phys[p] = const[con[0]]
        elif con and isinstance(con[0], str): phys[p] = int(con[0])
        else: phys[p] = None                       # unconnected / not a known constant: both values
    free = [p for p, v in phys.items() if v is None]
    good = True
    for a, b, hv, rst in itertools.product((0, 1), repeat=4):
        for fv in itertools.product((0, 1), repeat=len(free)):
            val = {pin_of["I0"]: a, pin_of["I1"]: b, pin_of["I2"]: hv, pin_of["I3"]: rst}
            val.update({p: v for p, v in phys.items() if v is not None}); val.update(dict(zip(free, fv)))
            i6 = sum(val.get("A%d" % k, 0) << (k - 1) for k in range(1, 7)); i5 = i6 & 31
            if ((INIT >> i6) & 1) != want(a, b, hv, rst) or ((INIT >> i5) & 1) != want(a, b, hv, rst):
                good = False
    if good: ok += 1
    else: bad.append((C, "function", key, hex(INIT), pin_of, phys))
print("pairs %d ok %d bad %d (FASM LUT INITs parsed %d)" % (len(pairs), ok, len(bad), len(init)))
for b in bad[:20]: print("BAD", b)
sys.exit(1 if bad or not pairs else 0)
