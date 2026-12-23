#!/usr/bin/env python3
"""estimate.py -- the 16 UMULI lines of the shipped v30 routes (v30_mul_lines.txt) at band 0.31: the farm's own A'j
"ps left" (a proxy for today's margin (a); exact for mul_example s1 UMULI1, see README) and the margins the other
scenarios would give if the line moved by the same amount as its sibling on the rebuilt route of the same kernel
(mul_example s1 / vector_rescale s4, an_*/compare.txt, A'j rows). ESTIMATES, except the rebuilt rows."""
import re
# measured shift from a.31 on the rebuilt routes, per kernel (A'j rows; same for both lines of a kernel to +-60 ps):
# columns: b.31 (slowbit), an.31 (false arcs deleted), bn.31 (both), SLOW sign-off, FAST sign-off, SLOWn, FASTn
D = {"mul_example":    {"UMULI1": (-1767, 3164, 1059, 521, -2240, 2530, 839), "UMULI3": (-1766, 3106, 1001, 448, -2359, 2430, 658)},
     "vector_rescale": {"UMULI1": (-1032, 3188, 1836, 1045, -1711, 3164, 1373), "UMULI0": (-1032, 3178, 1807, 1521, -1909, 3415, 1156)}}
REB = {("mul_example", "1"), ("vector_rescale", "4")}
cur = None
print("kernel seed line a.31(farm ps left) | est b.31 | est an.31 | est bn.31 | est SLOW FAST (with false arcs) | est SLOWn FASTn")
for l in open("/tmp/bot/t270/dsp/v30_mul_lines.txt"):
    m = re.match(r"(\S+) (\d+) (\S+) status=PASS n_mul_rows=(\d+)", l)
    if m: cur = m.groups(); continue
    w = l.split()
    if cur and len(w) > 3 and w[0] == "0.31" and w[2].startswith("UMULI"):
        k, s = cur[0], cur[1]; left = int(re.search(r"\((-?\d+) ps left\)", l).group(1))
        d = D[k][w[2]]
        tag = "REBUILT (exact rows in README)" if (k, s) in REB else "est"
        print("%-15s s%s %-6s %5d | %6d | %6d | %6d | %6d %6d | %6d %6d  %s" % ((k, s, w[2], left) + tuple(left + x for x in d) + (tag,)))

# Fused multi-multiply lines (horner UADDI8, ipow UANDI6): the farm's A'j "ps left" at 0.31 of each seed's shipped
# route (lines_<it>t<k>_0.31.txt of x4all_a/49-52 u4/ and tripcut_a/73-75; exact on s1, where it equals my A'j) plus
# the shift measured on the rebuilt s1 (an_hor1, an_ipw1): b, an, bn, SLOW, FAST, SLOWn, FASTn.
F = {"horner UADDI8": ((155, -3080, 3316, -237, -1699, -2919, 345, 132), {"s1": 155, "s2": 148, "s3": 10, "s4": 412}),
     "ipow UANDI6":   ((413, -3120, 3434, -357, -1009, -3345, 937, -328), {"s1": 413, "s2": 102, "s3": 118})}
print("\nfused lines: seed a.31(farm) | est b.31 | est an.31 | est bn.31 | est SLOW FAST | est SLOWn FASTn")
for name, (ref, seeds) in F.items():
    for s, left in seeds.items():
        d = [x - ref[0] for x in ref[1:]]
        print("%-14s %s %5d | %6d | %6d | %6d | %6d %6d | %6d %6d  %s" % ((name, s, left) + tuple(left + x for x in d)
              + ("REBUILT" if s == "s1" else "est",)))
