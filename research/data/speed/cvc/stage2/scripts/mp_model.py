#!/usr/bin/env python3
"""mp_model.py LOG BIT -- replay iverilog's modpath rule (vvp/delay.cc) for P[BIT] from a unit-test log with pi/ad/bd/cd
lines; print the predicted output transitions (time value) beside the log's own P[BIT] transitions."""
import sys
log, bit = sys.argv[1], int(sys.argv[2])
BUS = sys.argv[5] if len(sys.argv) > 5 else "P"
D = {"ad": 1354, "bd": 1282, "cd": 657} if BUS == "P" else {"ad": 1416, "bd": 1344, "cd": 719}
wake = {"ad": 0, "bd": 0, "cd": 0}
ev = []          # scheduled event times
pi = []          # (t, value) internal changes
cur = None
out_log = []
lastp = None
for l in open(log):
    w = l.split()
    if len(w) != 3 or not w[0].isdigit():
        continue
    t = int(w[0])
    if w[1] in D:
        wake[w[1]] = t
    elif w[1] == "pi":
        v = (int(w[2], 16) >> bit) & 1 if all(c in "0123456789abcdef" for c in w[2]) else "x"
        if v != cur:
            mw = max(wake.values())
            best = min(D[g] for g in D if wake[g] == mw)
            at = max(mw + best, t)
            ev.append(at)
            pi.append((t, v))
            cur = v
    elif w[1] == BUS:
        v = (int(w[2], 16) >> bit) & 1 if all(c in "0123456789abcdef" for c in w[2]) else "x"
        if v != lastp:
            out_log.append((t, v))
            lastp = v
def val_at(t):
    v = None
    for tt, vv in pi:
        if tt <= t:
            v = vv
        else:
            break
    return v
pred, o = [], None
for at in sorted(ev):
    v = val_at(at)
    if v != o:
        pred.append((at, v))
        o = v
lo, hi = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (0, 1 << 62)
print("pred:", [p for p in pred if lo <= p[0] <= hi])
print("log: ", [p for p in out_log if lo <= p[0] <= hi])
