#!/usr/bin/env python3
"""lat_ratio.py LOG1 LOG2 [--fclk-ps 12000] -- latency per call of two runs of the same vectors, and their ratio.

For a kernel whose calls all run the same trip count (vec_slope.py needs trips that vary): per call the bench's latmin
(BENCHRES, host cycles; a board run of cells/hw/xsdb_bench_vec.tcl or a GLS run.log / p_corner output), the mean over
the calls, in cycles and ns, and LOG1 / LOG2. Each log's calls are listed so a reader can see they agree. Exit 2 when a
log has no BENCHRES line or the two logs ran different calls (batch sets differ)."""
import re
import sys


def calls(path, fclk):
    out = {}
    for l in open(path):
        if not l.startswith("BENCHRES"):
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "latmin" not in d or "batch" not in d:
            continue
        out[int(d["batch"])] = (int(d["latmin"]), int(d.get("fclk_ps", fclk)))
    return out


def main():
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    fclk = int(sys.argv[sys.argv.index("--fclk-ps") + 1]) if "--fclk-ps" in sys.argv else 12000
    if len(a) != 2:
        print(__doc__)
        return 2
    c = [calls(p, fclk) for p in a]
    if not c[0] or not c[1]:
        print("lat_ratio: no BENCHRES line in %s" % (a[0] if not c[0] else a[1]))
        return 2
    if set(c[0]) != set(c[1]):
        print("lat_ratio: the logs ran different calls: %s vs %s" % (sorted(c[0]), sorted(c[1])))
        return 2
    means = []
    for p, cc in zip(a, c):
        cyc = [cc[b][0] for b in sorted(cc)]
        ns = [cc[b][0] * cc[b][1] / 1000.0 for b in sorted(cc)]
        m = sum(ns) / len(ns)
        means.append(m)
        print("%s: %.1f ns per call (mean of %d calls; host cycles %s)" % (p, m, len(ns), " ".join(map(str, cyc))))
    print("ratio %s / %s per call: %.4f" % (a[0], a[1], means[0] / means[1]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
