#!/usr/bin/env python3
"""wire_share.py PART_DIR [PART_DIR ...] [--floor-pct 10] -- how much of each route's critical cycle is wire between
cells, and how much of that a placement could plausibly move (owner, PROGRAM.md 2026-11-29: "predict first: on existing
routes, how many ns of each kernel's cycle is wire that placement could move").

Reads each judged route's shipped critical cycle from the flow's own decomposition (auto/cyc_I*.txt, written by
research/tools/eventgraph/cycdecomp.py on the timed event graph at the flow column: LUT / routing at 0.288, chains 0.21;
the file whose P equals the result line's P): per instance on the cycle, its matched-delay chain, its "inter-wire" (the
wire between kernel instances entering it on the cycle) and "other" (LUT logic, wire inside the instance, the memory
port's own lines).

"Movable" is an estimate, not a bound: each instance's inter-wire above a floor -- the FLOOR_PCT-th percentile of every
instance's inter-wire over all routes read (what the placer already achieves for its best-placed hops) -- summed over
the cycle. It ignores the second-order effect that shorter data wires let the rule shorten the chains that match them
(an upside), and that pulling one cycle together can stretch another (the region lever of 2026-11-2x: boxing one
route's critical cycle made a different cycle critical on 3 of 4 seeds; a downside).
Prints one line per route, per kernel the median over its routes, and the suite figures."""
import glob
import os
import re
import statistics as st
import sys

ROW = re.compile(r"^\s+(\S+)\s+chain\s+(\d+)\s+\(\s*(\d+) el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)")
HEAD = re.compile(r"^== (\S+) P=(\d+)")


def shipped_cycle(task):
    res = open(os.path.join(task, "result.txt")).read().split("\n")[0]
    kv = dict(re.findall(r"(\w+)=(\S+)", res))
    w = res.split()
    if kv.get("status") != "PASS" or not kv.get("P", "").isdigit():
        return None
    P = int(kv["P"])
    for f in sorted(glob.glob(os.path.join(task, "auto", "cyc_*.txt"))):
        lines = open(f).read().split("\n")
        m = HEAD.match(lines[0]) if lines else None
        if m and int(m.group(2)) == P:
            rows = [ROW.match(l) for l in lines[1:]]
            rows = [(r.group(1), int(r.group(2)), int(r.group(3)), int(r.group(4)), int(r.group(5))) for r in rows if r]
            if rows:
                return w[0], w[1], P, rows, f
    return None


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    pct = int(sys.argv[sys.argv.index("--floor-pct") + 1]) if "--floor-pct" in sys.argv else 10
    routes = {}
    for part in args:
        for task in sorted(glob.glob(os.path.join(part, "*"))):
            if not os.path.isfile(os.path.join(task, "result.txt")):
                continue
            r = shipped_cycle(task)
            if r:
                routes[(r[0], r[1])] = r              # a later part supersedes an earlier one
    allw = sorted(x[3] for r in routes.values() for x in r[3] if x[3] > 0)
    if not allw:
        print("wire_share: no cycle read")
        return 2
    floor = allw[max(0, len(allw) * pct // 100 - 1)]
    print("floor (the %d-th percentile of %d instance hops' inter-wire): %d ps" % (pct, len(allw), floor))
    print("%-20s %4s %7s %6s %6s %6s %5s %7s %6s" % ("kernel", "seed", "P_ps", "chain", "wire", "other", "hops",
                                                   "movable", "mov%"))
    byk = {}
    for (k, s), (_, _, P, rows, f) in sorted(routes.items()):
        ch = sum(x[1] for x in rows); wi = sum(x[3] for x in rows); ot = sum(x[4] for x in rows)
        hops = sum(1 for x in rows if x[3] > 0)
        mov = sum(max(0, x[3] - floor) for x in rows)
        print("%-20s %4s %7d %6d %6d %6d %5d %7d %5.1f%%" % (k, s, P, ch, wi, ot, hops, mov, 100.0 * mov / P))
        byk.setdefault(k, []).append((P, ch, wi, ot, mov))
    print("\nper kernel, median over its routes: wire share, movable share")
    shares = []
    for k in sorted(byk):
        v = byk[k]
        ws = st.median(100.0 * x[2] / x[0] for x in v); ms = st.median(100.0 * x[4] / x[0] for x in v)
        shares.append((ws, ms))
        print("  %-20s routes %d  wire %5.1f%%  movable %5.1f%%" % (k, len(v), ws, ms))
    print("\nsuite: %d routes of %d kernels; wire between cells, median over kernels %.1f%% of the cycle; movable "
          "(above the %d ps floor) %.1f%%; geomean of P if every movable ps went: %.3f x" % (
              len(routes), len(byk), st.median(x[0] for x in shares), floor, st.median(x[1] for x in shares),
              __import__("math").exp(st.mean(__import__("math").log(1 - x[1] / 100.0) for x in shares))))
    return 0


if __name__ == "__main__":
    sys.exit(main())
