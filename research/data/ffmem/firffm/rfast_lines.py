#!/usr/bin/env python3
"""rfast_lines.py RFAST_MACROS PAIR... -- PAIR = ARM_SIZES_VH:CTL_SIZES_VH. Per pair: total elements on the lines that
carry RFAST / FASTFALL in the arm's netlist (RFAST_MACROS: one BD_SZ_ macro per line) and on every other line, arm vs
control. Did the fast fall make its own lines (rule F: drained before the next rise) or the rest longer?"""
import re, sys
def sizes(p):
    return {m.group(1): int(m.group(2)) for m in (re.match(r"`define (BD_SZ_\S+) (\d+)", l) for l in open(p)) if m}
rf = set(l.strip() for l in open(sys.argv[1]) if l.strip())
T = [0, 0, 0, 0]
for pr in sys.argv[2:]:
    a, c = (sizes(x) for x in pr.split(":"))
    ra = sum(v for k, v in a.items() if k in rf); rc = sum(v for k, v in c.items() if k in rf)
    oa = sum(v for k, v in a.items() if k not in rf); oc = sum(v for k, v in c.items() if k not in rf)
    n = sum(1 for k in a if k in rf)
    print("%-70s RFAST lines (%d): arm %3d ctl %3d | other lines: arm %3d ctl %3d" % (pr.split("/results/")[-1][:70], n, ra, rc, oa, oc))
    T = [T[0] + ra, T[1] + rc, T[2] + oa, T[3] + oc]
print("TOTAL RFAST lines arm %d ctl %d (%.3f) | other arm %d ctl %d (%.3f)" % (T[0], T[1], T[0] / T[1], T[2], T[3], T[2] / T[3]))
