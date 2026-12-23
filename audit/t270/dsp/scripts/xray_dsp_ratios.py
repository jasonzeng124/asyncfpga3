#!/usr/bin/env python3
"""xray_dsp_ratios.py TIMINGS_DIR -- prjxray-db's combinational DSP48E1 arcs (no *REG_1/2, USE_MULT not DYNAMIC) and
reference fabric arcs: per arc the four corners and the within-corner MAX/MIN (FAST, SLOW) and the corner-to-corner
SLOW/FAST (MIN, MAX). Arcs whose bits all see the same logic (pass-through buses: B->BCOUT, ACIN->ACOUT) against arcs
whose bits see different depth (multiply, add/carry). Also: the rule's value at band 0.20 / 0.31 and where FAST_MAX sits
as a band."""
import re, sys, os, statistics as st
D = sys.argv[1]
rx = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(([\d.]*)::([\d.]*)\)\s*\(([\d.]*)::([\d.]*)\)")
def arcs(f, want):
    ct = None
    for l in open(os.path.join(D, f)):
        m = re.search(r'CELLTYPE "([^"]*)"', l)
        if m: ct = m.group(1); continue
        m = rx.search(l)
        if m and ct and want(ct):
            yield ct, m.group(1), m.group(2), tuple(float(x) * 1000 for x in m.group(3, 4, 5, 6))
def row(name, v):
    fmn, fmx, smn, smx = v
    b = lambda x: (x - fmn) / (smx - fmn)
    return "%-58s %5.0f %5.0f %5.0f %5.0f  %5.2f %5.2f  %5.2f %5.2f  %5.0f %5.0f  %4.2f" % (
        name[:58], fmn, fmx, smn, smx, fmx / fmn, smx / smn, smn / fmn, smx / fmx,
        fmn + 0.20 * (smx - fmn), fmn + 0.31 * (smx - fmn), b(fmx))
print("%-58s %5s %5s %5s %5s  %5s %5s  %5s %5s  %5s %5s  %4s" % ("arc (ps)", "FMIN", "FMAX", "SMIN", "SMAX", "F x/n", "S x/n",
      "n S/F", "x S/F", "b.20", "b.31", "b(FMAX)"))
comb = lambda ct: ct.startswith("DSP48E1") and not re.search(r"REG_[12]", ct) and "DYNAMIC" not in ct
seen = set()
for ct, a, z, v in arcs("DSP_L.sdf", comb):
    k = (ct, a, z)
    if k in seen or z in ("PATTERNBDETECT", "PATTERNDETECT", "MULTSIGNOUT", "CARRYOUT"): continue
    seen.add(k)
    tag = ct.replace("DSP48E1_", "").replace("_MREG_0_PREG_0", "").replace("USE_MULT_", "M_").replace("USE_DPORT_", "DP_")
    print(row("DSP %s %s->%s" % (tag, a, z), v))
# fabric reference: LUT6 A1..A6 -> O6, CARRY4, F7 mux, FF CLK->Q (median over arcs of each class)
def cls(f, want_ct, want_arc):
    out = []
    for ct, a, z, v in arcs(f, lambda c: want_ct(c)):
        if want_arc(a, z): out.append(v)
    return out
print()
for name, f, wc, wa in (("LUT6 A*->O6 (CLBLL_L)", "CLBLL_L.sdf", lambda c: c.startswith("LUT6"), lambda a, z: z == "O6"),
                        ("CARRY4 (CLBLL_L)", "CLBLL_L.sdf", lambda c: c.startswith("CARRY4"), lambda a, z: True),
                        ("F7MUX (CLBLL_L)", "CLBLL_L.sdf", lambda c: "F7" in c or "SELMUX" in c, lambda a, z: True)):
    vs = cls(f, wc, wa)
    if not vs: print(name, "none"); continue
    med = tuple(st.median(v[i] for v in vs) for i in range(4))
    rat = st.median(v[1] / v[0] for v in vs), st.median(v[3] / v[2] for v in vs)
    print(row("%s median of %d arcs" % (name, len(vs)), med), " (median of per-arc F x/n %.2f, S x/n %.2f)" % rat)
