# edge_comp.py -- the GLS edge of the flow v29 candidate COMPOSITION (v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 +
# BDC_TRIP_SPLIT=3 + X4_ALWAYS=1) against the arm + cut (tfedge_cut*), the arm (tfedge_arm*) and v28 (tfedge_v28*), same
# (kernel, seed); research/data/tripfuse/edge_tasks.txt.  The composition's edge of a (kernel, seed) is:
#   its own route's edge (parts comp*: tripsplit3_a's image_resize / share_test_2, x4all_*'s x4-shipped routes), or
#   the arm + cut's edge when the composition shipped the arm + cut's own route: comp_ab.py's stand-in kernels (=3 and
#   X4_ALWAYS do not touch their emission), and x4all_*'s x2-shipped rows whose sdf is tripcut_a's (checked here).
# Per kernel: geomean of the per-seed lat_edge ratios over the seeds where every side compared reached an edge (status
# EDGE or EDGE-AT-FLOOR); geomean over kernels.
import collections, math, os, re, subprocess
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
X4 = {"countloop", "fold64", "horner", "iterative_sqrt", "lfsrfind", "quadrec", "twoloops", "varshift", "xorshift"}
S3 = {"image_resize", "share_test_2"}
OK = ("EDGE", "EDGE-AT-FLOOR")


def show(path):
    return subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True).stdout


def kv(text):
    l = [x for x in text.splitlines() if "status=" in x]
    return dict(a.split("=", 1) for a in l[0].split() if "=" in a) if l else None


def side(p):
    for s in ("v28", "cut", "comp"):
        if p.startswith(s):
            return s
    return "arm"


parts = collections.OrderedDict()
for l in open("research/data/tripfuse/edge_tasks.txt"):
    if l.startswith("#") or not l.strip():
        continue
    p, spec, tc = l.rstrip("\n").split("\t")
    parts.setdefault(p, []).append(spec)
rows, task_of = {}, {}
for p, specs in parts.items():
    for i, spec in enumerate(specs, 1):
        m = re.search(r"/([a-z0-9_]+)_s(\d)\.spec$", spec)
        k, s = m.group(1), int(m.group(2))
        d = kv(show("results/tfedge_%s/%d/result.txt" % (p, i)))
        lf = "research/data/tripfuse/local_%s_t%d/result.txt" % (p, i)   # a farm task with no result, rerun locally
        if not d and os.path.exists(lf):
            d = kv(open(lf).read())
        rows.setdefault((k, s), {})[side(p)] = d
        if side(p) == "cut":
            t = re.search(r"farm results tripcut_a/(\d+)", open(spec).read())
            task_of[(k, s)] = int(t.group(1)) if t else None


def comp_row(k, s, v):
    if v.get("comp"):
        return v["comp"], "own"
    if "comp" in v:
        return None, "own route's edge not landed"
    if k in S3:
        return None, "own route's edge not landed"
    if k not in X4:
        return v.get("cut"), "= arm + cut"
    t = task_of.get((k, s))
    first = lambda r: (re.search(r"sdf=([0-9a-f]+)", r) or [None, None])[1]
    for q in ("x4all_a", "x4all_b"):
        r = show("results/%s/%s/result.txt" % (q, t)) if t else ""
        if "status=" in r:
            c = show("results/tripcut_a/%s/result.txt" % t)
            if first(r) and first(r) == first(c):
                return v.get("cut"), "= arm + cut (same sdf %s)" % first(r)
            return None, "own route (%s) not in a comp part yet" % q
    return None, "x4all row not landed"


gm = lambda x: math.exp(sum(map(math.log, x)) / len(x)) if x else float("nan")
per, miss = collections.defaultdict(list), []
for (k, s), v in sorted(rows.items()):
    c, why = comp_row(k, s, v)
    a, b, u = v.get("arm"), v.get("v28"), v.get("cut")
    if not (c and c.get("status") in OK):
        miss.append("%s s%d: %s" % (k, s, why if not c else "status " + str(c.get("status"))))
        continue
    lc = float(c["lat_edge"])
    r = [lc / float(x["lat_edge"]) if x and x.get("status") in OK else None for x in (a, b, u)]
    per[k].append((s, why, r))
print("%-18s %-3s %-9s %-9s %-9s  %s" % ("kernel", "n", "comp/arm", "comp/v28", "comp/cut", "source of the comp edge"))
G = [[], [], []]
for k, v in sorted(per.items()):
    g = []
    for i in range(3):
        x = [r[i] for _, _, r in v if r[i]]
        g.append(gm(x) if x else None)
        if x and all(r[i] for _, _, r in v):
            G[i].append(g[i])
    src = sorted({w.split(" (")[0] for _, w, _ in v})
    print("%-18s %-3d %-9s %-9s %-9s  %s" % (k, len(v), *("%.3f" % x if x else "-" for x in g), ", ".join(src)))
print("geomean over kernels with the side on every seed: comp/arm %.3f (%d)  comp/v28 %.3f (%d)  comp/cut %.3f (%d)" %
      (gm(G[0]), len(G[0]), gm(G[1]), len(G[1]), gm(G[2]), len(G[2])))
print("not yet: %d (kernel, seed) -- %s" % (len(miss), "; ".join(miss[:12]) + (" ..." if len(miss) > 12 else "")))
