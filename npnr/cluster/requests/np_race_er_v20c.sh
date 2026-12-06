#!/bin/bash
#CLUSTER array=1-48 cores=2 mem=32G time=720
# np_race_er_v20c (npnr, FILED 2026-12-06 01:06 UTC): the sizer's race check in every round from 3 (npnr/data/race/race_every_round.patch,
# one line of research/tools/inplace/size_step.sh) as a flow A/B, asked by research (FOR-NPNR 2026-12-05 23:3x).
# Arm: flow v20 = claude/research abcc4c60ad (no rule / sizer / race file changed since v19's 0b57fd3642), fetched into the
# task's checkout (this branch carries flow v14 only), + the patch, applied at task start; nextpnr npnr_a18 8eb763d9512916cd;
# every knob v19u's export line; cores 2, CA_JOBS=2, PNR_TIMEOUT 6 h as v19u. Own state dir state_npre_c.
# Tasks: v19u's 12 counted-loop kernels x seeds 1-4 (task t: kernel KS[(t-1) % 12], seed (t-1) / 12 + 1).
# Control: suite13t_s5a_v19u_1..4, the same (kernel, seed) (v20 = v19 + the predicated form for 9 other kernels, so v20 reproduces
# v19u on these). Pairing check: a sizer run's rounds 1-2 are the same with or without the patch (the race check joins at 3).
# Local (npnr/data/race/README.md, tc/x34 = a18's source, the farm's start sizes): rounds 26 -> 21 over 4 runs (twoloops s1 6->5,
# fold64 s2 7->4, lfsrfind s2 6->5, nest3 s1 7->7), elements within 2, bench clocks the same.
# PREDICTION, written before filing: every task's status as its control (v19u: all PASS rule-clean but twoloops s1, PNR-TIMEOUT);
# sizer rounds -10 to -20 % summed over the 48 tasks, no task more than +1 round; sizer wall -10 to -20 % summed; call latency
# per kernel within +-2 % of v19u's mean over the 4 seeds (sizes differ by an element or two, the bench clock not at all).
# v20b: np_race_er_v20 (00:15) is void. The runner fills build/frontend from THIS branch's cloud/fixtures/frontend before the
# script switches to research's commit, so its tasks built the counted-loop kernels from flow v14's (rolled) fixtures:
# every task's sizer rounds 1-2 differ from v19u's, LUTs and call latency too. v20b refills build/frontend from the
# checked-out commit's fixtures (what the runner does for research's own requests) and records their checksum.
# v20c: v20b's gate stopped all 48 tasks in seconds: its checksums were made on the desktop with a locale sort, the task's
# with a C one. The task's 48 fixture checksums are flow v20's under LC_ALL=C (checked); v20c sorts with LC_ALL=C.
set -uo pipefail
main() {
C=abcc4c60ad90baf7f9036a1dbfe9ee39aacd86b1
cp npnr/data/race/race_every_round.patch "$RUNS/race.patch"
git cat-file -e "$C^{commit}" 2>/dev/null || timeout 600 git fetch -q --depth=1 origin "$C" > /dev/null 2>&1 || timeout 600 git fetch -q origin "$C" > /dev/null 2>&1
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (cannot fetch flow v20 $C)" > "$OUT/result.txt"; exit 0; }
git -c advice.detachedHead=false checkout -q --detach "$C" || { echo "status=FLOW-FAILED (checkout of $C)" > "$OUT/result.txt"; exit 0; }
git apply "$RUNS/race.patch" || { echo "status=FLOW-FAILED (race_every_round.patch does not apply)" > "$OUT/result.txt"; exit 0; }
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || { echo "status=FLOW-FAILED (build/frontend refill)" > "$OUT/result.txt"; exit 0; }
rm -rf research/data/eventgraph/graphs/su_*
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
KS=(brhash countloop fold64 horner iterative_sqrt lfsrfind nest3 nested quadrec twoloops varshift xorshift)
K=${KS[$(( (TASK - 1) % 12 ))]}; S=$(( (TASK - 1) / 12 + 1 ))
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "np_race_er_v20c kernel $K seed $S (flow v20 $(git rev-parse --short HEAD) + race_every_round.patch; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
git diff --stat -- research/tools/inplace >> "$OUT/task.txt"
FXS=$(cd build/frontend/$K && find . -type f | LC_ALL=C sort | xargs md5sum | md5sum | cut -c1-16)
echo "fixtures $K $FXS (cloud/fixtures/frontend/$K at $(git rev-parse --short HEAD))" >> "$OUT/task.txt"
# the same checksum of abcc4c60ad's cloud/fixtures/frontend/<kernel>, made on the desktop (the local runs' fixtures match)
declare -A FX=([brhash]=3993de52ea43894a [countloop]=1f7cb5c104017c45 [fold64]=9b78b58daeabb5d9 [horner]=986bffa3f910baa5 [iterative_sqrt]=918001afc069d955 [lfsrfind]=b4ff5c110074b44e [nest3]=b97ae43daee28b11 [nested]=a2d09ed75f210f3b [quadrec]=cf10e02fbf353fb2 [twoloops]=7eb408f5b0ac96dd [varshift]=23db0d33ca32d9f1 [xorshift]=8264e764f0a7a453)
[ "$FXS" = "${FX[$K]}" ] || { echo "status=FLOW-FAILED (build/frontend/$K is not flow v20's fixture: $FXS)" > "$OUT/result.txt"; exit 0; }
mkdir -p "$OUT/auto"
ST=$SHARED/state_npre_c/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_npre_c/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
kill $BG 2>/dev/null; wait $BG 2>/dev/null
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
it=$(grep -oP 'it=\K[0-9]+' "$OUT/result.txt" 2>/dev/null | head -1)
for c in 0.20 0.31; do
  f=$RUNS/ca/su_${K}_${S}_$it/rule_$c/soak.sdf
  [ -n "$it" ] && [ -f "$f" ] && python3 research/tools/caphold.py "$f" > "$OUT/caphold_$c.txt" 2>&1
done
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
if grep -q "status=" "$OUT/result.txt" 2>/dev/null; then rm -rf "$ST"; else save; fi
exit 0
}
main "$@"
