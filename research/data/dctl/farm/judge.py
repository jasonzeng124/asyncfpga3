#!/usr/bin/env python3
"""judge.py RUN_LOG EXP -- the meas dump's BENCHRES lines against the C's answers (one per vector): prints
'odata OK n/n' or the mismatches, every batch's completion, and the bench's per-call latency sum (latmin x 12 ns)."""
import sys, re
rows = [l for l in open(sys.argv[1]) if l.startswith("BENCHRES")]
exp = [l.strip().lower() for l in open(sys.argv[2]) if l.strip()]
bad, lat, inc = [], 0, 0
for i, l in enumerate(rows):
    f = dict(x.split("=", 1) for x in l.split()[1:] if "=" in x)
    if f.get("completed") != f.get("n"): inc += 1
    if i < len(exp) and f.get("odata", "").lower() != exp[i]: bad.append("b%d %s!=%s" % (i, f.get("odata"), exp[i]))
    lat += int(f.get("latmin", 0))
ok = len(rows) == len(exp) and not bad and not inc
print("odata %s %d/%d%s incomplete %d latsum %d ns%s" % ("OK" if ok else "FAIL", len(rows) - len(bad), len(exp),
      "" if len(rows) == len(exp) else " (rows %d)" % len(rows), inc, lat * 12, (" " + " ".join(bad)) if bad else ""))
