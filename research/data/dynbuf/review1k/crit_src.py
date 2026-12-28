#!/usr/bin/env python3
"""crit_src.py STA_TXT ROUTED_JSON -- weekly review 2026-12-24 1k (i): which source each cell of dyn_sta.py's critical
path comes from: the wrapper (dynsil_top.v: wrap38.py's RAMB18 memories, start / done / argument registers, PS7) or the
kernel (the Dynamatic export under v/). Reads the path lines of STA_TXT ("delay arrival kind inst/pin [TYPE]") and each
cell's "src" attribute in nextpnr's routed JSON (yosys keeps it through synth_xilinx -flatten; an ABC LUT carries the
srcs of the logic it absorbed, '|'-joined). Prints one line per path element: kind, cell, type, origin, src files.
origin = wrapper / kernel / both / none (no RTL src): from the cell's own src, yosys's techmap files left out; a cell with
none left (ABC's LUTs) is classified by the src of the named net on the pin the path element names ("pin": the input
pin a "net" element arrives at, the output pin of a "cell" element), not by the LUT's side inputs. dyn_sta.py prints only
the tail of a long instance name; such a cell is resolved by suffix and connectivity (its pin on the previous element's
output net; marked "~"); NOT-IN-JSON if that is not unique."""
import json
import re
import sys


def srcfiles(src):
    """the RTL files of a src attribute, yosys's own techmap / cell library files left out (ff_map.v, lut_map.v, ...)"""
    fs = {x.split(":")[0].rsplit("/", 1)[-1] for x in src.split("|") if x}
    return {f for f in fs if not (f.endswith("_map.v") or f in ("cells_sim.v", "cells_xtra.v", "abc9_model.v"))}


def origin(files):
    w = "dynsil_top.v" in files
    k = any(f != "dynsil_top.v" for f in files)
    return "both" if w and k else "wrapper" if w else "kernel" if k else "none"

sta, rj = sys.argv[1:3]
cells = {}
bitnets = {}   # net bit -> src files of the named nets carrying it (yosys keeps the RTL wires' src on netnames)
for m in json.load(open(rj))["modules"].values():
    for n, c in m.get("cells", {}).items():
        cells[n] = c
    for n, nn in m.get("netnames", {}).items():
        fs = srcfiles(nn.get("attributes", {}).get("src", ""))
        for b in nn.get("bits", []):
            bitnets.setdefault(b, set()).update(fs)
PL = re.compile(r"^\s+(-?\d+\.\d+)\s+(-?\d+\.\d+)\s+(clk->Q|net|cell|setup)\s+(\S+)\s+\[(\S+)\]")
summary = []
prev_out, last_cell, last_inst = set(), None, None
for l in open(sta):
    m = PL.match(l)
    if not m:
        continue
    kind, ref, typ = m.group(3), m.group(4), m.group(5)
    k = len(ref) - 1
    while k >= 0 and not (ref[k] == "/" and ref[k - 1] != "\\"):
        k -= 1
    inst = ref[:k].replace("\\", "")
    pin = ref[k + 1:].replace("\\", "")
    c = cells.get(inst) or cells.get("$auto" + inst)   # the SDF writes yosys's "$auto$alumacc..." as "$alumacc..."
    how0 = ""
    if c is None and kind in ("net", "cell"):
        # dyn_sta prints only the tail of a long instance name: resolve it by suffix AND connectivity (a "net" element's
        # pin carries the previous element's output bits; a "cell" element is the same cell as the "net" just before it)
        if kind == "cell" and last_cell is not None and last_inst == inst:
            c = last_cell
        else:
            cand = [cc for n, cc in cells.items() if n.endswith(inst) and set(cc.get("connections", {}).get(pin, [])) & prev_out]
            c = cand[0] if len(cand) == 1 else None
        how0 = "~" if c is not None else ""
    if c is None:
        summary.append((kind, "NOT-IN-JSON"))
        print("%-6s %-8s %-10s %s" % (kind, "NOT-IN-JSON", typ, inst[:60]))
        continue
    files = srcfiles(c.get("attributes", {}).get("src", ""))
    how = "cell"
    if not files:   # an ABC LUT: only lut_map.v; read the src of the named net on THE PIN the path uses
        for b in c.get("connections", {}).get(pin, []):
            files |= bitnets.get(b, set())
        how = "pin"
    o = origin(files)
    how = how0 + how
    last_cell, last_inst = c, inst
    if kind in ("cell", "clk->Q"):
        prev_out = set(c.get("connections", {}).get(pin, []))
    summary.append((kind, o))
    print("%-6s %-8s %-4s %-10s %-56s %s" % (kind, o, how, typ, inst[:56], ",".join(sorted(files))[:110]))
ends = [o for k_, o in summary if k_ in ("clk->Q", "setup")]
print("# path: %d elements; launch %s, capture %s; logic origins %s" % (
    len(summary), ends[0] if ends else "-", ends[-1] if ends else "-",
    ",".join(sorted({o for k_, o in summary if k_ == "cell"})) or "-"))
