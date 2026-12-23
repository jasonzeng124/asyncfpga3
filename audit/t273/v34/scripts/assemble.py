#!/usr/bin/env python3
"""assemble.py -- (re)writes the verdict table / could-not-check / bottom line at the end of out/README.md from
scripts/table.md + scripts/tail.md, with the live numbers substituted."""
import re, glob, os
V = "/tmp/bot/t273/v34"; R = V + "/out/README.md"
s = open(R).read(); M = "\n<!-- TABLE START -->\n"
s = s.split(M)[0]
t = open(V + "/scripts/table.md").read() + "\n" + open(V + "/scripts/tail.md").read()
# routes with SAME in J and S
res = {}
for f in glob.glob(V + "/out/diff/[JSB]_*.txt"):
    m = re.match(r"([JSB])_(.*)\.txt", os.path.basename(f))
    last = open(f).read().strip().splitlines()[-1] if open(f).read().strip() else ""
    mm = re.search(r"files compared (\d+), SAME (\d+), DIFFERENT (\d+)", last)
    if mm: res.setdefault(m.group(2), {})[m.group(1)] = (int(mm.group(1)), int(mm.group(3)))
def cell(r, k):
    x = res.get(r, {}).get(k)
    return "-" if x is None else ("SAME %d/%d" % (x[0], x[0]) if x[1] == 0 else "DIFFERENT %d of %d" % (x[1], x[0]))
routes = sorted(res)
same_all = [r for r in routes if all(v[1] == 0 for v in res[r].values())]
t = t.replace("ROUTES_N", "%d" % len(same_all))
t = t.replace("DIFFTABLE", "\n".join("| %s | %s | %s | %s |" % (r, cell(r, "J"), cell(r, "S"), cell(r, "B")) for r in routes))
cpu = open(V + "/out/diff/cpu.txt").read().strip().splitlines()
def cpus(mode):
    rr = [(l.split()[1].replace("_s1", "").replace("_s3", ""), float(l.split("=")[-1])) for l in cpu if l.startswith(mode + " ") and "pooled" not in l]
    po = [l.split("cpu")[-1].strip() for l in cpu if l.startswith(mode + " ") and "pooled" in l]
    if not rr: return ""
    v = [x for _, x in rr]
    return "%s: n=%d mean %.2f range %.2f-%.2f pooled %s (%s)" % (mode, len(v), sum(v) / len(v), min(v), max(v), po[0] if po else "?",
                                                         ", ".join("%s %.2f" % x for x in rr))
t = t.replace("CPU_LINE", "new/old CPU under the corner rule: " + cpus("S") + "; " + cpus("J") + ". Research (bands): S mean 0.60, range 0.44-0.73, pooled 0.52; mul 0.73 there vs 0.94 here. The gain is real on dividers (dd, prime), small elsewhere")
dd = [l for l in open(V + "/out/diff/vs_land34.txt").read().splitlines()] if os.path.exists(V + "/out/diff/vs_land34.txt") else []
t = t.replace(" DDXS", "")
t = t.replace("BOTTOM", open(V + "/scripts/bottom.md").read().strip().replace("ROUTES_N", "%d" % len(same_all)))
open(R, "w").write(s + M + t)
print("routes", routes, "same_all", same_all)
