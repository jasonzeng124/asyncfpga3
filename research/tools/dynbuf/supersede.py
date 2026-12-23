#!/usr/bin/env python3
"""supersede.py [--log FILE] [--requests DIR] REQDIR... -- the task directories collect_cols.py must read, one per routes
row, a RERUN replacing the original wave's row (research/data/dynbuf/README_all.md pass 2; helper table3 2026-12-23).

collect_cols.py does not deduplicate: given a wave (results/dynbuf_f20b) and its rerun (results/dynbuf_f20arc, the same
routes file, task N = routes row N) it prints BOTH rows of a route -- an original NO-CHECK stays a refusal next to the
rerun's figure, and two OK rows of one route (a re-STA rerun such as f20clk / f22clk) give pick.py two figures for one key.
This step keeps exactly one task directory per (routes file, row): the LAST REQDIR on the command line that has a
result.txt for it.  Give the waves first, the reruns after, in the order they were filed.

  REQDIR      a request's results directory (REQDIR/<N>/result.txt), named like the request (basename = NAME, e.g. a
              `git archive` of origin/claude/cluster:results/dynbuf_f20arc).  Its routes file is the RT= line of
              --requests/NAME.sh (default research/cluster/requests): requests on different routes files never replace
              each other.  A request file without RT= (dynbuf_milp: no routes) is refused.
  identity    the winning result's kernel / seed / form / front must equal routes row N's (columns 2-5); any mismatch
              -- on a replaced row or on the winner -- stops the step (exit 1): a rerun mapped to the wrong row must
              never replace a route's verdict (audit T272 A2-4's lesson for the re-judge collector).
  pending     a rerun task directory WITHOUT result.txt replaces nothing (the original row stays and is listed as
              "rerun pending" in the log); a row with no result.txt anywhere is passed on (collect_cols.py counts it).
stdout: the chosen task directories, one per line, in (routes file, row) order -- collect_cols.py's DIR arguments:
    python3 research/tools/static/collect_cols.py $(python3 research/tools/dynbuf/supersede.py results/dynbuf_f20? \\
        results/dynbuf_f20cr results/dynbuf_f20arc) --refused refused_p1.tsv > cols_p1.tsv
--log FILE: one line per replaced row (routes file, row, the old dir and status -> the new dir and status) and per
pending rerun.  Exit 0 = done; 1 = an identity mismatch or an unreadable request / routes file (nothing printed)."""
import argparse
import os
import re
import sys

ap = argparse.ArgumentParser()
ap.add_argument("reqdirs", nargs="+")
ap.add_argument("--requests", default="research/cluster/requests")
ap.add_argument("--log", default=None)
a = ap.parse_args()


def die(msg):
    sys.stderr.write("supersede.py: %s\n" % msg)
    sys.exit(1)


def kv(path):
    txt = open(path).read().strip()
    return dict(re.findall(r"(\w+)=(\S+)", txt.splitlines()[-1] if txt else ""))


routes = {}      # routes file -> {row: (kernel, seed, form, front)}


def routes_of(rt):
    if rt not in routes:
        if not os.path.exists(rt):
            die("routes file %s not found" % rt)
        m = {}
        for l in open(rt):
            f = l.rstrip("\n").split("\t")
            if l.startswith("#") or len(f) < 5 or not f[0].isdigit():
                continue
            m[int(f[0])] = tuple(f[1:5])
        routes[rt] = m
    return routes[rt]


chosen = {}      # (routes file, row) -> task dir
log = []
for d in a.reqdirs:
    name = os.path.basename(os.path.normpath(d))
    rq = os.path.join(a.requests, name + ".sh")
    if not os.path.exists(rq):
        die("no request file %s for results dir %s" % (rq, d))
    m = re.search(r"^RT=([^\s;]+)", open(rq).read(), re.M)
    if not m:
        die("request %s has no RT= line (no routes file): its rows cannot be matched" % rq)
    rt = m.group(1)
    rows = routes_of(rt)
    if not os.path.isdir(d):
        die("results dir %s not found" % d)
    for t in sorted((x for x in os.listdir(d) if x.isdigit()), key=int):
        td = os.path.join(d, t)
        key = (rt, int(t))
        if int(t) not in rows:
            die("%s: task %s is no row of %s" % (d, t, rt))
        if not os.path.exists(os.path.join(td, "result.txt")):
            if key in chosen:
                log.append("%s row %s: rerun pending (%s has no result.txt); kept %s" % (rt, t, td, chosen[key]))
            else:
                chosen[key] = td          # nothing better yet: collect_cols.py counts it as "without result.txt"
            continue
        r = kv(os.path.join(td, "result.txt"))
        got = (r.get("kernel", "-"), r.get("seed", "-"), r.get("form", "-"), r.get("front", "-"))
        if r.get("status", "").startswith("FLOW-FAILED") and got == ("-", "-", "-", "-"):
            got = rows[int(t)]            # a body that stopped before naming its route: identity from the routes row
        if got != rows[int(t)]:
            die("%s: result names %s, routes row %s of %s is %s" % (td, "/".join(got), t, rt, "/".join(rows[int(t)])))
        old = chosen.get(key)
        if old is not None and os.path.exists(os.path.join(old, "result.txt")):
            log.append("%s row %s: %s (%s) replaced by %s (%s)" % (rt, t, old, kv(os.path.join(old, "result.txt")).get("status", "?"),
                                                                  td, r.get("status", "?")))
        elif old is not None:
            log.append("%s row %s: %s had no result.txt; filled by %s (%s)" % (rt, t, old, td, r.get("status", "?")))
        chosen[key] = td
for key in sorted(chosen):
    print(chosen[key])
if a.log:
    open(a.log, "w").write("".join(l + "\n" for l in log))
sys.stderr.write("supersede.py: %d routes rows, %d replaced, %d filled, %d reruns pending\n" % (
    len(chosen), sum(1 for l in log if " replaced by " in l), sum(1 for l in log if " filled by " in l),
    sum(1 for l in log if "rerun pending" in l)))
