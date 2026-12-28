#!/usr/bin/env python3
"""collect_ours_area.py ROUTES REQ[:ROWS] ... > ours_area.tsv -- OUR side's AREA per shipped route, from the area.tsv a
kwin task writes (kw_body.sh: research/tools/static/area.py on the ship rung's routed JSON, gs_task.sh's h/ship/
K_bench_gen_routed.json: the route as rebuilt, its ship trims in; delay-line LUTs counted separately as dline_lut /
k_dline_lut).  ROUTES = the request's routes file (routes_kw.tsv format: n, set, kernel, seed, form, ...); REQ:ROWS = a rerun
whose task i is ROUTES line ROWS[i] (kw_body.sh's ROWS), plain REQ = task i is line i.  Results are read from
origin/claude/cluster (fetch first).  A row per task with an area.tsv; status from its result.txt (the table uses OK only).
Requests filed before kw_body.sh wrote area.tsv have none: their routes stay 'not measured'.
ONE row per routes line, from the task whose result table_kw.py uses for that line (audit T274 C1-11: a rerun replaces its
original only by a stated rule): the LAST REQ:ROWS naming the line, if that task has a result.txt, else the plain REQ's
task (table_kw.py --rerun's rule).  Two plain REQs with a task for one line stop it (exit 1, identical or not): declare
the later one as a rerun (REQ:ROWS).  Before, every task's row was printed and kernel_table.py kept the last one.
Test: research/tools/static/test_collect_ours_area.sh."""
import re
import subprocess
import sys

AREA = ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "dline_lut", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18",
        "k_slices", "k_dline_lut", "unattr")


def show(path):
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def ls(path):
    r = subprocess.run(["git", "ls-tree", "--name-only", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout.split() if r.returncode == 0 else []


if len(sys.argv) < 3:
    raise SystemExit(__doc__)
routes = {}
for l in open(sys.argv[1]):
    f = l.rstrip("\n").split("\t")
    if not l.startswith("#") and len(f) > 4 and f[0] != "-":
        routes[f[0]] = f
orig, rer = {}, {}   # routes line -> (req, task)
for spec in sys.argv[2:]:
    req, _, rl = spec.partition(":")
    if rl:                               # a declared rerun: task i = line ROWS[i]; a later declaration of a line wins
        for i, n in enumerate(rl.split(","), 1):
            rer[n] = (req, str(i))
        continue
    for t in sorted((x for x in ls("results/%s" % req) if x.isdigit()), key=int):
        if t in orig:
            o, n = show("results/%s/%s/area.tsv" % (orig[t][0], t)), show("results/%s/%s/area.tsv" % (req, t))
            raise SystemExit("collect_ours_area.py: routes line %s has tasks in two requests not declared reruns: %s and %s "
                             "(%s area.tsv); declare the later one as REQ:ROWS" % (t, orig[t][0], req,
                                                                              "identical" if o == n else "differing"))
        orig[t] = (req, t)
print("\t".join(["req", "task", "route", "status", "set", "kernel", "seed", "form"] + list(AREA)))
for n in sorted(set(orig) | set(rer), key=lambda x: (not x.isdigit(), int(x) if x.isdigit() else 0, x)):
    f = routes.get(n)
    if f is None:
        continue
    src = rer.get(n)
    if src is None or show("results/%s/%s/result.txt" % src) is None:
        src = orig.get(n)
    if src is None:
        continue
    req, t = src
    a = show("results/%s/%s/area.tsv" % (req, t))
    if not a:
        continue
    res = show("results/%s/%s/result.txt" % (req, t)) or ""
    m = re.match(r"status=(\S+)", res)
    ln = [l.split("\t") for l in a.strip().splitlines()]
    ar = dict(zip(ln[0], ln[-1])) if len(ln) >= 2 else {}
    print("\t".join([req, t, n, m.group(1) if m else "NONE", f[1], f[2], f[3], f[4]] + [ar.get(x, "NA") for x in AREA]))
