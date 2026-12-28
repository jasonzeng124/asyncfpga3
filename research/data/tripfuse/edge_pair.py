# edge_pair.py -- pair the arm's GLS edge rows with v28's (tfedge_* requests; research/data/tripfuse/edge_tasks.txt)
import subprocess, re, math, collections, os
os.chdir("/tmp/bot/repo")
parts = collections.OrderedDict()
for l in open("research/data/tripfuse/edge_tasks.txt"):
    if l.startswith("#") or not l.strip(): continue
    p, spec, tc = l.rstrip("\n").split("\t")
    parts.setdefault(p, []).append(spec)
req = {"v28": "tfedge_v28", "v28vf": "tfedge_v28vf", "arm": "tfedge_arm", "arm2": "tfedge_arm2", "armvf": "tfedge_armvf",
       "arm3": "tfedge_arm3", "arm4": "tfedge_arm4"}
def res(r, t):
    try:
        out = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%d/result.txt" % (r, t)], capture_output=True, text=True).stdout
    except Exception: return None
    l = [x for x in out.splitlines() if "status=" in x]
    return dict(kv.split("=", 1) for kv in l[-1].split() if "=" in kv) if l else None
rows = {}
for p, specs in parts.items():
    side = "v28" if p.startswith("v28") else "arm"
    for i, spec in enumerate(specs, 1):
        m = re.search(r"/([a-z0-9_]+)_s(\d)\.spec$", spec); k, s = m.group(1), int(m.group(2))
        d = res(req[p], i)
        rows.setdefault((k, s), {})[side] = (d, p, i)
by = collections.defaultdict(list); allr = []; stat = collections.Counter(); notes = []
for (k, s), v in sorted(rows.items()):
    if "v28" not in v or "arm" not in v: continue
    (a, pa, ia), (b, pb, ib) = v["arm"], v["v28"]
    sa = a.get("status") if a else "MISSING"; sb = b.get("status") if b else "MISSING"
    stat[(sa, sb)] += 1
    try: la, lb = float(a["lat_edge"]), float(b["lat_edge"])
    except Exception: notes.append("%s s%d: arm %s (%s/%d) v28 %s (%s/%d)" % (k, s, sa, pa, ia, sb, pb, ib)); continue
    by[k].append(la / lb); allr.append(la / lb)
gm = lambda x: math.exp(sum(map(math.log, x)) / len(x))
print("status pairs (arm, v28):", dict(stat))
for k in sorted(by): print("%-20s n=%d  edge arm/v28 %.3f (%.3f-%.3f)" % (k, len(by[k]), gm(by[k]), min(by[k]), max(by[k])))
full = [k for k in by if len(by[k]) == 4]
print("pairs %d, kernels %d (4/4: %d); geomean over pairs %.3f; over 4/4 kernels' geomeans %.3f" % (len(allr), len(by), len(full), gm(allr), gm([gm(by[k]) for k in full])))
for n in notes: print("unpaired:", n)
