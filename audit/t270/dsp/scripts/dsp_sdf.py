#!/usr/bin/env python3
"""dsp_sdf.py XRAY_SDF TIMINGS_DIR OUT MODE -- a copy of an xray_delay.py SDF with every DSP48E1 IOPATH changed.
xray_delay.py writes each DSP arc as (FAST_MIN:SLOW_MIN:SLOW_MAX) of prjxray's per-bus group; corner_sdf.py sets an arc to
FAST_MIN + b (SLOW_MAX - FAST_MIN). The DSP's FAST_MAX is looked up in prjxray-db (DSP_L/DSP_R.sdf) by the triple.
MODE slowbit: (FAST_MAX:SLOW_MIN:SLOW_MAX) -> corner_sdf gives FAST_MAX + b (SLOW_MAX - FAST_MAX), the slowest bit at the
               same band fraction of ITS range taken from FAST_MAX (the auditor's formula).
MODE lutshape: (x:SLOW_MIN:SLOW_MAX), x chosen so that FAST_MAX sits at band 0.14 of [x, SLOW_MAX], as a LUT6's FAST_MAX
               sits in its own range (prjxray median b(FAST_MAX) 0.14): the slowest bit shaped like a LUT.
MODE col:N   (v:v:v), v = prjxray column N (0 FAST_MIN, 1 FAST_MAX, 2 SLOW_MIN, 3 SLOW_MAX) -- DSP arcs only.
MODE scale:K (v:v:v), v = K x SLOW_MAX -- DSP arcs only (a stress: how much DSP delay the GLS tolerates).
MODE asis    the triples unchanged.
Suffix +nofalse (e.g. slowbit+nofalse, asis+nofalse): also DELETE the DSP IOPATHs xray_delay.py kept from nextpnr that
               end at ACOUT from any input but A, or at BCOUT from any input but B (ACOUT / BCOUT are the A / B operand's
               cascade: e.g. B, C, OPMODE, ALUMODE, CARRYIN, CARRYINSEL -> ACOUT are false paths in a DSP48E1 with AREG =
               ACASCREG = 0, UG479), and every kept arc from A (B) of a cell with A_INPUT (B_INPUT) = CASCADE (those pins
               are unused). Kept arcs are recognised as flat triples (v:v:v)
               with no prjxray entry.
Prints how many arcs moved and the distinct (old -> new) triples."""
import collections, os, re, sys
src, tdir, out, mode = sys.argv[1:5]
nofalse = mode.endswith("+nofalse"); mode = mode.replace("+nofalse", "")
rx = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(([\d.]*)::([\d.]*)\)\s*\(([\d.]*)::([\d.]*)\)")
fmax = {}
for f in ("DSP_L.sdf", "DSP_R.sdf"):
    for l in open(os.path.join(tdir, f)):
        m = rx.search(l)
        if m:
            v = [int(round(float(x) * 1000)) for x in m.group(3, 4, 5, 6)]
            k = (v[0], v[2], v[3])
            if k in fmax and fmax[k] != v[1]:
                fmax[k] = max(fmax[k], v[1])   # ambiguous: take the larger FAST_MAX
            else:
                fmax.setdefault(k, v[1])
RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
ct = None; n = collections.Counter(); outl = []
RE_IOP = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((-?\d+):(-?\d+):(-?\d+)\)")
casc = set()      # (instance, "A"/"B") whose A_INPUT / B_INPUT is CASCADE (it has ACIN / BCIN arcs): its A / B pins are unused
for l in open(src):
    m = RE_CT.search(l)
    if m: ct = m.group(1)
    mi = re.search(r"\(INSTANCE\s+(\S*?)\)", l)
    if mi: inst = mi.group(1)
    if ct and ct.startswith("DSP48E1") and "(IOPATH" in l:
        mm = RE_IOP.search(l)
        if mm and re.sub(r"\[?\d+\]?$", "", mm.group(1)) in ("ACIN", "BCIN"):
            casc.add((inst, re.sub(r"\[?\d+\]?$", "", mm.group(1))[0]))
ct = None; inst = None
for l in open(src):
    m = RE_CT.search(l)
    if m: ct = m.group(1)
    mi = re.search(r"\(INSTANCE\s+(\S*?)\)", l)
    if mi: inst = mi.group(1)
    if ct and ct.startswith("DSP48E1") and "(IOPATH" in l and nofalse:
        mm = RE_IOP.search(l)
        a, z = re.sub(r"\[?\d+\]?$", "", mm.group(1)), re.sub(r"\[?\d+\]?$", "", mm.group(2))
        flat = mm.group(3) == mm.group(4) == mm.group(5) and (int(mm.group(3)), int(mm.group(4)), int(mm.group(5))) not in fmax
        if flat and ((z == "ACOUT" and a != "A") or (z == "BCOUT" and a != "B") or (a in ("A", "B") and (inst, a) in casc)):
            n["deleted false arc %s->%s (%s ps)" % (a, z, mm.group(3))] += 1
            continue
    if ct and ct.startswith("DSP48E1") and "(IOPATH" in l and mode != "asis":
        def f(mm):
            a, b, c = int(mm.group(1)), int(mm.group(2)), int(mm.group(3))
            fx = fmax.get((a, b, c))
            if fx is None:
                n["no FAST_MAX for %d:%d:%d (kept)" % (a, b, c)] += 1
                return mm.group(0)
            if mode == "slowbit": new = (fx, b, c)
            elif mode == "lutshape":
                x = int(round((fx - 0.14 * c) / 0.86)); new = (x, b, c)
            elif mode.startswith("scale:"):
                v = int(round(float(mode[6:]) * c)); new = (v, v, v)
            elif mode.startswith("col:"):
                v = (a, fx, b, c)[int(mode[4:])]; new = (v, v, v)
            else: sys.exit("mode?")
            n["%d:%d:%d -> %d:%d:%d" % ((a, b, c) + new)] += 1
            return "(%d:%d:%d)" % new
        l = RE_TRI.sub(f, l)
    outl.append(l)
open(out, "w").write("".join(outl))
for k, v in sorted(n.items()): print("%6d  %s" % (v, k))
