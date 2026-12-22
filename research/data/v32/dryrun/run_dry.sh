#!/bin/bash
# run_dry.sh -- the dry runs recorded in research/data/v32/dryrun/records/ (helper retime, 2026-12-22), as run.
# Heads (worktrees of a private `git clone --shared` at /tmp/bot/tmp/retime/dr/clone, origin/claude/cluster = the shared
# repo's 5c07f3673d; each made by mkvar.sh: patches committed as a local STAND-IN, research/data/v32 + assemble_v32.sh
# copied in and mk_v32.py run for the ADOPTED set, then stubs.diff applied uncommitted so suite_x4.sh / suite_one.sh /
# edge_task.sh record what they were handed and stop):
#   ifc            bf967eaca3 (local stand-in of ifconv's landing on 8cf1c24572: ifconv.patch + ifconv_fix.patch, the 7
#                  fixtures regenerated, xbingcd's frontend_p8, 7 memo rows "none ... ifconv") + v32 for ADOPTED=ifconv
#   ifl            ac009be209 + helper iflanding's STAGED landing (git diff --cached of its worktree at 14:30 UTC, md5
#                  3976d129; not committed by anyone yet) + v32 for ADOPTED=ifconv
#   ifc_nr         bf967eaca3 + v32 for ADOPTED=ifconv with --no-reuse (every changed kernel a v32b build)
#   so             bf967eaca3 + storeonly.patch + v32 for ADOPTED=ifconv,storeonly --no-reuse (set-h builds)
#   neg_so_absent  bf967eaca3 + v32 for ADOPTED=ifconv,storeonly --no-reuse (storeonly adopted, not in the code)
#   neg_nolanding  8cf1c24572 + v32 for ADOPTED=ifconv --no-reuse (no landing at all)
#   neg_codeonly   8cf1c24572 + ifconv.patch + ifconv_fix.patch, no fixtures + v32 for ADOPTED=ifconv --no-reuse
# Each task goes through dryrun.sh (TASK / OUT / RUNS / SHARED / JOBS as the farm sets them).
set -u
DR=/tmp/bot/tmp/retime/dr; D=$(cd "$(dirname "$0")" && pwd); O=${DRYOUT:-$D/records}; RQD=research/data/v32/requests_NOT_FILED
dr() { local c=$1 tag=$2 rq=$3 t=$4; shift 4; bash "$D/dryrun.sh" "$DR/$c" "$RQD/$rq.sh" "$t" "$tag" "$@" > "$O/$tag.txt" 2>&1
       echo "$tag: $(grep -h 'status=' "$O/$tag.txt" | tail -1 | cut -c1-160)"; }
specs() { ( cd "$DR/$1" && V32_NOFETCH=1 bash research/data/v32/mk_v32_specs.sh e1 $(cut -f1 research/data/v32/reuse_counts.tsv | grep -v '^#' | sort -u) ) > "$2" 2>&1; tail -4 "$2"; }
mkdir -p "$O/at_iflanding_staged"
# 1. ADOPTED=ifconv at the stand-in: e1 specs from if_ab / mt_ab's arm routes, the first task of each e1 part, Dynamatic task 1
#    with TC pointing nowhere (every v32 check runs, then toolchain.sh stops it before 8acc13adfc's pipeline)
specs ifc "$O/specs_e1.txt"
dr ifc e1v_t1 v32e1_v 1; dr ifc e1s_t1 v32e1_s 1; dr ifc d_t1_checks v32d 1 TC=/nonexistent
# 2. the same at iflanding's staged landing, + xbingcd's edge and Dynamatic tasks
specs ifl "$O/at_iflanding_staged/specs_e1.txt"
O0=$O; O=$O0/at_iflanding_staged
dr ifl e1v_t1 v32e1_v 1; dr ifl e1v_t5 v32e1_v 5; dr ifl e1s_t1 v32e1_s 1; dr ifl d_t1_checks v32d 1 TC=/nonexistent; dr ifl d_t5_checks v32d 5 TC=/nonexistent
# negative: a staged Dynamatic export that is not the manifest's (countnegative's input_md5.txt set to the old input's)
F=/tmp/bot/tmp/retime/fakeshared; rm -rf $F; mkdir -p $F/dyn38; cp -r "$SHARED/dyn38/front_v32" $F/dyn38/; echo 1a022382 > $F/dyn38/front_v32/countnegative/input_md5.txt
dr ifl neg_d_t1_staged_export_of_old_input v32d 1 TC=/nonexistent SHARED=$F; rm -rf $F
O=$O0
# 3. builds (v32b): set v (val, x2 / p8 / M3) and set h (storeonly's loop_path)
dr ifc_nr b_noreuse_t1 v32b 1; dr ifc_nr b_noreuse_t5 v32b 5; dr ifc_nr b_noreuse_t14 v32b 14
dr so b_ifso_t9_loop_path_h v32b 9
# 4. negatives: each must FLOW-FAIL before the step is called
dr neg_so_absent neg_b_t9_storeonly_adopted_not_in_code v32b 9
dr neg_nolanding neg_b_t1_at_head_without_ifconv_landing v32b 1
dr neg_nolanding neg_d_t1_at_head_without_ifconv_landing v32d 1 TC=/nonexistent
dr neg_codeonly neg_b_t1_ifconv_code_without_fixtures v32b 1
