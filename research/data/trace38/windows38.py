#!/usr/bin/env python3
"""windows38.py K GLSDIR DYNEST DYN_EDGE_NS -- per call, s1's GLS kernel window (calltrace.txt: req_core rise -> core_o_req
rise; the first of the two runs of each vector) and the bench's latency (run.log latmin x 12 ns), beside Dynamatic's
cycles (dynamatic_est.py, form-matched fixture) x its same-seed edge; sums and ratios."""
import sys, re
K, G, E, P = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4])
w = [int(x) / 1000 for x in re.findall(r"^call \d+: start \d+ ps, done \d+ ps, latency (\d+) ps", open(G + "/calltrace.txt").read(), re.M)]
lat = [12 * int(x) for x in re.findall(r"latmin=(\d+)", open(G + "/run.log").read())]
cyc = [int(c) for c in re.findall(r"^\s+call .*?cycles\s+(\d+)", open(E).read(), re.M)]
n = len(cyc); w1 = w[0::2][:n]
print("# %s: %d calls; Dynamatic edge %.3f ns" % (K, n, P))
print("call  window_ns  bench_ns  bench-window | dyn_cyc  dyn_ns | window/dyn  bench/dyn")
for i in range(n):
    d = cyc[i] * P
    print("%3d %10.1f %9.0f %9.1f | %6d %8.1f | %6.3f %6.3f" % (i, w1[i], lat[i], lat[i] - w1[i], cyc[i], d, w1[i] / d, lat[i] / d))
D = sum(cyc) * P
print("sum %10.1f %9.0f %9.1f | %6d %8.1f | %6.3f %6.3f  (bench less 36 ns/call: %.3f)" % (sum(w1), sum(lat), sum(lat) - sum(w1), sum(cyc), D, sum(w1) / D, sum(lat) / D, (sum(lat) - 36 * n) / D))
print("run-2 windows equal run-1: %s" % all(abs(a - b) < 1 for a, b in zip(w[0::2], w[1::2])))
