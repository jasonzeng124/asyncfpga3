#!/usr/bin/env python3
"""test_b_equal.py B_OUT SIZER_DIR CORNER -- LANDING item 7 at the landing tree: is B's verdict the sizer's stop rule, row
for row? B_OUT: research/tools/verdict/signoff_verdict.sh's OUT on a route; SIZER_DIR: research/tools/signoff_size.py
--corner CORNER --no-size --out DIR on the same route (its base run: signoff_rows.tsv, negative_sized.tsv).
PASS iff (1) every gating row's (b) in B_OUT/CORNER/CORNER.tsv equals the sizer's (signoff_rows.tsv; a row B leaves
unmeasured, None, must be the sizer's -1) and (2) B's gating rows of the corner, B_OUT/CORNER/CORNER_gate.tsv (what "B gate
rows N" counts), are exactly the sizer's negative_sized.tsv (rule, key, margin; every kind: sized rows, J, Ch, U, G, Ix,
X). The join dip is cross-corner and is compared by research/tools/verdict/signoff_verdict.sh's own test (the sizer's
dip gate adds its rows after the merge, not here). Prints each difference and one verdict line; exit 0 PASS, 1 FAIL."""
import csv, pathlib, sys


def main():
    bo, sd, c = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), sys.argv[3]
    tag = "test_b_equal %s %s vs %s" % (c, bo, sd)
    vt, gt = bo / c / ("%s.tsv" % c), bo / c / ("%s_gate.tsv" % c)
    bad = []
    if not vt.exists():
        print("%s: FAIL -- no %s (B did not run)" % (tag, vt))
        return 1
    rows = list(csv.DictReader(open(vt), delimiter="\t"))
    gate = {r["key"]: (None if r["b_crpr"] in ("None", "") else int(r["b_crpr"])) for r in rows if r["status"] == "gate"}
    srow = {r["key"]: int(r["b_crpr"]) for r in csv.DictReader(open(sd / "signoff_rows.tsv"), delimiter="\t")}
    for k, v in sorted(gate.items()):
        if srow.get(k) != (-1 if v is None else v):
            bad.append("row (b) DIFFERS %-60s B %s sizer %s" % (k[:60], v, srow.get(k)))
    sneg = set()
    for r in csv.DictReader(open(sd / "negative_sized.tsv"), delimiter="\t"):
        sneg.add((r["rule"], r["key"], int(r["margin"])))
    if not gt.exists():
        bad.append("no %s (B has no gate rows of its own: not B_v34)" % gt.name)
        bneg = set()
    else:
        bneg = {(r["rule"], r["key"], int(r["margin"])) for r in csv.DictReader(open(gt), delimiter="\t")}
        for x in sorted(bneg - sneg):
            bad.append("gate row only in B:     %s %s %+d" % (x[0], x[1][:70], x[2]))
        for x in sorted(sneg - bneg):
            bad.append("gate row only in sizer: %s %s %+d" % (x[0], x[1][:70], x[2]))
    for b in bad[:40]:
        print("  " + b)
    kinds = sorted({x[0] for x in sneg})
    print("%s: %s -- gating rows compared %d, B gate rows %d, sizer negative rows %d (%s), differ %d" % (
        tag, "PASS" if not bad else "FAIL", len(gate), len(bneg), len(sneg), ",".join(kinds) or "-", len(bad)))
    return 0 if not bad else 1


if __name__ == "__main__":
    sys.exit(main())
