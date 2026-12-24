#!/usr/bin/env python3
"""cf.py MODE SRC_DIR DST_DIR -- PROGRAM 13 a (helper h13a) counterfactual placements of a staged MILP pick (export.mlir;
vec.hex and est.txt copied so loops.py can run on DST_DIR; its est.txt comparison is expected to DIFFER):
  nofifo   every FIFO_BREAK_NONE buffer (the MILP's transparent slack FIFOs) removed: its uses read its input
  fifo1    every FIFO_BREAK_NONE / FIFO_BREAK_DV buffer cut to 1 slot
Prints how many buffers / slots were changed."""
import re
import shutil
import sys

mode, src, dst = sys.argv[1:4]
import os
os.makedirs(dst, exist_ok=True)
for f in ("vec.hex", "est.txt"):
    shutil.copy(os.path.join(src, f), os.path.join(dst, f))
s = open(os.path.join(src, "export.mlir")).read()
BUF = re.compile(r"^\s*(%[\w#]+) = buffer (%[\w#]+), bufferType = (FIFO_BREAK_NONE|FIFO_BREAK_DV), numSlots = (\d+)(.*)$", re.M)
n = slots = 0
if mode == "nofifo":
    ren = {}
    lines = []
    for l in s.split("\n"):
        m = BUF.match(l)
        if m and m.group(3) == "FIFO_BREAK_NONE":
            ren[m.group(1)] = m.group(2)
            n += 1
            slots += int(m.group(4))
            continue
        lines.append(l)
    def res(x):
        while x in ren:
            x = ren[x]
        return x
    s2 = "\n".join(lines)
    if ren:
        pat = re.compile(r"(%[\w]+)(?![\w])")
        s2 = pat.sub(lambda m: res(m.group(1)), s2)
elif mode == "fifo1":
    def sub(m):
        global n, slots
        if int(m.group(4)) > 1:
            n += 1
            slots += int(m.group(4)) - 1
        return m.group(0).replace("numSlots = %s" % m.group(4), "numSlots = 1")
    s2 = BUF.sub(sub, s)
else:
    sys.exit("mode?")
open(os.path.join(dst, "export.mlir"), "w").write(s2)
print("%s %s: %d buffers changed, %d slots removed" % (mode, src.split("/dyn38/")[-1], n, slots))
