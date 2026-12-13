# edge_cut.py -- the GLS edge of the arm + cut (tfedge_cut* parts) against the arm's and v28's (tfedge_arm* / tfedge_v28*),
# same (kernel, seed); research/data/tripfuse/edge_tasks.txt.  Per kernel: geomean of per-seed lat_edge ratios over the
# seeds all three sides reached (status EDGE or EDGE-AT-FLOOR); geomean over kernels with any seed.
import subprocess, re, math, collections, os
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
parts = collections.OrderedDict()
for l in open("research/data/tripfuse/edge_tasks.txt"):
    if l.startswith("#") or not l.strip(): continue
    p, spec, tc = l.rstrip("\n").split("\t")
    parts.setdefault(p, []).append(spec)
def side(p):   # comp* parts (the v29 composition's own routes, edge_comp.py) are not the arm's: before 23:5x UTC 12-13
    # this returned "arm" for them, harmless for edge_cut1_final.txt (made before comp2's lines; comp1's kernels have no
    # cut1 route) but it would have replaced the arm's rows of comp1 / comp2's kernels from then on
    return "v28" if p.startswith("v28") else ("cut" if p.startswith("cut") else ("comp" if p.startswith("comp") else "arm"))
def res(r, t):
    out = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%d/result.txt" % (r, t)], capture_output=True, text=True).stdout
    l = [x for x in out.splitlines() if "status=" in x]
    return dict(kv.split("=", 1) for kv in l[-1].split() if "=" in kv) if l else None
rows = {}
for p, specs in parts.items():
    for i, spec in enumerate(specs, 1):
        m = re.search(r"/([a-z0-9_]+)_s(\d)\.spec$", spec); k, s = m.group(1), int(m.group(2))
        rows.setdefault((k, s), {})[side(p)] = res("tfedge_" + p, i)
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
okst = ("EDGE", "EDGE-AT-FLOOR")
per = collections.defaultdict(list); stat = collections.Counter(); floor = []
for (k, s), v in sorted(rows.items()):
    c = v.get("cut")
    if not c: continue
    stat[c.get("status")] += 1
    if c.get("status") == "EDGE-AT-FLOOR": floor.append("%s s%d" % (k, s))
    a, b = v.get("arm"), v.get("v28")
    if all(x and x.get("status") in okst for x in (c, a, b)):
        lc, la, lb = (float(x["lat_edge"]) for x in (c, a, b))
        per[k].append((lc / la, lc / lb, la / lb))
print("cut statuses:", dict(stat), "| at floor:", floor or "none")
print("%-18s %s  %-9s %-9s %-9s" % ("kernel", "n", "cut/arm", "cut/v28", "arm/v28"))
G = [[], [], []]
for k, v in sorted(per.items()):
    r = [gm([x[i] for x in v]) for i in range(3)]
    for i in range(3): G[i].append(r[i])
    print("%-18s %d  %.3f     %.3f     %.3f" % (k, len(v), *r))
print("geomean over %d kernels (any n): cut/arm %.3f  cut/v28 %.3f  arm/v28 %.3f" % (len(per), *(gm(g) for g in G)))
