#!/usr/bin/env python3
"""Recount A117's measured claims from formal's check_pairs_out/*.tsv (T272 helper f; reads the files only).
Usage: recount_check_pairs.py <check_pairs_out dir>"""
import csv, glob, os, sys
D = sys.argv[1]
tot = {"pos_over": 0, "pos_ties_rows": 0, "pos_ties_dedup": 0, "neg_runs_caught": 0, "neg_runs": 0}
for f in sorted(glob.glob(os.path.join(D, "*.tsv"))):
    arm, rest = os.path.basename(f)[:-4].split("_", 1)
    rows = list(csv.DictReader(open(f), delimiter="\t"))
    n = len(rows)
    inc = 0
    for r in rows:   # internal consistency of each row
        V, S, O = int(r["posthoc_b"]), int(r["sound_b"]), int(r["overstated_ps"])
        wa, wc, ba, bc = int(r["worst_a"]), int(r["worst_credit"]), int(r["bind_a"]), int(r["bind_credit"])
        nb, gp = int(r["next_b"]) if r["next_b"] not in ("", "None") else None, r["gap_ps"]
        ok = (V == wa + wc) and (S == ba + bc) and (O == V - S) and S <= V
        if nb is not None and gp not in ("", "None"):
            ok = ok and int(gp) == nb - V and S == min(V, nb)
        inc += not ok
    over = [r for r in rows if int(r["overstated_ps"]) > 0]
    ties = [r for r in rows if r["gap_ps"] not in ("", "None") and int(r["gap_ps"]) == 0]
    dedup = {tuple(r.values()) for r in ties}
    single = sum(1 for r in rows if r["pairs"] == "1")
    print("%-22s rows %2d (distinct %2d) overstated %d ties(gap=0) %d (distinct %d) single-pair rows %d inconsistent %d min-gap %s" % (
        os.path.basename(f), n, len({tuple(r.values()) for r in rows}), len(over), len(ties), len(dedup), single, inc,
        min((int(r["gap_ps"]) for r in rows if r["gap_ps"] not in ("", "None")), default=None)))
    if arm == "pos":
        tot["pos_over"] += len(over); tot["pos_ties_rows"] += len(ties); tot["pos_ties_dedup"] += len(dedup)
    else:
        tot["neg_runs"] += 1; tot["neg_runs_caught"] += bool(over)
print(tot)
