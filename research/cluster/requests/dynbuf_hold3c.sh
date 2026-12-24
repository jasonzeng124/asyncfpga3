#!/bin/bash
#CLUSTER array=47 cores=1 mem=16G time=125
# dynbuf_hold3c (FILED 2026-12-24 by cluster-research-34200543-1): task 47 = routes row 47 of research/data/dynhold/routes_hold3.tsv (PACK=1), a RERUN of dynbuf_hold3b task 6 row 47 (row-timeout); cores 1, mem 16G
# RERUN (main, cluster-research-34200543-1, 2026-12-24): routes row 47 (edn_fir s4 x2 front_val__fpl22_4 VAL) of
# dynbuf_hold3b task 6, which read status=FLOW-FAILED reason=row-timeout-10min (601 s; siblings 49-93 s). Why: its
# controls (dyn_ctl.sh -> sweep38.sh) passed GLS at P (right 8 / 8, gensim 6.9 s) and failed at P/2 as they must (HANG),
# then sweep38.sh's hash (md5 of the netlist + vectors + period, 1 in 20) chose the P run for a vvp shadow check, and vvp
# on a 106 us simulation outran the row's 10-min budget (3 x the a21 row's 106 s, which had no shadow: the repair changed
# the netlist, so the hash). Its partial result: status OK, hold=PASS (+4 ps), sta_so_crpr_u 8880.4. This file =
# dynbuf_hold3b.sh with PACK=1 (task T = routes row T: array=47), NAME, this header and ROWMIN[47] changed; the row body
# between the ROUTE_ROW_BODY_EOF lines is byte-identical (its own NAME line included, unused there). Collect: collect_hold.py ... --rerun dynbuf_hold3c.
# START-TEST (main, 2026-12-24T21:50:23Z, research/data/dynbuf/dynwave/tools/st.sh with JOBS=1 (cores=1), CPU 16, a fresh
# worktree at 5b4d60725b1 + this file with ROWMIN 90 / time 95): pack.txt "47 0 129 OK"; result status=OK hold=PASS
# (+4 ps) sta_so_crpr_u 8880.4, fasm adfc84ad493a / npsdf b33ba5bb3222 = the farm's partial row's; ctl_neg ok, ctl_flip ok;
# sweep.tsv: the P run (4950 ps) shadow "skipped(long)" (gensim 11 s here >= SHADOW_MAX_S 10; the farm's 6.9 s ran it).
# The same with GENSIM_SHADOW=force (CPU 17, end 22:11:49Z): row OK in 1129 s (vs 129 s without the shadow); both shadows
# SAME (log, judge, mem, trace identical); the P run's vvp run ~16 min of it. Scaled by the farm's gensim speed (6.9 s vs
# 11 s here) ~12 min: past the 10-min budget, as seen. LIMIT: vvp38.sh caps each vvp run at max(1800 s, 120 x the gensim
# wall), up to two runs per shadow (run + trace): worst case ~62 min; ROWMIN 120 / time 125 (the longer number).
# PACKED TIME 185 = the largest task's sum of its rows' budgets + 2 min (row_times_hold3.tsv: 3 x each row's history); each row's own limit is its budget
# dynbuf_hold3 = the 4.2 picks' held-out routes re-routed with npnr's hold repair (FILED 2026-12-24 by cluster-research-34200543-1 (main); drafted by helper dynpack,
# 2026-12-24T19:47:38Z; weekly review 2026-12-24 part 1c: "one hold rule for both sides ... or Dynamatic's hold-repaired period
# (npnr's hold3)"). 180 rows (research/data/dynhold/routes_hold3.tsv; mkreq.py WAVE rows from rows_hold3.tsv, which
# research/tools/dynbuf/hold_rows.py took from research/data/dynbuf/table_all.tsv): every held-out route (seeds 2-5) of
# every pick that has a routes row with the pick's wrapper -- routes_pick.tsv (dynbuf_picka / pickb), routes_pick2.tsv
# (dynbuf_pick2a: fill, horner, ipow), routes_om.tsv (quadrec, twoloops) -- with the a21 row's seed, form, front, env
# (WRAP38_PORTB / VAL) and tables column (43 GLS-sample rows, ',gls' = the a21 wave's seed-2 sample: GLS at P and P/2
# again on the repaired route). Not in it (research/data/dynhold/hold3_notin.txt): countloop, countnegative, expint, image_resize, iterative_sqrt, mul_example, prime, vector_rescale, video_filter (no routes row with the pick's wrapper yet: expint no pick; countloop, countnegative, iterative_sqrt, prime,
# video_filter: held-out wave not drafted; image_resize, mul_example, vector_rescale: dynbuf_pick2a routes them with env "-"
# while their picks were routed with WRAP38_PORTB=1 (rolled/rtl_scan.tsv: default COLLISION), so no row has the pick's wrapper)
# The routes file is outside research/data/dynbuf/ on purpose: pass2.py's candidate rule (RT= under research/data/dynbuf/)
# must not take these hold3 routes into the a21 pick's cols (another nextpnr; the same dynsta set md5).
# PREDICTION ($SHARED/helpers/dynpack/keep/PREDICTION.txt, written 2026-12-24T19:17:57Z, before any local run): hold FAIL -> PASS on 90 %
# (80-97 %) of the a21 FAIL rows that come back OK; PASS -> FAIL 0; sta_so_slow and sta_so_crpr_u = a21's exactly on
# >= 95 % of the rows, within +1 % on every row; on the a21 hold-PASS rows fasm / npsdf = a21's; status OK on all 173
# a21-OK rows and the 4 pending; fold64's 3 CONTROL-FAILED rows stay so; GLS rows PASS at P / FAIL at P/2 as on a21;
# the repair <= 30 s per route.
# DECISION RULE: the hold-repaired held-out figure (cycles x the repaired routes' sta_so_crpr_u, pick.py's column since
# 27c0473c0da, mean of seeds 2-5) is
# Dynamatic's 4.2 figure under the same hold rule as ours ("counts only with fast-corner hold clean") when all of the
# pick's repaired routes PASS hold and status OK; a pick with a repaired route still failing hold is reported so (not
# re-picked); the a21 setup figure stays beside it. The pick itself is not re-made (hold stays out of the pick).
# KNOWN: (1) image_resize, mul_example, vector_rescale are not in: the filed dynbuf_pick2a routes their seeds 2-5 with
# the default wrapper their picks' RTL scan refused (WRAP38_PORTB=1 wanted); they need that re-route first. (2) ipow's
# 4 rows have no a21 row yet (dynbuf_pick2a pending): collect_hold.py reads 'pending' until it lands. (3) fold64 s2 /
# s3 / s5 were CONTROL-FAILED on a21 (the P/2 control). (4) A repaired route ends at 0-5 ps of exact hold slack (the
# repair stops at >= 0; DYNSTA_HOLD_U_PS 0, as the a21 rows); hold_crpr_ps (the bound) stays negative, as on a21 PASS
# rows. (5) The farm publishes 2 directory levels: a row's deeper files come back copied up (r<row>/<a>/<b>__<file>);
# 8 rows publish ~0.5-1.8 MB per task (estimate from the a21 tasks), under the 4 MB limit.
# TIME 185 per packed task (this part's largest: the sum of its 8 rows' budgets + 2).
# PACKED (task 1 of helper dynpack: weekly review 12-24 part 3a, "pack 8-16 rows per task, cores=1 where the body is
# single-threaded"): CPU at cores=1 vs 2, one a21 row alone on the bot node (dynbuf_pick2a row 2 / row 1 = GLS sample):
# fill s3 1:37.5 at 1 core (99 % CPU) / 1:35.2 at 2 (101 %); fill s2 (GLS sample) 1:38.1 / 1:34.5; dot2 s2 (GLS
# sample, hold3 row 41's route) 1:32.3 at 1 core (98 %) / 1:31.8 at 2 (100 %); md5s = the farm's. Rows run one after the other, each through the body between the ROUTE_ROW_BODY_EOF lines with its own
# limit (ROWMIN), the checkout restored before every row; collect maps task T's r<row>/ to routes row <row> (pass2.py /
# supersede.py "packed"; research/tools/dynbuf/test_pack.sh).
# BODY (research/tools/dynbuf/req/route_body_hold3.sh): route_body.sh (the dynbuf waves' body, = dynsta_a21's but for the
# routes file and the manifest lines) with only np_hold_dyn_a.sh's changes: TC = $SHARED/npnr/tc/hold3 (nextpnr
# 079adeacdd19dff4 = npnr_a21 + the post-route hold repair; npnr/FOR-RESEARCH.md "12-23 11:33 UTC -- READY hold3"; sha
# and both hold fingerprint strings checked, toolchain.sh with BD_NPNR_REQUIRE=a21: else status=FLOW-FAILED reason=...),
# NP_WANT its sha, NEXTPNR_HOLD_FIX=1 (+ the report-only NEXTPNR_HOLD_REPORT), hold_fix.txt / hold_np_fail.tsv and the
# hfix_* fields (hfix_before hfix_after hfix_detours hfix_nets hfix_mhz hfix_s hfix_failed_tries hfix_given_up
# hfix_pass2; a log without the fingerprint -> status=NO-CHECK hfix=absent). Everything else as the a21 rows: the 9
# patches of research/data/static/patches/dynsta (set md5 902edb1d502b), XRAY_DB_ORDER=1, U 3 %, the four v34.1b guards,
# dynsta_task.sh N (build38.sh, gls38.sh to its gates, dynsta_cols.sh, hold at the fast corner, the controls at P / P/2).
# MEM: a task with an x8 row (xorshift u8) 32G (dynbuf_picka's), others 16G (rows run one at a time: a task needs one
# row's memory; start-test maxrss 1.80 GB (task 6) / 2.32 GB (task 23, xbingcd)). cores=1.
# START-TEST (helper dynpack, 2026-12-24T19:29:54Z: a full fresh worktree at origin/claude/research 6b2f90ea96e + this file + its data files,
# build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR, LC_ALL=C, JOBS=1, one CPU):
# dynbuf_hold3b task 6 = rows 41-48 (dot2 s2-s5 front__fpga20_32; edn_fir s2-s5 VAL, the RAMB18 DIADI family): 8 / 8
# status OK; a21 hold FAIL -> PASS 6 / 6 (dot2 s4 / s5 -30 -> +1 ps, 1 detour each; edn_fir -237 / -295 / -231 / -299
# -> +3 / 0 / +4 / +1 ps, 19 / 25 / 15 / 27 detours, 13-21 of them in the second search); the 2 a21 PASS rows: nothing
# to repair, fasm / npsdf = a21's; on every row every other result.txt field (sta_meas, sta_rule, sta_so_slow,
# sta_so_crpr_u, GLS) = the a21 farm row's (dynbuf_pickb 49-56); GLS rows dot2 s2 / edn_fir s2 (the latter repaired)
# PASS at P, FAIL at P/2 as on a21; repair 0.6-1.6 s per route; 14:30 for the 8 rows (73-153 s each), 87 % CPU, maxrss
# 1.80 GB. Task 23 = rows 177-180 (xbingcd VAL, wide_args.patch) + 181-184 ABSENT (past the last row): 4 / 4 OK, FAIL
# -> PASS 2 / 2 (-21 / -19 -> +2 / +2 ps, 1 detour each), PASS rows unchanged, sign-off columns = a21's; 12:47, 99 %
# CPU, maxrss 2.32 GB. Every row applied the 9 dynsta patches (and the VAL patch) itself on the restored checkout.
# CONTROL (same rows, the same packed request with NEXTPNR_HOLD_FIX unset on hold3): task 6 again with NEXTPNR_HOLD_FIX
# unset (one line of a copy changed), same rows, same night: 8 / 8 rows fasm_md5 and npsdf_md5 = the a21 farm rows',
# and every result.txt field but status / nextpnr / tree identical to theirs (status NO-CHECK hfix=absent: the body
# marks a route the fix did not run on); walls within 2 s of the hold3 arm's. hold3 without the fix = a21, so the
# repaired rows are comparable with the a21 rows.
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynhold/{routes_hold3.tsv, fronts_manifest.sha256};
# research/tools/dynbuf/{pass2.py, supersede.py} with the packed mapping (collect); research/data/static/patches/dynsta/
# *.patch (set md5 902edb1d502b); dyn_ctl.sh with ctl_widen; $SHARED/npnr/tc/hold3 (079adeacdd19dff4) and $SHARED/dyn38's
# staged fronts (sha256sum -c of research/data/dynhold/fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-24T19:29:33Z, 2082 lines, rc 0; NEG one hash character changed: 1 FAILED, rc 1).
# result.txt (per row, r<row>/result.txt): dynsta_route.sh's line + ctl_neg/ctl_flip + sample=0|1 patches=<md5>
# rows=<tables> + the hfix_* fields; $OUT/pack.txt: one line per row (row rc wall_s status reason).
# COLLECT (NOT pass2.py: these are not candidates): python3 research/tools/dynbuf/collect_hold.py --results results
# results/dynbuf_hold3? > research/data/dynhold/cols_hold3.tsv (supersede.py's packed mapping, collect_cols.py with the
# dynsta set's collect_cols.patch, + the hfix fields and the a21 row of research/data/dynhold/hold3_src.tsv beside each
# route: hold / hold_exact_ps / sta_so_slow / sta_so_crpr_u / fasm_md5 before and after); the table: see
# research/data/dynhold/README.md (kernel_table.py needs a --dyn-best-repaired reader: proposed patch there).
NAME=dynbuf_hold3c
RT=research/data/dynhold/routes_hold3.tsv; export DYNSTA_ROUTES=$PWD/$RT
PACK=1
# PACKED TASK (mkreq.py --pack; helper dynpack, 2026-12-24): task T runs routes rows (T-1)*PACK+1 .. T*PACK of $RT, one
# after the other, each through the single-row body between the ROUTE_ROW_BODY_EOF lines -- byte for byte the body an
# unpacked request of this wave runs (research/tools/dynbuf/req/route_body_hold3.sh, placeholders filled) -- with TASK=<row> and
# OUT=$OUT/r<row>: a row's files are an unpacked task's $OUT, one level down. Before every row the checkout is put back
# to the state this task started in (tracked files, untracked files, build/frontend as the farm filled it; checked with
# git status), so each row sees what an unpacked task sees: the body applies the dynsta set itself, and a VAL row's tool
# patches / fixture copies never reach the next row (a failed restore refuses the row: status=FLOW-FAILED
# reason=pack-restore-failed). Each row runs under its own limit, ROWMIN[row] minutes (its 3x-history budget; timeout -k
# 60 stops the whole process group); a row that reaches it reads status=FLOW-FAILED reason=row-timeout-<m>min (its
# partial result.txt kept as result_partial.txt, big files deleted as dynsta_task.sh does). No row's status stops the
# next. The farm publishes 2 directory levels under $OUT: a row's files 3 levels down (r<row>/dyn38/<K>_s<S>/*,
# r<row>/ctl/sweep/*, ...) are copied up as r<row>/<a>/<b>__<file> (what an unpacked task publishes, under 1 MB each).
# $OUT/pack.txt: one line per row (row rc wall_s status reason). Collect: pass2.py / supersede.py read r<row>/ as routes
# row <row> (this request's PACK= line).
set -uo pipefail
export LC_ALL=C
ROWMIN=([47]=120)
P0=$OUT T0=$TASK W0=${RUNS:-${TMPDIR:-/tmp}}/pack_t$TASK
S0=$P0/pack.txt
echo "# pack.txt: $NAME task $T0 = rows $(( (T0 - 1) * PACK + 1 ))-$(( T0 * PACK )) of $RT (PACK=$PACK; row rc wall_s status reason)" > "$S0"
pfail() { echo "pack=FAILED reason=$1" >> "$S0"; cat "$S0"; exit 0; }
case "$(cd "$P0" && pwd -P)/" in "$(pwd -P)"/*) pfail "OUT-is-inside-the-checkout(the-restore-would-delete-it)";; esac
rm -rf "$W0"; mkdir -p "$W0" || pfail "no-work-dir-$W0"
case "$(cd "$W0" && pwd -P)/" in "$(pwd -P)"/*) pfail "RUNS-is-inside-the-checkout";; esac
cat > "$W0/route_row.sh" <<'ROUTE_ROW_BODY_EOF'
NAME=dynbuf_hold3b
RT=research/data/dynhold/routes_hold3.tsv; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
export LC_ALL=C   # the patch loop's glob order and PMD5 depend on collation (en_US sorts dyn_sta_check.patch before
                  # dyn_sta.patch); the farm runs C, so every start-test must too (helper dynfair's finding, 12-23)
# HOLD3 BODY (helper dynpack, 2026-12-24): research/tools/dynbuf/req/route_body.sh with ONLY these changes, as npnr's
# np_hold_dyn_a.sh made them to dynsta_a21's body: TC = $SHARED/npnr/tc/hold3 (= a21 + the post-route hold repair; its
# sha and both hold fingerprints checked, else status=FLOW-FAILED), NP_WANT its sha, NEXTPNR_HOLD_FIX=1 (+ the
# report-only NEXTPNR_HOLD_REPORT), and np_hold_dyn_a's record of the repair: hold_fix.txt, hold_np_fail.tsv and the
# hfix_* fields on result.txt's line (a route whose nextpnr log lacks the fingerprint line reads status=NO-CHECK
# hfix=absent: the fix did not run, not this wave's route).
NT=$SHARED/npnr/tc/hold3
NPW=079adeacdd19dff4   # tc/hold3's farm build (npnr np_build_hold3, 12-23 10:28Z; np_hold_dyn_a's NPW)
HFP="hold_fix: same-clock flop hold repaired by an INT-tile detour"
H3FP="hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no-nextpnr-at-\$SHARED/npnr/tc/hold3"
NP=$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ "$NP" = "$NPW" ] || fail "tc/hold3-is-$NP-not-$NPW"
grep -qaF -- "$HFP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold-fingerprint-missing"
grep -qaF -- "$H3FP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold3-fingerprint-missing"
export BD_NPNR_REQUIRE=a21   # toolchain.sh checks a21's fingerprint (in hold3), here and in build38.sh's own call
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED(TC=tc/hold3,BD_NPNR_REQUIRE=a21)"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
ls $PS/*.patch > /dev/null 2>&1 || fail "no-patches-in-$PS"
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then echo "applied $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-neither-applies-nor-is-present"; fi
done
# v34.1b guards (helper dynwave's four lines, byte-identical to its drafts research/data/dynbuf/dynwave/drafts/dynrj341b_*):
# a Dynamatic route judged without the fasm2net const-LUT fix, dyn_sta --clock band, the CARRY4 DI arcs or port-B
# READ_FIRST is refused (status=FLOW-FAILED reason=<guard>); test_body_guards.sh
grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py || fail "fasm2net-constlut-fix-not-in-checkout"
grep -q -- "--clock band" research/tools/static/dynsta_cols.sh || fail "dynsta-clock-band-not-in-patch-set"
grep -q "def carry_di_lines" cells/gls/fid/xray_delay.py || fail "carry4-di-arcs-not-in-checkout"
grep -qF '.WRITE_MODE_B(\"READ_FIRST\")' research/tools/dyn38/wrap38.py || fail "portb-read-first-not-in-checkout"
PMD5=$(cat $PS/*.patch | md5sum | cut -c1-12)
grep -q '^DB_ORDER = ' cells/gls/fid/xray_delay.py && grep -q 'def dsp_loop_arcs' research/tools/suite/dyn_sta.py \
  && grep -q 'DYNSTA_GLS_CHECK' research/tools/static/dynsta_route.sh && [ -f research/tools/static/strip_dsp_checks.py ] \
  || fail "patched-tools-missing-after-apply"
IFS=$'\t' read -r _ K S F FR MF _ _ _ TB < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
# the row's front ($SHARED/dyn38/FRONT/K: a staged MILP placement front_milp/<front>__<arm>, or the on-merges front the
# static table routes): its lines of the one committed manifest (research/data/dynhold/fronts_manifest.sha256, paths
# relative to $SHARED/dyn38), re-rooted at the front dir and written where the routes row names it; dynsta_route.sh
# checks every staged file against them (status=NO-CHECK if one differs)
mkdir -p "$(dirname "$MF")"
grep -F "  ./$FR/$K/" research/data/dynhold/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF"
[ -s "$MF" ] || fail "no-manifest-lines-for-$FR/$K"
SMP=0; case ",$TB," in *,gls,*) SMP=1;; esac
export TC=$NT NP_WANT=$NPW XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG NEXTPNR_HOLD_CHECK NEXTPNR_HOLD_SDF
export NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$OUT/hold_np.tsv
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
# the repair's own record, from nextpnr's log (dynsta_route.sh's clean-up keeps *.log): np_hold_dyn_a.sh's lines
grep -h 'hold_fix' "$OUT"/dyn38/*/route/pnr.log > "$OUT/hold_fix.txt" 2>/dev/null
for wf in before:hold_np.tsv after:hold_np.tsv.after.tsv; do
  w=${wf%%:*}; f=${wf#*:}
  [ -f "$OUT/$f" ] && awk -F'\t' -v w="$w" 'NR == 1 {if (w == "before") print "when\t" $0; next} $3 < 0 {print w "\t" $0}' "$OUT/$f" >> "$OUT/hold_np_fail.tsv"
  rm -f "$OUT/$f"
done
HF=""
if grep -qF -- "$HFP" "$OUT/hold_fix.txt" 2>/dev/null; then
  SUM=$(grep -oE 'hold_fix: [0-9]+ failing endpoints before, [0-9]+ after; [0-9]+ detours on [0-9]+ nets.*' "$OUT/hold_fix.txt" | tail -1)
  TRY=$(grep -c 'Warning: hold_fix: round' "$OUT/hold_fix.txt")    # detour attempts that found nothing
  NOA=$(grep -c 'no detourable arc left' "$OUT/hold_fix.txt")      # endpoints given up: every arc of the path tried
  if [ -n "$SUM" ]; then
    HF=$(echo "$SUM" | sed -E 's/hold_fix: ([0-9]+) failing endpoints before, ([0-9]+) after; ([0-9]+) detours on ([0-9]+) nets \[.*\]; nextpnr bench clock ([0-9.]+) -> ([0-9.]+) MHz; ([0-9.]+) s.*/hfix_before=\1 hfix_after=\2 hfix_detours=\3 hfix_nets=\4 hfix_mhz=\5->\6 hfix_s=\7/')
    HF="$HF hfix_failed_tries=$TRY hfix_given_up=$NOA hfix_pass2=$(grep -c 'pass 2 (box' "$OUT/hold_fix.txt")"
  elif grep -q 'hold_fix: nothing to repair' "$OUT/hold_fix.txt"; then
    HF="hfix_before=0 hfix_after=0 hfix_detours=0 hfix_nets=0 hfix_failed_tries=0 hfix_given_up=0 hfix_pass2=0"
  else HF="hfix=no-summary"; fi
elif [ -s "$OUT/result.txt" ] && grep -q '^status=OK' "$OUT/result.txt"; then
  sed -i '1s/^status=OK/status=NO-CHECK hfix=absent/' "$OUT/result.txt"   # the fix did not run: not this wave's route
fi
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5 rows=$TB${HF:+ $HF}/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
ROUTE_ROW_BODY_EOF
# the task's starting checkout: tracked changes, untracked files, build/frontend, and git status of it all
git diff --binary > "$W0/base.diff" && git ls-files --others --exclude-standard | sort > "$W0/untracked.0" \
  && git status --porcelain > "$W0/status.0" || pfail "cannot-record-the-checkout"
rm -rf "$W0/frontend0"; if [ -d build/frontend ]; then cp -a build/frontend "$W0/frontend0" || pfail "cannot-copy-build/frontend"; fi
restore() {
  git checkout -q -- . || return 1
  [ ! -s "$W0/base.diff" ] || git apply --whitespace=nowarn "$W0/base.diff" || return 1
  git ls-files --others --exclude-standard | sort | comm -13 "$W0/untracked.0" - | while IFS= read -r f; do rm -f -- "$f"; done
  rm -rf build/frontend; if [ -d "$W0/frontend0" ]; then cp -a "$W0/frontend0" build/frontend || return 1; fi
  git status --porcelain | cmp -s - "$W0/status.0"; }
for ((row = (T0 - 1) * PACK + 1; row <= T0 * PACK; row++)); do
  IFS=$'\t' read -r _ K S F FR _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$row" '$1 == n')
  [ -n "${K:-}" ] || { printf '%s\t-\t-\tABSENT\tno-row-%s-in-%s\n' "$row" "$row" "$RT" >> "$S0"; continue; }
  O=$P0/r$row; rm -rf "$O"; mkdir -p "$O"
  M=${ROWMIN[$row]:-94}
  t0=$(date +%s)
  if restore; then
    TASK=$row OUT=$O timeout -k 60 "${M}m" bash "$W0/route_row.sh"
    rc=$?
  else
    echo "status=FLOW-FAILED reason=pack-restore-failed kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"; rc=0
    git status --porcelain | diff "$W0/status.0" - > "$O/restore_diff.txt" 2>&1
  fi
  if [ $rc = 124 ] || [ $rc = 137 ]; then
    [ -f "$O/result.txt" ] && mv "$O/result.txt" "$O/result_partial.txt"
    echo "status=FLOW-FAILED reason=row-timeout-${M}min kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"
    find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
      -o -name '*.frames' -o -name '*.vcd' -o -name '*.trace' -o -name '*.bin' -o -name 'gensim' -o -name 'net_gen.c' \) -delete 2>/dev/null
    find "$O" -type d \( -name fid -o -name rtl -o -name v -o -name gensim_cache -o -name 'mem_p*' \) -prune -exec rm -rf {} + 2>/dev/null
  fi
  [ -s "$O/result.txt" ] || echo "status=FLOW-FAILED reason=row-left-no-result.txt(rc=$rc) kernel=$K seed=$S form=$F front=$FR" > "$O/result.txt"
  find "$O" -mindepth 3 -maxdepth 3 -type f -size -1024k 2>/dev/null | while IFS= read -r f; do
    d=$(dirname "$f"); cp -p "$f" "$(dirname "$d")/$(basename "$d")__$(basename "$f")" 2>/dev/null; done
  L=$(head -1 "$O/result.txt")
  printf '%s\t%s\t%s\t%s\t%s\n' "$row" "$rc" "$(( $(date +%s) - t0 ))" "$(echo "$L" | grep -oE '^status=[^ ]+' | cut -d= -f2)" \
    "$(echo "$L" | grep -oE ' reason=[^ ]+' | cut -d= -f2-)" >> "$S0"
done
restore || echo "pack=WARNING restore after the last row failed" >> "$S0"
cat "$S0"
exit 0
