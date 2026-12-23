#!/usr/bin/env python3
"""flow_diff.py [RESULT_TSV] -- every difference between the flow build (race_cli check, exact decisions) and research's
Python on the corpus rounds (runs/m6/corpus/<id>/{py,cf}), classified:
  rows    R / R! rows added or missing in ca/rule/negative_sized.tsv (an outcome: the round's row count)
  margin  the same rows, an R row's margin column differs (the exact floor(mean - 4.5 sd) vs mean_int - round(4.5 sd_int))
  pad     ca/rule/sizes.vh differs (a pad)
  kappa   racek.txt differs ("+N" / "short N")
  summary race_pad.txt differs (its summary line only)
with the exact values at the boundary from the flow run's DECIDED lines (cf.log)."""
import os
import sys

H = os.path.expanduser("~/dev2/proj/afpga-npnr")
C = os.path.join(H, "runs/m6/corpus")


def rd(p):
    return open(p).read().splitlines() if os.path.exists(p) else []


def main():
    res = sys.argv[1] if len(sys.argv) > 1 else os.path.join(C, "result.tsv")
    rows = [l.rstrip("\n").split("\t") for l in open(res)]
    hdr, rows = rows[0], rows[1:]
    ix = {k: i for i, k in enumerate(hdr)}
    count = {}
    outcome_rounds = []
    for r in rows:
        if r[ix["cf_diff"]] == "SAME":
            continue
        rid = r[ix["id"]]
        k = os.path.basename(rid.replace("__", "/"))
        py, cf = os.path.join(C, rid, "py", k), os.path.join(C, rid, "cf", k)
        cls, notes = [], []
        a, b = rd(os.path.join(py, "ca/rule/negative_sized.tsv")), rd(os.path.join(cf, "ca/rule/negative_sized.tsv"))
        strip = lambda ls: [("\t".join(x.split("\t")[:1] + x.split("\t")[2:]) if x.startswith("R\t") else x) for x in ls]
        if a != b:
            if strip(a) == strip(b):
                cls.append("margin")
                for x, y in zip(a, b):
                    if x != y:
                        notes.append("margin %s -> %s: %s" % (x.split("\t")[1], y.split("\t")[1], x.split("\t")[2]))
            else:
                cls.append("rows")
                sa, sb = set(strip(a)), set(strip(b))
                notes += ["py only: " + x for x in strip(a) if x not in sb] + ["flow only: " + x for x in strip(b) if x not in sa]
        a, b = rd(os.path.join(py, "ca/rule/sizes.vh")), rd(os.path.join(cf, "ca/rule/sizes.vh"))
        if a != b:
            cls.append("pad")
            notes += ["sizes.vh py %s | flow %s" % (x, y) for x, y in zip(a, b) if x != y]
        a, b = rd(os.path.join(py, "racek.txt")), rd(os.path.join(cf, "racek.txt"))
        if a != b:
            cls.append("kappa")
            notes += ["racek py %s | flow %s" % (x, y) for x, y in zip(a, b) if x != y]
        a, b = rd(os.path.join(py, "race_pad.txt")), rd(os.path.join(cf, "race_pad.txt"))
        if a != b:
            cls.append("summary")
            notes += ["race_pad py: %s" % a[0], "race_pad flow: %s" % b[0]]
        for l in rd(os.path.join(C, rid, "cf.log")):
            if "DECIDED" in l:
                notes.append(l.strip())
        for c in cls:
            count[c] = count.get(c, 0) + 1
        if "rows" in cls or "pad" in cls:
            outcome_rounds.append(rid)
        print("%s  [%s]  (%s)" % (rid, ",".join(cls), r[ix["cf_diff"]]))
        for n in notes:
            print("    " + n[:260])
    print("rounds with a flow difference: %d of %d; by class: %s; rounds whose rows or pads differ: %d %s" % (
        sum(1 for r in rows if r[ix["cf_diff"]] != "SAME"), len(rows),
        ", ".join("%s %d" % kv for kv in sorted(count.items())), len(outcome_rounds), " ".join(outcome_rounds)))


if __name__ == "__main__":
    main()
