#!/usr/bin/env python3
"""mkreq_x8r.py [LOCALCHECK] -- (run at the repo root) writes research/data/kwin/requests_NOT_FILED/kwin_ship_x8r.sh: a RERUN of
kwin_ship_x8's routes that came back NO-CHECK because the rebuild was refused, plus its NEG.  Helper complete, 2026-12-23.

Why: kwin_ship_x8 (filed 04:49Z from 2b1811f596) rebuilt routes 7, 9, 10, 15 and 20 with the head's code, and got another SDF
("NOT the route judged").  Since f3eef7a4bb (helper repro) those specs name BUILD= / PIN=, and board_rebuild.sh rebuilds a
pinned spec with the code of the commit that built it, refusing it if an input md5 differs from its PIN.
The body is kw_body.sh with routes_x8.tsv in place of routes_kw.tsv and ROWS = the routes_x8.tsv lines.  That is
kwin_ship_x8.sh's body, plus the AREA step and kw_task.sh's controls (22c1cfb598), which landed after kwin_ship_x8 was filed.
Task i = the i-th line of ROWS."""
import os
import re
import subprocess
import sys

D = "research/data/kwin"
ROWS = [7, 9, 10, 15, 20, 24]   # kwin_ship_x8's NO-CHECK tasks; 24 is its NEG (the expected NO-CHECK)
TLIM = 720  # the farm's cap (see the header)
routes = {}
for l in open(D + "/routes_x8.tsv"):
    f = l.rstrip("\n").split("\t")
    if not l.startswith("#") and len(f) > 8:
        routes[int(f[0])] = f
body = open(D + "/kw_body.sh").read()
assert body.count("research/data/kwin/routes_kw.tsv") == 1, "kw_body.sh's routes file reference moved"
body = body.replace("research/data/kwin/routes_kw.tsv", "research/data/kwin/routes_x8.tsv").replace(
    "-in-routes_kw.tsv", "-in-routes_x8.tsv")
body = body.replace("__NAME__", "kwin_ship_x8r").replace("__TLIM__", str(TLIM)).replace("__ROWS__", ",".join(map(str, ROWS)))


def spec_line(p, k):
    m = re.search(r"^%s=(\S+)" % k, open(p).read(), re.M) if os.path.exists(p) else None
    return m.group(1) if m else "-"


def why(n):   # kwin_ship_x8's rebuild line for route n, from origin/claude/cluster
    r = subprocess.run(["git", "show", "origin/claude/cluster:results/kwin_ship_x8/%d/rebuild.txt" % n],
                       capture_output=True, text=True).stdout
    m = re.search(r"board_rebuild: (sdf [0-9a-f]+, not [0-9a-f]+)", r)
    return m.group(1) if m else ("(its NEG: NO-CHECK expected)" if routes[n][1] == "neg" else "(no rebuild line)")


tab = []
for i, n in enumerate(ROWS, 1):
    f = routes[n]
    tab.append("#   %d  route %2d  %-4s %-15s s%s %s  BUILD %s  kwin_ship_x8: %s" % (
        i, n, f[1], f[2], f[3], f[4], spec_line(f[5], "BUILD")[:10], why(n)))
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
pp = D + "/x8r/PREDICTION.txt"
pred = open(pp).read().rstrip("\n") if os.path.exists(pp) else "(none yet)"
hdr = f"""#!/bin/bash
#CLUSTER array=1-{len(ROWS)} cores=2 mem=32G time={TLIM}
# kwin_ship_x8r (DRAFT by helper complete 2026-12-23, NOT FILED): kwin_ship_x8's routes that came back NO-CHECK because the rebuild
# was refused, re-run now that their specs are pinned (research/data/kwin/mkreq_x8r.py).  Scope: missing seeds of ours'
# partial forms (xorshift x8 3/4, quadrec x8 1/4 + task 11, iterative_sqrt x8 0/1, twoloops x8 2/4).
# Why: kwin_ship_x8 rebuilt these with the head's code and got another SDF ("NOT the route judged").  Since f3eef7a4bb
# (helper repro) their research/data/unroll8/specs/K_sS.spec carry BUILD= / PIN=.  board_rebuild.sh now rebuilds them with the
# code of their own build commit, and refuses one whose inputs differ from its PIN.
# Task i = routes_x8.tsv line ROWS[i] (ROWS={",".join(map(str, ROWS))}):
{chr(10).join(tab)}
# Per task: kw_task.sh v3 as in kwin_ship_x8.  The route is rebuilt (SDF md5 = the spec's).  Ship's bits are checked (fasm =
# the reference's rungmd5 ship).  The generator's meas judge is compared with the recorded vvp run (gs SAME, four full
# references) or, for the rows-only xorshift s1, with a forced vvp shadow (gs ROWS-VVP).  The SLOW_MAX judge runs, then the
# controls (research/tools/ctl/route_ctl.sh, 22c1cfb598: every line at 1 element must FAIL, a flipped C word must fail its
# call; either BAD = CONTROL-FAILED).  Last, area.tsv (kw_body.sh with KW_KEEP=1).  Body = kw_body.sh (routes_x8.tsv, ROWS) =
# kwin_ship_x8.sh's body + AREA + controls.
# NEG (task {len(ROWS)}): kwin_ship_x8's task 24 again, xorshift s2 x8 with research/data/kwin/neg/xorshift_s2_x8_negtrims.spec
# (TRIMS BD_SZ_BRIDGE_I_UDUT_UCMPI0=5; rows-only reference).  Ship's bits must miss rungmd5 ship 1343aab2 -> NO-CHECK
# (gs_task.sh: "rung ship NO-CHECK", no run).  Its spec has no BUILD pin.  It rebuilds by a routed-file cache hit
# (o_xorshift_s2_8d099b80_..., filled by kwin_ship_x8).  A NO-CHECK whose reason is REBUILD-FAILED, or any result other than
# NO-CHECK, makes the request's checks void.
# Context for the picks: twoloops s1 x8 (kwin_ship_x8 task 12) is SHIP-FAILED at SLOW_MAX (FAIL 1/11).  twoloops x8 cannot be
# picked whatever s4 gives, so route 15 is only a re-run (helper tlfail diagnoses s1).  quadrec x8 is complete only with
# kwin_ship_x8's task 11 (s4, running when drafted).
# time {TLIM}: the farm's cap, as kwin_ship_x8.  3 x the history is above it: kwin_ship_x8's walls for these routes were rebuilds
# alone (9768 s for iterative_sqrt s2, refused; gensuite_b rebuilt it in 223 min).  Add the generator / vvp judges, and
# ~15 min of controls (none of kwin_ship_x8's tasks ran them).  mem 32G: x8 rebuilds OOM at 16G.
# nextpnr npnr_a18 (8eb763d9512916cd): every route here was routed by it (flow v30 / v32 x8 builds).
# PREDICTION:
# {pred.replace(chr(10), chr(10) + '# ')}
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_x8.tsv kwin_ship_x8r:{",".join(map(str, ROWS))} ...
# (as kwin_ship_r30's ROWS); research/tools/static/mk_kernel_table.sh reads it once it has results (complete's patch: a
# kwin_ship_Qr rerun's result replaces kwin_ship_Q's for its route, as r30 for kwin_ship; area rows too).
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
os.makedirs(D + "/requests_NOT_FILED", exist_ok=True)
open(D + "/requests_NOT_FILED/kwin_ship_x8r.sh", "w").write(hdr + body)
print("kwin_ship_x8r: %d tasks (ROWS %s), time %d" % (len(ROWS), ",".join(map(str, ROWS)), TLIM))
