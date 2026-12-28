#!/usr/bin/env python3
"""cvc_prep.py GLSDIR NETLIST_IN OUTDIR -- the GLS bench sources rewritten for OSS CVC, on copies.

Why: CVC splits a module into its own copy for every instance whose parameters select a generate branch
(SLICE_LUTX's `generate if (OUSE == 6)`, FID_LUT6*'s `generate if (FB6 != 0)`). On quadrec s4 (9356 LUTs)
that is ~19k module copies and elaboration ran out of memory (>13 GB at pass 2; the uncapped compile was
OOM-killed at 22.6 GB).  Generate-free variants selected by module NAME give the same processes per
instance (each variant is exactly the branch the generate would have elaborated) without the split.

Writes OUTDIR/prims.v (FID SLICE_LUTX replaced by SLICE_LUTX__<ouse>_<f6><f5> variants; the DSP48E1
specify block, whose path delays are module parameters, which CVC rejects with error 777, is kept only
under `ifndef CVC_NO_DSP_SPECIFY), OUTDIR/fid_core.vh (FID_LUT6{,_O6,_O5}__F<f6><f5> variants added; the
originals kept) and OUTDIR/<netlist> with every SLICE_LUTX instance renamed to its variant.
Hierarchical paths inside a LUT change: c_N.g_lut.u.X -> c_N.u.X (only %m prints and hierarchical
probes see this).
"""
import os, re, sys

gls, nin, out = sys.argv[1], sys.argv[2], sys.argv[3]
os.makedirs(out, exist_ok=True)


def resolve_gen(body, fb, keep_then):
    """replace `generate if (FB != 0) begin : g_x A end else begin : g_y B end endgenerate` by A or B"""
    m = re.search(r"    generate if \(%s != 0\) begin : \w+\n(.*?)\n    end else begin : \w+\n(.*?)\n    end endgenerate"
                  % fb, body, re.S)
    assert m, fb
    return body[:m.start()] + (m.group(1) if keep_then else m.group(2)) + body[m.end():]


# ---- fid_core.vh: generate-free variants of the three LUT cores
fc = open(os.path.join(gls, "fid_core.vh")).read()
variants = []
for name in ("FID_LUT6", "FID_LUT6_O6", "FID_LUT6_O5"):
    m = re.search(r"^module %s \(.*?^endmodule\n" % name, fc, re.S | re.M)
    assert m, name
    src = m.group(0)
    assert src.count("generate if (FB6 != 0)") == 1 and src.count("generate if (FB5 != 0)") == 1, name
    for f6 in (0, 1):
        for f5 in (0, 1):
            v = resolve_gen(resolve_gen(src, "FB6", f6), "FB5", f5)
            v = v.replace("module %s (" % name, "module %s__F%d%d (" % (name, f6, f5), 1)
            assert "endgenerate" not in v and "generate if" not in v
            variants.append(v)
end = fc.rindex("`endif")
fc = fc[:end] + "// ---- cvc_prep.py: generate-free variants (FB6 != 0, FB5 != 0 resolved by name) ----\n" \
    + "\n".join(variants) + fc[end:]
open(os.path.join(out, "fid_core.vh"), "w").write(fc)

# ---- prims.v: SLICE_LUTX variants under GLS_FID; DSP specify optional
pr = open(os.path.join(gls, "prims.v")).read()
m = re.search(r"(`else\n// GLS_FID \(opt-in, cells/gls/fid_core.vh\).*?\n)(module SLICE_LUTX \(.*?^endmodule\n)", pr, re.S | re.M)
assert m
lut = m.group(2)
g = re.search(r"    generate if \(OUSE == 6\) begin : g_lut (FID_LUT6_O6 #.*?;)\n    end else if \(OUSE == 5\) begin : g_lut "
              r"(FID_LUT6_O5 #.*?;)\n    end else begin : g_lut (FID_LUT6 #.*?;)\n    end endgenerate\n", lut, re.S)
assert g
lv = []
for ouse, inst in ((6, g.group(1)), (5, g.group(2)), (0, g.group(3))):
    core = inst.split(" ", 1)[0]
    for f6 in (0, 1):
        for f5 in (0, 1):
            body = lut[:g.start()] + "    " + inst.replace(core + " #", "%s__F%d%d #" % (core, f6, f5), 1) + "\n" + lut[g.end():]
            body = body.replace("module SLICE_LUTX (", "module SLICE_LUTX__%d_%d%d (" % (ouse, f6, f5), 1)
            lv.append(body)
pr = pr[:m.end()] + "// ---- cvc_prep.py: SLICE_LUTX__<OUSE>_<FB6!=0><FB5!=0>, the generate resolved by name ----\n" \
    + "\n".join(lv) + pr[m.end():]
d = pr.index("module DSP48E1_DSP48E1")
s = pr.index("    specify", d)
e = pr.index("endspecify", s) + len("endspecify")
pr = pr[:s] + "`ifndef CVC_NO_DSP_SPECIFY\n" + pr[s:e] + "\n`endif" + pr[e:]
open(os.path.join(out, "prims.v"), "w").write(pr)

# ---- tb_ps.v: CVC runs every $sdf_annotate before compilation, whatever `if` surrounds it (v_fx3.c), so the
# +ANNOTATE=1 branch (never used by run_baked) would annotate annot.sdf into the baked build: kept only without CVC_NO_SDF
tb = open(os.path.join(gls, "ps", "tb_ps.v")).read()
old = '        if (annotate) begin $sdf_annotate("annot.sdf", dut); $display("# sdf annotate done"); end\n'
assert tb.count(old) == 1
open(os.path.join(out, "tb_ps.v"), "w").write(tb.replace(old, "`ifndef CVC_NO_SDF\n" + old + "`endif\n"))

# ---- ps7_bench.v: CVC 7.00b hangs in an `automatic` task that waits on an event and calls another task
# (t1/auto.v: compiled and +interp alike). The three tasks are called from ONE initial block only (no recursion,
# no concurrent callers), so static tasks are the same behaviour.
pb = open(os.path.join(gls, "ps", "ps7_bench.v")).read()
assert pb.count("    task automatic ") == 3
open(os.path.join(out, "ps7_bench.v"), "w").write(pb.replace("    task automatic ", "    task "))

# ---- netlist: SLICE_LUTX -> its variant
pat = re.compile(r"^(\s*)SLICE_LUTX #\((.*?)\) (c_\w+ \()", re.M)


def pint(v):
    v = v.strip()
    mm = re.match(r"(\d*)'([bdhoBDHO])([0-9a-fA-F_xzXZ]+)$", v)
    if mm:
        return int(mm.group(3).replace("_", ""), {"b": 2, "d": 10, "h": 16, "o": 8}[mm.group(2).lower()])
    return int(v)


cnt = {}


def sub(mm):
    ps = dict(re.findall(r"\.(\w+)\(([^)]*)\)", mm.group(2)))
    ouse = pint(ps.get("OUSE", "0"))
    ouse = ouse if ouse in (5, 6) else 0
    f6 = 1 if pint(ps.get("FB6", "0")) != 0 else 0
    f5 = 1 if pint(ps.get("FB5", "0")) != 0 else 0
    k = "SLICE_LUTX__%d_%d%d" % (ouse, f6, f5)
    cnt[k] = cnt.get(k, 0) + 1
    return "%s%s #(%s) %s" % (mm.group(1), k, mm.group(2), mm.group(3))


nl = open(nin).read()
nl2 = pat.sub(sub, nl)
assert "SLICE_LUTX #" not in nl2
open(os.path.join(out, os.path.basename(nin)), "w").write(nl2)
for k in sorted(cnt):
    print(k, cnt[k])
