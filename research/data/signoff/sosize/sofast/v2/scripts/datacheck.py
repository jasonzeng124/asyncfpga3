#!/usr/bin/env python3
"""datacheck.py ROUTED_JSON CORNER_SDF RAM_SUBSTR -- per capture-latch bit fed by that RAM's DOADO: the data leg of rule S's
cap term on the vertex SDF (every non-chain arc at band 1 = the corner's MAX): T_CO + DO wire into the bit's own latch pin
(pair rule: $LUT5 latches orig I0, $LUT6 orig I3) + that pin's arc to the LUT's output + the loop wire (O5/O6 -> own pins),
relative to the RAM's clock pin. Prints the 5 latest bits and the max."""
import json, re, sys, collections
rj, sdf, sub = sys.argv[1:4]
cells = json.load(open(rj))["modules"]["top"]["cells"]
IC = re.compile(r"\(INTERCONNECT (\S+)/(\S+) (\S+)/(\S+) \((-?\d+):(-?\d+):(-?\d+)\)")
IOP = re.compile(r"\(IOPATH (\S+) (\S+) \((-?\d+):(-?\d+):(-?\d+)\)")
un = lambda s: s.replace("\\", "")
fan = collections.defaultdict(list); iops = collections.defaultdict(list); inst = None
for l in open(sdf):
    m = IC.search(l)
    if m: g = m.groups(); fan[(un(g[0]), g[1])].append((un(g[2]), g[3], int(g[6]))); continue
    m = re.search(r"\(INSTANCE (\S*)\)", l)
    if m: inst = un(m.group(1)); continue
    m = IOP.search(l)
    if m and inst: g = m.groups(); iops[inst].append((g[0], g[1], int(g[4])))
ram = [c for c in cells if sub in c and cells[c]["type"].startswith("RAMB")][0]
tco = max(v for (ip, op, v) in iops[ram] if ip.startswith("CLKARDCLK") and op.startswith("DOADO"))
def orig(cn):
    r = {}
    for k, val in cells[cn]["attributes"].items():
        if k.startswith("X_ORIG_PORT_A"):
            for o in val.split(): r[o] = k[len("X_ORIG_PORT_"):]
    return r
rows = []
for (sc, sp), lst in fan.items():
    if sc != ram or not sp.startswith("DOADO"): continue
    for (dc, dp, w) in lst:
        if ".ucap." not in dc: continue
        o = orig(dc); want = o.get("I0") if dc.endswith("$LUT5") else o.get("I3")
        if dp != want: continue
        out = "O5" if dc.endswith("$LUT5") else "O6"
        da = max([v for (ip, op, v) in iops[dc] if ip == dp and op == out] or [0])
        lw = max([v2 for oo in ("O5", "O6") for (d2, p2, v2) in fan.get((dc, oo), []) if d2 == dc] or [0])
        rows.append((tco + w + da + lw, dc.replace("bridge_i.udut.", ""), dp, sp, w, da, lw))
rows.sort(reverse=True)
print("RAM %s T_CO %d: %d latch bits; latest data legs (T_CO + DO wire + D->O + loop, ps from the RAM clock pin):" % (ram.replace("bridge_i.udut.", ""), tco, len(rows)))
for r in rows[:5]: print("  %d  %s pin %s from %s (wire %d, D->O %d, loop %d)" % r)
