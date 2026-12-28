#!/usr/bin/env python3
"""gen_vec.py OUT.hex -- short if_loop_3 calls for the trace GLS (bench v2 format: 1 operand word n, then a[100], b[100]).
The kernel (research/data/suite/dynsrc/if_loop_3/if_loop_3.c): for i < n: dist = a[i] - b[i]; if (dist >= 0) sum /= dist.
Calls (n = 12 each; every index >= 12 is b = a + 1, dist -1, never read):
  0 nodiv   every trip dist = -1 (no divide)
  1 alldiv  every trip divides, dist 2,1,1,3,1,1,2,1,1,3,1,1 (never 0)
  2 altdiv  divides on even trips (dist 2), odd trips dist -1
  3 onediv  one divide, on trip 6 (dist 3)
gen_vec.py OUT.hex nodiv 40: one no-divide call of n = 40 (the event graph's steady state needs >= 16 equal trips).
The expected results are NOT written here: research/tools/suite/oracle_mem.sh computes them from the C."""
import sys

N = 12
D = {"nodiv": [-1] * N,
     "alldiv": [2, 1, 1, 3, 1, 1, 2, 1, 1, 3, 1, 1],
     "altdiv": [2 if i % 2 == 0 else -1 for i in range(N)],
     "onediv": [3 if i == 6 else -1 for i in range(N)]}
calls = sys.argv[2].split(",") if len(sys.argv) > 2 else ["nodiv", "alldiv", "altdiv", "onediv"]
if len(sys.argv) > 3:   # N for every call (nodiv only: the other patterns are 12 long)
    N = int(sys.argv[3])
    D["nodiv"] = [-1] * N
out = ["// benchvec words=1 mems=2",
       "// if_loop_3 trace vectors (vtrace gen_vec.py): calls %s, n=%d; a[i] = 7*i + 5, b[i] = a[i] - dist[i]" % (",".join(calls), N)]
for c in calls:
    d = D[c] + [-1] * (100 - len(D[c]))
    a = [7 * i + 5 for i in range(100)]
    b = [a[i] - d[i] for i in range(100)]
    out.append("// call %s dist %s" % (c, ",".join(map(str, D[c]))))
    out.append("%08x" % len(D[c]))
    out.append("// a")
    out += [" ".join("%08x" % (v & 0xffffffff) for v in a[k:k + 8]) for k in range(0, 100, 8)]
    out.append("// b")
    out += [" ".join("%08x" % (v & 0xffffffff) for v in b[k:k + 8]) for k in range(0, 100, 8)]
open(sys.argv[1], "w").write("\n".join(out) + "\n")
