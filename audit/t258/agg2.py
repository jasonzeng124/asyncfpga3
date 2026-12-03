#!/usr/bin/env python3
"""T258: templates of the forks forks.py's state-consistent test flags (yseq or xseq), over every build of ENVSETs.
Key: G's source line (rtl/... or the emitted module), G's local cell name, the local names of x and y, depth, edge relation."""
import csv, glob, re, sys
from collections import defaultdict
T = defaultdict(lambda: {"n": 0, "k": set(), "ex": None})
def loc(n, keep=1):
    n = re.sub(r"^bridge_i\.udut\.", "", n)
    return re.sub(r"\d+", "#", ".".join(n.split(".")[-keep:]))
for es in sys.argv[1:]:
    for f in sorted(glob.glob(f"/tmp/bot/t258/{es}/*/forks4.tsv")):
        k = f.split("/")[-2]
        for r in csv.DictReader(open(f), delimiter="\t"):
            if (r["yseq"] != "1" and r["xseq"] != "1") or r.get("site") == "SAMESITE":
                continue
            side = "bench" if "bench_gen" in r["Gmod"] else "kernel"
            src = re.sub(r"\.\d+-\d+\.\d+$", "", r["Gsrc"].split("/")[-1])
            if "kernel_bench.v" in src or "bench_gen.v" in src:
                src = re.sub(r":\d+", "", src.replace(k, "K"))
            mod = re.sub(r"^\$paramod\$[0-9a-f]+\\|^\$paramod\\|\\.*$", "", r["Gmod"])
            mod = re.sub(r"\d+", "#", mod)
            if mod.startswith("bdc_") and mod.replace("bdc_", "") .replace("#", "") in k.replace("_", "").replace("0","") : mod = "KTOP"
            g = r["G"].replace("/O", ".O").split("."); gl = re.sub(r"\d+", "#", g[-1] if not ("$" in g[-1] or g[-1] == "u") else ".".join(g[-3:]) if "$" not in g[-1] else "abc")
            key = (side, mod if mod.startswith("bdc_mem") or mod.startswith("bdc_load") or mod.startswith("bdc_store") else "", src, gl,
                   r["pin_x"], loc(r["x"]), r["pin_y"], loc(r["y"]), r["depth"], r["yseq"], r["xseq"], r["rel"])
            t = T[key]; t["n"] += 1; t["k"].add(es + ":" + k)
            if t["ex"] is None: t["ex"] = (es + ":" + k, r["G"], r["x"], r["y"], r["path"])
w = csv.writer(sys.stdout, delimiter="\t")
w.writerow(["nk", "n", "side", "mod", "src", "G", "px", "x", "py", "y", "depth", "yseq", "xseq", "rel", "example", "G_full", "x_full", "y_full", "path"])
for key, t in sorted(T.items(), key=lambda kv: (kv[0][0], -len(kv[1]["k"]), kv[0])):
    w.writerow([len(t["k"]), t["n"]] + list(key) + list(t["ex"]))
