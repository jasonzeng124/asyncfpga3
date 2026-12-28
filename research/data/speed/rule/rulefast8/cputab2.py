"""cputab2.py ROWS... -- the report's CPU table: per input (both bands summed per pass where a pass has both), v3 and
v3+c CPU (user + sys, s) per pass, the ratio range over passes and band-runs; and the totals of pass c1 (all 10 runs)."""
import sys, collections
runs = collections.defaultdict(list)            # (route, band) -> [(pass, v3, new)]
for f in sys.argv[1:]:
    for l in open(f):
        c = l.rstrip("\n").split("\t")
        if len(c) >= 9:
            runs[(c[0], c[1])].append((c[8], float(c[4]), float(c[5])))
order = ["usqrt/r1", "usqrt/r3", "fibcall/r1", "fibcall/r3", "horner/r4"]
print("| input | band | v3 (s), per pass | v3 + c (s), per pass | ratio, per pass |")
print("|---|---|---|---|---|")
for r in order:
    for b in ("0.20", "0.31"):
        x = runs.get((r, b), [])
        print(f"| {r} | {b} | {' / '.join('%.1f' % v for _, v, _ in x)} | {' / '.join('%.1f' % n for _, _, n in x)} | "
              f"{' / '.join('%.3f' % (n / v) for _, v, n in x)} ({', '.join(p for p, _, _ in x)}) |")
tb = sum(v for k in runs for p, v, n in runs[k] if p == "c1"); tn = sum(n for k in runs for p, v, n in runs[k] if p == "c1")
print(f"| **total, pass c1 (all 10, side by side)** | | {tb:.1f} | {tn:.1f} | **{tn / tb:.3f}** |")
for nm, sel in (("usqrt + fibcall", lambda r: not r.startswith("horner")), ("horner x8 r4", lambda r: r.startswith("horner"))):
    rat = [n / v for k in runs if sel(k[0]) for p, v, n in runs[k]]
    print(f"| {nm}: every pair's ratio | | | | {min(rat):.3f}-{max(rat):.3f} ({len(rat)} pairs) |")
