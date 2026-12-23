#!/usr/bin/env python3
"""tri_merge.py LO_SDF HI_SDF OUT [--dsp-from FILE] -- line-by-line merge of two xray SDFs of the same route (same
generator, same line structure): every triple becomes (lo:lo:hi), lo = LO_SDF's first value, hi = HI_SDF's first value
(for a uniform-column SDF (v:v:v) that is the column). With GLS / corner_sdf band b: b = 0 gives LO, b = 1 gives HI.
Special: LO_SDF = 'smin:<xray.sdf>' takes lo = the original xray SDF's middle value (SLOW_MIN) and hi = its third
(SLOW_MAX), HI_SDF ignored ('-')."""
import re, sys
RT = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
lo, hi, out = sys.argv[1:4]
if lo.startswith("smin:"):
    s = open(lo[5:]).read()
    open(out, "w").write(RT.sub(lambda m: "(%s:%s:%s)" % (m.group(2), m.group(2), m.group(3)), s)); sys.exit(0)
A, B = open(lo).read().split("\n"), open(hi).read().split("\n")
assert len(A) == len(B), (len(A), len(B))
o = []
for a, b in zip(A, B):
    ta, tb = RT.findall(a), RT.findall(b)
    assert len(ta) == len(tb) and RT.sub("", a) == RT.sub("", b), (a, b)
    it = iter(tb)
    o.append(RT.sub(lambda m: (lambda h: "(%s:%s:%s)" % (m.group(1), m.group(1), h[0]))(next(it)), a))
open(out, "w").write("\n".join(o))
