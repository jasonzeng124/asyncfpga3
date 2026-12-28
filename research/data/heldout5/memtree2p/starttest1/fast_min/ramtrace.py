#!/usr/bin/env python3
"""ramtrace.py RUN.LOG [WINDOW_PS] -- from the diagnostic RAMTRACE lines (a private rt_ext.c: every RAM port-A / port-B
clock rise with its word address and we / en, every fall), per RAM:
  - same-word pairs port A access -> later port B write (the collision race, formal Q2): min separation, and how many
    pairs fall under WINDOW_PS (UG473's 3000 ps for independent clocks);
  - port B write -> later port A access of the same word within WINDOW_PS (a RAW at the RAM: must be none);
  - any port A rise -> the next port B rise (whatever the word), min;
  - clock-high pulse widths (rise -> next fall) per port, min.
Host accesses (between calls) are port-A accesses too; they are counted like the kernel's."""
import re, sys, collections
W = int(sys.argv[2]) if len(sys.argv) > 2 else 3000
rx = re.compile(r"^RAMTRACE (A|B|AF|BF) (\S+) t=(\d+)(?: a=([0-9a-f]+) ab=([0-9a-f]+) we=(\d) en=(\d))?")
ev = collections.defaultdict(list)
for ln in open(sys.argv[1], errors="replace"):
    m = rx.match(ln)
    if m:
        k, r, t = m.group(1), m.group(2), int(m.group(3))
        ev[r].append((t, k, m.group(4), m.group(5), m.group(6), m.group(7)))
if not ev:
    print("no RAMTRACE lines"); sys.exit(1)
for r in sorted(ev):
    e = sorted(ev[r], key=lambda x: x[0])
    nA = sum(1 for x in e if x[1] == "A"); nB = sum(1 for x in e if x[1] == "B")
    lastA = {}            # word -> time of the latest port-A access
    lastAny = None
    lastBw = {}           # word -> time of the latest port-B write
    ab_same, ab_any, ba_raw = [], [], []
    rise = {"A": None, "B": None}; pw = {"A": [], "B": []}
    for t, k, a, ab, we, en in e:
        if k in ("AF", "BF"):
            p = k[0]
            if rise[p] is not None:
                pw[p].append(t - rise[p]); rise[p] = None
            continue
        rise[k] = t
        defined = ab == "0"
        if k == "A":
            if en == "1" and defined:
                if a in lastBw and t - lastBw[a] < 10 * W:
                    ba_raw.append((t - lastBw[a], a, t))
                lastA[a] = t
            lastAny = t
        else:
            if we == "1" and en == "1" and defined:
                if a in lastA:
                    ab_same.append((t - lastA[a], a, t))
                lastBw[a] = t
            if lastAny is not None:
                ab_any.append((t - lastAny, a, t))
    def mn(v):
        return "none" if not v else "%d ps (word %s at %d)" % min(v)
    print(f"{r}: port A rises {nA}, port B rises {nB}")
    print(f"  port A access -> port B write, SAME word: n={len(ab_same)} min {mn(ab_same)}; under {W} ps: {sum(1 for x in ab_same if x[0] < W)}")
    print(f"  port B write -> port A access, same word, within {10 * W} ps: n={len(ba_raw)} min {mn(ba_raw)}")
    print(f"  any port A rise -> next port B rise: n={len(ab_any)} min {mn(ab_any)}")
    for p in "AB":
        v = pw[p]
        print(f"  port {p} clock high: n={len(v)} min {min(v) if v else 'NA'} ps, median {sorted(v)[len(v) // 2] if v else 'NA'} ps")
