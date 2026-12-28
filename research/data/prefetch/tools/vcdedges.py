#!/usr/bin/env python3
"""vcdedges.py VCD REF K LO HI NET [NET ...] -- every rise (+) and fall (-) of the 1-bit nets of the dumped scope (exact
names), in ns relative to the K-th rise of REF, inside [LO, HI] ns, in time order (prefetch helper: handshake walk of one
trip in an RTL trace)."""
import sys
vcd, ref, k, lo, hi, want = sys.argv[1], sys.argv[2], int(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5]), sys.argv[6:]
names = set(want) | {ref}
ids, ev, cur, t = {}, {n: [] for n in names}, {}, 0
with open(vcd) as f:
    for l in f:
        if l.startswith("$var"):
            p = l.split()
            if p[4] in names and p[2] == "1":
                ids.setdefault(p[3], []).append(p[4])
            continue
        if not l or l[0] in "$ ":
            continue
        c = l[0]
        if c == "#":
            t = int(l[1:])
        elif c in "01" and l[1:].strip() in ids:
            for n in ids[l[1:].strip()]:
                if cur.get(n) != c:
                    ev[n].append((t, c))
                cur[n] = c
missing = [n for n in names if not ev[n]]
if missing:
    print("no edges (or not dumped):", " ".join(sorted(missing)))
t0 = [x for x, c in ev[ref] if c == "1"][k]
rows = sorted((x, n, c) for n in want for x, c in ev[n] if lo <= (x - t0) / 1e3 <= hi)
for x, n, c in rows:
    print("%8.2f %s %s" % ((x - t0) / 1e3, "+" if c == "1" else "-", n))
