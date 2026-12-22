#!/usr/bin/env python3
"""sdf_scale_line.py IN OUT REGEX F: every IOPATH of an instance matching REGEX, and every INTERCONNECT into one, x F
(all three corner numbers, rise and fall; rounded to int).  A stand-in for a route whose line came out short."""
import re, sys
src, dst, rx, f = sys.argv[1], sys.argv[2], re.compile(sys.argv[3]), float(sys.argv[4])
RI = re.compile(r"\(INSTANCE\s+(\S*?)\)")
num = re.compile(r"\((\d+):(\d+):(\d+)\)")
sc = lambda m: "(%d:%d:%d)" % tuple(int(round(int(x) * f)) for x in m.groups())
inst, n_io, n_ic = None, 0, 0
with open(src) as fi, open(dst, "w") as fo:
    for ln in fi:
        m = RI.search(ln)
        if m:
            inst = m.group(1).replace("\\", "")
        if "(IOPATH" in ln and inst and rx.search(inst):
            ln = num.sub(sc, ln); n_io += 1
        elif "(INTERCONNECT" in ln:
            parts = ln.split()
            if len(parts) >= 3 and rx.search(parts[2].replace("\\", "").rpartition("/")[0]):
                ln = num.sub(sc, ln); n_ic += 1
        fo.write(ln)
print("scaled %d IOPATH, %d INTERCONNECT lines by %g" % (n_io, n_ic, f))
