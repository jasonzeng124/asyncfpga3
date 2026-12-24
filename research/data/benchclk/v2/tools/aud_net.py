"""aud_net.py -- auditor's own parser of gen.py's netlist_baked.v (one instance per line:
TYPE #(params) NAME (.PIN(net), ...);).  Output ports by type; everything else is an input."""
import re
OUTP = {"SLICE_LUTX": {"O5", "O6"}, "SELMUX2_1": {"OUT"}, "SLICE_FFX": {"Q"}, "SLICE_LATX": {"Q"},
        "CARRY4": {"O0", "O1", "O2", "O3", "CO0", "CO1", "CO2", "CO3"}, "ICBUF": {"O"}, "BUFGCTRL": {"O"},
        "PSEUDO_GND": {"Y"}, "PSEUDO_VCC": {"Y"}}
RX = re.compile(r"^\s*(\w+)\s*(?:#\((.*?)\))?\s+(\w+)\s*\((.*)\);\s*$")
class Cell:
    __slots__ = ("typ", "name", "par", "pins", "line")
def parse(path):
    cells = []
    for line in open(path):
        s = line.strip()
        if not s or s.startswith(("//", "wire", "module", "endmodule", "`", "assign", "reg", "localparam")):
            continue
        m = RX.match(line)
        if not m or not m.group(4).strip().startswith("."):
            continue
        c = Cell(); c.typ, ps, c.name, body = m.group(1), m.group(2) or "", m.group(3), m.group(4)
        c.par = dict(re.findall(r"\.(\w+)\(([^()]*)\)", ps))
        c.pins = dict(re.findall(r"\.(\w+)\(\s*([^()]*?)\s*\)", body)); c.line = line
        cells.append(c)
    return cells
def outs(c):
    o = OUTP.get(c.typ)
    if o is not None:
        return {p: n for p, n in c.pins.items() if p in o}
    return {p: n for p, n in c.pins.items() if re.fullmatch(r"n\d+", n)}   # PS7 / RAMB / DSP / IOB: n-nets are driven
def ins(c):
    o = outs(c)
    return {p: n for p, n in c.pins.items() if p not in o}
