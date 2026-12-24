#!/bin/bash
#CLUSTER array=1-48 cores=2 mem=32G time=330
# FILED by research 2026-12-23T12:43:19Z from claude/research (parent f82193bf0f; rj_task.sh's BUILD fix landed at 94f45315d6; rule code 6ad3ba5224b9, the same as rj_ship_a's, so its rows combine with rj_ship_a's).
# rj_ship_ar: rj_ship_a's 48 set-v tasks (85-96, 101-104, 109-112, 194-221) that came back status=NO-CHECK "the build tree's spec
# is not this checkout's", re-run with the fixed research/tools/static/rj_task.sh. Task i = line i of
# research/data/reaudit/routes_rj_ar.tsv (part = a/<rj_ship_a task>). 12 kernels x 4 seeds: bit_count, countnegative, crc32buf,
# crcu8, edn_fir, fibcall, modul64, ns_search, prime, test_memory_12, usqrt, xbingcd; every spec carries BUILD= (f3eef7a4bb).
# Why NO-CHECK: rj_task.sh tried built_at (2b841b8f4a / 3a525770d8, whose specs read MLIR=-) before HEAD; rejudge_static.sh's
# identity-key check refused that tree, the refusal counted as done, and HEAD (whose board_rebuild.sh builds a BUILD= spec
# with BUILD's code and checks its PIN) was never tried. Fix: a spec with BUILD= skips built_at; a build-tree refusal falls
# through to the next source. My miss: rj_ship_a's start-test ran two set-h tasks only.
# Body: rj_ship_a's (rj_task.sh -> rejudge_static.sh -> rejudge_rule.sh; see that file's header), on routes_rj_ar.tsv, behind a
# check that the checkout has the fix. Read: research/tools/static/mk_kernel_table.sh collects rj_ship_a, then rj_ship_ar
# (its rows replace rj_ship_a's for the same route), then rj_ship_x8.
# time 330 / mem 32G: rj_ship_a's (one BUILD rebuild + ~100 s of rule; the start-test's took 965 s in all on 2 CPUs).
# START-TEST by research at 534b032129 + the fixed rj_task.sh (own worktree, taskset 25,32, npnr_a18 8eb763d9512916cd,
#   toolchain.sh ok), rj_ship_a's body with TASK=85 (= this request's task 1): 12:26-12:42Z, status=CLEAN
#   tries=built_at:skipped-spec-has-BUILD,head:CLEAN sdf=c8d6cb40 (= the spec's) fasm=35a52505 bits=ref gating=0
#   rule_code=6ad3ba5224b9 code_dirty=0 wall_s=965.
# PREDICTION (research, 2026-12-23T12:43:19Z, before any farm result): judged (not REBUILD-FAILED / NO-CHECK) on >= 44 of 48; of the
#   judged, CLEAN on 50-80 % (rj_ship_a's judged set-v rows so far: 5 CLEAN / 5 NOT-CLEAN; the memory kernels edn_fir,
#   test_memory_12, crc32buf more often NOT-CLEAN than bit_count, crcu8, fibcall, modul64, usqrt).
NAME=rj_ship_ar
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED" > "$OUT/result.txt"; exit 0; }
[ -x research/tools/static/rj_task.sh ] && [ -s research/data/reaudit/routes_rj_ar.tsv ] && grep -q 'skipped-spec-has-BUILD' research/tools/static/rj_task.sh \
  || { echo "status=NO-CHECK reason=checkout-has-no-rj_task.sh-BUILD-fix-or-routes" > "$OUT/result.txt"; exit 0; }
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/static/rj_task.sh research/data/reaudit/routes_rj_ar.tsv "$TASK" "$OUT" > "$OUT/rj.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
exit 0
