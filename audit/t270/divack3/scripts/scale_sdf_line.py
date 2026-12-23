#!/usr/bin/env python3
"""scale_sdf_line.py IN OUT REGEX F: stand-in for a route whose line came out shorter/longer: every IOPATH of an instance
whose (unescaped) name matches REGEX and every INTERCONNECT whose destination instance matches it, x F (each number
rounded to int).  Auditor's own version (same idea as research's sdf_scale_line.py)."""
import re, sys
src, dst, rx, f = sys.argv[1], sys.argv[2], re.compile(sys.argv[3]), float(sys.argv[4])
inst = None; n_io = n_ic = 0
num = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
def sc(m): return "(%s)" % ":".join(str(int(round(int(x) * f))) for x in m.groups())
with open(src) as fi, open(dst, "w") as fo:
    for ln in fi:
        s = ln.strip()
        if s.startswith("(INSTANCE"):
            inst = s[len("(INSTANCE"):].strip().rstrip(")").strip().replace("\\", "")
        elif s.startswith("(IOPATH"):
            if inst and rx.search(inst):
                ln = num.sub(sc, ln); n_io += 1
        elif s.startswith("(INTERCONNECT"):
            parts = s.split()
            d = parts[2].replace("\\", "").rpartition("/")[0]
            if rx.search(d):
                ln = num.sub(sc, ln); n_ic += 1
        fo.write(ln)
print("scaled %d IOPATH, %d INTERCONNECT lines by %g" % (n_io, n_ic, f))
