#!/usr/bin/env python3
"""fit38.py K [GLS_CALLTRACE] -- an x4 single loop (varshift, quadrec, countloop, fold64): per call the trip count from the
kernel's C semantics on the bench's vectors (kernels/K/vec.hex; n < 0 is 0 trips; fold64 n = v & 255), split into
n // 4 main iterations + n % 4 remainder trips (the x4 form: frontend_u4), and a least-squares fit of time per call =
c0 + a x main + b x rem for ours (farm edge latmin x 12, mean of the 4 seeds, less 36 ns; s1's GLS kernel windows when a
calltrace.txt is given) and Dynamatic (dynamatic_est.py's cycles per call x its edge: the mean over its seeds, and s1).
(trace37's twofit.py for one loop.)"""
import sys, re, os, numpy as np
K = sys.argv[1]; WD = os.path.join(os.environ["SHARED"], "helpers/trace38"); H = WD + "/wt/research/data/headline38"
vec = [[int(w, 16) for w in l.split()] for l in open(WD + "/wt/kernels/%s/vec.hex" % K) if l.strip() and not l.startswith("//")]
def trips(v):
    if K == "fold64": return v[0] & 255
    n = v[1] - (1 << 32) if v[1] & 0x80000000 else v[1]
    return max(n, 0)
rows = [(trips(v) // 4, trips(v) % 4, trips(v)) for v in vec]
dyn = [int(c) for c in re.findall(r"^\s+call .*?cycles\s+(\d+)", open(WD + "/dyn/%s_u4.est.txt" % K).read(), re.M)]
de = {}
for l in open(H + "/dyn_v30s.tsv"):
    p = l.rstrip("\n").split("\t")
    if p[0] == K and p[2] == "OK": de[int(p[1])] = float(p[4]) / 1000
lat = {}
for l in open(H + "/ours_v30.tsv"):
    p = l.rstrip("\n").split("\t")
    if p[3] != K or p[1] == "-": continue
    T = "%s/farm/results/tfedge_%s/%s" % (WD, p[0], p[1]); f = "%s/g/%s_m0/benchres.txt" % (T, p[5])
    if os.path.exists(f): lat[int(p[4])] = [12 * int(x) for x in re.findall(r"latmin=(\d+)", open(f).read())]
sides = []
if lat: sides.append(("ours farm %d-seed mean less 36" % len(lat), [np.mean([lat[s][i] for s in lat]) - 36 for i in range(len(vec))]))
if len(sys.argv) > 2:
    w = [int(x) / 1000 for x in re.findall(r"^call \d+: start \d+ ps, done \d+ ps, latency (\d+) ps", open(sys.argv[2]).read(), re.M)][0::2][:len(vec)]
    sides.append(("ours GLS s1 window", w))
md = np.mean(list(de.values()))
sides.append(("Dynamatic cyc x %.3f (mean edge)" % md, [c * md for c in dyn]))
if 1 in de: sides.append(("Dynamatic cyc x %.3f (s1 edge)" % de[1], [c * de[1] for c in dyn]))
print("call    n main rem | " + " | ".join(n for n, _ in sides))
for i, r in enumerate(rows):
    print("%2d %6d %4d %3d | " % (i, r[2], r[0], r[1]) + " | ".join("%8.1f" % v[i] for _, v in sides))
X = np.array([[1, r[0], r[1]] for r in rows], float)
for nme, y in sides:
    c, *_ = np.linalg.lstsq(X, np.array(y), rcond=None)
    print("%-34s fit: %6.1f ns/call + %6.2f /main iteration + %6.2f /remainder trip (max residual %.1f ns)" % (nme, *c, max(abs(X @ c - np.array(y)))))
