#!/usr/bin/env python3
"""vec_slope.py LOG [LOG2] [--trips odata|FILE] [--fclk-ps 12000 (only for lines without fclk_ps)] [--min-trips N] -- ns per loop iteration from a vector
run (cells/hw/xsdb_bench_vec.tcl on the board, or a GLS run.log of the same vectors): the least-squares slope of each
call's latency (BENCHRES latmin, host cycles x fclk) on its iteration count.

--trips odata (default): the call's own result is its iteration count (collatz: the step count to reach 1, so the C
oracle that judges the run also gives the trips); FILE: one count per batch line (from the C).  Calls with fewer than
--min-trips iterations are left out (default 1; the auditor's item-42 check used all 17 calls and >= 20 steps alike).
With LOG2 (a second build on the same vectors): both slopes and their ratio LOG / LOG2 -- for a pair of builds run in
one session (BOARD-QUEUE item 49: item 42's route against flow v14's), the per-iteration ratio without the 1-15-trip
imprecision of loop_cost.sh's sweep.  Prints one line per log and the ratio; exit 2 if a log has fewer than 3 calls."""
import argparse
import re
import sys


def calls(path, trips, fclk):
    out = {}
    for l in open(path):
        if not l.startswith("BENCHRES"):
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "latmin" not in d or "batch" not in d:
            continue
        b = int(d["batch"])
        t = int(d["odata"], 16) if trips == "odata" else trips[b]
        f = float(d.get("fclk_ps", fclk))                  # the line's own host clock when it says (board and GLS do)
        out[b] = (t, int(d["latmin"]) * f / 1000.0)      # last line of a batch wins (the bench repeats each call)
    return out


def fit(pts):
    xs = [t for t, _ in pts]; ys = [y for _, y in pts]
    n = len(pts); mx = sum(xs) / n; my = sum(ys) / n
    sxx = sum((x - mx) ** 2 for x in xs)
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx
    a = my - b * mx
    res = [y - (a + b * x) for x, y in zip(xs, ys)]
    se = (sum(r * r for r in res) / max(1, n - 2) / sxx) ** 0.5
    return b, a, se


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("logs", nargs="+")
    ap.add_argument("--trips", default="odata")
    ap.add_argument("--fclk-ps", type=float, default=12000.0)
    ap.add_argument("--min-trips", type=int, default=1)
    a = ap.parse_args()
    trips = a.trips if a.trips == "odata" else [int(x) for x in open(a.trips).read().split()]
    slopes = []
    for lg in a.logs[:2]:
        pts = [v for _, v in sorted(calls(lg, trips, a.fclk_ps).items()) if v[0] >= a.min_trips]
        if len(pts) < 3:
            print("%s: %d calls with >= %d trips: nothing to fit" % (lg, len(pts), a.min_trips))
            return 2
        b, c, se = fit(pts)
        slopes.append(b)
        print("%s: %.3f ns per iteration (+- %.3f, %d calls, %d-%d trips), %.1f ns fixed per call" % (
            lg, b, se, len(pts), min(p[0] for p in pts), max(p[0] for p in pts), c))
    if len(slopes) == 2:
        print("ratio %s / %s per iteration: %.4f" % (a.logs[0], a.logs[1], slopes[0] / slopes[1]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
