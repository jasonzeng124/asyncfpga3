#!/usr/bin/env python3
"""T195: ns per iteration on the board (item 44) for kernels whose trip count follows from the C directly:
latency (mean of latmin / latmax, aclk 12 ns) fitted on trips over the item's own calls.
trips: collatz / collatz64 = the result (steps); lfsrfind = the result (i at the break, or 256); xorshift = rounds (op1,
signed, <= 0 -> 0); quadrec = n (op1, signed, <= 0 -> 0, the C's range n <= 256); fold64 = v & 255 (op0's low byte)."""
import re, sys
import numpy as np
KD = sys.argv[1]
def s32(v): return v - (1 << 32) if v & 0x80000000 else v
trips = {
  "collatz": lambda a, b, r: r, "collatz64": lambda a, b, r: r, "lfsrfind": lambda a, b, r: r,
  "xorshift": lambda a, b, r: max(s32(b), 0), "quadrec": lambda a, b, r: max(s32(b), 0), "fold64": lambda a, b, r: a & 255,
}
for k, f in trips.items():
    rows = re.findall(r"BENCHRES .*?op0=([0-9a-f]+) op1=([0-9a-f]+) .*?latmin=(\d+) latmax=(\d+) .*?odata=([0-9a-f]+)", open("%s/%s/board.log" % (KD, k)).read())
    X = np.array([f(int(a, 16), int(b, 16), int(r, 16)) for a, b, lmn, lmx, r in rows], float)
    Y = np.array([(int(lmn) + int(lmx)) / 2 for a, b, lmn, lmx, r in rows])
    b1, b0 = np.polyfit(X, Y, 1)
    print("%-9s %2d calls, trips %d-%d: %.3f ns / iteration (intercept %.1f cycles, max |resid| %.2f)" % (k, len(X), X.min(), X.max(), 12 * b1, b0, max(abs(Y - b1 * X - b0))))
