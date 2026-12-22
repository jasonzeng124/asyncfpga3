#!/usr/bin/env python3
"""check_subset.py PY_ARCS SUB_ARCS PREFIX -- the C++ subset (Options::select_net / select_cell = PREFIX*, the
hook's NEXTPNR_XRAY_SELECT) against xray_delay.py's whole-design arcs.tsv filtered the same way: IC rows by net name,
IO / SH rows by instance (src up to its last '/').  Same rows, same order, every column."""
import sys

pfx = sys.argv[3]


def rows(path):
    with open(path) as f:
        next(f)
        return [l.rstrip("\n").split("\t") for l in f]


def keep(r):
    if r[0] == "IC":
        return r[11].startswith(pfx)
    return r[1].rsplit("/", 1)[0].startswith(pfx)


full = rows(sys.argv[1])
want = [r for r in full if keep(r)]
got = rows(sys.argv[2])
ic = sum(r[0] == "IC" for r in want)
print("subset '%s': python (whole design, filtered) %d of %d rows (IC %d, IO/SH %d); c++ subset %d rows"
      % (pfx, len(want), len(full), ic, len(want) - ic, len(got)))
bad = sum(a != b for a, b in zip(want, got)) + abs(len(want) - len(got))
print("subset rows differing: %d -> %s" % (bad, "SUBSET PASS" if bad == 0 else "SUBSET FAIL"))
sys.exit(1 if bad else 0)
