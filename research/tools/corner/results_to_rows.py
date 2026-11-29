#!/usr/bin/env python3
"""results_to_rows.py RESULTS... -- a flow's own result lines (suite_one.sh with SUITE_CORNERS="slowmax meas": P,
P_slowmax, P_meas) as corner_table.py --ours rows: K, seed, recorded P, worst=P slowmax=P_slowmax meas=P_meas (ps).

Each RESULTS is a farm results/NAME directory (TASK/result.txt) or a file of result lines; a later one supersedes an
earlier one for the same (kernel, seed), as suite_table.py reads parts and their resumes. Kept: status=PASS,
rule=clean, a numeric P and both corner fields -- the routes the headline counts. Every other route is printed to
stderr with its reason, so nothing is dropped silently. Why (2026-11-29): from flow v13 on, the corners come with the
flow's result line (SUITE_CORNERS), so the one-corner ratio of a new flow needs no separate re-timing campaign."""
import glob
import os
import re
import sys


def lines(paths):
    for p in paths:
        fs = sorted(glob.glob(os.path.join(p, "*", "result.txt"))) if os.path.isdir(p) else [p]
        for f in fs:
            for l in open(f):
                if "status=" in l:
                    yield l.strip()


def main():
    best = {}
    for l in lines(sys.argv[1:]):
        w = l.split()
        if len(w) < 3:
            continue
        best[(w[0], w[1])] = l
    kept = 0
    for (k, s), l in sorted(best.items()):
        kv = dict(re.findall(r"(\w+)=(\S+)", l))
        why = None
        if kv.get("status") != "PASS":
            why = "status=%s" % kv.get("status")
        elif kv.get("rule") != "clean":
            why = "rule=%s" % kv.get("rule")
        elif not kv.get("P", "").isdigit():
            why = "P=%s" % kv.get("P")
        elif not (kv.get("P_slowmax", "").isdigit() and kv.get("P_meas", "").isdigit()):
            why = "no corner fields (P_slowmax=%s P_meas=%s)" % (kv.get("P_slowmax"), kv.get("P_meas"))
        if why:
            print("results_to_rows: %s s%s left out: %s" % (k, s, why), file=sys.stderr)
            continue
        print("%s\t%s\t%s\tworst=%s\tslowmax=%s\tmeas=%s" % (k, s, kv["P"], kv["P"], kv["P_slowmax"], kv["P_meas"]))
        kept += 1
    print("results_to_rows: %d route(s) kept of %d" % (kept, len(best)), file=sys.stderr)


if __name__ == "__main__":
    sys.exit(main())
