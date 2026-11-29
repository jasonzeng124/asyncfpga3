#!/usr/bin/env python3
"""check_draws_v10.py (audit T206): every recorded draw line 'draw K chains XC rest XR carry/f7f8/ff XK' of the given farm
part dirs against random.Random(7919 K + 17) as bench_gate.sh draw:K is described (own code); range actually drawn."""
import glob, os, random, re, sys
n = bad = 0; pts = {}
for f in glob.glob(os.path.join(sys.argv[1], "**", "draw_*.txt"), recursive=True):
    m = re.search(r"draw (\d+) chains ([\d.]+) rest ([\d.]+) carry/f7f8/ff ([\d.]+)", open(f).read())
    if not m: continue
    K = int(m.group(1)); got = [float(x) for x in m.group(2, 3, 4)]
    r = random.Random(7919 * K + 17); a = r.uniform(.20, .31); b = r.uniform(.20, .31); u = r.random()
    want = [float('%.4f' % v) for v in (a, b, 0.20 + u * 0.80)]
    n += 1; pts[K] = got
    if any(abs(x - y) > 1e-4 for x, y in zip(got, want)): bad += 1; print("MISMATCH", f, got, want)
print("draw lines %d, mismatches %d, distinct draw points %d: K %s" % (n, bad, len(pts), " ".join(str(k) for k in sorted(pts))))
for i, nm in enumerate(("chains", "rest", "ff/ramb")):
    v = sorted(p[i] for p in pts.values()); print("  %-8s drawn %.4f .. %.4f" % (nm, v[0], v[-1]))
