#!/usr/bin/env python3
"""T258: group every possible-hazard fork (forks.py, ystat_r = 1, or ystat = 1 where the refined test does not apply) of every
kernel build into templates: (module, gate, x, y, depth).  Names are made local to the module instance and digits are
folded.  usage: agg.py ENVSET... > templates.tsv"""
import csv, glob, re, sys
from collections import defaultdict
T = defaultdict(lambda: {"n": 0, "k": set(), "ex": None})
def norm_mod(m):
    m = re.sub(r"^\$paramod\$[0-9a-f]+\\", "", m); m = re.sub(r"^\$paramod\\", "", m); m = re.sub(r"\\.*$", "", m)
    return re.sub(r"\d+", "#", m)
def loc(n):
    n = n.split(".")[-1]
    return re.sub(r"\d+", "#", n)
for es in sys.argv[1:]:
    for f in sorted(glob.glob(f"/tmp/bot/t258/{es}/*/forks4.tsv")):
        k = f.split("/")[-2]
        for r in csv.DictReader(open(f), delimiter="\t"):
            if not (r["ystat_r"] == "1" or (r["ystat_r"] == "-" and r["ystat"] == "1")):
                continue
            gm = norm_mod(r["Gmod"])
            g = r["G"].split(".")
            gl = re.sub(r"\d+", "#", ".".join(g[-2:]) if "$" in g[-1] or g[-1] == "u" else g[-1])
            src = re.sub(r"\.\d+-\d+\.\d+$", "", r["Gsrc"].split("/")[-1])
            if "kernel_bench.v" in src or "bench_gen.v" in src:
                src = re.sub(r":\d+", "", src.replace(k, "K"))
            key = (gm, src, gl, r["pin_x"], loc(r["x"]), r["pin_y"], loc(r["y"]), r["depth"], r["ystat_r"], r["xstat_r"])
            t = T[key]; t["n"] += 1; t["k"].add(es + ":" + k)
            if t["ex"] is None: t["ex"] = (k, r["G"], r["x"], r["y"], r["path"])
w = csv.writer(sys.stdout, delimiter="\t")
w.writerow(["nk", "n", "mod", "src", "G", "px", "x", "py", "y", "depth", "ystat_r", "xstat_r", "example_kernel", "G_full", "x_full", "y_full", "path"])
for key, t in sorted(T.items(), key=lambda kv: (-len(kv[1]["k"]), kv[0])):
    w.writerow([len(t["k"]), t["n"]] + list(key) + list(t["ex"]))
