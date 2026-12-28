#!/usr/bin/env python3
"""stretch_do.py IN_XRAY_SDF OUT_XRAY_SDF FACTOR -- the NEGATIVE CONTROL's defect: every INTERCONNECT arc from a RAM
read-data pin (RAMB18E1 DOADO*/DOPADOP*) INTO A LATCH (a link's `lat` or a load's capture `ucap`: the wire that carries
a load's word to what captures it) scaled by FACTOR in all three values and in the FAST_MAX comment.  DO arcs into
anything else (another RAM's address through a station's port, the bench's read register) and every other line are
unchanged, so no other rule's data moves.  Prints the arc count."""
import re, sys
src, dst, f = sys.argv[1], sys.argv[2], float(sys.argv[3])
RE = re.compile(r"\(INTERCONNECT\s+(\S+)\s")
n = 0
with open(dst, "w") as o:
    for ln in open(src):
        m = RE.search(ln)
        if m and re.search(r"/DO(?:ADO|PADOP)\d+$", m.group(1).replace("\\", "")) and \
                re.search(r"\.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?/", ln.split(m.group(1), 1)[1].replace("\\", "")):
            ln = re.sub(r"\((-?\d+):(-?\d+):(-?\d+)\)",
                        lambda t: "(%s)" % ":".join(str(int(round(int(x) * f))) for x in t.groups()), ln)
            ln = re.sub(r"/\* FAST_MAX (-?\d+) \*/", lambda t: "/* FAST_MAX %d */" % int(round(int(t.group(1)) * f)), ln)
            n += 1
        o.write(ln)
print("stretched %d DO arc(s) x%g" % (n, f))
sys.exit(0 if n else 1)
