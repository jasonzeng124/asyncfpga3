#!/usr/bin/env python3
"""lutram_census.py SDF LABEL -- SLICE_LUTX instances with an INTERCONNECT into a pin other than A1-A6 / O5 / O6
(a LUT-RAM / SRL write port: CLK, WE, DI*, WA*) and FF SR pins with a SETUPHOLD, from a nextpnr SDF."""
import re, sys, collections
txt = open(sys.argv[1]).read()
ct = {}
for m in re.finditer(r'\(CELLTYPE\s+"([^"]+)"\)\s*\(INSTANCE\s+([^)\s]+)\s*\)', txt):
    ct[m.group(2).replace("\\", "")] = m.group(1)
odd = collections.Counter(); ex = []
for m in re.finditer(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(", txt):
    d = m.group(2).replace("\\", ""); inst, _, pin = d.rpartition("/")
    if ct.get(inst) == "SLICE_LUTX" and not re.match(r"^[AO]\d$", pin):
        odd[pin] += 1
        if len(ex) < 3: ex.append(d)
nsr = len(re.findall(r"\(SETUPHOLD\s+\(posedge SR\)", txt))
types = collections.Counter(ct.values())
print("LUTRAM %s slice_lutx %d lutram_pins %d %s sr_setuphold %d ex %s" % (sys.argv[2], types.get("SLICE_LUTX", 0), sum(odd.values()), dict(odd), nsr, ex[:2]))
