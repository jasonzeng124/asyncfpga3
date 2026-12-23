#!/bin/bash
#CLUSTER array=1-25 cores=2 mem=32G time=420
# DRAFT by helper land34 2026-12-23T16:19:07Z, NOT FILED. File only from the commit that lands v34's rule set (land34's
# landing.patch: v3: parts 1-10 + 5b at 26ab27ce75, md5 d84ec212ea6622e26560eb7454051c12), with nothing else in rule_code.sh's paths changed since: every task must
# report rule_code=c52cb4fbabec code_dirty=0 (rule_code is the working files' blob ids: committing does not move it).
# rj_v34_x8: the STATIC RE-JUDGE of every shipped route the static table reads, under v34's rule (the corner sign-off
# as the sizing rule: signoff_size.py at SLOW and FAST, variant (b), the join-dip gate; the v32 gates, ceret, race step),
# without re-sizing; the 25 x8 routes (rj_ship_x8's 23 + 2 cpl: horner s1, s3); the other forms are rj_v34_a.
# Task i = line i of research/data/reaudit/v34/routes_rj_x8.tsv (mkroutes_rj.py --outdir research/data/reaudit/v34 at
# the landing tree -- regenerated at 26ab27ce75: the same 249 rows as at 573a103eee, built_at ids abbreviated to 11
# characters instead of 10; it reads routes_cpl.tsv: the 5 cpl routes audit T272 A2-2 found never re-judged are in this wave).
# Body = rj_ship_a's (research/tools/static/rj_task.sh -> rejudge_static.sh -> rejudge_rule.sh), on the new routes file.
# rejudge_rule.sh (part 8) takes rule()'s corners from auto_size.sh's RULE_CORNERS and puts --no-size on signoff_size.py's
# line; result.txt carries vslow= vfast= exitsslow= exitsfast= (collect_rejudge.py's columns vslow / vfast).
# time 420: 3 x the max of the same body's history (rj_ship_x8: 23 tasks, median 246 s, p90 2973 s, max 8340 s); the corner rule's
# step measured locally (land34, 3 contended CPUs) is the same order as the bands' (100-300 s per route); the long tasks
# are rebuilds (cache misses: 136 of 224 a-routes have no $SHARED/rcache entry at drafting).
# START-TEST (land34): rj_v34_a.sh's body, task 1 (binary_search s1 x2, rcache hit), run as the farm does (OUT / TASK /
# RUNS set, taskset 3 CPUs) in a 1-9 tree at 573a103eee (16:33:53Z, rule_code=248d8b2c18ee) and in the v3 tree at
# 26ab27ce75 (16:55:32Z, rule_code=c52cb4fbabec): status=NOT-CLEAN rows=A:11,B:2,I:1 worst=-246 vslow=NOT_CLEAN vfast=NOT_CLEAN
# nextpnr=8eb763d9512916cd; collect_rejudge.py --local (26ab27ce75's, with the sdf= check) reads it back.
# The x8 body itself was not start-tested (x8 rebuilds need 32G; land34's budget was 16G); it differs from rj_v34_a's
# in the routes file only.
# READ: python3 research/tools/static/collect_rejudge.py rj_v34_a=research/data/reaudit/v34/routes_rj_a.tsv
#   rj_v34_x8=research/data/reaudit/v34/routes_rj_x8.tsv > rejudge.tsv; kernel_table.py --rejudge-code c52cb4fbabec.
NAME=rj_v34_x8
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED" > "$OUT/result.txt"; exit 0; }
[ -x research/tools/static/rj_task.sh ] && [ -s research/data/reaudit/v34/routes_rj_x8.tsv ] \
  || { echo "status=NO-CHECK reason=checkout-has-no-rj_task.sh-or-routes" > "$OUT/result.txt"; exit 0; }
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/static/rj_task.sh research/data/reaudit/v34/routes_rj_x8.tsv "$TASK" "$OUT" > "$OUT/rj.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
exit 0
