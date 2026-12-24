#!/usr/bin/env python3
"""supersede.py [--log FILE] [--requests DIR] [--rerun NAME]... REQDIR... -- the task directories collect_cols.py must
read, one per routes row, a DECLARED rerun replacing the original wave's row (research/data/dynbuf/README_all.md pass 2;
helper table3 2026-12-23; audit T274 C1-11: a rerun replaces its original only by a stated rule, any other duplicate stops).

collect_cols.py does not deduplicate: given a wave (results/dynbuf_f20b) and its rerun (results/dynbuf_f20arc, the same
routes file, task N = routes row N) it prints BOTH rows of a route -- an original NO-CHECK stays a refusal next to the
rerun's figure, and two OK rows of one route (a re-STA rerun such as f20clk / f22clk) give pick.py two figures for one key.
This step keeps exactly one task directory per (routes file, row), by one stated rule:
  originals   every REQDIR NOT named by --rerun.  Each (routes file, row) may have a task directory in ONE original only;
              a second one -- identical result or not, with or without result.txt -- stops the step (exit 1).
  reruns      --rerun NAME (repeatable) declares results dir NAME (its basename) a rerun.  A rerun task WITH result.txt
              replaces the row's current directory (an original's, or an earlier rerun's); reruns apply in the order of
              the --rerun options (give them in the order filed), whatever the order of the REQDIRs.  A --rerun NAME that
              is no REQDIR stops the step (a misspelt declaration must not drop a rerun silently).
  pending     a rerun task directory WITHOUT result.txt replaces nothing (logged "rerun pending"); a row with no
              result.txt anywhere is passed on (collect_cols.py counts it as "without result.txt").
  REQDIR      a request's results directory (REQDIR/<N>/result.txt), named like the request (basename = NAME, e.g. a
              `git archive` of origin/claude/cluster:results/dynbuf_f20arc).  Its routes file is the RT= line of
              --requests/NAME.sh (default research/cluster/requests): requests on different routes files never replace
              each other.  A request file without RT= (dynbuf_milp: no routes) is refused.
  identity    every result's kernel / seed / form / front must equal routes row N's (columns 2-5); any mismatch -- on a
              replaced row or on the winner -- stops the step (exit 1): a rerun mapped to the wrong row must never replace
              a route's verdict (audit T272 A2-4's lesson for the re-judge collector).
  packed      a request with a line PACK=N (mkreq.py --pack; helper dynpack 2026-12-24) runs routes rows (T-1)*N+1 .. T*N
              in task T, row R's files in REQDIR/T/r<R>/ (an unpacked task's files one level down): each r<R>/ is routes
              row R (identity checked as above) and stands for it everywhere a task dir stands for a row (printed,
              replaced, replacing).  An r<R> outside its task's rows, or a result.txt in a packed task's own dir, stops
              the step (exit 1).  A packed task dir with no r<R>/ (died before its first row) adds nothing.
stdout: the chosen task directories, one per line, in (routes file, row) order -- collect_cols.py's DIR arguments:
    python3 research/tools/static/collect_cols.py $(python3 research/tools/dynbuf/supersede.py results/dynbuf_f20? \\
        results/dynbuf_f20cr results/dynbuf_f20arc --rerun dynbuf_f20cr --rerun dynbuf_f20arc) --refused refused_p1.tsv > cols_p1.tsv
--log FILE: one line per replaced / filled row (routes file, row, the old dir and status -> the new dir and status) and
per pending rerun.  Exit 0 = done; 1 = a duplicate among originals, an identity mismatch, an undeclared or unknown
rerun, or an unreadable request / routes file (nothing printed).
Test: research/tools/dynbuf/test_supersede.sh."""
import argparse
import os
import re
import sys

ap = argparse.ArgumentParser()
ap.add_argument("reqdirs", nargs="+")
ap.add_argument("--requests", default="research/cluster/requests")
ap.add_argument("--rerun", action="append", default=[], help="NAME: results dir NAME is a rerun (apply in this order)")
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


def tasks(d):
    """[(key, task dir, result dict or None)] of one results dir, identities checked"""
    name = os.path.basename(os.path.normpath(d))
    rq = os.path.join(a.requests, name + ".sh")
    if not os.path.exists(rq):
        die("no request file %s for results dir %s" % (rq, d))
    rqt = open(rq).read()
    m = re.search(r"^RT=([^\s;]+)", rqt, re.M)
    if not m:
        die("request %s has no RT= line (no routes file): its rows cannot be matched" % rq)
    rt = m.group(1)
    rows = routes_of(rt)
    if not os.path.isdir(d):
        die("results dir %s not found" % d)
    pk = re.search(r"^PACK=(\d+)\s*$", rqt, re.M)   # a packed request (mkreq.py --pack): task T = rows (T-1)*N+1 .. T*N
    out = []
    for t in sorted((x for x in os.listdir(d) if x.isdigit()), key=int):
        td = os.path.join(d, t)
        if pk:
            out += packed(d, rt, rows, int(t), int(pk.group(1)))
            continue
        if int(t) not in rows:
            die("%s: task %s is no row of %s" % (d, t, rt))
        r = None
        if os.path.exists(os.path.join(td, "result.txt")):
            r = kv(os.path.join(td, "result.txt"))
            got = (r.get("kernel", "-"), r.get("seed", "-"), r.get("form", "-"), r.get("front", "-"))
            if r.get("status", "").startswith("FLOW-FAILED") and got == ("-", "-", "-", "-"):
                got = rows[int(t)]        # a body that stopped before naming its route: identity from the routes row
            if got != rows[int(t)]:
                die("%s: result names %s, routes row %s of %s is %s" % (td, "/".join(got), t, rt, "/".join(rows[int(t)])))
        out.append(((rt, int(t)), td, r))
    return out


def ident(td, row, rt, rows):
    """the result dict of row dir td, its identity checked against routes row `row` (None: no result.txt)"""
    if not os.path.exists(os.path.join(td, "result.txt")):
        return None
    r = kv(os.path.join(td, "result.txt"))
    got = (r.get("kernel", "-"), r.get("seed", "-"), r.get("form", "-"), r.get("front", "-"))
    if r.get("status", "").startswith("FLOW-FAILED") and got == ("-", "-", "-", "-"):
        got = rows[row]        # a body that stopped before naming its route: identity from the routes row
    if got != rows[row]:
        die("%s: result names %s, routes row %s of %s is %s" % (td, "/".join(got), row, rt, "/".join(rows[row])))
    return r


def packed(d, rt, rows, t, n):
    """[(key, row dir, result)] of packed task t (PACK=n): its row dirs r<row>/ are routes rows (t-1)*n+1 .. t*n"""
    td = os.path.join(d, str(t))
    if os.path.exists(os.path.join(td, "result.txt")):
        die("%s: a task of a packed request (PACK=%d) holds a result.txt of its own: its rows cannot be told" % (td, n))
    out = []
    for x in sorted((x for x in os.listdir(td) if re.match(r"^r\d+$", x) and os.path.isdir(os.path.join(td, x))), key=lambda x: int(x[1:])):
        row = int(x[1:])
        if not (t - 1) * n < row <= t * n:
            die("%s: row dir %s is not one of packed task %d's rows %d-%d (PACK=%d)" % (td, x, t, (t - 1) * n + 1, t * n, n))
        if row not in rows:
            die("%s: row dir %s is no row of %s" % (td, x, rt))
        out.append(((rt, row), os.path.join(td, x), ident(os.path.join(td, x), row, rt, rows)))
    return out


def rd(td, f):
    p = os.path.join(td, f)
    return open(p).read() if os.path.exists(p) else None


byname = {}
for d in a.reqdirs:
    n = os.path.basename(os.path.normpath(d))
    if n in byname:
        die("results dir %s given twice (%s, %s)" % (n, byname[n], d))
    byname[n] = d
for n in a.rerun:
    if n not in byname:
        die("--rerun %s names no REQDIR given (%s)" % (n, ", ".join(sorted(byname))))
if len(set(a.rerun)) != len(a.rerun):
    die("--rerun given twice for one dir: %s" % ", ".join(a.rerun))

chosen = {}      # (routes file, row) -> (task dir, result or None)
log = []
for d in a.reqdirs:                       # originals: disjoint, by rule
    if os.path.basename(os.path.normpath(d)) in a.rerun:
        continue
    for key, td, r in tasks(d):
        if key in chosen:
            old, ro = chosen[key]
            same = ro is not None and r is not None and all(rd(old, f) == rd(td, f) for f in ("result.txt", "cols.tsv"))
            die("%s row %s is in two results dirs not declared reruns: %s and %s (%s); declare the later one with --rerun "
                "NAME, or drop one" % (key[0], key[1], old, td, "identical results" if same else "results differ"))
        chosen[key] = (td, r)
for n in a.rerun:                         # reruns: in the declared order
    for key, td, r in tasks(byname[n]):
        old = chosen.get(key)
        if r is None:
            if old is not None:
                log.append("%s row %s: rerun pending (%s has no result.txt); kept %s" % (key[0], key[1], td, old[0]))
            else:
                chosen[key] = (td, None)  # nothing better: collect_cols.py counts it as "without result.txt"
            continue
        if old is not None and old[1] is not None:
            log.append("%s row %s: %s (%s) replaced by %s (%s)" % (key[0], key[1], old[0], old[1].get("status", "?"),
                                                                  td, r.get("status", "?")))
        else:
            log.append("%s row %s: %s; filled by %s (%s)" % (key[0], key[1], "%s had no result.txt" % old[0] if old else
                                                            "no original task dir", td, r.get("status", "?")))
        chosen[key] = (td, r)
for key in sorted(chosen):
    print(chosen[key][0])
if a.log:
    open(a.log, "w").write("".join(l + "\n" for l in log))
sys.stderr.write("supersede.py: %d routes rows, %d replaced, %d filled, %d reruns pending (declared reruns: %s)\n" % (
    len(chosen), sum(1 for l in log if " replaced by " in l), sum(1 for l in log if " filled by " in l),
    sum(1 for l in log if "rerun pending" in l), ", ".join(a.rerun) or "none"))
