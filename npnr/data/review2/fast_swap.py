#!/usr/bin/env python3
"""fast_swap.py IN.sdf OUT.sdf -- a copy of an xray SDF in which every arc whose FAST_MIN (first triple column) exceeds
its FAST_MAX comment gets the conservative interval: FAST_MIN := min(FAST_MIN, FAST_MAX) per triple and
FAST_MAX := max over (FAST_MAX, every triple's FAST_MIN). Every other line is copied byte for byte. Prints the arcs
changed."""
import re, sys
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")
n = 0
with open(sys.argv[1]) as f, open(sys.argv[2], "w") as o:
    for ln in f:
        m = RE_FMAX.search(ln)
        if m and ("(INTERCONNECT" in ln or "(IOPATH" in ln):
            fmax = int(m.group(1))
            fmins = [int(t.group(1)) for t in RE_TRI.finditer(ln)]
            if fmins and max(fmins) > fmax:
                n += 1
                hi = max(fmins + [fmax])
                ln2 = RE_TRI.sub(lambda t: "(%d:%s:%s)" % (min(int(t.group(1)), fmax), t.group(2), t.group(3)), ln)
                ln2 = RE_FMAX.sub("/* FAST_MAX %d */" % hi, ln2)
                print("swap:", ln.strip()[:150])
                ln = ln2
        o.write(ln)
print("changed", n, file=sys.stderr)
