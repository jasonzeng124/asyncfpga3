#!/usr/bin/env python3
"""collect_rejudge.py REQ=ROUTES ... > rejudge.tsv -- the static re-judge wave's verdicts per shipped route (helper reaudit
2026-12-23; research/tools/static/rj_task.sh writes them): one row per task of each request REQ whose result.txt is on
origin/claude/cluster (fetch first), its route from ROUTES (research/data/reaudit/routes_rj_*.tsv: n, set, kernel, seed,
form, ...).  Columns: req task set kernel seed form status rows worst v020 v031 rule_code code_dirty nextpnr sdf bits reason.
status is rj_task.sh's: CLEAN | NOT-CLEAN | RULE-FAILED | REBUILD-FAILED | NO-CHECK (a task with no result.txt is not a
row: kernel_table.py counts its route as not re-judged).  --local DIR=ROUTES reads DIR/N/result.txt instead (a local run)."""
import os
import re
import subprocess
import sys

COLS = ["req", "task", "set", "kernel", "seed", "form", "status", "rows", "worst", "v020", "v031", "rule_code", "code_dirty",
        "nextpnr", "sdf", "bits", "reason"]


def show(path):
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def ls(path):
    r = subprocess.run(["git", "ls-tree", "--name-only", "origin/claude/cluster:" + path], capture_output=True, text=True)
    return r.stdout.split() if r.returncode == 0 else []


def fields(line):
    return dict(m.groups() for m in re.finditer(r"(?:^| )([a-z_0-9]+)=(\S*)", line))


args = sys.argv[1:]
if not args:
    raise SystemExit(__doc__)
print("\t".join(COLS))
local = False
for spec in args:
    if spec == "--local":
        local = True
        continue
    req, _, rp = spec.partition("=")
    routes = {}
    for l in open(rp):
        f = l.rstrip("\n").split("\t")
        if not l.startswith("#") and len(f) > 4:
            routes[f[0]] = f
    tasks = (sorted((x for x in os.listdir(req) if x.isdigit()), key=int) if local
             else sorted((x for x in ls("results/%s" % req) if x.isdigit()), key=int))
    for t in tasks:
        res = (open(os.path.join(req, t, "result.txt")).read() if local and os.path.exists(os.path.join(req, t, "result.txt"))
               else None if local else show("results/%s/%s/result.txt" % (req, t)))
        f = routes.get(t)
        if not res or not res.strip() or f is None:
            continue
        d = fields(res.strip().splitlines()[-1])
        # the result must name the route this task's routes row gives (audit T272 A2-4, 12-23: the mapping was by task
        # number only, so a renumbered routes file or a swapped result.txt moved verdicts between routes): task, set,
        # kernel, seed and form from rj_task.sh's own line against the row; a mismatch or a field missing is NO-CHECK
        # seed: the routes row's, or the spec's own SEED= (a placer-seed retry records 1000+N there; rejudge_static.sh
        # prints the spec's)
        want = {"task": f[0], "set": f[1], "kernel": f[2], "form": f[4]}
        bad = ["%s=%s!=%s" % (k, d.get(k, "missing"), v) for k, v in want.items() if d.get(k) != v]
        seeds = {f[3]}
        if len(f) > 5 and os.path.isfile(f[5]):
            seeds |= {l.strip()[5:] for l in open(f[5]) if l.startswith("SEED=")}
        if d.get("seed") not in seeds:
            bad.append("seed=%s!=%s" % (d.get("seed", "missing"), "|".join(sorted(seeds))))
        if bad:
            sys.stderr.write("collect_rejudge: %s task %s: result does not name its routes row (%s): NO-CHECK\n" % (req, t, ",".join(bad)))
            d = dict(d, status="NO-CHECK", reason="route-mismatch:" + ",".join(bad))
        print("\t".join([os.path.basename(req.rstrip("/")) if local else req, t, f[1], f[2], f[3], f[4]]
                        + [d.get(c, "NA") or "NA" for c in COLS[6:]]))
