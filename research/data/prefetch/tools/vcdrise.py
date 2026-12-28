#!/usr/bin/env python3
"""vcdrise.py VCD NET [NET ...] -- rise times (ps) of 1-bit nets of the dumped scope (exact name match), one line per
net: NAME t0 t1 ... (prefetch helper: per-trip event order in an RTL trace)."""
import sys
vcd, want = sys.argv[1], sys.argv[2:]
ids, rises, cur, t = {}, {n: [] for n in want}, {}, 0
with open(vcd) as f:
    for l in f:
        if l.startswith("$var"):
            p = l.split()
            if p[4] in rises and p[2] == "1":
                ids.setdefault(p[3], []).append(p[4])
            continue
        if not l or l[0] in "$ ":
            continue
        c = l[0]
        if c == "#":
            t = int(l[1:])
        elif c in "01xz" and l[1:].strip() in ids:
            for n in ids[l[1:].strip()]:
                if c == "1" and cur.get(n) != "1":
                    rises[n].append(t)
                cur[n] = c
for n in want:
    print(n, " ".join(map(str, rises[n])))
