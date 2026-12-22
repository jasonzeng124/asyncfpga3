#!/usr/bin/env python3
"""split.py HOPS_TXT START_RX END_RX: a hops.py cycle split into the matched segment (from the first arc whose line
matches START_RX to the next one matching END_RX, cyclically) and the rest; each with wire / cell / inter-unit wire."""
import re, sys
f, s_rx, e_rx = sys.argv[1:4]
arcs = [l for l in open(f) if re.match(r"^  (inter|intra|chain) wire", l)]
P = int(re.search(r"P=(\d+)", open(f).readline()).group(1))
i0 = next(i for i, l in enumerate(arcs) if re.search(s_rx, l))
seg, k = [], i0
while True:
    seg.append(k)
    if re.search(e_rx, arcs[k]) and k != i0: break
    k = (k + 1) % len(arcs)
    if k == i0: break
def tot(ix):
    w = c = inter = 0
    for i in ix:
        m = re.match(r"^  (\w+) wire\s+(\d+) cell\s+(\d+)", arcs[i]); w += int(m.group(2)); c += int(m.group(3))
        if m.group(1) == "inter": inter += int(m.group(2))
    return w + c, inter
rest = [i for i in range(len(arcs)) if i not in seg]
(a, ai), (b, bi) = tot(seg), tot(rest)
print("%s: P %d  segment %d (%d arcs, inter wire %d)  rest %d (%d arcs, inter wire %d)" % (f, P, a, len(seg), ai, b, len(rest), bi))
