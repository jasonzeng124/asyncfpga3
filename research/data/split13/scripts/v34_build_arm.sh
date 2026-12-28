#!/bin/bash
# v34_build.sh -- one task of flow v34's refresh (research/data/v34/README.md): one (kernel, seed, form) of the suite routed
# on npnr_a21, sized by the corner rule (research/tools/auto/auto_size.sh's rule() at RULE_CORNERS="slow fast", in place in
# nextpnr: research/tools/inplace/size_step.sh), judged by suite_one.sh's verdict (the static sign-off at both corners +
# the two SLOW vertex simulations + the controls), re-judged statically by research/tools/static/rejudge_rule.sh under the
# same rule code (rj/), its kernel window measured at SLOW_MAX and at the measured band at bench_sta.py's period
# (research/tools/margin/margin_gate.sh smax / meas: kwin_sum.py's rule), and its area counted (research/tools/static/area.py,
# delay-line LUTs apart; reported, never gated).
# The task is line ROWS[TASK] of research/data/v34/tasks_v34.txt (ROWS: the request's list of line numbers, "n kernel seed
# form wave expect"; ROWS empty: line TASK).  The checkout must BE the code the refresh was drafted for (v34_code.sh v34_check:
# rule code AND flow code pinned there, v33's fixtures and emission), the nextpnr npnr m13 9bddef0ae9102339 from v34.1c (v34_tc; m11 2dc4edc13efbf58f, npnr_a21 + size_step.sh before the m11 switch), and the
# form's fixture must emit the netlist the line expects.  Anything else: status=FLOW-FAILED, at once.
# result.txt: ONE line (key=value, blank-free values):
#   status=<suite_one.sh status> kernel= seed= form= set=f row=<n> clean=CLEAN|NOT-CLEAN why=<what is not clean, or ->
#   rj=<rejudge_rule.sh status> rj_rows= so_slow= so_fast= rule=<auto_size.sh's> it= classes=a:N,b:N,c:N
#   kwin_smax_ps= kwin_smax_status= verdict_smax= rtz_smax_ps= bench_p_smax= kwin_meas_ps= kwin_meas_status= verdict_meas=
#   rtz_meas_ps= bench_p_meas= area=lut:N,ff:N,...,k_lut:N,...,k_dline_lut:N,unattr:N sdf=<8> fasm=<8: md5 of the trimmed
#   fasm, the bits judged> rule_code= code_dirty= rj_code= flow_code= flow_dirty= nextpnr= v34=1 wall_s=
#   then " || suite: " and suite_one.sh's own line.
# CLEAN = suite status PASS (so_slow and so_fast CLEAN, rule clean, both vertex runs PASS, controls ok) AND rj CLEAN under the
# same rule code AND both kernel-window runs PASS with a whole window (kwin_status ok).  Classes of a NOT-CLEAN route: (a)
# gating rows the corner sizer would pad (rj/gating.tsv fix != unfixable), (b) unfixable rows (Ix / Q / G / C-return ...),
# (c) a check that did not run (rj RULE-FAILED, a NO-CHECK sign-off, a kernel-window run with no verdict, a build failure).
# Resume parts: a task that ran out of time leaves its sizer state on $SHARED (STATE below); a later request with the same
# body and the same rows goes on from it (research/data/v34/README.md sec. 6).
RQ=${RQ:-v34}; ROWS=${ROWS:-}
set -uo pipefail
T0S=$(date +%s)
D=research/data/v34
fail() { echo "status=FLOW-FAILED ($*) row=${NROW:-NA} rule_code=NA flow_code=NA v34=1" > "$OUT/result.txt"; cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null; exit 0; }
NROW=$TASK; [ -z "$ROWS" ] || NROW=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
[ -n "$NROW" ] || fail "no ROWS entry for task $TASK"
read -r N0 K S F W EXP < <(grep -v '^#' $D/tasks_v34.txt | awk -v n="$NROW" '$1 == n')
[ "${N0:-}" = "$NROW" ] && [ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] && [ -n "${EXP:-}" ] || fail "no line $NROW in tasks_v34.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # no committed graph files under a flow route's name
. $D/v34_code.sh
# nextpnr: npnr's m13 from v34.1c (m11 + divack4 + rule W, the C++ round hashes the v34.1c rule files); before it m11 (the C++ sizing round in-process; PROGRAM open work 8, owner 02:45 UTC 12-24; switch test
# research/data/v34/m11switch/RESULT.md). Rows before this commit ran npnr_a21 e5015ac1c00ecc25 with size_step.sh.
v34_tc() {
  local NT=$SHARED/npnr/tc/m13 B
  B=$NT/openxc7/bin/nextpnr-xilinx
  [ -x "$B" ] || { echo "no nextpnr at \$SHARED/npnr/tc/m13 (npnr's m13 is not installed)"; return 1; }
  [ "$(sha256sum "$B" | cut -c1-16)" = 9bddef0ae9102339 ] || { echo "npnr m13 is not 9bddef0ae9102339"; return 1; }
  grep -aqF -- "$V32_NPNR_FP" "$B" || { echo "m13 lacks a21's legaliser fix ('$V32_NPNR_FP')"; return 1; }
  grep -aq "re-place: attempt" "$B" || { echo "m13 lacks the in-process re-place"; return 1; }
  grep -aq NEXTPNR_SIZER_DIR "$B" || { echo "m13 lacks the sizer"; return 1; }
  grep -aq "rulec in-process round" "$B" || { echo "m13 lacks the C++ round"; return 1; }
  grep -aq "W-unmeasured" "$B" || { echo "m13 lacks rule W in the C++ round"; return 1; }          # absent from m11 (checked)
  grep -aqF "parallel arc(s) into the joined pin" "$B" || { echo "m13 lacks divack4 in the C++ round"; return 1; }   # absent from m11
  local L=/dev/null; [ -n "${OUT:-}" ] && L=$OUT/toolchain.txt
  TC=$NT BD_NPNR_REQUIRE=a21 BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$L" 2>&1 || { echo "toolchain.sh on npnr m13"; return 1; }
  export TC=$NT BD_NPNR_REQUIRE=a21
}
v34_tc > "$RUNS/v34_tc.txt" || fail "$(head -1 "$RUNS/v34_tc.txt")"   # npnr m13 9bddef0ae9102339 (v34.1c), toolchain.sh into $OUT/toolchain.txt
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
# A/B ARM (helper split13; this copy lives outside the tree, so the flow code is the in-tree body's): the checkout must be
# flow v34 at ARM_BASE plus the recurrence split only.  v34_check runs in a clean clone of ARM_BASE (ARM_BASE_CLONE); this
# checkout's HEAD differs from ARM_BASE only in bdc/emit.py and bdc's tests and is clean; its rule code (bdc/emit.py is a
# rule path) replaces V34_RULE_CODE for the state dir and the rj_code test; its flow code must be V34_FLOW_CODE.
why=$(cd "${ARM_BASE_CLONE:?}" && [ "$(git rev-parse HEAD)" = "$(git -C "$OLDPWD" rev-parse "${ARM_BASE:?}")" ] \
      && . research/data/v34/v34_code.sh && v34_check) || fail "arm base: $why"
[ "$(git diff --name-only "$ARM_BASE" HEAD | tr '\n' ' ')" = "bdc/emit.py bdc/test_ring_split.py bdc/test_trip_fusion.py " ] \
  || fail "the arm differs from its base outside the split"
git diff --quiet HEAD -- bdc || fail "the arm tree is dirty under bdc/"
grep -q '^RING_SPLIT = os.environ.get("BDC_RING_SPLIT", "1") == "1"' bdc/emit.py || fail "the arm clone does not default the split on"
V34_RULE_CODE=$(research/tools/static/rule_code.sh . | sed -n 's/^rule_code=\([0-9a-f]*\) .*code_dirty=0$/\1/p')
[ -n "$V34_RULE_CODE" ] || fail "arm rule code"
[ "$(v34_flow_code)" = "flow_code=$V34_FLOW_CODE flow_dirty=0" ] || fail "arm flow code is not v34's"
CODE=$(research/tools/static/rule_code.sh . | cut -d' ' -f1,3); FCODE=$(v34_flow_code)
# the form's fixture (set f: cloud/fixtures, as the 21 joined the suite: suitejoin3), its memo cache_v11.tsv
CACHE=research/data/autorw/cache_v11.tsv
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K"
rm -rf "$FXD" && mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
case $F in
  x2) T=""; N=su; TAG="";;
  u4|u8|p8) T=_$F; N=$F; TAG=$F
     FF=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir
     [ -f "$FF" ] || fail "no $F fixture for $K"
     cp "$FF" "$FXD/handshake_transformed.mlir" || fail "$F fixture copy";;
  *) fail "form $F";;
esac
[ -f "$CACHE" ] || fail "no $CACHE"
EM=$(v32_emit "$FXD/handshake_transformed.mlir")
[ "$EM" = "${ARM_EXP:?}" ] || fail "$K $F emits $EM, the arm expects $ARM_EXP (v34: $EXP)"
# flow v33's environment less AUTO_GUARD_E (the v34 corner rule does not read it: rule() warns when it is set) and
# SUITE_CORNERS (P at slowmax / meas on the period vector: the kernel windows below replace it)
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1
unset AUTO_GUARD_E SUITE_CORNERS
XENV="CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1"
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
echo "$RQ task $TASK (row $NROW): kernel $K seed $S set f form $F wave $W arm split13 (BDC_RING_SPLIT default on; v34 emits $EXP; flow v34 refresh at $(git rev-parse --short HEAD 2>/dev/null); $CODE; $FCODE; emits $F:$EM; nextpnr $NP)" > "$OUT/task.txt"
# STATE (resume parts; the suite13t_s5a_v10_2a_r1 pattern): every 5 min the sizer loop's auto/ files (*.txt, *.vh, the
# AUTO_CKPT vertex memo vck_*) go to $SHARED/v34state/<rule code>/<row> (non-empty files, each by rename).  A later task of
# the SAME row under the SAME rule code (a resume part: the same body, the rows that ended without a result line) finds
# them and goes on: AUTO_RESUME (the loop from its last ratchet step), or AUTO_TRIM_ONLY when the loop had finished (the
# shipped route rebuilt from its sizes and seed, checked by sdf md5); the trim records are dropped first (it_I.txt gets
# the untrimmed line back).  A task that ends with a suite result line removes its state.
STD=$SHARED/v34state/$V34_RULE_CODE/$NROW; AD=$RUNS/auto/${N}_${K}_$S
if [ -f "$STD/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$STD"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  mkdir -p "$AD"; cp "$RUNS/state"/vck_* "$AD/" 2>/dev/null
  echo "resumed from SHARED/v34state/$V34_RULE_CODE/$NROW ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$STD"
save() { local f b; for f in "$AD"/*.txt "$AD"/*.vh "$AD"/vck_*; do [ -s "$f" ] || continue; b=${f##*/}
  cp "$f" "$STD/.$b.tmp" 2>/dev/null && mv -f "$STD/.$b.tmp" "$STD/$b"; done; return 0; }
( while sleep 300; do save; done ) & SAVER=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ -n "$TAG" ]; then SUITE_TAG=$TAG research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill "$SAVER" 2>/dev/null; wait "$SAVER" 2>/dev/null
SO=$RUNS/suite/${K}_$S$T; SL=$(tail -1 "$SO/result.txt" 2>/dev/null)
if echo "$SL" | grep -q ' status='; then rm -rf "$STD"; else save; fi   # a result line: the state goes; else it stays for a resume part
mkdir -p "$OUT/auto"
cp "$SO/"*.txt "$OUT/" 2>/dev/null; mv "$OUT/result.txt" "$OUT/suite_result.txt" 2>/dev/null
A=$RUNS/auto/${N}_${K}_$S
cp "$A/"*.txt "$A/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt "$OUT/auto/"vck_*.txt
kv() { echo "$SL" | grep -o " $1=[^ ]*" | head -1 | cut -d= -f2-; }
ST=$(echo "$SL" | grep -o 'status=[^ ]*' | head -1 | cut -d= -f2); ST=${ST:-FLOW-FAILED}
IT=$(kv it); SDF=$(kv sdf); RULE=$(kv rule); SOS=$(kv so_slow); SOF=$(kv so_fast)
RT=${N}_${K}_${S}_$IT; HW=$RUNS/hw/$RT; RD=$RUNS/r/$RT; DN=${K}_bench_gen
FASM=NA; [ -n "$IT" ] && [ -s "$HW/$DN.fasm" ] && FASM=$(md5sum < "$HW/$DN.fasm" | cut -c1-8)
cp "$RUNS/r/${RT}/fid/equiv.txt" "$OUT/" 2>/dev/null
# (b) rj/: the static re-judge of the judged route under this checkout's rule (rejudge_rule.sh: rule() + race_check() + the
# C-element return gate at both corners, no sizing step), from the route's own files and a spec of its sizes and trims
RJ=NA RJR=- RJC=NA CA=0 CB=0 CC=0
if [ -n "$IT" ] && [ -s "$HW/${DN}_routed.json" ] && [ -s "$RD/xray.sdf" ]; then
  mkdir -p "$OUT/rj"; TRF=-
  [ -s "$A/trim_$IT.txt" ] && { cp "$A/trim_$IT.txt" "$OUT/rj/trims.txt"; TRF=$OUT/rj/trims.txt; }
  [ -s "$HW/${DN}_routed.untrimmed.json" ] || { [ "$TRF" = - ] && cp "$HW/${DN}_routed.json" "$HW/${DN}_routed.untrimmed.json"; }
  cp "$A/sizes_$IT.vh" "$OUT/rj/sizes.vh" 2>/dev/null
  printf '# %s s%s %s: the judged route %s (flow v34 refresh, %s row %s)\nK=%s\nSEED=%s\nSIZES=%s\nTRIMS=%s\nMLIR=-\nENV=%s\nINPLACE=1\nSDF=%s\nFASM=%s\n' \
    "$K" "$S" "$F" "$RT" "$RQ" "$NROW" "$K" "$S" "$OUT/rj/sizes.vh" "$TRF" "$XENV" "$SDF" "$FASM" > "$OUT/rj/spec.txt"
  research/tools/static/rejudge_rule.sh "$HW" "$RD" "$OUT/rj/spec.txt" "$OUT/rj" "sdf=$SDF fasm=$FASM" > "$OUT/rj/log.out" 2>&1
  RL=$(cat "$OUT/rj/result.txt" 2>/dev/null)
  RJ=$(echo "$RL" | sed -n 's/^status=\([^ ]*\).*/\1/p'); RJ=${RJ:-RULE-FAILED}
  RJR=$(echo "$RL" | grep -o ' rows=[^ ]*' | cut -d= -f2); RJC=$(echo "$RL" | grep -o ' rule_code=[^ ]*' | cut -d= -f2)
  if [ -s "$OUT/rj/gating.tsv" ]; then
    CA=$(tail -n +2 "$OUT/rj/gating.tsv" | awk -F'\t' '$4 != "unfixable"' | grep -c .)
    CB=$(tail -n +2 "$OUT/rj/gating.tsv" | awk -F'\t' '$4 == "unfixable"' | grep -c .)
  fi
  rm -f "$OUT/rj/"ceret*.tsv
fi
# (c) the kernel window at SLOW_MAX and at the measured band, at bench_sta.py's period (bench_gate.sh), on the judged bits,
# with the suite's vectors, expected values (from the C) and array read-back; GATE_NRUNS as the suite's oracle used it
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' research/tools/suite/suite_one.sh)
V=""; read -r V _ <<< "$(R=$PWD; eval "$CASE"; echo "$V x")"   # R: suite_one's repo root (its case block tests "$R/$V")
NR=$(sed -n 's/^nondegen: GATE_NRUNS [0-9]* -> \([0-9]*\).*/\1/p' "$SO/oracle.note" 2>/dev/null | tail -1)
fv() { sed -n "s/.*\\b$1=\\([^ ]*\\).*/\\1/p" "$2" 2>/dev/null | head -1; }
KWTOK=""
for c in smax meas; do
  KW=NA KS=not-run VD=not-run RZ=NA BP=NA
  if [ -n "$IT" ] && [ -s "$HW/$DN.fasm" ] && [ -s "$SO/exp.txt" ] && [ -n "$V" ]; then
    ( [ -s "$SO/memexp.txt" ] && export GATE_MEMEXP=$SO/memexp.txt
      [ -n "$NR" ] && export GATE_NRUNS=$NR
      GATE_STOP_FIRST=1 GATE_TBATCH=1200000 research/tools/margin/margin_gate.sh "$HW" "$K" "$V" "$SO/exp.txt" "$RUNS/kw_$c" "$c" \
        < /dev/null 2>&1 | tail -1 ) > "$OUT/verdict_$c.txt"
    E=$RUNS/kw_$c/env
    KW=$(fv kwin_call_sum_ps "$E/kwin.txt"); KS=$(fv kwin_status "$E/kwin.txt"); RZ=$(fv kwin_rtz_sum_ps "$E/kwin.txt")
    VD=$(head -1 "$OUT/verdict_$c.txt" | cut -d' ' -f1-2 | tr ' ' _)
    BP=$(find "$RUNS/kw_$c" -name bench_sta.txt -exec grep -h "^BENCHSTA " {} + 2>/dev/null | tail -1 | sed -n "s/.*period_ps=\([0-9]*\).*/\1/p")
    cp "$E/kwin.txt" "$OUT/kwin_$c.txt" 2>/dev/null; cp "$E/kwin.tsv" "$OUT/kwin_$c.tsv" 2>/dev/null
    find "$RUNS/kw_$c" -name bench_sta.txt -exec cp {} "$OUT/bench_sta_$c.txt" \; 2>/dev/null
    rm -rf "$RUNS/kw_$c"
  fi
  KWTOK="$KWTOK kwin_${c}_ps=${KW:-NA} kwin_${c}_status=${KS:-NA} verdict_$c=${VD:-NA} rtz_${c}_ps=${RZ:-NA} bench_p_$c=${BP:-NA}"
done
# (d) area (owner 18:55: kernel-only, delay-line LUTs apart; reported, never gated)
AREA=NA
if [ -n "$IT" ] && [ -s "$HW/${DN}_routed.json" ]; then
  # PYTHONHASHSEED=0: area.py breaks a k/h tie in its label propagation by set order (str hashes), so the same routed
  # JSON gave k_lut 3926 or 3928 (bit_count p8 s1, n7 start-test, 1 seed in 8): fixed seed = one number per route
  PYTHONHASHSEED=0 python3 research/tools/static/area.py --header --side ours --label "${K}_s${S}_$F" "$HW/${DN}_routed.json" > "$OUT/area.tsv" 2> "$OUT/area.err" \
    && AREA=$(python3 - "$OUT/area.tsv" <<'PY'
import sys
L = [l.rstrip("\n").split("\t") for l in open(sys.argv[1]) if l.strip()]
h, r = L[0], L[-1]
K = ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "dline_lut", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_slices", "k_dline_lut", "unattr")
print(",".join("%s:%s" % (k, r[h.index(k)]) for k in K if k in h))
PY
)
fi
# (e) the verdict of the refresh
why=""
[ "$ST" = PASS ] || why="$why,suite:$ST"
[ "$RJ" = CLEAN ] || why="$why,rj:$RJ"
[ "$RJC" = "${V34_RULE_CODE}" ] || why="$why,rj_code:$RJC"
for c in smax meas; do
  case "$KWTOK" in *" verdict_$c=PASS"*) ;; *) why="$why,verdict_$c";; esac
  case "$KWTOK" in *" kwin_${c}_status=ok "*) ;; *) why="$why,kwin_$c";; esac
done
CL=CLEAN; [ -z "$why" ] || CL=NOT-CLEAN
case "$ST" in PASS|NOT-CLEAN|FAIL|CONTROL-FAILED) ;; *) CC=$((CC + 1));; esac
case "$RJ" in CLEAN|NOT-CLEAN) ;; *) CC=$((CC + 1));; esac
case "$SOS $SOF" in *NO-CHECK*) CC=$((CC + 1));; esac
[ "$ST" = PASS ] && for c in smax meas; do case "$KWTOK" in *" verdict_$c=PASS"*) ;; *) CC=$((CC + 1));; esac; done
echo "status=$ST kernel=$K seed=$S form=$F set=f row=$NROW clean=$CL why=$(echo "${why#,}" | grep . || echo -) rj=$RJ rj_rows=${RJR:--} so_slow=${SOS:-NA} so_fast=${SOF:-NA} rule=${RULE:-NA} it=${IT:-NA} classes=a:$CA,b:$CB,c:$CC$KWTOK area=$AREA sdf=${SDF:-NA} fasm=$FASM $CODE rj_code=$RJC $FCODE nextpnr=$NP sizer=rulec:$(grep -l "^rulec in-process round" "$RUNS"/sizer/*/r*/inproc.txt 2>/dev/null | wc -l)/$(ls -d "$RUNS"/sizer/*/r*/ 2>/dev/null | wc -l) v34=1 wall_s=$(( $(date +%s) - T0S )) || suite: $SL" > "$OUT/result.txt"
kill $PP 2>/dev/null; wait $PP 2>/dev/null
# what the route was built from: the lane's head, the netlist's md5 (less line 1)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null)"; done
  c=$SO/compile; [ -f "$c/kernel.v" ] && echo "form $F: kernel.v md5 $(tail -n +2 "$c/kernel.v" | md5sum | cut -c1-8)"
  echo "emits $F:$EM"; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
