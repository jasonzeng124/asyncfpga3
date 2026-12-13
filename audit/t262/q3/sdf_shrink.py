#!/usr/bin/env python3
"""T262 Q3: an SDF in which some delay lines act as if they were KEEP elements long: for each BASE=KEEP, every cell
<BASE>.chain.g[i].u with i >= KEEP gets 0 on its IOPATHs and on the INTERCONNECTs into it (the line's last hop out
keeps its wire).  Logic is untouched; only the timing of the padded elements goes.  usage: sdf_shrink.py IN OUT BASE=KEEP..."""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
spec = {}
for a in sys.argv[3:]:
    b, k = a.rsplit("=", 1); spec[b] = int(k)
rx = re.compile(r"(" + "|".join(re.escape(b) for b in spec) + r")\.chain\.g\\?\[(\d+)\\?\]\.u")
num = re.compile(r"\((-?[\d.]+):(-?[\d.]+):(-?[\d.]+)\)")
def gone(name):
    m = rx.search(name.replace("\\", ""))
    return m is not None and int(m.group(2)) >= spec[m.group(1)]
cur = None; n_io = n_ic = 0
out = open(dst, "w")
for line in open(src):
    m = re.search(r"\(INSTANCE\s*([^)]*)\)", line)
    if m: cur = m.group(1)
    if "(IOPATH" in line and cur and gone(cur):
        line = num.sub("(0:0:0)", line); n_io += 1
    elif "(INTERCONNECT" in line:
        p = line.split()
        if len(p) >= 3 and gone(p[2].rsplit("/", 1)[0]):
            line = num.sub("(0:0:0)", line); n_ic += 1
    out.write(line)
out.close()
print(f"sdf_shrink: {n_io} IOPATH and {n_ic} INTERCONNECT lines zeroed for {spec}")
