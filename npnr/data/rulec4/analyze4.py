#!/usr/bin/env python3
"""analyze4.py RUNS_RULEC4 -- M4's tables from the corpus passes (A: py-round + CPython orders, CHECK sampled; B: the
canonical line order from A's sensitivities; C: full precision): per round the comparison (summary2.txt: against the
merge-only reference), and the time per band: rulec INCR (timing.txt), FULL estimated from the CHECK runs (cpu per
FULL run x runs), the Python (file mtimes, CA_JOBS=2).  Prints markdown."""
import glob, os, re, statistics, sys

W = sys.argv[1]
N = os.path.dirname(os.path.dirname(os.path.abspath(W)))


def summ(p):
    out = {}
    f = os.path.join(W, p, "summary2.txt")
    if not os.path.exists(f):
        return out
    for ln in open(f):
        parts = [x.strip() for x in ln.split("|")]
        name = parts[0].split()[0]
        out[name] = parts
    return out


def timing(path):
    t = {}
    if not os.path.exists(path):
        return None
    for ln in open(path):
        m = re.match(r"(\S+)\s+([\d.]+) s wall \(([\d.]+) cpu\)", ln)
        if m:
            t[m.group(1)] = (float(m.group(2)), float(m.group(3)))
        m = re.search(r"total\s+[\d.]+ s wall \([\d.]+ cpu\), (\d+) run", ln)
        if m:
            t["runs"] = int(m.group(1))
        m = re.search(r"verify\s+[\d.]+ s wall \([\d.]+ cpu\), (\d+) verify", ln)
        if m:
            t["nver"] = int(m.group(1))
        m = re.search(r"runs checked against full (\d+) \(([\d.]+) s cpu\)", ln)
        if m:
            t["checked"] = (int(m.group(1)), float(m.group(2)))
    return t


def pytime(r, b):
    d = os.path.join(r, "ca", "rule_%s" % b)
    try:
        return os.stat(d + "/sizes.vh").st_mtime - os.stat(d + "/soak.sdf").st_mtime
    except OSError:
        return None


rounds = []
for r in sorted(glob.glob(N + "/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6]")) + sorted(glob.glob(N + "/runs/cyc/fx/*/sizer/bq_countloop_*/r*")):
    if not os.path.isdir(r + "/ca"):
        continue
    rid = re.sub(r"/sizer/bq_countloop_[0-9]*/", "_", re.sub("/fx/", "_", r[len(N + "/runs/"):]))
    rounds.append((rid, r))

A, B, C = summ("A"), summ("B"), summ("C")


def short(parts):
    if not parts:
        return "-"
    o = re.search(r"OUTCOME=(\S+)", parts[0])
    e = re.search(r"EXACT=(\S+)", parts[0])
    v = parts[1] if len(parts) > 1 else ""
    vv = "V" + ("=" if v.count("VERIFY=SAME") == 2 else "!") + " D" + ("=" if v.count("DEPS=SAME") == 2 else "~")
    return "%s / %s / %s" % (o.group(1) if o else "?", (e.group(1) if e else "?").replace("rule_", "").replace("negative_sized.tsv", "neg").replace("sizes.vh", "vh"), vv)


print("| round | A: py-round, CPython orders (OUTCOME / EXACT / verify rows, deps) | B: canonical line order | C: full precision | race_pad changed the flow's rule/ |")
print("|---|---|---|---|---|")
for rid, r in rounds:
    a = A.get(rid)
    rp = a[-1].replace("RACEPAD=", "") if a else "-"
    print("| %s | %s | %s | %s | %s |" % (rid, short(a), short(B.get(rid)), short(C.get(rid)), rp))

# timing
rows = []
for rid, r in rounds:
    for b in ("0.20", "0.31"):
        ta = timing(os.path.join(W, "A", rid, "rule_%s" % b, "timing.txt"))
        tc = timing(os.path.join(W, "C", rid, "rule_%s" % b, "timing.txt"))
        py = pytime(r, b)
        if not ta:
            continue
        chk = ta.get("checked", (0, 0))
        full_per_run = chk[1] / chk[0] if chk[0] else None
        incr_cpu = ta["total"][1] - chk[1]          # A's total cpu less its FULL check runs
        incr_wall_est = incr_cpu                    # one thread
        full_est = full_per_run * ta["runs"] if full_per_run else None
        rows.append(dict(rid=rid, b=b, runs=ta["runs"], nver=ta.get("nver"), incr=incr_cpu, full=full_est, py=py,
                         c_wall=tc["total"][0] if tc else None, c_cpu=tc["total"][1] if tc else None,
                         sens=ta["sensitivity"][1], ver=ta["verify"][1]))


def med(xs):
    xs = [x for x in xs if x is not None]
    return statistics.median(xs) if xs else float("nan")


def q(xs, f):
    xs = sorted(x for x in xs if x is not None)
    return xs[int(f * (len(xs) - 1))] if xs else float("nan")


print()
print("bands timed: %d" % len(rows))
for k, lab in (("py", "Python wall (mtimes, CA_JOBS=2)"), ("full", "rulec FULL cpu (est. from CHECK runs)"),
               ("incr", "rulec INCR cpu, py-round (pass A less its checks)"), ("c_cpu", "rulec INCR cpu, full precision (pass C)"),
               ("c_wall", "rulec INCR wall, full precision (pass C, 1 thread)")):
    xs = [x[k] for x in rows]
    print("%-52s median %8.1f s  min %8.1f  max %8.1f  sum %9.0f" % (lab, med(xs), q(xs, 0), q(xs, 1), sum(x for x in xs if x is not None)))
xs = [x["runs"] for x in rows]
print("runs per band: median %d min %d max %d; verify runs median %d max %d" % (med(xs), min(xs), max(xs), med([x["nver"] for x in rows]), max(x["nver"] for x in rows)))
sp = [x["py"] / x["c_cpu"] for x in rows if x["py"] and x["c_cpu"]]
print("speed-up Python wall / INCR cpu (full precision): median %.1f min %.1f max %.1f" % (med(sp), q(sp, 0), q(sp, 1)))
sp = [x["full"] / x["incr"] for x in rows if x["full"] and x["incr"]]
print("speed-up FULL / INCR (cpu, py-round): median %.1f min %.1f max %.1f" % (med(sp), q(sp, 0), q(sp, 1)))
# per round (both bands)
pr = {}
for x in rows:
    d = pr.setdefault(x["rid"], dict(py=0, full=0, incr=0, c=0))
    d["py"] += x["py"] or 0
    d["full"] += x["full"] or 0
    d["incr"] += x["incr"] or 0
    d["c"] += x["c_cpu"] or 0
print("per round (2 bands): Python median %.0f s, FULL median %.0f s cpu, INCR median %.1f s cpu (py-round), %.1f s cpu (full precision)" % (
    med([d["py"] for d in pr.values()]), med([d["full"] for d in pr.values()]), med([d["incr"] for d in pr.values()]),
    med([d["c"] for d in pr.values()])))
if "-v" in sys.argv:
    for x in rows:
        print("%s %s runs %d ver %s py %s full %.0f incr %.1f c %s" % (x["rid"], x["b"], x["runs"], x["nver"], x["py"] and "%.0f" % x["py"], x["full"] or 0, x["incr"], x["c_cpu"]))
