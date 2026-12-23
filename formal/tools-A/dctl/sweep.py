#!/usr/bin/env python3
"""sweep.py -- formal A112 Q2 (untrusted): dring.py over EVERY one-token ring of 1..NMAX stages, each stage Muller (M)
or bd_link_dctl (D, BROAD as given), every region position (or none) and every initial holder, under one assumption
set. Prints one line per ring and a summary per (N, k Muller, m dctl).
    sweep.py NMAX RT [BROAD] [--zero-skew] [-j JOBS] [--nmin N] [--skip FILE]
--skip FILE: rings already reported in FILE (its lines) are not run again (a restarted sweep)."""
import itertools
import sys
from multiprocessing import Pool

import dring


def one(cfg):
    kinds, region, holder, rts, broad, wires = cfg
    try:
        ok, res, line = dring.run(kinds, region, holder, 1, 3, rts, broad, wires, quiet=True)
    except RuntimeError as e:
        return cfg, None, str(e)
    why = []
    if res["data"]:
        why.append("data")
    if res["hazards"]:
        why.append("hazard")
    if res["deadlocks"]:
        why.append("deadlock")
    if res["unlive"]:
        why.append("unlive")
    return cfg, ok, line + ("" if ok else "  [" + ",".join(why) + "]")


def main():
    nmax, rts = int(sys.argv[1]), sys.argv[2].split(",")
    broad = int(sys.argv[3]) if len(sys.argv) > 3 and sys.argv[3].isdigit() else 1
    wires = "--zero-skew" not in sys.argv
    jobs = int(sys.argv[sys.argv.index("-j") + 1]) if "-j" in sys.argv else 8
    nmin = int(sys.argv[sys.argv.index("--nmin") + 1]) if "--nmin" in sys.argv else 1
    done = set()
    if "--skip" in sys.argv:
        for ln in open(sys.argv[sys.argv.index("--skip") + 1]):
            f = ln.split()
            if len(f) > 3 and not ln.startswith("#"):
                done.add((f[0], f[1], f[2]))
    cfgs = []
    for n in range(nmin, nmax + 1):
        for kinds in itertools.product("MD", repeat=n):
            kinds = "".join(kinds)
            for region in [None] + list(range(n)):
                for holder in range(n):
                    if (kinds, "region=%s" % region, "holder=%d" % holder) in done:
                        continue
                    cfgs.append((kinds, region, holder, rts, broad, wires))
    summ = {}
    with Pool(jobs) as p:
        for cfg, ok, line in p.imap(one, cfgs, chunksize=4):
            print(line, flush=True)
            kinds = cfg[0]
            key = (len(kinds), kinds.count("M"), kinds.count("D"))
            s = summ.setdefault(key, [0, 0, 0])
            s[0 if ok else (1 if ok is False else 2)] += 1
    print("# summary: N k(Muller) m(dctl): PASS FAIL LIMIT (over every arrangement, region position and holder)")
    for key in sorted(summ):
        print("# N=%d k=%d m=%d: %d %d %d" % (key + tuple(summ[key])))


if __name__ == "__main__":
    main()
