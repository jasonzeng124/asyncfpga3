#!/usr/bin/env python3
"""sm_table.py REQUEST [REQUEST2] -- stagemon_routes.sh rows of a farm request (origin/claude/cluster results/REQ/*/rows.tsv;
or a local rows file given as a path), one line per route and corner, then per corner totals:
  routes, bench PASS, stages (REGION / PLAIN), routes with late > 0 / open > 0, latest late / open (route, stage),
  least clmin / holdmin (route, stage), controls (either LATE k/K summed; half-line late k/K), NO-MONITOR / REBUILD-FAILED.
With two requests, the totals of both side by side (sm_v29s1 against its control sm_v28s1)."""
import re, subprocess, sys


def rows_of(req):
    if "/" in req:
        return [l for l in open(req) if l.strip()]
    out = []
    ls = subprocess.run(["git", "ls-tree", "--name-only", "origin/claude/cluster", "results/%s/" % req],
                        capture_output=True, text=True).stdout.split()
    for d in ls:
        if not re.search(r"/\d+$", d):
            continue
        r = subprocess.run(["git", "show", "origin/claude/cluster:%s/rows.tsv" % d], capture_output=True, text=True)
        out += [l for l in r.stdout.splitlines() if l.strip()]
    return out


def parse(rows):
    recs, bad = [], []
    for l in rows:
        f = l.rstrip("\n").split("\t")
        if len(f) < 3 or not f[2].startswith(("max:", "min:", "worst:")):
            bad.append(l.strip()[:160]); continue
        for cell in f[2:]:
            col, _, body = cell.partition(": ")
            if body.startswith("NO-MONITOR"):
                bad.append("%s %s %s %s" % (f[0], f[1], col, body[:120])); continue
            p = body.split(" | ")
            m = re.match(r"(\d+) REGION (\d+) PLAIN; late>0 on (\d+) \(([^)]*)\); open>0 on (\d+) \(([^)]*)\)", p[0])
            lt = re.match(r"least clmin (\S+) at (\S+); least holdmin (\S+) at (\S+); latest late (\d+) at (\S+); latest open (\d+) at (\S+)", p[1])
            ct = re.match(r"either LATE on (\d+)/(\d+); half-line least min \S+, late on (\d+)/(\d+)", p[2]) if len(p) > 3 else None
            verdict = p[-2] if len(p) > 4 else p[-1]
            recs.append(dict(k=f[0], s=f[1], col=col, reg=int(m.group(1)), plain=int(m.group(2)), nl=int(m.group(3)),
                             ls=m.group(4), no=int(m.group(5)), os=m.group(6),
                             cl=int(lt.group(1)) if lt.group(1) != "-" else None, cls=lt.group(2),
                             ho=int(lt.group(3)) if lt.group(3) != "-" else None, hos=lt.group(4),
                             lm=int(lt.group(5)), lms=lt.group(6), om=int(lt.group(7)), oms=lt.group(8),
                             e=(int(ct.group(1)), int(ct.group(2))) if ct else (0, 0),
                             h=(int(ct.group(3)), int(ct.group(4))) if ct else (0, 0),
                             ok=verdict.strip().startswith("PASS"), verdict=verdict.strip()[:60]))
    return recs, bad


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


def main():
    for req in sys.argv[1:]:
        recs, bad = parse(rows_of(req))
        print("== %s: %d route-corner rows" % (req, len(recs)))
        for r in sorted(recs, key=lambda r: (r["k"], r["col"])):
            print("  %-20s s%-4s %-5s %2d/%2d  late %d (%s) max %d  open %d (%s) max %d  clmin %s holdmin %s  either %d/%d  %s" % (
                r["k"], r["s"], r["col"], r["reg"], r["plain"], r["nl"], r["ls"], r["lm"], r["no"], r["os"], r["om"],
                r["cl"], r["ho"], r["e"][0], r["e"][1], "PASS" if r["ok"] else "NOT PASS: " + r["verdict"]))
        for b in bad:
            print("  PROBLEM", b)
        for col in ("max", "min", "worst"):
            print(totals(recs, col))


if __name__ == "__main__":
    main()
