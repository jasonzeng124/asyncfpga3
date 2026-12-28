#!/usr/bin/env python3
# tickprof.py RUN.LOG [BIN_NS] -- CPU seconds per simulated-time window from zz_tick.v's TICK lines (utime = stat field 14),
# plus the BENCHRES batch boundaries
import sys, re
hz = 100
rows, br = [], []
for l in open(sys.argv[1], errors="replace"):
    if l.startswith("TICK "):
        p = l.split()
        try: rows.append((int(p[1]), int(p[2 + 13]) / hz))
        except Exception: pass
    elif l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); br.append((int(d["t"]), int(d["batch"]), d["cycles"]))
binp = int(float(sys.argv[2]) * 1000) if len(sys.argv) > 2 else 1000000
if not rows: sys.exit("no ticks")
print("load+init CPU (to first tick) %.1f s; last tick t=%d ps cpu %.1f s" % (rows[0][1], rows[-1][0], rows[-1][1]))
b = {}
for (t0, u0), (t1, u1) in zip(rows, rows[1:]):
    b[t0 // binp] = b.get(t0 // binp, 0) + (u1 - u0)
for k in sorted(b):
    marks = [x for x in br if k * binp <= x[0] < (k + 1) * binp]
    print("%8.2f-%8.2f us  cpu %7.1f s  %s" % (k * binp / 1e6, (k + 1) * binp / 1e6, b[k],
          " ".join("[batch %d done cyc %s]" % (x[1], x[2]) for x in marks)))
