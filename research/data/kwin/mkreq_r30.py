#!/usr/bin/env python3
"""mkreq_r30.py [LOCALCHECK] -- writes research/data/kwin/requests_NOT_FILED/kwin_ship_r30.sh (run at the repo root): the
rerun of kwin_ship's routes it could not check at its checkout 0d5d53cb3f:
  - the routes whose packed reference has no ship trims ("trims ship NONE": mkref.py of a local edge, rows only; the p8loc /
    comp2 / comp4 references): kwin_ship left them NO-CHECK in ~2 s (gs reason=reference-has-no-rung-trims).  kw_task.sh v3:
    ship's trims from the spec's TRIMS (checked by rungmd5 ship), the meas run with switch_land's forced vvp shadow
    (gs=ROWS-VVP);
  - share_test_2 s1-s4: the generator refused its DSP48E1 DPORT=1 there; modelled since gendport (29b26134bc).  Its
    references have recorded vvp runs: the ordinary path (gs SAME).
  - FARM_FAILED: kwin_ship tasks that FAILED on the farm with no output (node-side, ~11 min: tasks 43 and 48, as
    racefind_v1's 26-33); full references, the ordinary path.
Task i = the i-th selected line of routes_kw.tsv (kw_body.sh's ROWS).  Price per task (r30_vvp.tsv) = gen_path_min + the
in-task vvp (the route's fresh vvp of ship + its trace vvp, from history) / 60 + 2 min when there is one; time = 3 x the
largest, at most 720.  LOCALCHECK: a text file pasted into the header."""
import math, sys
D = "research/data/kwin"
body = open(D + "/kw_body.sh").read()
rows = [l.rstrip("\n").split("\t") for l in open(D + "/routes_kw.tsv") if not l.startswith("#") and not l.startswith("-")]
sel, kind = [], {}
FARM_FAILED = {"43", "48"}   # kwin_ship's status.txt: FAILED at ~11 min, no result (coordinator 2026-12-23 04:1x Z)
for r in rows:
    if r[6] == "-":
        continue
    ref = open(r[6]).read().splitlines()
    if not any(l.startswith("trims ship ") and l.split()[2].isdigit() for l in ref):
        sel.append(r); kind[r[0]] = "rows-only ref, trims from the spec"
    elif r[2] == "share_test_2":
        sel.append(r); kind[r[0]] = "generator refused at 0d5d53cb3f"
    elif r[0] in FARM_FAILED:
        sel.append(r); kind[r[0]] = "kwin_ship task FAILED on the farm (no output)"
vv = {l.split("\t")[0]: l.rstrip("\n").split("\t") for l in open(D + "/r30_vvp.tsv") if not l.startswith("#")}
miss = [r[0] for r in sel if r[0] not in vv]
if miss:
    raise SystemExit("no history for routes %s (r30_vvp.tsv)" % miss)
def price(n):
    g, v, t = float(vv[n][4]), float(vv[n][5]), float(vv[n][6])
    return g + ((v + t) / 60 + 2 if v > 0 else 0)
est = {r[0]: price(r[0]) for r in sel}
mx = max(est.values()); big = max(est, key=est.get)
tl = min(720, math.ceil(3 * mx))
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
ROWS = ",".join(r[0] for r in sel)
nro = sum(1 for r in sel if kind[r[0]].startswith("rows"))
ff = [r for r in sel if r[0] in FARM_FAILED]; nff = len(ff)
ffl = ", ".join("route %s %s s%s %s" % (r[0], r[2], r[3], r[4]) for r in ff)
tab = "\n".join("#   %2d  route %3s  %-18s s%s %s  est %3.0f min  %s (gen path %s%s)" % (
    i + 1, r[0], r[2], r[3], r[4], est[r[0]], kind[r[0]], vv[r[0]][4],
    " + vvp %.0f s + trace vvp %.0f s + 2" % (float(vv[r[0]][5]), float(vv[r[0]][6])) if float(vv[r[0]][5]) > 0 else "")
    for i, r in enumerate(sel))
hdr = f"""#!/bin/bash
#CLUSTER array=1-{len(sel)} cores=2 mem=32G time={tl}
# kwin_ship_r30 (DRAFT by helper kwin 2026-12-23, NOT FILED): the {len(sel)} kwin_ship routes its checkout (0d5d53cb3f) could not
# check, at a checkout with gendport (29b26134bc) + research/data/kwin/r30.patch (helper kwin; kw_task.sh v3):
# (a) {nro} routes whose packed reference is rows-only with "trims ship NONE" (mkref.py of a local edge; p8loc, comp2, comp4):
#     kwin_ship gave NO-CHECK in ~2 s (gs reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them)).  Now: ship's trims
#     from the spec's TRIMS when the reference says NONE (on the 185 other routes the reference's "trim ship" lines = the
#     spec's TRIMS file, 185/185), checked by rungmd5 ship (fasm md5 = the reference's, else NO-CHECK); as a rows-only
#     reference has no recorded vvp ship run, the meas judge is margin_gate.sh / bench_gate.sh with GENSIM_SHADOW=force: the
#     generator's run AND switch_land's vvp of the same image in this task, compared byte for byte (log, verdict, benchres,
#     [0, 3 us] trace).  gs=ROWS-VVP when the shadow is SAME and the verdict line (cycles included) and lat = the
#     reference's ship row and lat_ship; else gs=ROWS-VVP-DIFFERS(<what>), status NOT-SAME.
# (b) share_test_2 s1-s4: refused by the generator at 0d5d53cb3f (DSP48E1 DPORT=1), modelled since gendport; recorded vvp
#     runs in its references, so kwin_ship's ordinary path (gs SAME against the recorded ship run).
# (c) {nff} routes whose kwin_ship task FAILED on the farm at ~11 min with no output (node-side; racefind_v1's 26-33 too):
#     {ffl}; full references, kwin_ship's ordinary path, unchanged.
# SLOW_MAX as kwin_ship.  The result line gains route=<routes_kw.tsv n>.
# Tasks (task i -> routes_kw.tsv line; ROWS={ROWS}):
{tab}
# time {tl}: 3 x the largest estimate (route {big}: {mx:.0f} min).  (a): kwin_ship's per-route estimate (its generator path, from
# the routes' generator-suite tasks) + the route's own fresh vvp of ship at TBATCH 1.2 ms and its ship trace vvp
# (gensuite_c/13-38 cost.tsv; research/data/kwin/r30_vvp.tsv) + 2 min.  bench_gate.sh bounds the shadow's vvp at
# max(1800 s, 120 x the generator's run): above every route's recorded vvp here (collatz64 s1: vvp 2447 s, generator 81 s).
# (b): the largest wall of share_test_2's generator-suite tasks up to the refusal (gensuite_x2r 12/19/20: 37.0 / 25.3 /
# 21.5 min) + 10 min.  (c): kwin_ship's per-route estimate (routes_kw.tsv est_min; its finished fold64 x4 / horner x4
# tasks ran up to 81 / 42 min).  Sum {sum(est.values()):.0f} min at 2 cores = ~{2 * sum(est.values()) / 60:.1f} core-h.  mem 32G (p8 / x4 rebuilds).
# PREDICTION (before filing): (a) status OK and gs=ROWS-VVP on all {nro} (the generator matched vvp on every one of these
# ship runs in gensuite_c: vvp_ship=same, ship trace IDENTICAL), lat_repro same; wrong if the spec's TRIMS does not give
# the reference's ship bits on a route (then NO-CHECK "rung ship bits fasm X, the reference judged Y"), or if this
# checkout's rebuild no longer reproduces a spec's SDF (kwin_ship at 0d5d53cb3f, done: 28 REBUILD-FAILED, none of these
# {len(sel)}).  (b) status OK, gs SAME on all 4 (gendport: share_test_2 s2 SAME).  (c) status OK, gs SAME (the other seeds'
# kwin_ship rows: fold64 x4 s3 OK, s2 SHIP-FAILED at SLOW_MAX 8/10; horner x4 s2-s4 OK); fold64 s4 may be SHIP-FAILED as s2.
# Table: table_kw.py routes_kw.tsv kwin_ship --rerun kwin_ship_r30:{ROWS}
#   (a rerun's result replaces the first's for its routes).
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
open(D + "/requests_NOT_FILED/kwin_ship_r30.sh", "w").write(
    hdr + body.replace("__NAME__", "kwin_ship_r30").replace("__TLIM__", str(tl)).replace("__ROWS__", ROWS))
print("kwin_ship_r30: %d tasks (routes %s), time %d (largest route %s %.0f min)" % (len(sel), ROWS, tl, big, mx))
