#!/usr/bin/env python3
"""cvc_prep.py GLSDIR NETLIST_IN OUTDIR -- the GLS bench sources rewritten for OSS CVC 7.00b, on copies.

Every rewrite keeps iverilog's meaning of the source; each works around a CVC limit or bug found on our bench:
1. Generate blocks chosen by instance parameters (SLICE_LUTX's OUSE, FID_LUT6*'s FB6 / FB5): CVC makes a module copy
   per instance (quadrec s4: ~19k copies, elaboration > 13 GB). Generate-free variants selected by module NAME
   (SLICE_LUTX__<ouse>_<f6><f5>, FID_LUT6{,_O6,_O5}__F<f6><f5>): each is exactly the branch the generate elaborates.
   Hierarchical paths inside a LUT change: c_N.g_lut.u.X -> c_N.u.X (only %m prints and hierarchical probes see it).
2. localparams (prims.v, fid_core.vh) inlined as expressions: CVC gives a localparam derived from an overridden
   parameter the FIRST instance's value in every instance once any param-dependent generate exists (inline_lp below).
3. DSP48E1_DSP48E1: one module per distinct #() set (CVC segfaults splitting it), and its specify block replaced by
   iverilog's module-path semantics written out in Verilog (CVC rejects parameter path delays, error 777, and its own
   path semantics differ from vvp's); see the DSP section below. A registered variant gets its g_reg branch in place of
   the generate (CVC ignores reg initializers inside a generate block: dsp_resolve_reg).
4. tb_ps.v: $sdf_annotate under `ifndef CVC_NO_SDF (the baked netlist carries every delay; the call is never made).
5. ps7_bench.v: `task automatic` -> `task` (its tasks have one caller each, in one initial block).
Writes OUTDIR/prims.v, OUTDIR/fid_core.vh, OUTDIR/tb_ps.v, OUTDIR/ps7_bench.v and OUTDIR/<basename NETLIST_IN> (every
SLICE_LUTX and DSP48E1 instance renamed to its variant). Compile with +define+GLS_TRANSPORT_IC +define+GLS_FID
+define+CVC_NO_SDF (cvc_gate.sh).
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


def split_top(s):
    out, dep, cur = [], 0, ""
    for ch in s:
        if ch in "([{":
            dep += 1
        elif ch in ")]}":
            dep -= 1
        if ch == "," and dep == 0:
            out.append(cur)
            cur = ""
        else:
            cur += ch
    out.append(cur)
    return out


# ---- every localparam inlined (prims.v, fid_core.vh).  CVC 7.00b bug (t3/lpg.v): once the design holds ANY module with a
# parameter-dependent generate, a localparam (or parameter) whose value is an expression of an overridden parameter takes
# the FIRST instance's value in every instance -- SLICE_FFX's LQ = TCKQ - AK made every flop's clock-to-Q the first
# flop's (190 ps where the netlist says 181: horner's A inputs 9 ps late), CARRY4's E_* likewise.  The same expression
# written in place is evaluated per instance (t3/lpg_inline.v).  Strings are left alone.
def inline_lp(text, tag):
    out, pos, n = [], 0, 0
    for mm in re.finditer(r"^module .*?^endmodule\n", text, re.S | re.M):
        out.append(text[pos:mm.start()])
        body, pos = mm.group(0), mm.end()
        defs = []
        for d in list(re.finditer(r"^[ \t]*localparam\b(?:\s+integer\b|\s*\[[^\]]*\])?([^;]*);", body, re.M))[::-1]:
            items = []
            for it in split_top(d.group(1)):
                nm, ex = it.split("=", 1)
                items.append((nm.strip(), ex.strip()))
            defs = items + defs
            body = body[:d.start()] + "    // (cvc_prep.py: localparam inlined)" + body[d.end():]
        if defs:
            val = {}
            def subst(seg):
                for nm, v in val.items():
                    seg = re.sub(r"\b%s\b" % nm, v, seg)
                return seg
            for nm, ex in defs:
                assert re.match(r"^[A-Za-z_]\w*$", nm), nm
                val[nm] = "(" + subst(ex) + ")"
                n += 1
            parts = re.split(r'("(?:[^"\\]|\\.)*")', body)
            body = "".join(subst(x) if i % 2 == 0 else x for i, x in enumerate(parts))
        out.append(body)
    out.append(text[pos:])
    res = "".join(out)
    assert not re.search(r"^[ \t]*localparam\b", res, re.M), tag
    print("localparams inlined in %s: %d" % (tag, n))
    return res


# ---- fid_core.vh: generate-free variants of the three LUT cores
fc = open(os.path.join(gls, "fid_core.vh")).read()
fc = inline_lp(fc, "fid_core.vh")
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

# ---- prims.v: SLICE_LUTX variants under GLS_FID
pr = open(os.path.join(gls, "prims.v")).read()
pr = inline_lp(pr, "prims.v")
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

# ---- DSP48E1: CVC 7.00b segfaults splitting DSP48E1_DSP48E1 per parameter set (__do_mdsplit, NULL+0x18, from
# __fixup_and_gen_nl: the module has param-selected generates g_dport/g_bcasc/g_comb/g_reg) and rejects specify path
# delays that are module parameters (error 777).  So: one module per distinct #() set, every parameter's DEFAULT set
# to the instance's value (no override left, so nothing to split).
# The specify block (the only one live in the baked FID build) is REPLACED by its iverilog semantics, written out
# (iverilog 12 vvp/delay.cc, vvp_fun_modpath::recv_vec4 / run_run): per output bit, a change of the bit's internal value
# schedules an event at  min(wake + delay over the paths whose source changed last) , and the event drives the bit's
# value AT THAT TIME (the latest one), not the value that scheduled it.  CVC's own path delays (IEEE: pulse-filtered)
# gave other values than vvp's on horner with the DSP delays perturbed (+3000 ps), identical ones on the ship route.
# wake: the last time any bit of a path's source changed; a source whose value differs from the value at its last
# recorded wake changed in this time step (its process has not run yet), so it counts as changed now.
# The original module stays (an uninstantiated root) in the same form with its defaults.
def set_vals(body, ovr, used):
    """body = the text between `parameter` and `;`: rewrite NAME = VALUE items whose NAME is in ovr"""
    items = split_top(body)
    res = []
    for it in items:
        mm = re.match(r"(\s*(?:integer\s+|\[[^\]]*\]\s*)?)(\w+)(\s*=\s*)(.*?)(\s*)$", it, re.S)
        assert mm, it
        if mm.group(2) in ovr:
            used.add(mm.group(2))
            it = mm.group(1) + mm.group(2) + mm.group(3) + ovr[mm.group(2)] + mm.group(5)
        res.append(it)
    return ",".join(res)


DSP = "DSP48E1_DSP48E1"
d = pr.index("module %s (" % DSP)
de = pr.index("endmodule\n", d) + len("endmodule\n")
dsp = pr[d:de]
sp = dsp.index("    specify\n")
ep = dsp.index("    endspecify\n") + len("    endspecify\n")
pnames = set()
for st in re.finditer(r"^    parameter\b([^;]*);\n", dsp[:sp], re.M):
    pnames.update(re.match(r"\s*(?:integer\s+|\[[^\]]*\]\s*)?(\w+)", it).group(1) for it in split_top(st.group(1)))
# the paths: (SRC bits *> OUT bits) = DELAY;  grouped by source bus and output bus
paths = {}           # out bus -> [(src bus, delay param)]
srcbits, outbits = {}, {}
for mm in re.finditer(r"^\s*\(([^()]*?) \*> ([^()]*?)\) = (\w+);", dsp[sp:ep], re.M):
    sb = [x.strip() for x in mm.group(1).split(",")]
    ob = [x.strip() for x in mm.group(2).split(",")]
    sbus = {re.sub(r"\d+$", "", x) if x not in ("CLK", "CARRYIN") else x for x in sb}
    obus = {re.sub(r"\d+$", "", x) for x in ob}
    assert len(sbus) == 1 and len(obus) == 1, mm.group(0)[:80]
    sbus, obus = sbus.pop(), obus.pop()
    assert srcbits.setdefault(sbus, sb) == sb and outbits.setdefault(obus, ob) == ob
    assert mm.group(3) in pnames
    paths.setdefault(obus, []).append((sbus, mm.group(3)))
nstmt = len(re.findall(r"\*>", dsp[sp:ep]))
assert nstmt == sum(len(v) for v in paths.values()) == 48, nstmt
# the output assigns: assign {OUT_hi, ..., OUT0} = EXPR;  -> the bus is driven by the emulation
body = dsp[:sp]
oexpr = {}
for ob, bits in outbits.items():
    lhs = "{" + ", ".join(bits[::-1]) + "}"
    mm = re.search(r"^    assign %s = (\w+);\n" % re.escape(lhs), body, re.M)
    assert mm, ob
    oexpr[ob] = mm.group(1)
    body = body[:mm.start()] + "    assign %s = mp_%s;\n" % (lhs, ob) + body[mm.end():]
em = ["    // ---- cvc_prep.py: iverilog's module-path semantics in place of the specify block (see cvc_prep.py) ----"]
for sb, bits in sorted(srcbits.items()):
    cat = "{" + ", ".join(bits[::-1]) + "}"
    em.append("    time mw_%s = 0; reg [%d:0] mv_%s;" % (sb, len(bits) - 1, sb))
    em.append("    always @(%s) begin mw_%s = $time; mv_%s = %s; end" % (" or ".join(bits), sb, sb, cat))
em.append("    integer mp_cq = 0, mp_sq = 0; reg [63:0] mp_f;")
for ob, lst in sorted(paths.items()):
    em.append("    function [63:0] mp_d_%s; input dummy; reg [63:0] wm, best, w; begin" % ob)
    em.append("        wm = 0; best = ~64'd0;")
    for sb, _ in lst:
        w = "((%s !== mv_%s) ? $time : mw_%s)" % ("{" + ", ".join(srcbits[sb][::-1]) + "}", sb, sb)
        em.append("        w = %s; if (w > wm) wm = w;" % w)
    for sb, dl in lst:
        w = "((%s !== mv_%s) ? $time : mw_%s)" % ("{" + ", ".join(srcbits[sb][::-1]) + "}", sb, sb)
        em.append("        w = %s; if (w == wm && %s < best) best = %s;" % (w, dl, dl))
    em.append("        mp_d_%s = (wm + best <= $time) ? 64'd0 : wm + best - $time;" % ob)
    em.append("    end endfunction")
    n = len(outbits[ob])
    em.append("    reg [%d:0] mp_%s;" % (n - 1, ob))
    # per bit: mq = what the modpath functor last received (cur_vec4_). It receives the bit through vvp's part select
    # (vvp/part.cc vvp_fun_part_sa: a change schedules ONE propagation at the end of the active queue, which vvp fills with
    # EVERY nonblocking update of the time step first -- schedule.cc moves the whole nbassign list at once), so it sees the
    # bit after all of the step's input changes: here a zero-delay nonblocking update (mc), queued behind the step's
    # pending ones, triggers the check.  The event (vvp: schedule_generic, the ACTIVE queue of its time, so before that
    # time's nonblocking updates -- a cascade's D=0 ICBUF then joins them) is a nonblocking update 1 ps early (mt) whose
    # process waits #1 and sends mq: it resumes in the active region of the event's time.  Two events at one time send
    # the same mq (one is enough); events at least 1 ps apart each get theirs.  Delay 0 sends at once.
    ini = []
    for k in range(n):
        x = "%s[%d]" % (oexpr[ob], k)
        v = "%s_%d" % (ob, k)
        sch = ("if (%s !== mq_%s) begin mq_%s = %s; mp_f = mp_d_%s(1'b0); if (mp_f == 0) mp_%s[%d] = mq_%s; "
               "else begin mp_sq = mp_sq + 1; mt_%s <= #(mp_f - 1) mp_sq; end end") % (x, v, v, x, ob, ob, k, v, v)
        em.append("    reg [31:0] mc_%s, mt_%s; reg mq_%s = 1'bx;" % (v, v, v))
        em.append("    always @(%s) begin mp_cq = mp_cq + 1; mc_%s <= mp_cq; end always @(mc_%s) %s" % (x, v, v, sch))
        em.append("    always @(mt_%s) begin #1; mp_%s[%d] = mq_%s; end" % (v, ob, k, v))
        ini.append("        " + sch)
    # time 0: the internal value leaves x before the always above may be waiting on it
    em.append("    initial begin #0; #0;\n" + "\n".join(ini) + "\n    end")
dsp_sp = body + "\n".join(em) + "\n" + dsp[ep:]
assert "specify" not in dsp_sp.replace("specify block", "")


DSP_REGS = ("AREG", "BREG", "CREG", "MREG", "PREG")
DSP_GEN_HEAD = "    generate\n      if (AREG == 0 && BREG == 0 && CREG == 0 && MREG == 0 && PREG == 0) begin : g_comb\n"
DSP_GEN_MID = "      end else begin : g_reg\n"
DSP_GEN_TAIL = "      end\n    endgenerate\n"


def dsp_resolve_reg(v, ovr):
    """CVC 7.00b ignores the declaration initializers of regs inside a generate block (t_init/t.v: `reg [7:0] qr = 8'd5`
    in a generate branch stays x until written; vvp starts it at 5), so the registered DSP pipeline (g_reg: a1r = 0, ...)
    started x and stayed x through PREG feedback. A variant with any of AREG/BREG/CREG/MREG/PREG != 0 gets g_reg's body
    in place of the generate (the branch the generate would elaborate; hierarchical names lose the g_reg. level)."""
    if all(int(ovr.get(k, "0")) == 0 for k in DSP_REGS):
        return v
    a = v.index(DSP_GEN_HEAD); b = v.index(DSP_GEN_MID, a); c = v.index(DSP_GEN_TAIL, b)
    assert v.count(DSP_GEN_HEAD) == 1 and "generate" not in v[b + len(DSP_GEN_MID):c]
    return v[:a] + "    // cvc_prep.py: g_reg resolved (registered variant)\n" + v[b + len(DSP_GEN_MID):c] + v[c + len(DSP_GEN_TAIL):]


def mod_variant(text, mod, name, ovr):
    """text (module mod) with every parameter in ovr given the instance's value as its default, renamed to name"""
    used = set()
    v = re.sub(r"^(    parameter\b)([^;]*)(;)", lambda mm: mm.group(1) + set_vals(mm.group(2), ovr, used) + mm.group(3),
               text, flags=re.M)
    assert used == set(ovr), sorted(set(ovr) - used)
    if mod == DSP:
        v = dsp_resolve_reg(v, ovr)
    return v.replace("module %s (" % mod, "module %s (" % name, 1)


def param_names(text):
    names = set()
    for st in re.finditer(r"^    parameter\b([^;]*);", text, re.M):
        names.update(re.match(r"\s*(?:integer\s+|\[[^\]]*\]\s*)?(\w+)", it).group(1) for it in split_top(st.group(1)))
    return names


pr = pr[:d] + dsp_sp + pr[de:]
# ---- RAMB18E1_RAMB18E1: the same split crash (its `generate if (PORTB)` port B; binary_search s1: SIGSEGV at 0.4 s),
# so one module per distinct #() set too. Under GLS_TRANSPORT_IC (the baked build) it has no specify block in effect.
RAM = "RAMB18E1_RAMB18E1"
r0 = pr.index("module %s (" % RAM)
ram_txt = pr[r0:pr.index("endmodule\n", r0) + len("endmodule\n")]
VARMODS = {DSP: (dsp_sp, param_names(dsp_sp)), RAM: (ram_txt, param_names(ram_txt))}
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

# ---- netlist: DSP48E1_DSP48E1 / RAMB18E1_RAMB18E1 #(...) c_N ( -> <module>__V<k> c_N ( (instance names, so
# hierarchical paths, unchanged); the variants go into prims.v, one per distinct parameter set
for mod, (mtxt, mpn) in VARMODS.items():
    mvar = {}

    def msub(mm):
        ovr = dict(re.findall(r"\.(\w+)\(([^)]*)\)", mm.group(2)))
        assert set(ovr) <= mpn, sorted(set(ovr) - mpn)
        k = tuple(sorted(ovr.items()))
        if k not in mvar:
            mvar[k] = "%s__V%d" % (mod, len(mvar))
        cnt[mod + " instances"] = cnt.get(mod + " instances", 0) + 1
        return "%s%s %s" % (mm.group(1), mvar[k], mm.group(3))

    nl2 = re.sub(r"^(\s*)%s #\((.*?)\) (c_\w+ \()" % mod, msub, nl2, flags=re.M)
    assert not re.search(r"\b%s #" % mod, nl2), mod
    if mvar:
        cnt[mod + " variants"] = len(mvar)
        with open(os.path.join(out, "prims.v"), "a") as f:
            f.write("\n// ---- cvc_prep.py: one %s per distinct #() set of %s, defaults = the instance's values ----\n"
                    % (mod, os.path.basename(nin)))
            for k, name in mvar.items():
                f.write(mod_variant(mtxt, mod, name, dict(k)))
open(os.path.join(out, os.path.basename(nin)), "w").write(nl2)
for k in sorted(cnt):
    print(k, cnt[k])
