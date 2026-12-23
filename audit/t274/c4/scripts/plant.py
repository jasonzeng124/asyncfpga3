#!/usr/bin/env python3
"""plant.py ENV HWJSON XRAY_SDF MODE ARGS -- auditor c4: one planted defect at the out0 port, written as
  OUT.gls.sed  (for the GLS env's netlist_baked.v: ICBUF / LUT arc parameter edits) and
  OUT.sdf.sed  (for the rule's soak_xray.sdf: the same arcs by RTL name, all three corner fields)
MODES
  data K X OUT : +X ps on o_data_pl[K]'s wire(s) into result_hold[K] (the D pin, or the LUT feeding it)
  pin C P X OUT: +X ps on the wire into GLS cell C's pin P (used for the input-port NEG)
  req0 OUT     : the out0 operator's request made instant from its OR onwards: the OR / delay-line LUT arcs and every
                 wire from the OR to the line, and from the line (core_o_req) to the bench, set to 0
"""
import json, re, sys, runpy, collections

ARGV = list(sys.argv)
env, hj, sdf, mode = ARGV[1:5]
sys.argv = ["port_sta.py", env, hj]
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path("/tmp/bot/t274/c4/scripts/port_sta.py", run_name="plant")
cells, icb, sinks, driver, cbel, rtl_of, name2net = (g[k] for k in ("cells", "icb", "sinks", "driver", "cbel", "rtl_of",
                                                                       "name2net"))
op_cells, OP, n_req, ff_of = g["op_cells"], g["OP"], g["n_req"], g["ff_of"]
jm = list(json.load(open(hj))["modules"].values())[0]
bel_cell = {}
for n, c in jm["cells"].items():
    b = c.get("attributes", {}).get("NEXTPNR_BEL")
    if b:
        bel_cell[b] = n


def rtl_cell(c):
    """the routed-json cell name at GLS cell c's BEL (LUT6 / LUT5 of a fractured bel: the one whose output is used)"""
    b = cbel[c]
    outs = cells[c][3]
    if b.endswith("6LUT") and "O5" in outs and "O6" not in outs:
        b = b[:-4] + "5LUT"
    return bel_cell.get(b)


def sdf_name(n):
    return re.sub(r"([\[\]$:.\\/])", lambda m: "\\" + m.group(1) if m.group(1) in "[]$:" else m.group(1), n)


def esc(s):
    return re.sub(r"([\[\]\\.*^$/&])", r"\\\1", s)


def jpin(c, p):
    """the routed json's pin name for GLS (cell, pin): LUT pins are physical A1..A6 on both sides; FF D / CE as is"""
    return p


gl, sl = [], []


def plant_icbuf(w, newd, note):
    n, d = icb[w]
    ic = [ln for ln in open(env + "/netlist_baked.v") if "(.I(%s), .O(%s))" % (n, w) in ln]
    if len(ic) != 1:
        sys.exit("plant: ICBUF for %s -> %s not unique (%d)" % (n, w, len(ic)))
    inst = re.search(r"(ic_\d+)", ic[0]).group(1)
    gl.append("s/ICBUF #(.D(%d)) %s (/ICBUF #(.D(%d)) %s (/" % (d, inst, newd, inst))
    dc, dp = driver[n]
    sc, sp = g["w2pin"][w]
    src = "%s/%s" % (sdf_name(rtl_cell(dc)), dp)
    dst = "%s/%s" % (sdf_name(rtl_cell(sc)), sp)
    hits = [ln for ln in open(sdf) if "(INTERCONNECT %s %s " % (src, dst) in ln]
    print("  plant %s: ICBUF %s %s->%s D %d -> %d; sdf: %d line(s) INTERCONNECT %s %s" % (note, inst, n, w, d, newd,
                                                                                         len(hits), src, dst))
    if len(hits) != 1:
        print("  WARNING: sdf INTERCONNECT not unique / not found")
        return
    m = re.search(r"\((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)", hits[0])
    v = list(map(int, m.groups()))
    nv = [max(0, x + (newd - d)) if newd != 0 else 0 for x in v]
    sl.append("s/(INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))/(INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))/" % (
        esc(src), esc(dst), *v, esc(src), esc(dst), *nv))


def plant_lut0(c, note):
    t, pm, ins, outs = cells[c]
    line = [ln for ln in open(env + "/netlist_baked.v") if re.search(r"\) %s \(" % c, ln)][0]
    for k, v in pm.items():
        if re.match(r"TA\dO[56]$", k):
            gl.append("/ %s (/s/\\.%s(%s)/.%s(0)/" % (c, k, v, k))
    rc = rtl_cell(c)
    sl.append("/(INSTANCE %s)/,/^  (CELL/s/(IOPATH \\(A[1-6]\\) \\(O[56]\\) ([0-9:]*) ([0-9:]*))/(IOPATH \\1 \\2 (0:0:0) (0:0:0))/" % esc(sdf_name(rc)))
    print("  plant %s: LUT %s (%s) arcs -> 0" % (note, c, rc))


if mode == "data":
    K, X, out = int(ARGV[5]), int(ARGV[6]), ARGV[7]
    n = name2net["bridge_i.o_data_pl[%d]" % K]
    h = ff_of("bridge_i.result_hold[%d]" % K)
    hd = cells[h][2]["D"]
    hd_net = icb[hd][0]
    done = 0
    for c, p, w, d in sinks[n]:
        if c == h or (cells[c][0] == "SLICE_LUTX" and hd_net in cells[c][3].values()):
            plant_icbuf(w, d + X, "data bit %d +%d" % (K, X)); done += 1
    if not done:
        sys.exit("plant: no wire from o_data_pl[%d] into result_hold[%d]" % (K, K))
elif mode == "req0":
    out = ARGV[5]
    chain = [c for c in op_cells if any(re.search(r"\.udly\.chain\.g\[\d+\]\.u$", r) for r in rtl_of(c))]
    orc = [c for c in op_cells if any(r.endswith(".uor") for r in rtl_of(c))]
    for c in orc + chain:
        plant_lut0(c, "req")
        for p, n2 in cells[c][3].items():
            for sc, sp, w, d in sinks[n2]:
                if sc in chain or n2 == n_req:
                    plant_icbuf(w, 0, "req wire")
elif mode == "pin":         # +X ps on the wire into GLS cell C's pin P (the input port NEG: a bench -> kernel wire)
    C, P, X, out = ARGV[5], ARGV[6], int(ARGV[7]), ARGV[8]
    ws = [w for w, cp in g["w2pin"].items() if tuple(cp) == (C, P)]
    if len(ws) != 1:
        sys.exit("plant: wire into %s/%s not unique (%d)" % (C, P, len(ws)))
    plant_icbuf(ws[0], icb[ws[0]][1] + X, "pin %s/%s +%d" % (C, P, X))
else:
    sys.exit("plant: mode?")
open(out + ".gls.sed", "w").write("\n".join(gl) + "\n")
open(out + ".sdf.sed", "w").write("\n".join(sl) + "\n")
print("wrote %s.gls.sed (%d) %s.sdf.sed (%d)" % (out, len(gl), out, len(sl)))
