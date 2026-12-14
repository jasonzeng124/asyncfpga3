#!/usr/bin/env python3
"""sm_table.py REQUEST [REQUEST2] -- stagemon_routes.sh results of a farm request (origin/claude/cluster results/REQ/*/:
rows.tsv for the route, sum_<col>.txt for the numbers) or of a local OUTROOT given as a path (run/K_S/<col>/sum_<col>.txt),
one line per route and corner, then per corner totals:
  routes, bench PASS, stages (REGION / PLAIN), routes with late > 0 / open > 0, latest late / open (route, stage),
  least clmin / holdmin (route, stage), controls (either LATE k/K summed; half-line late k/K), NO-MONITOR / REBUILD-FAILED.
With two requests, the totals of both side by side (sm_v29s1 against its control sm_v28s1)."""
import re, subprocess, sys


def git_show(path):
    return subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True).stdout


def sums_of(req):
    """[(K, SEED, col, the corner's stagemon_sum.py text)] -- from the farm task's sum_<col>.txt (complete; the row in
    rows.tsv cuts the stages line at 300 characters), or for a local OUTROOT from run/K_S/<col>/sum_<col>.txt"""
    out, bad = [], []
    if "/" in req:
        import glob, os
        for d in sorted(glob.glob(os.path.join(req, "run", "*_*"))):
            k, _, sd = os.path.basename(d).rpartition("_")
            for col in ("max", "min", "worst"):
                f = os.path.join(d, col, "sum_%s.txt" % col)
                if os.path.exists(f):
                    out.append((k, sd, col, open(f).read()))
                else:
                    bad.append("%s %s %s: no sum file" % (k, sd, col))
        return out, bad
    ls = subprocess.run(["git", "ls-tree", "--name-only", "origin/claude/cluster", "results/%s/" % req],
                        capture_output=True, text=True).stdout.split()
    for d in ls:
        if not re.search(r"/\d+$", d):
            continue
        row = git_show(d + "/rows.tsv").strip()
        if not row:
            bad.append("%s: no row" % d); continue
        f = row.split("\t")
        if len(f) < 3 or not f[2].startswith(("max:", "min:", "worst:")):
            bad.append("%s: %s" % (d, row[:160])); continue
        for col in ("max", "min", "worst"):
            t = git_show("%s/sum_%s.txt" % (d, col))
            if " stages: " in t:
                out.append((f[0], f[1], col, t))
            else:
                cell = [c for c in f[2:] if c.startswith(col + ":")]
                bad.append("%s %s %s: %s" % (f[0], f[1], col, (cell[0] if cell else "no cell")[:160]))
    return out, bad


def parse(sums):
    recs = []
    for k, sd, col, t in sums:
        line = lambda key: ([l for l in t.splitlines() if (" %s: " % key) in l] or [""])[0]
        m = re.search(r"(\d+) REGION (\d+) PLAIN; late>0 on (\d+) \(([^)]*)\); open>0 on (\d+) \(([^)]*)\)", line("stages"))
        lt = re.search(r"least clmin (\S+) at (\S+); least holdmin (\S+) at (\S+); latest late (\d+) at (\S+); latest open (\d+) at (\S+)", line("latch"))
        ct = re.search(r"either LATE on (\d+)/(\d+); half-line least min \S+, late on (\d+)/(\d+)", line("controls"))
        verdict = line("verdict").split(" verdict: ", 1)[-1]
        st = {}
        for l in t.splitlines():
            q = re.match(r"\S+ (\S+) (REGION|PLAIN) min=\S+ enmin=\S+ clmin=\S+ holdmin=\S+ rises=\d+ late=(\d+) latemax=(\d+) open=(\d+) openmax=(\d+)", l)
            if q:
                st[q.group(1)] = (q.group(2), int(q.group(3)), int(q.group(4)), int(q.group(5)), int(q.group(6)))
        recs.append(dict(k=k, s=sd, col=col, reg=int(m.group(1)), plain=int(m.group(2)), nl=int(m.group(3)),
                         ls=m.group(4), no=int(m.group(5)), os=m.group(6),
                         cl=int(lt.group(1)) if lt.group(1) != "-" else None, cls=lt.group(2),
                         ho=int(lt.group(3)) if lt.group(3) != "-" else None, hos=lt.group(4),
                         lm=int(lt.group(5)), lms=lt.group(6), om=int(lt.group(7)), oms=lt.group(8),
                         e=(int(ct.group(1)), int(ct.group(2))) if ct else (0, 0),
                         h=(int(ct.group(3)), int(ct.group(4))) if ct else (0, 0),
                         ok=verdict.strip().startswith("PASS"), verdict=verdict.strip()[:60], st=st))
    return recs


def totals(recs, col):
    R = [r for r in recs if r["col"] == col]
    if not R:
        return "%s: no rows" % col
    cl = [r for r in R if r["cl"] is not None]; ho = [r for r in R if r["ho"] is not None]
    mcl = min(cl, key=lambda r: r["cl"]) if cl else None; mho = min(ho, key=lambda r: r["ho"]) if ho else None
    mlm = max(R, key=lambda r: r["lm"]); mom = max(R, key=lambda r: r["om"])
    return ("%s: %d routes, bench PASS %d; stages %d REGION / %d PLAIN; routes late>0 %d (stages %d), open>0 %d (stages %d); "
            "latest late %d (%s s%s %s), open %d (%s s%s %s); least clmin %s (%s s%s %s), holdmin %s (%s s%s %s); "
            "either LATE %d/%d, half late %d/%d") % (
        col, len(R), sum(r["ok"] for r in R), sum(r["reg"] for r in R), sum(r["plain"] for r in R),
        sum(r["nl"] > 0 for r in R), sum(r["nl"] for r in R), sum(r["no"] > 0 for r in R), sum(r["no"] for r in R),
        mlm["lm"], mlm["k"], mlm["s"], mlm["lms"], mom["om"], mom["k"], mom["s"], mom["oms"],
        mcl["cl"] if mcl else "-", mcl["k"] if mcl else "-", mcl["s"] if mcl else "-", mcl["cls"] if mcl else "-",
        mho["ho"] if mho else "-", mho["k"] if mho else "-", mho["s"] if mho else "-", mho["hos"] if mho else "-",
        sum(r["e"][0] for r in R), sum(r["e"][1] for r in R), sum(r["h"][0] for r in R), sum(r["h"][1] for r in R))


def bykind(recs, col, kind):
    """REGION / PLAIN split at one corner: stages with late > 0, with open > 0, latest late / open (route stage)"""
    R = [r for r in recs if r["col"] == col]
    S = [(r["k"], r["s"], n, v) for r in R for n, v in r["st"].items() if v[0] == kind]
    if not S:
        return "%s %s: no stages" % (col, kind)
    ml = max(S, key=lambda x: x[3][2]); mo = max(S, key=lambda x: x[3][4])
    return "%s %s: %d stages on %d routes; late > 0 on %d stages (%d routes), latest %d (%s s%s %s); open > 0 on %d stages (%d routes), latest %d (%s s%s %s)" % (
        col, kind, len(S), len({(x[0], x[1]) for x in S}),
        sum(1 for x in S if x[3][1]), len({(x[0], x[1]) for x in S if x[3][1]}), ml[3][2], ml[0], ml[1], ml[2],
        sum(1 for x in S if x[3][3]), len({(x[0], x[1]) for x in S if x[3][3]}), mo[3][4], mo[0], mo[1], mo[2])


def main():
    for req in sys.argv[1:]:
        sums, bad = sums_of(req)
        recs = parse(sums)
        print("== %s: %d route-corner rows" % (req, len(recs)))
        for r in sorted(recs, key=lambda r: (r["k"], r["col"])):
            print("  %-20s s%-4s %-5s %2d/%2d  late %d (%s) max %d  open %d (%s) max %d  clmin %s holdmin %s  either %d/%d  %s" % (
                r["k"], r["s"], r["col"], r["reg"], r["plain"], r["nl"], r["ls"], r["lm"], r["no"], r["os"], r["om"],
                r["cl"], r["ho"], r["e"][0], r["e"][1], "PASS" if r["ok"] else "NOT PASS: " + r["verdict"]))
        for b in bad:
            print("  PROBLEM", b)
        for col in ("max", "min", "worst"):
            print(totals(recs, col))
        for col in ("max", "min", "worst"):
            for kind in ("REGION", "PLAIN"):
                print(bykind(recs, col, kind))


if __name__ == "__main__":
    main()
