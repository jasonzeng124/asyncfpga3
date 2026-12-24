#!/usr/bin/env python3
"""farm_interleave.py BENCHRES KWIN_LINES NRUNS: rebuild a run.log order (each batch's KWIN lines before its BENCHRES)
from a farm task's benchres_smax.txt + kwin_lines_smax.txt, for check_lat.py (call c belongs to batch c // NRUNS)."""
import sys, re
br = [l for l in open(sys.argv[1]) if l.startswith("BENCHRES ")]
kw = [l for l in open(sys.argv[2]) if l.startswith("KWIN ")]
n = int(sys.argv[3]); by = {}
for l in kw:
    c = int(re.search(r"call=(\d+)", l).group(1)); by.setdefault(c // n, []).append(l)
for l in br:
    b = int(re.search(r"batch=(\d+)", l).group(1)); sys.stdout.writelines(by.get(b, [])); sys.stdout.write(l)
