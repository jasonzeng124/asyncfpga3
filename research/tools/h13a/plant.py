#!/usr/bin/env python3
"""plant.py SRC_DIR DST_DIR UNIT OPERAND -- PROGRAM 13 a (helper h13a) known case for loops.py: a copy of a staged design
with ONE extra ONE_SLOT_BREAK_DV buffer (one opaque register) on operand OPERAND (an SSA name, e.g. %falseResult_5) of
the unit named UNIT (handshake.name). On a loop's back edge this adds exactly one register to that ring: a ring-bound
loop must then take one more cycle per back edge, loops.py's ring registers must rise by one and iterations in flight
must not. vec.hex / est.txt are copied (loops.py's est.txt comparison then DIFFERs, as it must)."""
import os
import re
import shutil
import sys

src, dst, unit, opnd = sys.argv[1:5]
os.makedirs(dst, exist_ok=True)
for f in ("vec.hex", "est.txt"):
    shutil.copy(os.path.join(src, f), os.path.join(dst, f))
out, n = [], 0
for l in open(os.path.join(src, "export.mlir")).read().split("\n"):
    if 'handshake.name = "%s"' % unit in l:
        m = re.search(r"\[(.*?)\]", l)
        ops = [x.strip() for x in m.group(1).split(",")]
        assert opnd in ops, (opnd, ops)
        ty = re.search(r"\[(<[^\]]*>)\] to (<[^>]*>)", l)
        rty = ty.group(2) if ty else re.search(r"to (<[^>]*>)\s*$", l).group(1)
        bb = re.search(r"handshake.bb = (\d+)", l).group(1)
        out.append('    %%h13plant = buffer %s, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 '
                   '{handshake.bb = %s : ui32, handshake.name = "h13plant"} : %s' % (opnd, bb, rty))
        l = l.replace("[%s]" % m.group(1), "[%s]" % ", ".join("%h13plant" if x == opnd else x for x in ops))
        n += 1
    out.append(l)
assert n == 1, n
open(os.path.join(dst, "export.mlir"), "w").write("\n".join(out))
print("planted one ONE_SLOT_BREAK_DV on %s of %s" % (opnd, unit))
