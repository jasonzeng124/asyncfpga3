#!/usr/bin/env python3
"""T269 esplit: own SDF scaler for the split replay (instead of band arithmetic).
usage: sdf_split.py IN.sdf OUT.sdf SPLIT.lst KR KS
SPLIT.lst lines (from paths.py):  "R <inst>" request-only instance, "S <inst>" select-only instance,
"RP <inst/pin>" / "SP <inst/pin>" the request / select pin of the shared gate (the steer LUT), whose LAST wire belongs
to its side.  Every IOPATH of an R instance and every INTERCONNECT into an R instance (or into the RP pin) is multiplied
by KR; S / SP likewise by KS.  All three columns of every triple are scaled (the GLS reads column 1, FAST_MIN, with
GLS_SDF_FIELD=min), rounded to the ps.  Nothing else changes.  Prints the number of arcs scaled per side."""
import re, sys
src, dst, lst, kr, ks = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4]), float(sys.argv[5])
R, S, RP, SP = set(), set(), set(), set()
for l in open(lst):
    if not l.strip() or l.startswith("#"): continue
    k, v = l.split(None, 1); v = v.strip()
    {"R": R, "S": S, "RP": RP, "SP": SP}[k].add(v)
assert not (R & S), "an instance on both sides"
unesc = lambda s: s.replace("\\", "")
RE_IC = re.compile(r"^(\s*\(INTERCONNECT\s+)(\S+)(\s+)(\S+)(\s+)(.*)$")
RE_INST = re.compile(r"\(INSTANCE\s*(.*?)\)")
RE_IO = re.compile(r"^(\s*\(IOPATH\s+\S+\s+\S+\s+)(.*)$")
RE_TRI = re.compile(r"\((\d+):(\d+):(\d+)\)")
def sc(rest, f):
    return RE_TRI.sub(lambda m: "(%s)" % ":".join(str(int(round(int(x) * f))) for x in m.groups()), rest)
n = {"R io": 0, "R ic": 0, "S io": 0, "S ic": 0}
inst = None
with open(dst, "w") as o:
    for line in open(src):
        m = RE_IC.match(line)
        if m:
            d = unesc(m.group(4)); di = d.rpartition("/")[0]
            f = None
            if d in RP or di in R: f, k = kr, "R ic"
            elif d in SP or di in S: f, k = ks, "S ic"
            if f is not None:
                line = m.group(1) + m.group(2) + m.group(3) + m.group(4) + m.group(5) + sc(m.group(6), f) + "\n"; n[k] += 1
            o.write(line); continue
        m = RE_INST.search(line)
        if m: inst = unesc(m.group(1).strip()); o.write(line); continue
        m = RE_IO.match(line)
        if m and inst is not None and (inst in R or inst in S):
            f, k = (kr, "R io") if inst in R else (ks, "S io")
            line = m.group(1) + sc(m.group(2), f) + "\n"; n[k] += 1
        o.write(line)
print("sdf_split: KR %g KS %g: %s; listed R %d S %d RP %d SP %d" % (kr, ks, n, len(R), len(S), len(RP), len(SP)))
