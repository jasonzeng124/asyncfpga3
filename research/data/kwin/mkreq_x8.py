#!/usr/bin/env python3
"""mkreq_x8.py [LOCALCHECK] -- writes research/data/kwin/requests_NOT_FILED/kwin_ship_x8.sh (run at the repo root): kwin_ship's
re-time at ship for the x8 routes flow v32 ships (routes_x8.tsv, mkroutes_x8.py; kwin_ship's routes_kw.tsv has no x8
rows), with kwin_ship's body (kw_body.sh, reading routes_x8.tsv) and kw_task.sh v3 (meas + SLOW_MAX; a rows-only
reference through the forced vvp shadow, gs=ROWS-VVP), plus routes_x8.tsv's one NEG task.  LOCALCHECK: a text file
pasted into the header."""
import sys
D = "research/data/kwin"
body = open(D + "/kw_body.sh").read()
assert body.count("research/data/kwin/routes_kw.tsv") == 1, "kw_body.sh's routes file reference moved"
body = body.replace("research/data/kwin/routes_kw.tsv", "research/data/kwin/routes_x8.tsv").replace("-in-routes_kw.tsv", "-in-routes_x8.tsv")
rows = [l.rstrip("\n").split("\t") for l in open(D + "/routes_x8.tsv") if not l.startswith("#")]
task = [r for r in rows if r[0] != "-"]
nt = [r for r in rows if r[0] == "-"]
n = len(task)
nro = sum(1 for r in task if "rows-only" in r[8] and r[1] != "neg")
tl = 720
import re
neg = [r for r in task if r[1] == "neg"][0]
negk, negs, negspec = neg[2], neg[3], neg[5]
negtrims = [l.split("=", 1)[1].strip() for l in open(negspec) if l.startswith("TRIMS=")][0]
negline = " ".join(l.strip() for l in open(negtrims) if l.strip())
negmd5 = re.search(r"^rungmd5 ship fasm (\S+)", open(neg[6]).read(), re.M).group(1)
rbf = ", ".join(r[0] for r in task if r[1] == "h" and (r[2], r[3]) in (("quadrec", "2"), ("quadrec", "3"), ("twoloops", "4"))) 
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
tab = "\n".join("#   %2s  %-15s s%s  %s" % (r[0], r[2], r[3], r[8]) for r in rows)
if nt:
    nt_text = ("# NOT TASKED: " + ", ".join("%s s%s (%s)" % (r[2], r[3], r[8]) for r in nt) + ".  A rows-only reference needs an x8\n"
               "# edge's ship row (the verdict line and lat_ship of a recorded meas judge of the shipped bits) and its rungmd5 ship: make\n"
               "# it with research/data/speed/gen/suite/mkref.py from the edge's directory, as ref/quadrec_s4_u8.ref was made.")
else:
    nt_text = ("# NOT TASKED: none.  ref/quadrec_s4_u8.ref is new with this draft: mkref.py from research/data/unroll8/edge_local/\n"
               "# quadrec_s4 at 2f37ab3f5d (that edge was finished by hand, its STOPPED.txt; ship row PASS 10/10 cycles 546, lat 2676,\n"
               "# rungmd5 ship fasm 9e9cee15; its rebuild's sdf 034eaf88 = the spec's SDF), rows-only like the other local x8 edges.")
hdr = f"""#!/bin/bash
#CLUSTER array=1-{n} cores=2 mem=32G time={tl}
# kwin_ship_x8 (DRAFT by helper kwin 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md) of
# the x8 routes flow v32 ships (research/data/headline38/u8m_rule.txt: {len(rows) - 1} (kernel, seed) of 7 kernels), for the
# static table (PROGRAM 5 item 3): kwin_ship's routes_kw.tsv has no x8 rows.  Needs kw_task.sh v3 (research/data/kwin/
# r30.patch) and this draft's routes_x8.tsv in the checkout.  Task i = line i of research/data/kwin/routes_x8.tsv
# (mkroutes_x8.py): spec research/data/unroll8/specs/K_sS.spec, reference ref/K_sS_u8.ref:
{tab}
# Per task (kw_task.sh, as kwin_ship): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's; rcache may hit,
# the spec's check runs on a hit), ship's bits (fasm md5 = the reference's rungmd5 ship), the generator's meas judge and
# SLOW_MAX judge, both with the kernel-window monitor.  {n - 1 - nro} full references: gs SAME against the recorded vvp ship
# run.  {nro} rows-only references (local x8 edges: "run ship_m0 verdict_md5 NONE", "trims ship NONE"): ship's trims from the
# spec's TRIMS (rungmd5-checked), the meas run with switch_land's forced vvp shadow in the task, gs=ROWS-VVP when SAME and
# the verdict line / lat = the reference's ship row (r30's path).  Status / NA rules = kwin_ship's (status=OK|NO-KWIN|
# NOT-SAME|SHIP-FAILED|NO-CHECK; kwin=/kwtail= NA(why) unless whole).
{nt_text}
# NEG (task {n}): {negk} s{negs} x8 with {negspec} (TRIMS = {negtrims}: {negline}, the shipped spec
# having TRIMS=-); the reference is rows-only, so ship's trims come from that spec: the bits must miss rungmd5 ship {negmd5}
# -> NO-CHECK.
# A result other than NO-CHECK on task {n} makes the request's checks void.  Not a table row (set neg).
# time {tl} (the farm's cap; 3 x the x8 history is at or above it): gensuite_b (the generator suite on the 10 full-reference
# x8 routes: rebuild, mkrung, env, gcc, the generator's runs) rebuilt in 40-223 min (cost.tsv; iterative_sqrt s2 223,
# quadrec s2 / s3 91 / 86) and ran ship in up to 207 s (quadrec s3); the {nro} rows-only routes add the shadow's vvp of the
# x8 ship run, which the local x8 edges ran in about 4-116 min (edge_local/*/log.txt: countloop / horner 4-5, varshift /
# xorshift 20-24, quadrec s4 96 (ship) and 116 (ke)) -- under bench_gate.sh's bound max(1800 s, 120 x the generator's run):
# quadrec s4 about 1.6-2 h of vvp against 120 x ~200 s.  Largest: iterative_sqrt s2 3 x (223 + 10) = 699 min; quadrec s4
# 3 x (91 + 116 + 10) = 651 min.  mem 32G: x8 rebuilds OOM at 16G (memory 12-20).
# PREDICTION (before filing): NO-CHECK (REBUILD-FAILED) on tasks {rbf} (quadrec s2, quadrec s3, twoloops s4): ship_v32s234x8
# at f4539ec726 rebuilt those three x8 specs to another SDF (b80e8ac7 not 2d38b623, a6477880 not d793bc10, 7113c0cc not
# 5f76be1a), as kwin_ship's 28 x2 REBUILD-FAILED routes; OK on the other {n - 4} routes (gs SAME on the full references, ROWS-VVP
# on the {nro} rows-only), lat_repro same; task {n} NO-CHECK.  Also wrong where a shadow's vvp is cut (CUT -> NOT-SAME).
# Table: table_kw.py research/data/kwin/routes_x8.tsv kwin_ship_x8 (x8 rows; the v32 headline takes the x8 row for these
# pairs in place of kwin_ship's x4 / x2 row -- a merge rule table_kw.py does not have yet).
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
open(D + "/requests_NOT_FILED/kwin_ship_x8.sh", "w").write(
    hdr + body.replace("__NAME__", "kwin_ship_x8").replace("__TLIM__", str(tl)).replace("__ROWS__", ""))
print("kwin_ship_x8: %d tasks (%d routes, %d rows-only, + NEG), time %d; not tasked: %s" % (
    n, n - 1, nro, tl, ", ".join("%s s%s" % (r[2], r[3]) for r in nt) or "none"))
