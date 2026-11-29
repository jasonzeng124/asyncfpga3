#!/usr/bin/env python3
"""check_draws.py (audit T206): recompute every m36 draw a farm part recorded (draw_K.txt: chains XC rest XR carry/f7f8/ff XK
... model m36 carry YC f7f8 YF) from its seed K with the formula bench_gate_m36.sh's header states (own code):
random.Random(7919 K + 17): XC, XR ~ U[0.20, 0.31]; XK = 0.20 + 0.80 U; then two more U for the +-0.025 jitter;
s = (0.314 + 0.686 XR) / (0.314 + 0.686 x 0.2305); YC = (s (0.30 + 0.365 x 0.70) - 0.30) / 0.70 + (vc - 0.5) 0.05;
YF = (s (0.296 + 0.32 x 0.704) - 0.296) / 0.704 + (vf - 0.5) 0.05.
    check_draws.py RESULTS_PART_DIR..."""
import glob, os, random, re, sys
n = bad = 0; seen = {}
for part in sys.argv[1:]:
    for f in sorted(glob.glob(os.path.join(part, "*", "draw_*.txt"))):
        l = open(f).read()
        m = re.search(r"draw (\d+) chains ([\d.]+) rest ([\d.]+) carry/f7f8/ff ([\d.]+) .*model m36 carry ([-\d.]+) f7f8 ([-\d.]+)", l)
        if not m:
            continue
        K = int(m.group(1)); got = [float(x) for x in m.group(2, 3, 4, 5, 6)]
        r = random.Random(7919 * K + 17); a = r.uniform(.20, .31); b = r.uniform(.20, .31); u = r.random(); vc = r.random(); vf = r.random()
        xc, xr, xk = (float('%.4f' % v) for v in (a, b, 0.20 + u * 0.80))
        s = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)
        yc = (s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + (vc - 0.5) * 0.05
        yf = (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + (vf - 0.5) * 0.05
        want = [xc, xr, xk, float('%.4f' % yc), float('%.4f' % yf)]
        n += 1
        if any(abs(x - y) > 1e-4 for x, y in zip(got, want)):
            bad += 1; print("MISMATCH", f, got, want)
        seen.setdefault(K, []).append(f)
print("m36 draws checked %d, mismatches %d; distinct seeds %d; seeds used by more than one route: %d" % (
    n, bad, len(seen), sum(1 for v in seen.values() if len(v) > 1)))
