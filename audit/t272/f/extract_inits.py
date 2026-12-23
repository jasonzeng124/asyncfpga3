#!/usr/bin/env python3
"""Auditor's own INIT extraction (T272 helper f): read research's RTL (read-only), find each LUT instance the Lean
Ix.lean names, restrict its INIT by its tied pins (and split LUT6_2 into O5 = INIT[31:0], O6 = INIT[63:32] with I5=1),
and compare with the constant + pin roles Ix.lean uses. Usage: extract_inits.py <research tree> <Ix.lean>"""
import re, sys
R, IX = sys.argv[1], sys.argv[2]

def inst(path, name):
    src = open(path).read()
    src = re.sub(r"//[^\n]*", "", src)
    m = re.search(r"(LUT[0-9](?:_2)?)\s*#\s*\(\s*\.INIT\(\s*(\d+)'h([0-9A-Fa-f_]+|\{[^)]*)\)\s*\)\s*" + re.escape(name) + r"\s*\((.*?)\);", src, re.S)
    if not m:
        raise SystemExit("not found %s in %s" % (name, path))
    kind, width, init, body = m.group(1), int(m.group(2)), int(m.group(3).replace("_", ""), 16), m.group(4)
    pins = dict(re.findall(r"\.(I\d|O\d?)\(([^)]*)\)", body))
    return kind, width, init, pins

def restrict(init, width, pins, out):
    """-> (k, init restricted to the non-constant pins I0..I(k-1) after dropping tied HIGH pins I5 for LUT6_2)"""
    n = {2: 1, 4: 2, 16: 4, 32: 5, 64: 6}[width]
    tied = {}
    for i in range(n):
        v = pins.get("I%d" % i, "").strip()
        if v in ("1'b0", "1'b1"):
            tied[i] = int(v[-1])
    if out == "O5":         # LUT6_2: O5 is the LUT5 on INIT[31:0], I5 ignored
        init, n = init & 0xFFFFFFFF, 5
        tied.pop(5, None)
    elif out == "O6" and width == 64 and "O5" in pins:
        assert tied.get(5) == 1, pins
        init, n = init >> 32, 5
        tied.pop(5, None)
    # drop TRAILING tied pins (highest index first) so the Lean's k-pin view is a prefix of I0..
    k = n
    while k > 0 and (k - 1) in tied:
        b = tied.pop(k - 1)
        half = 1 << (k - 1)
        init = (init >> half) & ((1 << half) - 1) if b else init & ((1 << half) - 1)
        k -= 1
    return k, init, tied       # tied: remaining tied pins below k (the Lean must hold them in fx)

cases = [  # (label, file, instance, output, Lean k, Lean INIT, roles from the Lean docstring)
    ("bd_c2", "cells/rtl/bd_ce.v", "u", "O", 4, 0x00E8, "I0 a, I1 b, I2 q, I3 rst"),
    ("bd_c3", "cells/rtl/bd_ce.v", "u#bd_c3", "O", 5, 0x0000FE80, "I0-I2 inputs, I3 q, I4 rst"),
    ("bd_c4", "cells/rtl/bd_ce.v", "u#bd_c4", "O", 6, 0x00000000FFFE8000, "I0-I3 inputs, I4 q, I5 rst"),
    ("bd_c2n_split(O6 q)", "cells/rtl/bd_ce.v", "u#bd_c2n_split", "O6", 4, 0x00B2, "I0 req_in(a), I1 c_next(b), I2 state, I3 rst"),
    ("bd_c2n_split(O5 h)", "cells/rtl/bd_ce.v", "u#bd_c2n_split", "O5", 4, 0x00B2, "same; O5 h is the state loop"),
    ("bd_steer req0", "cells/rtl/bd_ctl.v", "u#bd_steer", "O5", 5, 0x22222222, "I0 req, I1 s, I2-I4 tied 0"),
    ("bd_steer req1", "cells/rtl/bd_ctl.v", "u#bd_steer", "O6", 5, 0x88888888, "I0 req, I1 s, I2-I4 tied 0"),
    ("bd_mux uj0", "cells/rtl/bd_mux.v", "uj0", "O", 5, 0x0000AE08, "I0 x_req, I1 ctl_req, I2 s, I3 j, I4 rst"),
    ("bd_mux uj1", "cells/rtl/bd_mux.v", "uj1", "O", 5, 0x0000EA80, "I0 y_req, I1 ctl_req, I2 s, I3 j, I4 rst"),
    ("bd_mux uor", "cells/rtl/bd_mux.v", "uor", "O", 2, 0xE, "I0 j0, I1 j1"),
    ("bd_merge uor", "cells/rtl/bd_merge.v", "uor", "O", 2, 0xE, "I0 x_req, I1 y_req"),
    ("bd_delay LUT1", "cells/rtl/bd_latch.v", "u#LUT1", "O", 1, 0x2, "I0"),
    ("bd_delay_gated", "cells/rtl/bd_latch.v", "u#gated", "O", 2, 0x8, "I0 s[i], I1 gate"),
    ("station udone done", "bdc/mem.py", "udone", "O6", 5, 0x00C800C8, "I0 p_ack, I1 joined, I2 done, I3 rst, I4 tied 0"),
    ("station udone p_req", "bdc/mem.py", "udone", "O5", 5, 0x0C0C0C0C, "same"),
    ("arbiter ugrant g1", "cells/rtl/bd_arb.v", "ugrant#bd_arbiter", "O5", 5, 0xA0A0A0A0, "I0 r1, I1 r2, I2 q, I3/I4 tied 0"),
    ("arbiter ugrant g2", "cells/rtl/bd_arb.v", "ugrant#bd_arbiter", "O6", 5, 0x0C0C0C0C, "same"),
    ("arbiter ustate R0", "cells/rtl/bd_arb.v", "ustate#bd_arbiter", "O5", 5, 0xACACACAC, "I0 r1, I1 r2, I2 q, I3 rst, I4 A0"),
    ("arbiter ustate q", "cells/rtl/bd_arb.v", "ustate#bd_arbiter", "O6", 5, 0xFFF0FFB2, "same"),
]

def find(path, spec):
    name, _, mod = spec.partition("#")
    full = R + "/" + path
    if not mod:
        return inst(full, name)
    src = re.sub(r"//[^\n]*", "", open(full).read())
    if mod in ("LUT1", "gated"):
        if mod == "LUT1":
            m = re.search(r"module bd_delay\b.*?endmodule", src, re.S).group(0)
            mm = re.search(r"LUT1\s*#\s*\(\.INIT\(2'h(\w)\)\)\s*u\s*\((.*?)\);", m, re.S)
            return "LUT1", 2, int(mm.group(1), 16), dict(re.findall(r"\.(I\d|O\d?)\(([^)]*)\)", mm.group(2)))
        m = re.search(r"module bd_delay_gated\b.*?endmodule", src, re.S).group(0)
        mm = re.search(r"LUT2\s*#\s*\(\.INIT\(4'h(\w)\)\)\s*u\s*\((.*?)\);", m, re.S)
        return "LUT2", 4, int(mm.group(1), 16), dict(re.findall(r"\.(I\d|O\d?)\(([^)]*)\)", mm.group(2)))
    m = re.search(r"module " + re.escape(mod) + r"\b.*?endmodule", src, re.S).group(0)
    import tempfile, os
    fd, tmp = tempfile.mkstemp(suffix=".v"); os.write(fd, m.encode()); os.close(fd)
    r = inst(tmp, name); os.unlink(tmp); return r

ix = open(IX).read()
bad = 0
def rtl_fn(init, width, pins, out):
    """RTL LUT function of I0..I5 values (tied pins forced to their tie), for output out"""
    def f(bits):
        b = list(bits) + [0] * 6
        for i in range(6):
            v = pins.get("I%d" % i, "").strip()
            if v in ("1'b0", "1'b1"):
                b[i] = int(v[-1])
        if out == "O5":
            a = sum(b[i] << i for i in range(5)); return (init >> a) & 1
        n = {2: 1, 4: 2, 16: 4, 32: 5, 64: 6}[width]
        a = sum(b[i] << i for i in range(n)); return (init >> a) & 1
    return f
for label, path, spec, out, k, lean_init, roles in cases:
    kind, width, init, pins = find(path, spec)
    f = rtl_fn(init, width, pins, out)
    ties = {i: int(pins["I%d" % i].strip()[-1]) for i in range(6) if pins.get("I%d" % i, "").strip() in ("1'b0", "1'b1")}
    # every address of the Lean's k pins that agrees with the RTL ties: Lean INIT bit == RTL output
    diff = [a for a in range(1 << k) if all(((a >> i) & 1) == v for i, v in ties.items() if i < k)
            and ((lean_init >> a) & 1) != f([(a >> i) & 1 for i in range(k)])]
    # RTL pins above the Lean's k must be tied (else the Lean drops a live pin)
    live_above = [i for i in range(k, 6) if ("I%d" % i) in pins and i not in ties and not (out in ("O5", "O6") and i == 5)]
    present = re.search(r"0x0*%X\b" % lean_init, ix, re.I) is not None
    ok = not diff and not live_above and present
    bad += not ok
    pinstr = " ".join("%s=%s" % (p, pins[p].strip()) for p in sorted(pins))
    print("%-20s %-4s %-6s RTL %d'h%0*X %s | Lean k=%d 0x%X (in Ix.lean: %s) ties<k=%s disagreeing addrs=%d live pins above k=%s | Lean roles: %s | RTL pins: %s" % (
        label, "OK" if ok else "DIFF", kind, width, width // 4, init, out, k, lean_init, "yes" if present else "NO",
        {i: v for i, v in ties.items() if i < k}, len(diff), live_above, roles, pinstr))
# FASTFALL / FASTRISE / SYMTRIM side INITs from bd_delay's localparam
src = open(R + "/cells/rtl/bd_latch.v").read()
m = re.search(r"SIDE_INIT\s*=\s*FASTRISE\s*\?\s*4'h(\w)\s*:\s*\(FASTFALL\s*\?\s*4'h(\w)\s*:\s*4'h(\w)\)", src)
print("bd_delay SIDE_INIT: FASTRISE 4'h%s (Lean 0xE), FASTFALL 4'h%s (Lean 0x8), else/SYMTRIM 4'h%s (Lean 0xA); side LUT2 pins I0 s[i], I1 a" % m.groups())
bad += m.groups() != ("E", "8", "A")
print("MISMATCHES:", bad)
