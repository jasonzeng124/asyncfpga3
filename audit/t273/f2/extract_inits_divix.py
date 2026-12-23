#!/usr/bin/env python3
"""Auditor's own INIT extraction for formal A118 (T273 helper f2; method of T272 helper f's extract_inits.py).
Reads research (read-only): finds each LUT instance DivIx.lean uses, restricts its INIT by tied pins (LUT6_2 split:
O5 = INIT[31:0] over I4..I0, O6 = INIT[63:32] with I5 = 1, as cells/sim/bd_prims_sim.v's LUT6_2 model), and compares
with the constant + pin roles DivIx.lean uses (parsed from the Lean file itself).
Usage: extract_inits_divix.py <research tree> <DivIx.lean>"""
import re, sys
R, LF = sys.argv[1], sys.argv[2]
lean = open(LF).read()

def find_inst(src, name, kind_hint=None):
    src = re.sub(r"//[^\n]*", "", src)
    pat = r"(LUT[0-9](?:_2)?)\s*#\s*\(\s*\.INIT\(\s*(\d+)'h([0-9A-Fa-f_]+)\)\s*\)\s*" + re.escape(name) + r"\s*\((.*?)\);"
    ms = list(re.finditer(pat, src, re.S))
    assert len(ms) == 1, (name, len(ms))
    m = ms[0]
    return m.group(1), int(m.group(2)), int(m.group(3).replace("_", ""), 16), dict(re.findall(r"\.(I\d|O\d?)\(([^)]*)\)", m.group(4)))

def py_inst(text, name):
    """bdc emits Verilog from Python f-strings: rebuild the instance text from the f-string pieces."""
    # join consecutive f-string literals on the lines that mention the instance
    lines = text.splitlines()
    for i, l in enumerate(lines):
        if re.search(r"LUT\w*\s*#\(\.INIT\([^)]*\)\)\s*%s\b" % name, l):
            chunk = l
            j = i
            while ");" not in chunk and j + 1 < len(lines):
                j += 1
                chunk += lines[j]
            s = "".join(re.findall(r'f?"([^"]*)"', chunk))
            s = re.sub(r"\{([^}]*)\}", lambda m: m.group(1), s)   # {join} -> join
            return s
    raise SystemExit("not found %s" % name)

def restrict(init, width, pins, out):
    n = {4: 2, 16: 4, 32: 5, 64: 6}[width]
    if out == "O5":
        init, n = init & 0xFFFFFFFF, 5
    elif out == "O6" and "O5" in pins:
        assert pins.get("I5", "").strip() == "1'b1", pins
        init, n = init >> 32, 5
    elif width == 64 and pins.get("I5", "").strip() == "1'b0":   # plain LUT6 with I5 tied 0
        init, n = init & 0xFFFFFFFF, 5
    return n, init

rows = []
def check(label, kind, width, init, pins, out, lean_const, roles, lean_nbits):
    n, r = restrict(init, width, pins, out)
    ok_const = (r == lean_const) and n == lean_nbits
    in_lean = re.search(r"0x0*%X\b" % lean_const, lean, re.I) is not None
    role_ok = all(pins.get(p, "").strip() == v for p, v in roles.items())
    rows.append("%-26s %-7s INIT %d'h%X -> %s restricted (%d pins) 0x%X | Lean 0x%X (in DivIx.lean: %s) %s | pins %s %s" % (
        label, kind, width, init, out, n, r, lean_const, in_lean, "MATCH" if ok_const else "MISMATCH",
        {k: pins.get(k, "").strip() for k in sorted(roles)}, "roles MATCH" if role_ok else "roles MISMATCH"))
    return ok_const and in_lean and role_ok

allok = True
# 1. divider uhold, divack_recut (R1): emitted from the patch's added line (Python f-string)
pt = open(R + "/research/data/signoff/R1/divack_recut_noknob.patch").read()
added = "\n".join(l[1:] for l in pt.splitlines() if l.startswith("+") and not l.startswith("+++"))
v = py_inst(added, "uhold")
k, w, init, pins = find_inst(v, "uhold")
assert k == "LUT6_2"
allok &= check("divack_recut uhold O5", k, w, init, pins, "O5", 0xEEEEEEEE,
               {"I0": "join", "I1": "ack", "I2": "1'b0", "I3": "1'b0", "I4": "1'b0", "I5": "1'b1", "O5": "tp[0]"}, 5)
allok &= check("divack_recut uhold O6", k, w, init, pins, "O6", 0xCCCCCCCC,
               {"I0": "join", "I1": "ack", "O6": "ack_out"}, 5)
# call site: join=joined, ack=z_ack, ack_out=join_ack, and bd_join's .ack is join_ack (senders read the ack via O6)
cs = re.search(r'div_datapath\(op, width, join="joined", ack="z_ack", ack_out="join_ack"\)', added) is not None
bj = ".ack({join_ack})" in added and 'join_ack = "join_ack"' in added
rows.append("divack_recut call site: join=joined ack=z_ack ack_out=join_ack: %s; bd_join .ack = join_ack (O6) for DIV: %s" % (cs, bj))
allok &= cs and bj
# 2. today's divider uhold (research HEAD bdc/compute.py): LUT2 4'he
cp = open(R + "/bdc/compute.py").read()
v = py_inst(cp, "uhold")
k, w, init, pins = find_inst(v, "uhold")
rows.append("HEAD bdc/compute.py uhold: %s %d'h%X pins %s (lut2_race_dips models O = joined | ack; Lean has no INIT for it)" % (k, w, init, pins))
allok &= (k == "LUT2" and init == 0xE and pins.get("I0") == "join" and pins.get("I1") == "ack")
# 3. arbiter ustate (cells/rtl/bd_arb.v, module bd_arbiter)
arb = open(R + "/cells/rtl/bd_arb.v").read()
arb_mod = arb[arb.index("module bd_arbiter"):]
k, w, init, pins = find_inst(arb_mod, "ustate")
allok &= check("bd_arbiter ustate O5 R0", k, w, init, pins, "O5", 0xACACACAC,
               {"I0": "r1", "I1": "r2", "I2": "q", "I3": "rst", "I4": "A0", "O5": "R0"}, 5)
allok &= check("bd_arbiter ustate O6 q", k, w, init, pins, "O6", 0xFFF0FFB2,
               {"I0": "r1", "I1": "r2", "I2": "q", "I3": "rst", "I4": "A0", "I5": "1'b1", "O6": "q"}, 5)
# 4. bd_mux (cells/rtl/bd_mux.v)
mux = open(R + "/cells/rtl/bd_mux.v").read()
k, w, init, pins = find_inst(mux, "uj0")
allok &= check("bd_mux uj0", k, w, init, pins, "O", 0x0000AE08,
               {"I0": "x_req", "I1": "ctl_req", "I2": "s", "I3": "j0", "I4": "rst", "I5": "1'b0", "O": "j0"}, 5)
k, w, init, pins = find_inst(mux, "uj1")
allok &= check("bd_mux uj1", k, w, init, pins, "O", 0x0000EA80,
               {"I0": "y_req", "I1": "ctl_req", "I2": "s", "I3": "j1", "I4": "rst", "I5": "1'b0", "O": "j1"}, 5)
k, w, init, pins = find_inst(mux, "uor")
allok &= check("bd_mux uor", k, w, init, pins, "O", 0xE, {"I0": "j0", "I1": "j1"}, 2)
# 5. the LUT6_2 model: O5 from INIT[31:0] over I4..I0; O6 from INIT[63:32] when I5 = 1
sim = open(R + "/cells/sim/bd_prims_sim.v").read()
m = sim[sim.index("module LUT6_2"):]
m = m[:m.index("endmodule")]
o6 = "wire [31:0] s5 = I5 ? INIT[63:32] : INIT[31:0];" in m
o5 = "wire [15:0] t4 = I4 ? INIT[31:16] : INIT[15:0];" in m
rows.append("cells/sim LUT6_2 model: O6 half select by I5 (INIT[63:32] at I5=1): %s; O5 from INIT[31:0] by I4..I0: %s" % (o6, o5))
allok &= o6 and o5
# 6. Lean pin roles as used in DivIx's statements (bit indices), read from the file
want = [("uhold_o5_masked", ["m.testBit 0 = true", "m.testBit 2 = false", "m.testBit 3 = false", "m.testBit 4 = false"]),
        ("uhold_o6_is_ack", ["m.testBit 1"]),
        ("q_held_A0", ["m.testBit 3 = false", "m.testBit 4 = true", "= m.testBit 2"]),
        ("mux_joins_exclusive", ["m.testBit 3 = false", "m.testBit 4 = false", "m.testBit 2 = false", "m.testBit 2 = true"]),
        ("r0_fall_held", ["m.testBit 2 = false", "m.testBit 1 = false", "m.testBit 2 = true", "m.testBit 0 = false"])]
for th, frags in want:
    i = lean.index("theorem " + th)
    body = lean[i:lean.index(":= by", i)]
    miss = [f for f in frags if f not in body]
    rows.append("Lean %s uses %s: %s" % (th, frags, "present" if not miss else "MISSING %s" % miss))
    allok &= not miss
print("\n".join(rows))
print("ALL MATCH" if allok else "SOME MISMATCH")
