#!/usr/bin/env python3
"""collect_results.py CLUSTER_RESULTS RESEARCH_TREE OUT.tsv -- every result.txt carrying an edge_task.sh status line
(status=... kernel=... lat_ship=...), farm (results/REQ/TASK/result.txt) and local (research/data/**/result.txt).
One row per file: source, kind (farm/local), and the key=value pairs of its LAST status line."""
import os, re, sys
cl, rt, out = sys.argv[1:4]
KEYS = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
rows = []
def take(path, src, kind):
    try:
        L = [x for x in open(path, errors="replace").read().splitlines() if x.startswith("status=") or " status=" in x]
    except OSError:
        return
    L = [x for x in L if "lat_ship=" in x or "edge=" in x or x.startswith("status=")]
    if not L:
        return
    d = dict(re.findall(r"(\w+)=(\S+)", L[-1]))
    if "lat_ship" not in d and d.get("status") not in ("SHIP-FAILED", "REBUILD-FAILED", "FLOW-FAILED", "SHIP-META-FAILED", "NO-ORACLE"):
        return
    rows.append([src, kind, str(len(L))] + [d.get(k, "-") for k in KEYS])
for req in sorted(os.listdir(cl)):
    p = os.path.join(cl, req)
    if not os.path.isdir(p):
        continue
    for t in os.listdir(p):
        f = os.path.join(p, t, "result.txt")
        if os.path.isfile(f):
            take(f, "%s/%s" % (req, t), "farm")
for dp, dn, fn in os.walk(os.path.join(rt, "research", "data")):
    if "result.txt" in fn:
        take(os.path.join(dp, "result.txt"), os.path.relpath(dp, rt), "local")
with open(out, "w") as o:
    o.write("\t".join(["source", "kind", "nstatus"] + KEYS) + "\n")
    for r in rows:
        o.write("\t".join(r) + "\n")
print(len(rows), "result files")
