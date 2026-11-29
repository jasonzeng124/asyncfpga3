#!/usr/bin/env python3
"""DSP48E1 timing arcs the routed SDF leaves out, from prjxray-db's own DSP model (audit T187; a LOWER bound).

    dsp_extra.py ROUTED_JSON SDF DSP_TIMINGS_SDF > extra.txt      (then sta_band.py SDF --extra extra.txt ...)

nextpnr-xilinx gives a DSP48E1 that uses any internal register no timing at all (getPortTimingClass -> TMG_IGNORE;
arch.cc: only a fully combinational DSP is timed), so its SDF has the cell with no arcs, and cells/gls/fid/
xray_delay.py, which only replaces arcs nextpnr wrote, has none either. Paths through the multipliers are then in no
period. This writes, per DSP of the route (config from the routed JSON's parameters):
  launch PIN  fmin smin smax   clock -> output of every internal register that reaches the output combinationally
                                (PREG=1: the P register; PREG=0: AREG / BREG through the multiplier, MREG, CREG,
                                OPMODEREG, ALUMODEREG, CARRYINREG, INMODEREG -- prjxray cell types named by config);
  arc FROM TO  fmin smin smax  combinational cascade arcs when PREG=0 (PCIN / CARRYCASCIN -> P, PCOUT, ...);
  setup PIN    fmin smin smax  setup of A / B into AREG / BREG, and of PCIN / C / CARRYCASCIN into PREG when PREG=1.
Triples follow xray_delay.py: (FAST_MIN : SLOW_MIN : SLOW_MAX) = (fast group first, slow group first, slow group last),
per column the max over prjxray's duplicate lines. Bus arcs are expanded all-bits-to-all-bits (bus maxima).
Anything prjxray has no entry for is left out, so the result can only under-state the DSP paths.
"""
import json
import re
import sys

routed, sdf, tim = sys.argv[1], sys.argv[2], sys.argv[3]


def norm(s):
    return s.replace("\\", "")


# prjxray DSP model
cells = {}
ct = None
RT = r"\(([0-9.]*)::([0-9.]*)\)\s*\(([0-9.]*)::([0-9.]*)\)"
for ln in open(tim):
    s = ln.strip()
    m = re.match(r'\(CELLTYPE "([^"]+)"\)', s)
    if m:
        ct = m.group(1)
        cells.setdefault(ct, {"io": {}, "su": {}})
        continue
    m = re.match(r"\(IOPATH\s+(\S+)\s+(\S+)\s+" + RT, s)
    if m and ct:
        f, t = m.group(1), m.group(2)
        tri = (float(m.group(3)), float(m.group(5)), float(m.group(6)))
        old = cells[ct]["io"].get((f, t))
        cells[ct]["io"][(f, t)] = tri if old is None else tuple(max(a, b) for a, b in zip(old, tri))
        continue
    m = re.match(r"\(SETUPHOLD\s+\((?:posedge|negedge)\s+(\S+)\)\s+\((?:posedge|negedge)\s+(\S+)\)\s+" + RT, s)
    if m and ct:
        p = m.group(1)
        tri = (float(m.group(3)), float(m.group(5)), float(m.group(6)))
        old = cells[ct]["su"].get(p)
        cells[ct]["su"][p] = tri if old is None else tuple(max(a, b) for a, b in zip(old, tri))


def pv(p, k, d=0):
    v = p.get(k, d)
    if isinstance(v, str):
        if re.fullmatch(r"[01]+", v):
            return int(v, 2)
        return v.strip('"')
    return v


# pins of each DSP instance present in the SDF
pins = {}
for ln in open(sdf):
    s = ln.strip()
    if s.startswith("(INTERCONNECT"):
        parts = s.split()
        for ref in parts[1:3]:
            k = len(ref) - 1
            while k >= 0 and not (ref[k] == "/" and (k == 0 or ref[k - 1] != "\\")):
                k -= 1
            pins.setdefault(norm(ref[:k]), set()).add(ref[k + 1:])


def bus(name, pinset):
    return sorted(p for p in pinset if re.fullmatch(name + r"\d*", p))


j = json.load(open(routed))
out = []
nd = 0
for mn, m in j["modules"].items():
    for cn, c in m["cells"].items():
        if not c["type"].startswith("DSP48E1"):
            continue
        nd += 1
        inst = norm(cn)
        ps = pins.get(inst, set())
        p = c.get("parameters", {})
        a, b, mreg, preg = pv(p, "AREG", 1), pv(p, "BREG", 1), pv(p, "MREG", 1), pv(p, "PREG", 1)
        um = pv(p, "USE_MULT", "MULTIPLY")
        src = []      # cell types whose CLK -> output arcs apply
        if preg:
            src += [k for k in cells if "PREG_1" in k and ("CLK", "P") in cells[k]["io"]]
        else:
            if um != "NONE" and not mreg:
                if a:
                    src.append("DSP48E1_AREG_%d_MREG_0_PREG_0_USE_DPORT_FALSE_USE_MULT_%s" % (a, um))
                if b:
                    src.append("DSP48E1_BREG_%d_MREG_0_PREG_0_USE_MULT_%s" % (b, um))
                if pv(p, "INMODEREG", 0):
                    src.append("DSP48E1_INMODEREG_1_MREG_0_PREG_0_USE_DPORT_FALSE_USE_MULT_%s" % um)
            if um == "NONE":
                if a:
                    src.append("DSP48E1_AREG_%d_PREG_0_USE_MULT_NONE" % a)
                if b:
                    src.append("DSP48E1_BREG_%d_PREG_0_USE_MULT_NONE" % b)
            if mreg:
                src.append("DSP48E1_MREG_1_PREG_0")
            for reg, nm in (("CREG", "DSP48E1_CREG_1_PREG_0"), ("OPMODEREG", "DSP48E1_OPMODEREG_1_PREG_0"),
                            ("ALUMODEREG", "DSP48E1_ALUMODEREG_1_PREG_0"), ("CARRYINREG", "DSP48E1_CARRYINREG_1_PREG_0")):
                if pv(p, reg, 1):
                    src.append(nm)
        launch = {}
        for k in src:
            if k not in cells:
                out.append("# missing celltype %s" % k)
                continue
            for (f, t), tri in cells[k]["io"].items():
                if f == "CLK":
                    launch[t] = tri if t not in launch else tuple(max(x, y) for x, y in zip(launch[t], tri))
        for t, tri in launch.items():
            for pin in bus(t, ps):
                out.append("launch %s/%s %.0f %.0f %.0f" % (inst, pin, *(1000 * x for x in tri)))
        if not preg and "DSP48E1_PREG_0" in cells:
            for (f, t), tri in cells["DSP48E1_PREG_0"]["io"].items():
                for fp in bus(f, ps):
                    for tp in bus(t, ps):
                        out.append("arc %s/%s %s/%s %.0f %.0f %.0f" % (inst, fp, inst, tp, *(1000 * x for x in tri)))
        su = {}
        if a:
            for k in cells:
                if k.startswith("DSP48E1_ACASCREG") and ("AREG_%d" % a) in k:
                    su.update({q: v for q, v in cells[k]["su"].items() if q.startswith("A")})
        if b:
            for k in cells:
                if k.startswith("DSP48E1_BCASCREG") and ("BREG_%d" % b) in k:
                    su.update({q: v for q, v in cells[k]["su"].items() if q.startswith("B")})
        if preg:
            for k in cells:
                if "PREG_1" in k:
                    for q, v in cells[k]["su"].items():
                        if q in ("PCIN", "CARRYCASCIN", "C") or q.startswith("PCIN") or (q.startswith("C") and not pv(p, "CREG", 1)):
                            su[q] = v if q not in su else tuple(max(x, y) for x, y in zip(su[q], v))
        for q, tri in su.items():
            for pin in bus(re.sub(r"\[.*", "", q), ps):
                out.append("setup %s/%s %.0f %.0f %.0f" % (inst, pin, *(1000 * x for x in tri)))
        out.append("# dsp %s AREG %s BREG %s MREG %s PREG %s USE_MULT %s: %d launch types, %d pins in SDF" % (
            inst[-50:], a, b, mreg, preg, um, len(src), len(ps)))
print("# %d DSP48E1 cells" % nd)
print("\n".join(out))
