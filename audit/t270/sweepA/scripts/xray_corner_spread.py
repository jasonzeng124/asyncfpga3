#!/usr/bin/env python3
"""xray_corner_spread.py DB -- prjxray-db's four corners per arc class: the within-corner spread MAX/MIN (what the
owner's 22:47 sign-off uses: later path at MAX, earlier at MIN, per corner) and where FAST_MAX / SLOW_MIN sit in the
flow's 'band' units, band = (v - FAST_MIN) / (SLOW_MAX - FAST_MIN) (research/tools/corner_sdf.py)."""
import json, re, statistics as st, sys, glob, os
db = sys.argv[1]
cls = {}
def add(c, q):
    fmn, fmx, smn, smx = q
    if smx - fmn <= 0 or fmn <= 0 or smn <= 0:
        return
    cls.setdefault(c, []).append((fmx / fmn, smx / smn, (fmx - fmn) / (smx - fmn), (smn - fmn) / (smx - fmn), smx / fmn))
ct = inst = None
for f in ("CLBLL_L.sdf", "CLBLM_L.sdf"):
    for ln in open(os.path.join(db, "timings", f)):
        m = re.search(r'CELLTYPE "([^"]+)"', ln)
        if m: ct = m.group(1)
        m = re.search(r'IOPATH (\S+) (\S+) \(([\d.]+)::([\d.]+)\)\(([\d.]+)::([\d.]+)\)', ln)
        if m:
            q = [float(x) for x in m.groups()[2:]]
            c = "CARRY4" if ct.startswith("CARRY4") else ("FF/LAT" if ("FF" in ct or "LAT" in ct) else ct)
            add(c, q)
for f in ("tile_type_INT_L.json", "tile_type_INT_R.json"):
    d = json.load(open(os.path.join(db, f)))
    for n, p in d["pips"].items():
        q = [float(x) for x in p["src_to_dst"]["delay"]]
        if p.get("is_pseudo") == "1": continue
        add("INT pip intrinsic", q)
print("%-20s %5s  %-22s %-22s %-22s %-22s %-14s" % ("class", "n", "FAST_MAX/FAST_MIN", "SLOW_MAX/SLOW_MIN",
      "band(FAST_MAX)", "band(SLOW_MIN)", "SLOW_MAX/FAST_MIN"))
for c, v in sorted(cls.items()):
    def s(i):
        x = sorted(t[i] for t in v)
        return "%.3f [%.3f..%.3f]" % (st.median(x), x[0], x[-1])
    print("%-20s %5d  %-22s %-22s %-22s %-22s %-14s" % (c, len(v), s(0), s(1), s(2), s(3), s(4)))

# DSP48E1 combinational A/B/D -> P (no register, a static multiply) and RAMB CLK -> DO: the same columns
db_t = os.path.join(db, "timings")
for f, pat, name in (("DSP_L.sdf", r"(A|B|AD|D)\s+P\b", "DSP48E1 comb. A/B/D->P"),
                     ("BRAM_L.sdf", r"CLKARDCLK\w*\s+DOADO", "RAMB CLKARDCLK->DOADO")):
    ct = None; v = []
    for ln in open(os.path.join(db_t, f)):
        m = re.search(r'CELLTYPE "([^"]+)"', ln)
        if m: ct = m.group(1)
        m = re.search(r'IOPATH (\S+) (\S+) \(([\d.]+)::([\d.]+)\)\(([\d.]+)::([\d.]+)\)', ln)
        if m and re.match(pat, m.group(1) + " " + m.group(2)):
            if f.startswith("DSP") and (re.search(r"REG_[12]", ct or "") or "USE_MULT_NONE" in (ct or "")): continue
            q = [float(x) for x in m.groups()[2:]]
            v.append((q[1] / q[0], q[3] / q[2], (q[1] - q[0]) / (q[3] - q[0]), (q[2] - q[0]) / (q[3] - q[0]), q[3] / q[0]))
    if v:
        def s(i):
            x = sorted(t[i] for t in v)
            return "%.3f [%.3f..%.3f]" % (st.median(x), x[0], x[-1])
        print("%-20s %5d  %-22s %-22s %-22s %-22s %-14s" % (name[:20], len(v), s(0), s(1), s(2), s(3), s(4)))
print("(DSP: prjxray's per-BUS arc; its min::max is a bit-to-bit spread, e.g. A->P MULTIPLY (0.609::1.642)(1.391::3.841) ns)")
