#!/usr/bin/env python3
"""latency slope (ns / iteration) of a BENCHRES log for K with the trip formula of t195/board_slopes.py"""
import re, sys
import numpy as np
K, log = sys.argv[1:3]
def s32(v): return v - (1 << 32) if v & 0x80000000 else v
f = {"collatz": lambda a, b, r: r, "collatz64": lambda a, b, r: r, "lfsrfind": lambda a, b, r: r,
     "xorshift": lambda a, b, r: max(s32(b), 0), "quadrec": lambda a, b, r: max(s32(b), 0), "fold64": lambda a, b, r: a & 255}[K]
rows = re.findall(r"BENCHRES .*?op0=([0-9a-f]+) op1=([0-9a-f]+) .*?latmin=(\d+) latmax=(\d+) .*?odata=([0-9a-f]+)", open(log).read())
X = np.array([f(int(a, 16), int(b, 16), int(r, 16)) for a, b, lmn, lmx, r in rows], float)
Y = np.array([(int(lmn) + int(lmx)) / 2 for a, b, lmn, lmx, r in rows])
b1, b0 = np.polyfit(X, Y, 1) if len(X) > 2 else (float('nan'), 0)
print("slope %.3f ns / iteration over %d calls" % (12 * b1, len(X)))
