#!/usr/bin/env python3
"""T269: a row's two path sums (rows/*_pathsum.txt, FAST_MIN column) after sdf_split.py's scaling of the listed
instances / pins (rows/*_split.lst), with sdf_split's per-arc rounding to the ps and without it.
usage: split_sum.py PATHSUM SPLITLIST KR KS"""
import re, sys
ps, lst, kr, ks = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
R, S = set(), set()
for l in open(lst):
    p = l.split(None, 1)
    if len(p) == 2 and p[0] in ("R", "RP"): R.add(p[1].strip())
    if len(p) == 2 and p[0] in ("S", "SP"): S.add(p[1].strip())
sec, tot = None, {}
for l in open(ps):
    if l.startswith("REQUEST"): sec = "req"; continue
    if l.startswith("SELECT"): sec = "sel"; continue
    m = re.match(r"\s+(IC|IO)\s+\S+\s+(\d+)\s+(\d+)\s+cum\s+\d+\s+(\S+)\s+->\s+(\S+)", l)
    if not m or not sec: continue
    lo = int(m[2]); inst = m[5].rpartition("/")[0] if m[1] == "IC" else m[4]
    k, L = (kr, R) if sec == "req" else (ks, S)
    hit = inst in L or (m[1] == "IC" and m[5] in L)
    t = tot.setdefault(sec, [0, 0, 0.0])
    t[0] += lo; t[1] += int(round(lo * k)) if hit else lo; t[2] += lo * k if hit else lo
print("FAST_MIN t_req %d t_sel %d | split kr %g ks %g: t_req %d t_sel %d margin %+d (ps-rounded arcs, as the GLS SDF) ;"
      " unrounded %.0f / %.0f margin %+.0f" % (tot["req"][0], tot["sel"][0], kr, ks, tot["req"][1], tot["sel"][1],
      tot["req"][1] - tot["sel"][1], tot["req"][2], tot["sel"][2], tot["req"][2] - tot["sel"][2]))
