#!/bin/bash
#CLUSTER array=1-221 cores=2 mem=32G time=330
# FILED by research 2026-12-23T11:27:43Z from claude/research c3b4692e0c (after A115 landed at a3cb05fa07; rule code 6ad3ba5224b9). START-TEST by research at a3cb05fa07 (rj_ship_a's body, own worktree, taskset 2 CPUs, npnr_a18 8eb763d9512916cd): task 81 while_loop_3 s1 p8 CLEAN 358 s (cache hit), task 1 binary_search s1 CLEAN 166 s (cache hit; xray.sdf kept: code ea6410d1b51a93e5 = the route's); rule_code=6ad3ba5224b9 code_dirty=0. rj_ship_x8 has the same body (diff: NAME and the route list only).
# rj_ship_a (DRAFT by helper reaudit 2026-12-23, NOT FILED; the coordinator files it only after formal's A115 patch lands,
# so that the wave runs under the final rule code): the STATIC RE-JUDGE of every shipped route the static table reads
# (PROGRAM 4.3 / 5 item 2), x2 / x4 / u4 / p8 forms; the 23 x8 routes are rj_ship_x8.  Why: 0647ce6577 landed
# rule S (the station-aware I-capture row), rule C relative to the RAM clock's LONGEST arrival and Ch at 1x on fast-fall
# uco lines; the table still applied "CLEAN: not a memory kernel".  Each route's verdict is re-made under HEAD's rule,
# without re-sizing it.
# Task i = line i of research/data/reaudit/routes_rj_a.tsv (mkroutes_rj.py: routes_kw.tsv's 212 shipped routes -- digitsum
# s1 included, which kwin_ship could not task for want of a reference -- and routes_cmp.tsv's 9 complements; x2 145, x4 33,
# p8 28, u4 15; memory kernels first: tasks 1-116 are the 116 memory routes, 117-221 the 105 others).
# Body research/tools/static/rj_task.sh -> rejudge_static.sh -> rejudge_rule.sh:
#   the route: the routed-file cache's entry (board_rebuild.sh, md5s checked), else a rebuild in a worktree at the commit
#   that recorded the spec (built_at: that checkout's bdc and in-place sizer, which made the route), else at HEAD; SDF md5
#   = the spec's, trimmed fasm = the spec's or the reference's ship fasm; otherwise REBUILD-FAILED (never judged);
#   r/xray.sdf made by THIS checkout's cells/gls/fid/xray_delay.py (as board_rebuild.sh does on a hit);
#   the rule: auto_size.sh's own rule() + race_check() at THIS checkout with --no-size added to corner_audit's line, both
#   bands 0.20 / 0.31, the spec's ENV (the flow's rule knobs), the v32 gates, the C-element return gate's Q row.
# result.txt: status=CLEAN|NOT-CLEAN|RULE-FAILED|REBUILD-FAILED|NO-CHECK task= set= form= src= mem= tries= kernel= seed=
#   sdf= fasm= bits= rebuild= build_tree= gating= rows= worst= v020= v031= exits020= exits031= ceret= race_rows= race=
#   ch_rows= reason= rule_code= code_head= code_dirty= nextpnr= rj=v1 wall_s=; gating.tsv (every gating row, both bands),
#   verdict_0.20.tsv / verdict_0.31.tsv, report_*.txt, code.txt (the rule code's files and blob ids).
# nextpnr npnr_a18 (8eb763d9512916cd) for every route: the table's shipped routes are flow v29 / v30 / x8 a18 routes.
# COLUMNS=1000: yosys-abc hangs on a long TMPDIR (12-23); the build_at checkouts' build_bench.sh predates that fix.
# time 330 / mem 32G: kwin_ship (these routes, rebuilt by board_rebuild.sh, 2 cores, 32G) took median 587 s, p90 2180 s,
#   max 6041 s (xbingcd x2); a task here is one rebuild (two when built_at does not give the spec's route and HEAD is
#   tried) + ~100 s of rule; 3 x 6041 s = 302 min.
# PREDICTION: research/data/reaudit/PREDICTION.txt (09:49:01Z 12-23, before this draft and any farm result): memory routes
#   CLEAN on >= 75 % of those judged (point 75 of 116; NOT-CLEAN 20, on C and / or G rows; not judged 21); non-memory
#   routes newly NOT-CLEAN because of the landing (Ch 1x included): 0; no verdict moves under A115's Ch (best + delta).
#   ADDENDUM research/data/reaudit/PREDICTION_addendum.txt (09:57:58Z, after the start-test's Q row): HEAD's C-element
#   return gate at SLOW_MAX (61d6c3a6bd) fails 3 of the 33 cached routes (1 memory, 2 not): ~22 of 244 NOT-CLEAN on Q.
# LOCAL CHECK: research/data/reaudit/starttest/ (7 routes, npnr_a18, 3 CPUs: binary_search s1, mul_example s1, lfsrfind s1 CLEAN
#   (binary_search's verdict files = icap's byte for byte); rj_task.sh: share_test_2 s3 (cache hit) NOT-CLEAN on one Q row -77
#   (the SLOW_MAX C-element return gate), while_loop_3 s1 p8 (hit) CLEAN 101 s, memsum s1 (built_at fa0684a471: the spec's SDF
#   and fasm) CLEAN 385 s = icap's verdict files, loop_path s1 (built_at; a kernel v32 changed) CLEAN 357 s).
# NEG (research/data/reaudit/neg/): research/tools/static/test_rejudge_neg.sh -- the longest kernel delay line cut to 1
#   element: NOT-CLEAN on 3 / 3 routes (worst -2951 / -2373 / -10628); the RAM DO wires x2.5: S rows < 0 on the 2 routes
#   with DO arcs; a crashed audit (xray.sdf cut in half): RULE-FAILED, never CLEAN.
# READ: python3 research/tools/static/collect_rejudge.py rj_ship_a=research/data/reaudit/routes_rj_a.tsv
#   rj_ship_x8=research/data/reaudit/routes_rj_x8.tsv > rejudge.tsv; research/tools/static/mk_kernel_table.sh does it.
NAME=rj_ship_a
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED" > "$OUT/result.txt"; exit 0; }
[ -x research/tools/static/rj_task.sh ] && [ -s research/data/reaudit/routes_rj_a.tsv ] \
  || { echo "status=NO-CHECK reason=checkout-has-no-rj_task.sh-or-routes" > "$OUT/result.txt"; exit 0; }
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv "$TASK" "$OUT" > "$OUT/rj.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
exit 0
