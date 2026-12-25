#!/bin/bash
#CLUSTER array=1-13 cores=16 mem=64G time=600
# np_s11a (npnr; DRAFT, NOT FILED): open work 11(a), the flags-only synthesis A/B (npnr/PROGRAM.md 11, owner 12-23 18:40;
# research/PROGRAM.md open work 11).  Spec: research/data/synth11/{HANDOFF.md, PREDICTION.md} (origin/claude/research
# 9859dca1bb5, and in the tree this request runs).  Three arms of the SAME tools: base (BD_SYNTH_ARM unset: the shipped
# yosys text), A1 abc9 (BD_SYNTH_ARM=abc9: synth_xilinx -abc9's own map_luts, abc9 -W 300, the xc7 box / LUT delay
# model), A2 depth (BD_SYNTH_ARM=depth: the default ABC LUT script + one `if -g` SOP-balancing pass); exact yosys text in
# HANDOFF.md section 1.  Judged as the v34 refresh judges a route (research/data/v34/v34_build.sh, every gate), plus the
# SDF annotation gate (GATE_ANNOTATE=1 on every bench_gate.sh run: ANNOTATE_DONE, 0 SDF warnings) PREDICTION.md asks.
#
# THE TREE (the same in every task and arm): research's v34.1c pins 7c175acc381 (code ea5c9fd7c4c + pins: rule_code
# f21ecea3e632, flow_code c8694ee0c33b; checked by v34_check before anything is applied), then
#   1. research/data/synth11/synth_arm.patch from that tree (md5 217d839b149fd1c24fadf77b308ad6b1: the BD_SYNTH_ARM knob
#      in cells/hw/build_bench.sh; unset = the same yosys text),
#   2. npnr/data/s11t/sdf_unescape_all.patch then npnr/data/s11t/kwin_start.patch of THIS branch (S11T_APPLY; both
#      required: the judge fixes HANDOFF 3.1 -- the files beyond xray_delay.py / fasm2net.py, which the pins already fix --
#      and 3.2).  Any other npnr/data/s11t/*.patch is listed and NOT applied (a synth_arm.patch there must be research's
#      bytes).
#   3. npnr/data/s11ab/lane2_synth_json.patch (md5 34b7d378027abdb5d896fb9c91e844cc, required): research/tools/fifteen/
#      lane2.sh also copies the route's synth JSON into HW, beside the routed JSON, where kwin_start.patch's
#      start_by_flop looks for it.  The v34 lanes copy only the routed JSON, so without it the monitor falls back to the
#      $0\req_core D net, which abc9 does not name: kwin no-monitor on every A1 row (desktop smoke, abc9 + both s11t
#      patches: kwin_smax_status=no-monitor(no-KWIN-line), status=FAIL).
#   4. npnr/data/s11ab/runt_busy_flop.patch (md5 6710c9af7e3b6c39f904b49526647647, required): cells/gls/ps/gen_runt_mon.py (the runt monitor
#      on every suite draw, GATE_RUNTS) finds bench_busy by its flop where abc9 drops the net name: the D LUT keeps yosys'
#      name ...bridge_i.$0\bench_busy[0:0], the flop is the one SLICE_FFX it drives; the named net, where it exists, is
#      used as before (base / depth unchanged).  Without it every A1 suite draw dies in build_ps.sh (set -e, no output:
#      draw "none", draws=0/2, status=FAIL; desktop smoke), the same class as HANDOFF 3.2.
#   A patch missing, not applying or not of its md5: every row FLOW-FAILED at once, nothing built.
# applied with `git apply --index` and committed locally (fixed author, date and message, so every task makes the same
# commit: s11_head= on every row).  The two codes move (build_bench.sh is in v34's flow paths; cells/gls in rule_code's
# and the flow's), so they are re-pinned in research/data/v34/v34_code.sh (in neither path list) from the patched tree in
# the task itself; npnr/data/s11ab/PINS.txt, when this branch has it ("rule_code=X flow_code=Y", from
# scratch/s11ab/pin_s11.sh on the filing commit's patches), must match them, else FLOW-FAILED.  v34_check must then pass
# on the patched tree (fingerprints, codes, code_dirty=0, flow_dirty=0).  Lanes (lane2.sh) check out HEAD, so they build
# the patched files.
# nextpnr: npnr m14 ($SHARED/npnr/tc/$NPV, NPV / NPW / NPLIT at the top of main(): SET NPW AND NPLIT AT FILING; a
# placeholder left = every row FLOW-FAILED).  m14 = m13 + the C++ un-escape + its REV (the research files its in-process
# round hashes) at ea5c9fd7c4c + both s11t patches: sdf_unescape_all.patch moves three of them (tighten.py, corner_sdf.py,
# arb_fork.py), which m13 refuses (every round falls back, loudly, to research's Python step).  v34_build.sh's v34_tc
# names $SHARED/npnr/tc/m13 and m13's sha: the request changes those two (sed) in the patched tree before the commit,
# so the edit is in the flow code.  Each row: s11_rev34= (the hashed files the patches move against the pins) and
# sizer=rulec:N/M (N < M: rounds fell back).
#
# SAMPLE (PREDICTION.md, chosen there before any run): 16 kernels by kind, ONE form each, identical in every arm: the v34
# refresh's pick where it differs from the table's (research/data/v34/picks_at_wave2.tsv: varshift u4, xorshift u8,
# fold64 u4, horner u8, countloop u8 -- the x4 form is not in v34; crcu8: the refresh picked NONE, so the table's u4),
# else the table's (bit_count p8, collatz64 p8, branchloop p8, lfsrfind x2, xbingcd x2, binary_search x2, memsum x2,
# gather x2, if_loop_1 x2, digitdiv x2).  Seeds 1-4.  64 (kernel, seed) x 3 arms = 192 rows = tasks_v34.txt lines at
# 7c175acc381 (row=, as the refresh numbers them).  The control is the base arm of THIS request (the codes differ from
# the refresh's, so the refresh's own rows are not the control: PREDICTION "Otherwise a base arm is run").
#
# PACKING (afpga 12-24: pack 8-16 rows a task, cores = the body's real threads): a task holds 5 (kernel, seed) triplets =
# 15 rows (task 1: 12), the three arms of a route on one node.  Rows run P=8 at a time, each in its own worktree of the
# local commit, RUNS, OUT, TMPDIR and process session, longest first (LPT over m13 farm walls of the same (kernel, form,
# seed): v34c1 / v34c2, scratch/s11ab/mk_pack.py).  cores=16: the v34 body uses 2.05 threads (mean CPU / wall over 60
# m13 rows at cores=2; median 1.82), 8 x 2.  mem=64G: 8 rows (v34's own budget 16G a row, 32G for x8 at one row; the
# start-tests' maxrss 2.1 GB on bit_count p8; peak row RSS is measured into s11_rss_mb=).  COMPILE_SLOTS=3 (iverilog
# compiles, the cluster node's note in compile_slot.sh).  Predicted makespan 1.9-3.0 h a task at the farm's 2-core
# speeds (mk_pack.py); time 600 = ~3 x the longest task, under 720.  Each row has its own limit (3 x its estimate, at
# least 60 min, at most what the task has left - 10 min); a row past it is stopped (its whole session) and left for a
# resume part (status=TIMEOUT), and a row that cannot finish in what is left is not started (status=NOT-STARTED).
# RERUNS: a task stopped and started again (the runner reruns killed / out-of-memory tasks) restores the rows already
# finished from $SHARED/npnr/s11/s11a/<head>/done/ (their scrubbed result files) and resumes the others from v34_build's
# own sizer state, kept per arm: SHARED=$SHARED/npnr/s11/s11a/<head>/<arm> (npnr/tc/m13 linked into it), so the three arms'
# states of one row never meet, nor research's $SHARED/v34state.  A resume part = this file under a new name with the
# array of the tasks that came back with TIMEOUT / NOT-STARTED rows (same S11_STATE).  The campaign's last request
# deletes $SHARED/npnr/s11/s11a once the results are on claude/cluster.
#
# PER ROW: $OUT/<arm>_r<row>/ = v34_build.sh's files (result.txt, task.txt, phases.txt, verdict_*, kwin_*, equiv.txt,
# area.tsv, signoff.txt, ctl.txt, ... ; rj/ result + gating + spec; auto/ sizes_final.vh + log.txt) + synth_stat.txt (the
# judged lane's last yosys stat) + body_tail.txt.  result.txt is v34_build.sh's ONE line with, before " || suite:",
#   s11_arm= s11_head= s11_patches= s11t= s11_rev34= (m13-hashed files moved) s11_armlog=<builds that logged this arm>/<builds> s11_synth=<the
#   arm's yosys text seen in synth.log: base|abc9|depth|?> s11_luts=lut:N,lut6_2:N,muxf7:N,muxf8:N,carry4:N (yosys stat, whole design)
#   annot_smax= annot_meas=<DONE|MISSING>/<SDF warning lines> s11_rss_mb= s11_threads= s11_tl_s=
# and the task's $OUT/task_s11.txt: the tree, the codes, every row's line.  Everything left in $OUT is scrubbed (no farm
# path, user or node name: $OUT / $RUNS / $SHARED / $TC / $XRAY_DB / ~ / <node>).  ~60 KB a row, ~1 MB a task.
#
# PREDICTION (PREDICTION.md, research's, stamped 2026-12-23T20:03:01Z + addendum 20:14:11Z; npnr's own per arm in
# scratch/s11ab/PREDICT.txt): r = arm / base per (kernel, form) over CLEAN seeds.  A1: geomean r 0.98 (0.94-1.01)
# (addendum; the first stamp's 0.96 (0.92-1.00) is the upper-confidence case); kernel LUTs 0.92 (0.85-0.98).  A2: geomean
# r 1.01 (0.98-1.05); kernel LUTs 1.08 (1.02-1.20).
# DECISION RULE (PREDICTION.md, unchanged): ADOPT an arm iff geomean r <= 0.97 AND no kind's geomean > 1.02 AND no (kernel,
# form) mean above the control's slowest seed by > 3 % AND CLEAN count >= control's - 2 (of 64) AND every route
# EQUIVALENT, ANNOTATE_DONE with 0 SDF warnings, kwin_status=ok, controls ok AND kernel LUTs <= 1.15x unless r <= 0.95.
# REJECT iff geomean r >= 1.00, or a kind > 1.02 with geomean > 0.97.  INCONCLUSIVE 0.97-1.00: 4 more seeds on the close
# (kernel, form)s.  A (kernel, form) with < 3 CLEAN seeds in either arm is not judged.  A new NOT-CLEAN class on arm rows
# only is a FINDING, fixed in the tool, never steered around.
# COLLECT: python3 npnr/data/s11ab/collect_s11.py results/np_np_s11a [results/<resume part> ...] (the kernel-only table
# per arm, every gate re-derived fail-closed as collect_v34.py does, then the decision rule).
# FILE ORDER: after npnr/data/s11t/{sdf_unescape_all,kwin_start}.patch and npnr/data/s11ab/{lane2_synth_json,
# runt_busy_flop}.patch are committed (and, recommended, npnr/data/s11ab/PINS.txt from pin_s11.sh with m14's sha), with NPW / NPLIT set below.
# DESKTOP SMOKE (scratch/s11ab/README.md): this file's body on the desktop with tc/m13 (S11_NPV=m13; m13 falls back to
# the Python step by hash on the patched tree, as expected), crcu8 u4 s1: base / depth without patches; abc9 with both
# s11t patches (kwin no-monitor: hence patch 3); base / depth / abc9 with all three patches.
main() {
RQ=np_s11a
set -uo pipefail
C=7c175acc38159ec798f165e134e1529e29ce4038       # research v34.1c LANDED (pins), on code ea5c9fd7c4c
V34_RC0=f21ecea3e632; V34_FC0=c8694ee0c33b       # its codes (v34_code.sh at C)
SYP=research/data/synth11/synth_arm.patch; SYMD5=217d839b149fd1c24fadf77b308ad6b1
S11T_APPLY="sdf_unescape_all.patch kwin_start.patch"   # applied in this order, each required
# lane2.sh copies the route's synth JSON beside its routed JSON, where kwin_start.patch's start_by_flop looks for it (the
# v34 lanes copy only the routed JSON to HW: without this, A1's monitor has no start net on every row; desktop smoke)
# cells/gls/ps/gen_runt_mon.py finds bench_busy's flop by its next-state LUT where abc9 drops the net's name (desktop
# smoke: every A1 suite draw died in build_ps.sh, "no placed driver for bridge_i.bench_busy", bench_gate silent: draws=0/2)
NPA="lane2_synth_json.patch:34b7d378027abdb5d896fb9c91e844cc runt_busy_flop.patch:6710c9af7e3b6c39f904b49526647647"   # npnr/data/s11ab/, in order, required
# ---- THE TOOLCHAIN (set NPW and NPLIT at filing, from m14's build; a placeholder left = every row FLOW-FAILED) ----
NPV=m14                                          # $SHARED/npnr/tc/$NPV
NPW="aea5366f9f929858"                            # its nextpnr-xilinx's sha256, first 16 hex
NPLIT="npnr-m13 is the build for ea5c9fd7c4c"                            # a literal in m14's nextpnr that m13's lacks (grep -aF)
[ -n "${S11_NPV:-}" ] && { NPV=$S11_NPV; NPW=$S11_NPW; NPLIT=$S11_NPLIT; }   # a desktop smoke run only (tc/m13 there)
P=${S11_P:-8}                                    # rows at a time
S11T_REQUIRE=${S11T_REQUIRE:-1}                  # 0 only for a desktop smoke run: its rows say s11t=absent
STATE=${S11_STATE:-s11a}
TLIM=${S11_TLIM_S:-36000}                        # = #CLUSTER time (600 min)
T0=$(date +%s); R=$(pwd); TC0=${TC:-/nonexistent-tc}
I=$RUNS/s11in; rm -rf "$I"; mkdir -p "$I/s11t" "$RUNS/s11"
for x in git setsid ps pkill flock awk sha256sum md5sum; do command -v $x > /dev/null || { echo "task $TASK: no $x on this node" > "$OUT/task_s11.txt"; exit 1; }; done
HN=$(hostname 2>/dev/null || echo); UN=$(id -un 2>/dev/null || echo)
scrub() {   # results come back on a public branch: no farm path, user or node name
  local a=(-e "s|$OUT|\$OUT|g" -e "s|$RUNS|\$RUNS|g" -e "s|$SHARED|\$SHARED|g" -e "s|$R/||g" -e "s|$R|.|g" -e "s|$TC0|\$TC|g"
           -e "s|${S11_TMPROOT:-/tmp}/s11\.[A-Za-z0-9]*|\$TMP|g")
  [ -n "${XRAY_DB:-}" ] && a+=(-e "s|$XRAY_DB|\$XRAY_DB|g")
  [ -n "${HOME:-}" ] && [ "$HOME" != / ] && a+=(-e "s|$HOME|~|g")
  [ ${#HN} -ge 3 ] && a+=(-e "s|$HN|<node>|g")
  [ ${#UN} -ge 5 ] && a+=(-e "s|$UN|<user>|g")
  find "${1:-$OUT}" -type f -print0 2>/dev/null | xargs -0 -r sed -i "${a[@]}"
}
trap 'scrub "$OUT"' EXIT
# ---- inputs from THIS branch, before the checkout moves to research's tree
cp npnr/data/s11t/*.patch "$I/s11t/" 2>/dev/null
[ -s npnr/data/s11ab/PINS.txt ] && cp npnr/data/s11ab/PINS.txt "$I/PINS.txt"
mkdir -p "$I/npa"; for x in $NPA; do [ -s "npnr/data/s11ab/${x%%:*}" ] && cp "npnr/data/s11ab/${x%%:*}" "$I/npa/"; done
if [ -n "${S11_PACK:-}" ]; then cp "$S11_PACK" "$I/pack.tsv"; else pack > "$I/pack.tsv"; fi
mapfile -t MY < <(awk -v t="$TASK" '!/^#/ && $1 == t' "$I/pack.tsv")
[ ${#MY[@]} -gt 0 ] || { echo "task $TASK: no rows in the pack" > "$OUT/task_s11.txt"; exit 0; }
fail_all() {
  local l a n k f s e
  for l in "${MY[@]}"; do read -r _ a n k f s e <<< "$l"; mkdir -p "$OUT/${a}_r$n"
    echo "status=FLOW-FAILED (s11: $1) kernel=$k seed=$s form=$f set=f row=$n s11_arm=$a v34=1" > "$OUT/${a}_r$n/result.txt"; done
  echo "task $TASK FLOW-FAILED: $1" >> "$OUT/task_s11.txt"; exit 0
}
case "$NPW$NPLIT" in *"<"*) fail_all "the toolchain is not set: NPW='$NPW' NPLIT='$NPLIT' (np_s11a.sh's toolchain lines, at filing)";; esac
S11T=applied; S11L=""
for p in $S11T_APPLY; do
  if [ -s "$I/s11t/$p" ]; then S11L="$S11L $p"
  elif [ "$S11T_REQUIRE" = 1 ]; then fail_all "npnr/data/s11t/$p is missing (HANDOFF 3.1 / 3.2: no arm is judged without the judge fixes)"
  else S11T=absent; fi
done
[ -z "$S11L" ] && S11T=absent
NPL=""
for x in $NPA; do p=${x%%:*}
  if [ -s "$I/npa/$p" ]; then [ "$(md5sum < "$I/npa/$p" | cut -c1-32)" = "${x#*:}" ] || fail_all "npnr/data/s11ab/$p is not md5 ${x#*:}"; NPL="$NPL $p"
  elif [ "$S11T_REQUIRE" = 1 ]; then fail_all "npnr/data/s11ab/$p is missing (an abc9 judge fix: kwin start / runt monitor)"; fi
done
# any other npnr/data/s11t/*.patch is NOT applied (e.g. a nextpnr patch); synth_arm.patch there must be research's own bytes
for x in "$I"/s11t/*.patch; do [ -e "$x" ] || continue; b=${x##*/}
  case " $S11T_APPLY " in *" $b "*) continue;; esac
  if [ "$b" = synth_arm.patch ]; then [ "$(md5sum < "$x" | cut -c1-32)" = "$SYMD5" ] || fail_all "npnr/data/s11t/synth_arm.patch is not research's (md5 $SYMD5)"; fi
  echo "npnr/data/s11t/$b: not applied (not in S11T_APPLY)" >> "$RUNS/s11/skipped.txt"
done
# ---- research's tree at the v34.1c pins, checked as the refresh checks it, before anything is applied
git cat-file -e "$C^{commit}" 2>/dev/null || timeout 600 git fetch -q --depth=1 origin "$C" > /dev/null 2>&1 || timeout 600 git fetch -q origin "$C" > /dev/null 2>&1
git cat-file -e "$C^{commit}" 2>/dev/null || fail_all "cannot fetch research $C"
git -c advice.detachedHead=false checkout -q --detach "$C" || fail_all "checkout of $C"
[ -z "$(git status --porcelain -uno)" ] || fail_all "the checkout of $C has local changes"
. research/data/v34/v34_code.sh
[ "$V34_RULE_CODE $V34_FLOW_CODE" = "$V34_RC0 $V34_FC0" ] || fail_all "v34_code.sh at $C pins $V34_RULE_CODE/$V34_FLOW_CODE"
why=$(v34_check) || fail_all "not v34.1c at $C: $why"
# ---- the arms' tree: synth_arm.patch + the s11t patches, committed locally (deterministic), codes re-pinned
[ "$(md5sum < "$SYP" | cut -c1-32)" = "$SYMD5" ] || fail_all "$SYP is not md5 $SYMD5"
git apply --index --check "$SYP" 2> "$RUNS/s11/apply.err" && git apply --index "$SYP" || fail_all "synth_arm.patch does not apply at $C"
PL="synth_arm:$(md5sum < "$SYP" | cut -c1-12)"
for p in $S11L; do
  git apply --index --check "$I/s11t/$p" 2> "$RUNS/s11/apply.err" && git apply --index "$I/s11t/$p" \
    || fail_all "npnr/data/s11t/$p does not apply on $C + synth_arm.patch: $(head -1 "$RUNS/s11/apply.err")"
  PL="$PL,${p%.patch}:$(md5sum < "$I/s11t/$p" | cut -c1-12)"
done
for p in $NPL; do
  git apply --index --check "$I/npa/$p" 2> "$RUNS/s11/apply.err" && git apply --index "$I/npa/$p" \
    || fail_all "npnr/data/s11ab/$p does not apply: $(head -1 "$RUNS/s11/apply.err")"
  PL="$PL,${p%.patch}:$(md5sum < "$I/npa/$p" | cut -c1-12)"
done
# v34_build.sh's v34_tc takes $SHARED/npnr/tc/m13 and its sha; the arms run $NPV: the same function with those two
# changed (sed; nothing else), so this edit is part of the commit and of the flow code (a no-op for m13)
sed -i -e 's#local NT=$SHARED/npnr/tc/m13 B#local NT=$SHARED/npnr/tc/'"$NPV"' B#' -e 's#= 9bddef0ae9102339 \]#= '"$NPW"' ]#' \
       -e 's#npnr m13 is not 9bddef0ae9102339#npnr '"$NPV"' is not '"$NPW"'#' research/data/v34/v34_build.sh
grep -qF 'local NT=$SHARED/npnr/tc/'"$NPV"' B' research/data/v34/v34_build.sh && grep -qF '= '"$NPW"' ]' research/data/v34/v34_build.sh \
  || fail_all "v34_build.sh's v34_tc did not take $NPV / $NPW"
git add research/data/v34/v34_build.sh
[ "$NPV" = m13 ] || PL="$PL,v34_tc:$NPV"
[ "$S11T" = applied ] || PL="$PL,s11t-absent"
[ "$S11T" = applied ] && [ "$(echo $S11L | wc -w)" != "$(echo $S11T_APPLY | wc -w)" ] && S11T=partial
RC=$(research/tools/static/rule_code.sh . | sed -n 's/^rule_code=\([0-9a-f]*\) .*/\1/p')
FC=$(v34_flow_code | sed -n 's/^flow_code=\([0-9a-f]*\) .*/\1/p')
[ -n "$RC" ] && [ -n "$FC" ] || fail_all "no codes for the patched tree"
[ -s "$I/PINS.txt" ] && { grep -qx "rule_code=$RC flow_code=$FC" "$I/PINS.txt" || fail_all "patched codes rule_code=$RC flow_code=$FC are not npnr/data/s11ab/PINS.txt's: $(head -1 "$I/PINS.txt")"; }
sed -i "s/^V34_RULE_CODE=[0-9a-f]*/V34_RULE_CODE=$RC/; s/^V34_FLOW_CODE=[0-9a-f]*/V34_FLOW_CODE=$FC/" research/data/v34/v34_code.sh
git add research/data/v34/v34_code.sh
GIT_AUTHOR_DATE=2026-12-25T00:00:00+0000 GIT_COMMITTER_DATE=2026-12-25T00:00:00+0000 git -c user.name=np_s11a \
  -c user.email=np_s11a -c commit.gpgsign=false commit -q --no-verify \
  -m "np_s11a arms tree: research $C + $PL; v34_code.sh re-pinned rule_code=$RC flow_code=$FC" || fail_all "local commit"
H=$(git rev-parse HEAD); H12=${H:0:12}
[ -z "$(git status --porcelain -uno)" ] || fail_all "the patched tree is not clean after its commit"
. research/data/v34/v34_code.sh
why=$(v34_check) || fail_all "the patched tree fails v34_check: $why"
[ "$FC" != "$V34_FC0" ] || fail_all "flow_code did not move: synth_arm.patch not in the flow paths?"
REVF="research/tools/inplace/size_step.sh research/tools/inplace/size_io.py research/tools/corner_audit.py research/tools/corner_sdf.py
 research/tools/ca_fast.py research/tools/auto/merge_rules.py cells/verify/tighten.py cells/verify/skew.py cells/verify/_walkc.c
 cells/verify/arb_fork.py cells/gls/fid/xray_delay.py research/tools/station_row.py research/tools/signoff_size.py
 research/tools/signoff_audit.py research/tools/signoff_joindip.py research/tools/signoff_netsplit.py research/tools/auto/auto_size.sh"
# shellcheck disable=SC2086
MOV=$(git diff --name-only "$C" HEAD -- $REVF | tr '\n' ',' | sed 's/,$//'); REVST=same; [ -n "$MOV" ] && REVST="moved:$MOV"
NT=$SHARED/npnr/tc/$NPV
[ "$(sha256sum < "$NT/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)" = "$NPW" ] || fail_all "\$SHARED/npnr/tc/$NPV's nextpnr is not $NPW"
grep -aqF -- "$NPLIT" "$NT/openxc7/bin/nextpnr-xilinx" || fail_all "\$SHARED/npnr/tc/$NPV's nextpnr lacks the literal '$NPLIT'"
SB=$SHARED/npnr/s11/$STATE/$H12
for a in base abc9 depth; do
  mkdir -p "$SB/$a/npnr/tc" "$SB/done"; [ -e "$SB/$a/npnr/tc/$NPV" ] || ln -s "$NT" "$SB/$a/npnr/tc/$NPV" 2> /dev/null
  [ -x "$SB/$a/npnr/tc/$NPV/openxc7/bin/nextpnr-xilinx" ] || fail_all "cannot link $NPV into the $a arm's SHARED"
done
{ echo "np_s11a task $TASK: research $C + $PL -> local commit $H"
  echo "codes: rule_code=$RC flow_code=$FC (v34.1c: $V34_RC0 / $V34_FC0); s11t=$S11T; m13 REV34 files: $REVST"
  echo "rows: ${#MY[@]}, $P at a time; time limit ${TLIM}s; start $(date -u +%FT%TZ)"; cat "$RUNS/s11/skipped.txt" 2> /dev/null; } > "$OUT/task_s11.txt"
# ---- one row: v34_build.sh unchanged, in its own worktree of HEAD, with the arm's knob
row() {   # row ARM N KERNEL FORM SEED EST_S
  local a=$1 n=$2 k=$3 f=$4 s=$5 e=$6 id=${1}_r$2
  local O=$OUT/$id W=$RUNS/s11/w$2$1 RO=$RUNS/s11/$id DC=$SB/done/$id TL LEFT TD AE pid peak=0 m to=0 t0
  if [ -s "$DC/result.txt" ] && grep -q ' s11_arm=' "$DC/result.txt"; then
    rm -rf "$O"; cp -r "$DC" "$O"; echo "restored from the done cache at $(date -u +%FT%TZ)" > "$O/s11_restored.txt"; return 0; fi
  rm -rf "$RO" "$O"; mkdir -p "$RO/runs" "$RO/out" "$O"
  ( flock 9; git worktree add -q --detach "$W" "$H" ) 9> "$RUNS/s11/.wt.lock" > "$RO/wt.log" 2>&1 \
    || { echo "status=FLOW-FAILED (s11: worktree: $(tail -1 "$RO/wt.log")) kernel=$k seed=$s form=$f set=f row=$n s11_arm=$a v34=1" > "$O/result.txt"; return 0; }
  mkdir -p "$W/build"; cp -r "$W/cloud/fixtures/frontend" "$W/build/frontend"   # as the farm fills build/frontend
  TL=$(( e * 3 )); [ $TL -lt 3600 ] && TL=3600
  LEFT=$(( TLIM - ($(date +%s) - T0) - 600 )); [ $TL -gt $LEFT ] && TL=$LEFT
  TD=$(mktemp -d "${S11_TMPROOT:-/tmp}/s11.XXXXXX")
  AE=(); [ "$a" = base ] || AE=(BD_SYNTH_ARM="$a")
  t0=$(date +%s)
  ( cd "$W" && exec setsid env -u BD_SYNTH_ARM "${AE[@]}" RUNS="$RO/runs" OUT="$RO/out" SHARED="$SB/$a" TASK=1 ROWS="$n" \
      RQ="${RQ}_$a" JOBS=2 TMPDIR="$TD" GATE_ANNOTATE=1 COMPILE_SLOTS="${S11_COMPILE_SLOTS:-3}" PYTHONDONTWRITEBYTECODE=1 \
      bash research/data/v34/v34_build.sh ) > "$RO/body.log" 2>&1 < /dev/null &
  pid=$!   # = the row's session id (a background subshell of a script is no group leader: setsid needs no fork)
  while kill -0 "$pid" 2> /dev/null; do
    m=$(ps -o rss= -s "$pid" 2> /dev/null | awk '{s += $1} END {print s + 0}'); [ "$m" -gt "$peak" ] && peak=$m
    if [ $(( $(date +%s) - t0 )) -ge "$TL" ]; then to=1; pkill -TERM -s "$pid"; sleep 30; pkill -KILL -s "$pid"; break; fi
    sleep 10
  done
  wait "$pid" 2> /dev/null; pkill -KILL -s "$pid" 2> /dev/null
  local RS=$RO/out/result.txt X na nb syn luts an sm th
  if [ -s "$RS" ] && grep -q ' v34=1' "$RS"; then
    nb=$(ls "$RO"/runs/hw/*/build.log 2> /dev/null | wc -l)
    na=$(grep -l "^build_bench.sh: BD_SYNTH_ARM=$a (an A/B arm" "$RO"/runs/hw/*/build.log 2> /dev/null | wc -l)
    [ "$a" = base ] && na=$(grep -l "BD_SYNTH_ARM=" "$RO"/runs/hw/*/build.log 2> /dev/null | wc -l)
    X=$(ls -t "$RO"/runs/wt/*/cells/build/hw/*/synth.log 2> /dev/null | head -1)
    syn="?"; luts=NA
    if [ -n "$X" ]; then
      if grep -q 'abc9 -W 300' "$X"; then syn=abc9; elif grep -q 'if,-g' "$X"; then syn=depth
      elif grep -q 'abc -luts 2:2,3,6:5,10,20' "$X"; then syn=base; fi
      # yosys's last stat: the "design hierarchy" totals (count including submodules), else the one module's counts
      awk '/Printing statistics/ {delete c; h = 0} /=== design hierarchy ===/ {delete c; h = 1}
           {for (i = 1; i < NF; i++) if ($i ~ /^[0-9]+$/ && $(i+1) ~ /^(LUT[1-6]|LUT6_2|MUXF[78]|CARRY4)$/) c[$(i+1)] = $i}
           END {for (t in c) print t, c[t]}' "$X" | sort > "$RO/stat.txt"
      luts=$(awk '$1 ~ /^LUT[1-6]$/ {l += $2} $1 == "LUT6_2" {l2 = $2} $1 == "MUXF7" {m7 = $2} $1 == "MUXF8" {m8 = $2} $1 == "CARRY4" {c = $2}
                  END {printf "lut:%d,lut6_2:%d,muxf7:%d,muxf8:%d,carry4:%d", l, l2, m7, m8, c}' "$RO/stat.txt")
      { echo "# $id: the judged lane's last yosys run ($(basename "$(dirname "$X")")), arm text seen: $syn; totals: $luts"
        awk '/Printing statistics/ {n = NR} {L[NR] = $0} END {for (i = n; i <= NR; i++) if (L[i] ~ /===|cells|LUT|MUXF|CARRY|DSP48|RAMB/) print L[i]}' "$X" | tail -400
      } > "$O/synth_stat.txt" 2> /dev/null
    fi
    an=""; for c in smax meas; do
      sm=$(grep -o 'annotate [A-Z]* sdf-warn/err [0-9]*' "$RO/out/verdict_$c.txt" 2> /dev/null | tail -1 | awk '{print $2 "/" $4}')
      an="$an annot_$c=${sm:-NA}"; done
    th=$(awk '/^total/ {w = $2; c = $4} /^unseen_cpu_s/ {u = $2} END {if (w > 0) printf "%.2f", (c + u) / w; else print "NA"}' "$RO/out/phases.txt" 2> /dev/null)
    sed -i "1s#\( || suite:\|\$\)# s11_arm=$a s11_head=$H12 s11_patches=$PL s11t=$S11T s11_rev34=$REVST s11_armlog=$na/$nb s11_synth=$syn s11_luts=$luts$an s11_rss_mb=$(( peak / 1024 )) s11_threads=${th:-NA} s11_tl_s=$TL\1#" "$RS"
  elif [ "$to" = 1 ]; then
    echo "status=TIMEOUT (s11: the row's limit ${TL}s; its sizer state stays in the arm's SHARED for a resume part) kernel=$k seed=$s form=$f set=f row=$n s11_arm=$a s11_head=$H12 s11_rss_mb=$(( peak / 1024 )) v34=1" > "$RS"
  else
    echo "status=FLOW-FAILED (s11: v34_build.sh left no result line: $(tail -1 "$RO/body.log" | tr -s ' ' | cut -c1-160)) kernel=$k seed=$s form=$f set=f row=$n s11_arm=$a s11_head=$H12 v34=1" > "$RS"
  fi
  for X in "$RO/out"/*; do [ -f "$X" ] && cp "$X" "$O/"; done
  mkdir -p "$O/rj" "$O/auto"
  for X in result.txt gating.tsv spec.txt log.out; do [ -f "$RO/out/rj/$X" ] && cp "$RO/out/rj/$X" "$O/rj/"; done
  for X in sizes_final.vh log.txt result.txt; do [ -f "$RO/out/auto/$X" ] && cp "$RO/out/auto/$X" "$O/auto/"; done
  tail -60 "$RO/body.log" > "$O/body_tail.txt"
  find "$O" -type f -size +900k -print0 | while IFS= read -r -d '' X; do tail -c 800000 "$X" > "$X.t" && mv "$X.t" "$X" && echo "(truncated to its last 800 kB)" >> "$X"; done
  scrub "$O"
  if grep -q ' s11_arm=' "$O/result.txt" 2> /dev/null && ! grep -qE '^status=(TIMEOUT|FLOW-FAILED \(s11)' "$O/result.txt"; then
    rm -rf "$DC.part.$$"; cp -r "$O" "$DC.part.$$" && rm -rf "$DC" && mv "$DC.part.$$" "$DC"; fi
  if [ "${S11_KEEP_RUNS:-0}" != 1 ]; then   # S11_KEEP_RUNS=1: a desktop debug run keeps the row's trees (never on the farm)
  for X in "$RO"/runs/wt/*/; do [ -e "${X}.git" ] && git -C "$R" worktree remove --force "${X%/}" > /dev/null 2>&1; done
  git -C "$R" worktree remove --force "$W" > /dev/null 2>&1
  rm -rf "$RO" "$TD" "$W"; fi
  echo "$id $(( $(date +%s) - t0 ))s: $(cut -d' ' -f1-8 "$O/result.txt")" >> "$OUT/task_s11.txt"
}
for l in "${MY[@]}"; do
  read -r _ a n k f s e <<< "$l"
  while [ "$(jobs -rp | wc -l)" -ge "$P" ]; do wait -n; done
  if [ $(( $(date +%s) - T0 + e * 3 / 2 )) -gt $(( TLIM - 900 )) ] && [ ! -s "$SB/done/${a}_r$n/result.txt" ]; then
    mkdir -p "$OUT/${a}_r$n"
    echo "status=NOT-STARTED (s11: 1.5 x its estimate ${e}s does not fit in what the task has left; a resume part runs it) kernel=$k seed=$s form=$f set=f row=$n s11_arm=$a s11_head=$H12 v34=1" > "$OUT/${a}_r$n/result.txt"
    continue
  fi
  row "$a" "$n" "$k" "$f" "$s" "$e" &
done
wait
echo "end $(date -u +%FT%TZ), $(( $(date +%s) - T0 )) s" >> "$OUT/task_s11.txt"
for l in "${MY[@]}"; do read -r _ a n _ <<< "$l"; head -1 "$OUT/${a}_r$n/result.txt" 2> /dev/null; done >> "$OUT/task_s11.txt"
exit 0
}
pack() {   # task arm row kernel form seed est_s (scratch/s11ab/mk_pack.py; rows of a task longest first)
cat <<'PACK_EOF'
# task arm row kernel form seed est_s
1 base 235 horner u8 2 10952
1 abc9 235 horner u8 2 10952
1 depth 235 horner u8 2 10952
1 base 387 crcu8 u4 2 620
1 abc9 387 crcu8 u4 2 620
1 depth 387 crcu8 u4 2 620
1 base 388 crcu8 u4 3 620
1 abc9 388 crcu8 u4 3 620
1 depth 388 crcu8 u4 3 620
1 base 389 crcu8 u4 4 620
1 abc9 389 crcu8 u4 4 620
1 depth 389 crcu8 u4 4 620
2 base 211 countloop u8 2 10676
2 abc9 211 countloop u8 2 10676
2 depth 211 countloop u8 2 10676
2 base 184 branchloop p8 3 1273
2 abc9 184 branchloop p8 3 1273
2 depth 184 branchloop p8 3 1273
2 base 373 bit_count p8 4 1088
2 abc9 373 bit_count p8 4 1088
2 depth 373 bit_count p8 4 1088
2 base 185 branchloop p8 4 999
2 abc9 185 branchloop p8 4 999
2 depth 185 branchloop p8 4 999
2 base 76 crcu8 u4 1 620
2 abc9 76 crcu8 u4 1 620
2 depth 76 crcu8 u4 1 620
3 base 22 horner u8 1 9864
3 abc9 22 horner u8 1 9864
3 depth 22 horner u8 1 9864
3 base 24 if_loop_1 x2 1 1479
3 abc9 24 if_loop_1 x2 1 1479
3 depth 24 if_loop_1 x2 1 1479
3 base 72 bit_count p8 1 1407
3 abc9 72 bit_count p8 1 1407
3 depth 72 bit_count p8 1 1407
3 base 130 memsum x2 4 1349
3 abc9 130 memsum x2 4 1349
3 depth 130 memsum x2 4 1349
3 base 268 lfsrfind x2 3 1286
3 abc9 268 lfsrfind x2 3 1286
3 depth 268 lfsrfind x2 3 1286
4 base 11 digitdiv x2 1 8738
4 abc9 11 digitdiv x2 1 8738
4 depth 11 digitdiv x2 1 8738
4 base 237 horner u8 4 8342
4 abc9 237 horner u8 4 8342
4 depth 237 horner u8 4 8342
4 base 35 lfsrfind x2 1 1554
4 abc9 35 lfsrfind x2 1 1554
4 depth 35 lfsrfind x2 1 1554
4 base 372 bit_count p8 3 1501
4 abc9 372 bit_count p8 3 1501
4 depth 372 bit_count p8 3 1501
4 base 3 branchloop p8 1 1499
4 abc9 3 branchloop p8 1 1499
4 depth 3 branchloop p8 1 1499
5 base 92 digitdiv x2 2 8513
5 abc9 92 digitdiv x2 2 8513
5 depth 92 digitdiv x2 2 8513
5 base 236 horner u8 3 8221
5 abc9 236 horner u8 3 8221
5 depth 236 horner u8 3 8221
5 base 7 collatz64 p8 1 1669
5 abc9 7 collatz64 p8 1 1669
5 depth 7 collatz64 p8 1 1669
5 base 269 lfsrfind x2 4 1650
5 abc9 269 lfsrfind x2 4 1650
5 depth 269 lfsrfind x2 4 1650
5 base 1 binary_search x2 1 1603
5 abc9 1 binary_search x2 1 1603
5 depth 1 binary_search x2 1 1603
6 base 19 gather x2 1 7685
6 abc9 19 gather x2 1 7685
6 depth 19 gather x2 1 7685
6 base 212 countloop u8 3 5313
6 abc9 212 countloop u8 3 5313
6 depth 212 countloop u8 3 5313
6 base 55 varshift u4 1 3892
6 abc9 55 varshift u4 1 3892
6 depth 55 varshift u4 1 3892
6 base 39 memsum x2 1 1910
6 abc9 39 memsum x2 1 1910
6 depth 39 memsum x2 1 1910
6 base 267 lfsrfind x2 2 1574
6 abc9 267 lfsrfind x2 2 1574
6 depth 267 lfsrfind x2 2 1574
7 base 316 varshift u4 3 7519
7 abc9 316 varshift u4 3 7519
7 depth 316 varshift u4 3 7519
7 base 213 countloop u8 4 4493
7 abc9 213 countloop u8 4 4493
7 depth 213 countloop u8 4 4493
7 base 375 xbingcd x2 2 2134
7 abc9 375 xbingcd x2 2 2134
7 depth 375 xbingcd x2 2 2134
7 base 91 binary_search x2 4 2124
7 abc9 91 binary_search x2 4 2124
7 depth 91 binary_search x2 4 2124
7 base 201 collatz64 p8 4 2061
7 abc9 201 collatz64 p8 4 2061
7 depth 201 collatz64 p8 4 2061
8 base 221 fold64 u4 4 7459
8 abc9 221 fold64 u4 4 7459
8 depth 221 fold64 u4 4 7459
8 base 107 gather x2 2 4363
8 abc9 107 gather x2 2 4363
8 depth 107 gather x2 2 4363
8 base 10 countloop u8 1 3459
8 abc9 10 countloop u8 1 3459
8 depth 10 countloop u8 1 3459
8 base 183 branchloop p8 2 2176
8 abc9 183 branchloop p8 2 2176
8 depth 183 branchloop p8 2 2176
8 base 371 bit_count p8 2 1689
8 abc9 371 bit_count p8 2 1689
8 depth 371 bit_count p8 2 1689
9 base 317 varshift u4 4 7385
9 abc9 317 varshift u4 4 7385
9 depth 317 varshift u4 4 7385
9 base 108 gather x2 3 4511
9 abc9 108 gather x2 3 4511
9 depth 108 gather x2 3 4511
9 base 113 if_loop_1 x2 2 2299
9 abc9 113 if_loop_1 x2 2 2299
9 depth 113 if_loop_1 x2 2 2299
9 base 199 collatz64 p8 2 2198
9 abc9 199 collatz64 p8 2 2198
9 depth 199 collatz64 p8 2 2198
9 base 341 xorshift u8 4 1558
9 abc9 341 xorshift u8 4 1558
9 depth 341 xorshift u8 4 1558
10 base 219 fold64 u4 2 7233
10 abc9 219 fold64 u4 2 7233
10 depth 219 fold64 u4 2 7233
10 base 115 if_loop_1 x2 4 4815
10 abc9 115 if_loop_1 x2 4 4815
10 depth 115 if_loop_1 x2 4 4815
10 base 377 xbingcd x2 4 2334
10 abc9 377 xbingcd x2 4 2334
10 depth 377 xbingcd x2 4 2334
10 base 200 collatz64 p8 3 2316
10 abc9 200 collatz64 p8 3 2316
10 depth 200 collatz64 p8 3 2316
10 base 340 xorshift u8 3 1176
10 abc9 340 xorshift u8 3 1176
10 depth 340 xorshift u8 3 1176
11 base 109 gather x2 4 6989
11 abc9 109 gather x2 4 6989
11 depth 109 gather x2 4 6989
11 base 220 fold64 u4 3 5897
11 abc9 220 fold64 u4 3 5897
11 depth 220 fold64 u4 3 5897
11 base 114 if_loop_1 x2 3 2899
11 abc9 114 if_loop_1 x2 3 2899
11 depth 114 if_loop_1 x2 3 2899
11 base 90 binary_search x2 3 1929
11 abc9 90 binary_search x2 3 1929
11 depth 90 binary_search x2 3 1929
11 base 63 xorshift u8 1 1118
11 abc9 63 xorshift u8 1 1118
11 depth 63 xorshift u8 1 1118
12 base 93 digitdiv x2 3 6912
12 abc9 93 digitdiv x2 3 6912
12 depth 93 digitdiv x2 3 6912
12 base 315 varshift u4 2 6069
12 abc9 315 varshift u4 2 6069
12 depth 315 varshift u4 2 6069
12 base 73 xbingcd x2 1 2985
12 abc9 73 xbingcd x2 1 2985
12 depth 73 xbingcd x2 1 2985
12 base 89 binary_search x2 2 1721
12 abc9 89 binary_search x2 2 1721
12 depth 89 binary_search x2 2 1721
12 base 339 xorshift u8 2 1002
12 abc9 339 xorshift u8 2 1002
12 depth 339 xorshift u8 2 1002
13 base 94 digitdiv x2 4 6313
13 abc9 94 digitdiv x2 4 6313
13 depth 94 digitdiv x2 4 6313
13 base 17 fold64 u4 1 6259
13 abc9 17 fold64 u4 1 6259
13 depth 17 fold64 u4 1 6259
13 base 129 memsum x2 3 3004
13 abc9 129 memsum x2 3 3004
13 depth 129 memsum x2 3 3004
13 base 376 xbingcd x2 3 1713
13 abc9 376 xbingcd x2 3 1713
13 depth 376 xbingcd x2 3 1713
13 base 128 memsum x2 2 1680
13 abc9 128 memsum x2 2 1680
13 depth 128 memsum x2 2 1680
PACK_EOF
}
main "$@"
