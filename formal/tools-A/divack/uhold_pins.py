#!/usr/bin/env python3
"""uhold_pins.py ROUTED_JSON UNIT -- formal A105 Q6: where does the divider's acknowledge enter divack's LUT6_2 uhold?
Prints both halves' BELs, each half's physical A-pin per net (the cells' own ports after nextpnr's fixups), and, from
the acknowledge net's ROUTING attribute (the routed wires), every LUT input pin wire of that LUT slot the net reaches:
one physical pin means one wire `<tile>/<prefix>_<letter><n>` for that slot."""
import json, re, sys
j = json.load(open(sys.argv[1]))
unit = sys.argv[2]
m = j["modules"]
mod = [v for v in m.values() if v.get("attributes", {}).get("top")] or list(m.values())
cells, nets = mod[0]["cells"], mod[0]["netnames"]
bitname = {}
for n, d in nets.items():
    for b in d["bits"]:
        bitname.setdefault(b, n)
halves = {h: cells.get("bridge_i.udut.%s.uhold$%s" % (unit, h)) for h in ("LUT5", "LUT6")}
if not all(halves.values()):
    sys.exit("no LUT6_2 uhold halves for %s (old LUT2 uhold?): %s" % (unit, [c for c in cells if unit + ".uhold" in c]))
pins = {}
for h, c in halves.items():
    bel = c["attributes"].get("NEXTPNR_BEL")
    conn = {p: bitname.get(b[0], b[0]) for p, b in c["connections"].items() if b and re.match(r"^A[1-6]$", p)}
    pins[h] = conn
    print("%s.uhold$%s  %s  %s" % (unit, h, bel, " ".join("%s=%s" % (p, n.replace("bridge_i.udut.", "")) for p, n in sorted(conn.items()))))
b5, b6 = (halves[h]["attributes"].get("NEXTPNR_BEL", "") for h in ("LUT5", "LUT6"))
same = re.sub(r"[56]LUT$", "", b5) == re.sub(r"[56]LUT$", "", b6)
print("same slot:", same)
join_ack = [n for p, n in pins["LUT6"].items() if n.endswith("z_ack") or "ack" in n.split(".")[-1]]
# the acknowledge: the net on LUT6's pins that is not joined and not a constant
ack = [n for n in set(pins["LUT6"].values()) if not n.endswith(".joined") and "PACKER" not in n and not n.startswith("$")]
for n in ack:
    p5 = sorted(p for p, x in pins["LUT5"].items() if x == n)
    p6 = sorted(p for p, x in pins["LUT6"].items() if x == n)
    letter = re.search(r"/([A-D])[56]LUT$", b6).group(1)
    yy = re.search(r"Y(\d+)/", b6).group(1)
    r = nets[n]["attributes"].get("ROUTING", "")
    wires = set(w for w in r.split(";")[0::3] if w)
    hit = sorted(w for w in wires if re.match(r"^CLBL[LM]_[LR]_X\d+Y%s/CLBL[LM]_(?:L|LL|M)_%s[1-6]$" % (yy, letter), w))
    print("ack net %s: LUT5 pins %s, LUT6 pins %s; routed LUT-%s pin wires in row Y%s: %s"
          % (n.replace("bridge_i.udut.", ""), p5, p6, letter, yy, hit))
