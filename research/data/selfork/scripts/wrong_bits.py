#!/usr/bin/env python3
"""wrong_bits.py ROUTED_JSON FASM_IN OUT_JSON OUT_FASM [LINK_RX] -- the routed negative control of BDC_SEL_INIT: the SAME
route (placement, routing, every delay line, the SDF) with only the reset value of each init link (bdc_pipe_init,
ulink_*) inverted, by bits alone.  Each init link stage's latch is one bd_latch_rst LUT (cells/rtl/bd_latch.v:
<link>.many.stage[i].u.lat.gbit[0].u, logical I0 d, I1 en, I2 q, I3 rst): every INIT bit whose address has I3 = 1 is
inverted, so with rst = 1 the latch shows NOT R; with rst = 0 the function (en ? d : q) is unchanged.  The FASM LUT INIT of
each touched site is recomputed from the edited cells with cells/verify/fasm_audit.py's expected_lut_bits (as
research/tools/auto/trim_lines.py does).  The holding controller (ctl.u.u, INIT FFB2) is untouched: the link still comes
up holding a token, of the wrong value -- what BDC_SEL_INIT_WRONG=1 emits.  Prints one line per cell, exit 1 if none."""
import json, os, re, sys
REPO = os.environ.get("REPO") or os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "wt"))
sys.path.insert(0, os.path.join(REPO, "cells", "verify"))
import fasm_audit as FA  # noqa: E402

rj, fin, oj, of = sys.argv[1:5]
lrx = re.compile(sys.argv[5] if len(sys.argv) > 5 else r"^ulink_")
d = json.load(open(rj))
top = [m for m in d["modules"].values() if any("NEXTPNR_BEL" in c.get("attributes", {}) for c in m.get("cells", {}).values())][0]
cells = top["cells"]
RX = re.compile(r"^bridge_i\.udut\.(\w+)\.many\.stage\[(\d+)\]\.u\.lat\.gbit\[0\]\.u$")
touched = set()
for n, c in sorted(cells.items()):
    m = RX.match(n)
    if not m or not lrx.search(m.group(1)):
        continue
    s = c["parameters"]["INIT"]
    w = len(s)
    v = int(s, 2)
    nv = v
    for a in range(w):
        if a & 8:
            nv ^= 1 << a
    # check: rst=1 -> NOT the old reset value; rst=0 -> en ? d : q (I4 = I5 = 0)
    old_r = (v >> 8) & 1
    for a in range(16):
        dd, en, q, rst = a & 1, (a >> 1) & 1, (a >> 2) & 1, (a >> 3) & 1
        want = (1 - old_r) if rst else (dd if en else q)
        assert a < w and ((nv >> a) & 1) == want, (n, s, a)
    c["parameters"]["INIT"] = format(nv, "0%db" % w)
    touched.add(n)
    print("flip %s: reset %d -> %d (INIT %s -> %s)" % (n, old_r, 1 - old_r, s, c["parameters"]["INIT"]))
if not touched:
    sys.exit("wrong_bits: no init link latch matched")
sites = FA.load_sites()
slots = {}
for cn, c in cells.items():
    m = FA.RE_BEL.match(c["attributes"].get("NEXTPNR_BEL", "")) if c["type"] == "SLICE_LUTX" else None
    if m:
        slots.setdefault((m.group(1), m.group(2)), {})[m.group(3)] = (cn, c)
repl = {}
for (site, letter), slot in slots.items():
    if not any(cn in touched for cn, _ in slot.values()):
        continue
    feat = "%s.%sLUT.INIT[63:0]" % (FA.slice_prefix(site, sites), letter)
    repl[feat] = FA.expected_lut_bits(slot.get("6", (None, None))[1], slot.get("5", (None, None))[1])
out, changed, seen = [], 0, set()
for ln in open(fin).read().splitlines():
    name = ln.split("=", 1)[0].strip()
    if name in repl:
        new = "%s = 64'b%s" % (name, format(repl[name], "064b"))
        changed += new != ln
        ln = new
        seen.add(name)
    out.append(ln)
for name in sorted(set(repl) - seen):
    if repl[name]:
        out.append("%s = 64'b%s" % (name, format(repl[name], "064b")))
        changed += 1
open(of, "w").write("\n".join(out) + "\n")
json.dump(d, open(oj, "w"), indent=None)
print("wrong_bits: %d latch cell(s) flipped, %d FASM LUT INIT line(s) changed" % (len(touched), changed))
if changed != len(repl):
    sys.exit("wrong_bits: %d site(s) touched but %d FASM line(s) changed" % (len(repl), changed))
