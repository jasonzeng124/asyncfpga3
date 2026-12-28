#!/bin/bash
#CLUSTER array=1-5 cores=1 mem=16G time=392
# dynbuf_hold3da: tasks 1-5 = rows 1-36 of research/data/dynhold/routes_hold3d.tsv (36 rows, PACKED 8 rows per task, cores 1, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: none
# PACKED TIME 392 = the largest task's sum of its rows' budgets + 2 min (row_times_hold3d.tsv: 3 x each row's history); each row's own limit is its budget
# dynbuf_hold3d = hold3's re-route (npnr hold3, NEXTPNR_HOLD_FIX=1) of the 4.2 picks held out AFTER hold3 was drafted
# (main, cluster-research-34200543-1, 2026-12-25T00:00:38Z; weekly review 2026-12-24 part 1c: "one hold rule for both sides ... or
# Dynamatic's hold-repaired period"). 36 rows (research/data/dynhold/routes_hold3d.tsv; mkreq.py WAVE rows from
# rows_hold3d.tsv = research/tools/dynbuf/hold_rows.py --name hold3d at 3ba94fdedd2's table_all.tsv, minus the rows hold3
# already routes (same kernel / seed / form / front)): every held-out route (seeds 2-5) of countloop, countnegative,
# image_resize, iterative_sqrt, mul_example, prime, test_memory_10, vector_rescale, video_filter -- routes_pick2b.tsv
# (dynbuf_pick2b) and routes_pick3.tsv (dynbuf_pick3a) -- with the a21 row's seed, form, front, env (WRAP38_PORTB / VAL)
# and tables column (9 GLS-sample rows: GLS at P and P/2 again on the repaired route). Not in it: expint (no pick); every other pick's held-out routes are already in hold3 (dynbuf_hold3a / hold3b / hold3c)
# The routes file is outside research/data/dynbuf/ on purpose: pass2.py's candidate rule (RT= under research/data/dynbuf/)
# must not take these routes into the a21 pick's cols (another nextpnr; the same dynsta set md5).
# PREDICTION (research/data/dynhold/PREDICTION_hold3d.txt, written 2026-12-24T23:22:24Z, before any local run): hold FAIL -> PASS on >= 23 of the 26 a21 FAIL rows; PASS -> FAIL 0; sta_so_slow / sta_so_crpr_u exactly a21's on every
# OK row; fasm / npsdf = a21's on >= 9 of the 10 a21 hold-PASS rows; status OK 36 / 36 (at most 1 row-timeout); the 9 GLS
# rows PASS at P / FAIL at P/2; repair <= 30 s; every geomean kernel whose 4 repaired routes PASS keeps its a21 figure
# DECISION RULE (as hold3): the hold-repaired held-out figure (cycles x the repaired routes' sta_so_crpr_u, mean of seeds
# 2-5) is Dynamatic's 4.2 figure under the same hold rule as ours when all of the pick's repaired routes PASS hold and
# status OK; a pick with a repaired route still failing hold is reported so (not re-picked); the a21 setup figure stays
# beside it. The pick itself is not re-made. Collect: collect_hold.py --src research/data/dynhold/hold3d_src.tsv
# results/dynbuf_hold3d > research/data/dynhold/cols_hold3d.tsv (mk_kernel_table.sh reads every cols_hold3*.tsv).
# KNOWN: (1) Row budgets: 3 x the a21 task's run time with a 45-min floor -- a hash-chosen vvp shadow of the P run (sweep38.sh:
# 1 in 20, only where gensim takes < 10 s) took 1129 s locally on hold3b row 47 and timed that row out at 10 min
# (research/data/dynhold/start_test_hold3c.txt). (2) The control (hold3 with NEXTPNR_HOLD_FIX unset = a21, byte for byte)
# was run for hold3 (task 6) and is not repeated: the body is the same. (3) prime / countnegative rows are the long
# ones (a21 288 / 294 s).
# TIME 392 per packed task (this part's largest: the sum of its 8 rows' budgets + 2).
# PACKED (task 1 of helper dynpack: weekly review 12-24 part 3a, "pack 8-16 rows per task, cores=1 where the body is
# single-threaded"): CPU at cores=1 vs 2, one a21 row alone on the bot node (dynbuf_pick2a row 2 / row 1 = GLS sample):
# hold3's: fill s3 1:37.5 at 1 core / 1:35.2 at 2; dot2 s2 (GLS) 1:32.3 / 1:31.8 -- the body is single-threaded. Rows run one after the other, each through the body between the ROUTE_ROW_BODY_EOF lines with its own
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
# row's memory; start-test maxrss 4.13 GB). cores=1.
# START-TEST (main (cluster-research-34200543-1), research/data/dynbuf/dynwave/tools/st.sh with JOBS=1, CPU 16, 2026-12-24T23:23:45Z-23:59:48Z: a full fresh worktree at origin/claude/research 3ba94fdedd2 + the data files filed here (hold3d_data.patch) + this file + its data files,
# build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR, LC_ALL=C, JOBS=1, one CPU):
# task 3 = rows 17-24 (mul_example s2-5 rolled port B, prime s2-5 x2 VAL: the long rows; GLS on 17 and 21): 8 / 8
# status OK, pack rc 0; a21 hold FAIL -> PASS 6 / 6 (mul_example s3 / s5 -24 / -21 -> +4 / +20 ps; prime s2-5 -33 ->
# +1 / +4 / +2 / +2 ps; 6-22 detours each); sta_so_slow and sta_so_crpr_u = the a21 row's on 8 / 8; GLS PASS at P
# (5470 / 5550 ps), FAIL at P/2 on rows 17 / 21, as on a21; repair 1.0-2.9 s; nextpnr 079adeacdd19dff4 on every row. The
# 2 a21 hold-PASS rows (mul_example s2 / s4, dynsta +20 / +8 ps) were ALSO detoured: nextpnr's own hold model saw 20 / 7
# failing endpoints; dynsta's hold is unchanged and fasm / npsdf differ from a21's (the PREDICTION's fasm item was
# written before this test and is not changed). Rows 75-548 s, task 36:02 at 1 core (87 % CPU), maxrss 4.13 GB.
# CONTROL (same rows, the same packed request with NEXTPNR_HOLD_FIX unset on hold3): not repeated for hold3d (the same body as hold3, whose task-6 control reproduced a21's fasm / npsdf
# on 8 / 8 rows with NEXTPNR_HOLD_FIX unset)
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynhold/{routes_hold3d.tsv, fronts_manifest.sha256};
# research/tools/dynbuf/{pass2.py, supersede.py} with the packed mapping (collect); research/data/static/patches/dynsta/
# *.patch (set md5 902edb1d502b); dyn_ctl.sh with ctl_widen; $SHARED/npnr/tc/hold3 (079adeacdd19dff4) and $SHARED/dyn38's
# staged fronts (sha256sum -c of research/data/dynhold/fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-25T00:00:15Z, the whole 2496-line file (the committed 2082 lines + 414 for the 9 kernels' fronts), rc 0;
# NEG one hash character changed (line 2001): 1 FAILED, rc 1).
# result.txt (per row, r<row>/result.txt): dynsta_route.sh's line + ctl_neg/ctl_flip + sample=0|1 patches=<md5>
# rows=<tables> + the hfix_* fields; $OUT/pack.txt: one line per row (row rc wall_s status reason).
# COLLECT (NOT pass2.py: these are not candidates): python3 research/tools/dynbuf/collect_hold.py --results results
# results/dynbuf_hold3d? > research/data/dynhold/cols_hold3d.tsv (supersede.py's packed mapping, collect_cols.py with the
# dynsta set's collect_cols.patch, + the hfix fields and the a21 row of research/data/dynhold/hold3_src.tsv beside each
# route: hold / hold_exact_ps / sta_so_slow / sta_so_crpr_u / fasm_md5 before and after); the table: see
# research/data/dynhold/README.md (kernel_table.py needs a --dyn-best-repaired reader: proposed patch there).
NAME=dynbuf_hold3da
RT=research/data/dynhold/routes_hold3d.tsv; export DYNSTA_ROUTES=$PWD/$RT
PACK=8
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
ROWMIN=([1]=45 [2]=45 [3]=45 [4]=45 [5]=45 [6]=45 [7]=45 [8]=45 [9]=45 [10]=45 [11]=45 [12]=45 [13]=45 [14]=45 [15]=45 [16]=45 [17]=45 [18]=45 [19]=45 [20]=45 [21]=45 [22]=45 [23]=45 [24]=57 [25]=45 [26]=45 [27]=45 [28]=45 [29]=45 [30]=45 [31]=75 [32]=45 [33]=45 [34]=45 [35]=45 [36]=45)
P0=$OUT T0=$TASK W0=${RUNS:-${TMPDIR:-/tmp}}/pack_t$TASK
S0=$P0/pack.txt
echo "# pack.txt: $NAME task $T0 = rows $(( (T0 - 1) * PACK + 1 ))-$(( T0 * PACK )) of $RT (PACK=$PACK; row rc wall_s status reason)" > "$S0"
pfail() { echo "pack=FAILED reason=$1" >> "$S0"; cat "$S0"; exit 0; }
case "$(cd "$P0" && pwd -P)/" in "$(pwd -P)"/*) pfail "OUT-is-inside-the-checkout(the-restore-would-delete-it)";; esac
rm -rf "$W0"; mkdir -p "$W0" || pfail "no-work-dir-$W0"
case "$(cd "$W0" && pwd -P)/" in "$(pwd -P)"/*) pfail "RUNS-is-inside-the-checkout";; esac
cat > "$W0/route_row.sh" <<'ROUTE_ROW_BODY_EOF'
NAME=dynbuf_hold3da
RT=research/data/dynhold/routes_hold3d.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
  M=${ROWMIN[$row]:-75}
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
