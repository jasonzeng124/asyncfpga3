#!/usr/bin/env python3
"""mkroutes_rj.py [--outdir DIR] -- the routes of the static re-judge wave (helper reaudit 2026-12-23): every SHIPPED route
the static table reads (research/tools/static/mk_kernel_table.sh: kwin_ship's routes_kw.tsv, kwin_ship_x8's routes_x8.tsv,
kwin_ship_cmp's routes_cmp.tsv; their set-neg lines are controls, not routes), one line each, memory kernels FIRST
(PROGRAM 5 item 2: the landing of 0647ce6577 changes their verdicts), x8 routes in a part of their own (32G): DIR/routes_rj_a.tsv (request rj_ship_a) and DIR/routes_rj_x8.tsv (rj_ship_x8),
n = the task number in that part's request.
Columns: n set kernel seed form spec ref src mem built_at part
  ref       the route's packed vvp reference ('-' = none): its "rungmd5 ship ... fasm" checks a placeholder-FASM spec's bits
  src       kw / x8 / cmp (which routes file); a route listed in two files is kept once (first file wins)
  mem       yes = the kernel's x2 fixture has a handshake mem_controller (kernel_table.py is_mem), else no
  built_at  the commit that ADDED the spec (git log --diff-filter=A): research/tools/static/rj_task.sh rebuilds there when
            the routed-file cache has no entry
  part      a (x2 / x4 / u4 / p8: 16G) or x8 (32G)
A route without a spec file (digitsum s1: MISSING in routes_kw.tsv) is printed as skipped, with the reason."""
import argparse, os, subprocess, sys

R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
ap = argparse.ArgumentParser()
ap.add_argument("--outdir", default=os.path.join(R, "research/data/reaudit"))
a = ap.parse_args()


def is_mem(k):
    for p in ("cloud/fixtures/frontend/%s/comp/handshake_transformed.mlir" % k,
              "research/data/validation/fixtures/frontend/%s/comp/handshake_transformed.mlir" % k):
        if os.path.exists(os.path.join(R, p)):
            return "yes" if "mem_controller" in open(os.path.join(R, p)).read() else "no"
    return "unknown"


def added(spec):
    o = subprocess.run(["git", "-C", R, "log", "--diff-filter=A", "--format=%h", "--", spec], capture_output=True, text=True).stdout.split()
    return o[-1] if o else "-"


rows, seen, skipped = [], set(), []
# cpl (kwin_ship_cpl, 12-23): audit T272 A2-2 found its 5 routes were never re-judged (this list had no cpl source).
# Write a NEW wave's files with --outdir: the default overwrites rj_ship_a / rj_ship_x8's own routes files, and
# collect_rejudge.py now refuses (NO-CHECK) every row whose result does not name its routes row.
for src, f in (("kw", "routes_kw.tsv"), ("x8", "routes_x8.tsv"), ("cmp", "routes_cmp.tsv"), ("cpl", "routes_cpl.tsv")):
    for l in open(os.path.join(R, "research/data/kwin", f)):
        c = l.rstrip("\n").split("\t")
        if l.startswith("#") or len(c) < 7 or c[1] not in ("h", "v"):
            continue
        st, k, s, form, spec, ref = c[1], c[2], c[3], c[4], c[5], c[6]
        key = (k, s, form)
        if spec == "-" or not os.path.isfile(os.path.join(R, spec)):
            skipped.append("%s s%s %s (%s): no spec file (%s)" % (k, s, form, src, spec))
            continue
        if key in seen:
            continue
        seen.add(key)
        rows.append(dict(set=st, kernel=k, seed=s, form=form, spec=spec, ref=ref if ref and ref != "-" else "-", src=src,
                         mem=is_mem(k), built_at=added(spec), part="x8" if form == "x8" else "a"))
rows.sort(key=lambda r: (r["part"] != "a", r["mem"] != "yes", r["set"], r["kernel"], int(r["seed"]), r["form"]))
n = {"a": 0, "x8": 0}
for part in ("a", "x8"):
    with open(os.path.join(a.outdir, "routes_rj_%s.tsv" % part), "w") as o:
        o.write("# n\tset\tkernel\tseed\tform\tspec\tref\tsrc\tmem\tbuilt_at\tpart (mkroutes_rj.py; n = the task number "
                "in request rj_ship_%s)\n" % part)
        for r in rows:
            if r["part"] != part:
                continue
            n[part] += 1
            o.write("\t".join([str(n[part]), r["set"], r["kernel"], r["seed"], r["form"], r["spec"], r["ref"], r["src"],
                               r["mem"], r["built_at"], r["part"]]) + "\n")
print("routes %d: part a %d (memory %d), part x8 %d (memory %d)" % (
    len(rows), n["a"], sum(1 for r in rows if r["part"] == "a" and r["mem"] == "yes"), n["x8"],
    sum(1 for r in rows if r["part"] == "x8" and r["mem"] == "yes")))
for s in skipped:
    print("skipped: " + s)
