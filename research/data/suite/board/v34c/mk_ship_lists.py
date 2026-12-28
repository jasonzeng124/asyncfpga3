#!/usr/bin/env python3
"""mk_ship_lists.py ROUTES.tsv RESDIR OUTDIR -- the task lists of the two ship requests (helper board80, item 80):
ship_v34c_list.txt (forms x2 / p8 / u4: 8 rows per task, 16G) and ship_v34cx8_list.txt (form u8: 4 rows per task, 32G:
x8 rebuilds OOM-killed the sizer at 16G, 12-20), one "TASK<TAB>K_sS" line per route that has a spec (ROUTES.tsv verdict
SPEC).  Rows are dealt to tasks in snake order of the route's LUT count (the farm result line's area=lut:N, a proxy for
its rebuild time), so no task gets all the large routes."""
import csv, math, os, re, sys
rt, res, out = sys.argv[1], sys.argv[2], sys.argv[3]
rows = [r for r in csv.DictReader(open(rt), delimiter="\t") if r["verdict"] == "SPEC"]
def lut(r):
    t = open(os.path.join(res, "results", r["source"], "result.txt")).readline()
    m = re.search(r"area=lut:(\d+)", t); return int(m.group(1)) if m else 0
for name, per, sel in (("ship_v34c", 8, lambda r: r["form"] != "u8"), ("ship_v34cx8", 4, lambda r: r["form"] == "u8")):
    rs = sorted([r for r in rows if sel(r)], key=lambda r: (-lut(r), r["#route"]))
    nt = math.ceil(len(rs) / per); task = {}
    for i, r in enumerate(rs):
        k, j = divmod(i, nt); task[r["#route"]] = (j if k % 2 == 0 else nt - 1 - j) + 1
    with open(os.path.join(out, name + "_list.txt"), "w") as f:
        f.write("# %s: task<TAB>route (research/data/suite/board/v34c/src/<route>.spec); %d routes, %d tasks of <= %d rows "
                "(mk_ship_lists.py: snake order of the farm route's LUT count)\n" % (name, len(rs), nt, per))
        for r in sorted(rs, key=lambda r: (task[r["#route"]], r["#route"])):
            f.write("%d\t%s\n" % (task[r["#route"]], r["#route"]))
    print("%s: %d routes, %d tasks" % (name, len(rs), nt))
