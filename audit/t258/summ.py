#!/usr/bin/env python3
"""T258: fold every route's margins.tsv (measure.py) into templates; per template: routes, instances, min / median margin,
how many instances under 300 ps and under 0 (nextpnr's corner).  usage: summ.py ROUTEDIR... > summary.tsv"""
import csv, re, sys, statistics
from collections import defaultdict
def loc(n, keep=1):
    n = re.sub(r"^bridge_i\.udut\.", "", n)
    n = re.sub(r"\$abc\$\d+\$auto\$blifparse\.cc:\d+:parse_blif\$\d+", "abc", n)
    return re.sub(r"\d+", "#", ".".join(n.split(".")[-keep:]))
T = defaultdict(list)
for d in sys.argv[1:]:
    r_ = d.rstrip("/").split("/")[-1]
    for r in csv.DictReader(open(d + "/margins.tsv"), delimiter="\t"):
        if r["site"] == "SAMESITE" or r["margin"] in ("None", ""):
            continue
        g = r["G"].replace("$LUT6", "/O6").replace("$LUT5", "/O5")
        key = (loc(g, 2), r["pin_x"], loc(r["x"]), r["pin_y"], loc(r["y"]), r["depth"], r["yseq"], r["xseq"])
        T[key].append((int(r["margin"]), int(r["direct"]), r_, r["G"]))
w = csv.writer(sys.stdout, delimiter="\t")
w.writerow(["min_margin", "median", "n_lt300", "n_lt0", "n", "routes", "G", "px", "x", "py", "y", "depth", "yseq", "xseq", "worst_route", "worst_G", "worst_direct"])
for key, v in sorted(T.items(), key=lambda kv: min(m for m, *_ in kv[1])):
    ms = [m for m, *_ in v]; w0 = min(v)
    w.writerow([min(ms), int(statistics.median(ms)), sum(m < 300 for m in ms), sum(m < 0 for m in ms), len(v),
                len({x[2] for x in v})] + list(key) + [w0[2], w0[3], w0[1]])
