#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=16G time=720
# np_ab_a20b (npnr, 12-21): part b of the a20 farm A/B -- tasks 25-48 of 48 (seeds 3-4): flow v29 (research
# c42537904d) with nextpnr a20 ($SHARED/npnr/tc/a20, np_build_a20: 5a88e16fa83e80b8, the desktop's proof route sdf c592c074).
# The body is npnr/data/a20/ab_body.draft with the sha filled, inside main() (the task checks out another commit).
# PREDICTION: npnr/data/a20/README.md "PREDICTION" (written 12-20 20:21 UTC, before the build). Control: v29's comp rows.
# np_ab_a20 body (npnr): flow v29 (research c42537904d, as declared 12-14) with nextpnr a20 in place of a18, on 12 loop
# kernels x 4 seeds; task T (1-48) = OFF + array index: K = KS[(T - 1) % 12], S = (T - 1) / 12 + 1.
# Control: flow v29's composition rows, the same (kernel, seed): research/data/tripfuse/comp_ab_rows.tsv (comp_lat,
# comp_form; a18 8eb763d9512916cd). The step is v29's: suite_x4.sh K S 4 4 (x2, then x4 when it passes and is faster).
# The env line is the composition's (x4all_a's export line, its four knobs now code at c42537904d) + BDC_STORE_LOOPTOKEN_MC=1.
# Fixtures: build/frontend refilled from the checked-out commit's cloud/fixtures (the runner fills it from claude/npnr),
main() {
OFF=24
set -uo pipefail
C=c42537904d237255a6e03afd64cf94df8ca641a3
git cat-file -e "$C^{commit}" 2>/dev/null || timeout 600 git fetch -q --depth=1 origin "$C" > /dev/null 2>&1 || timeout 600 git fetch -q origin "$C" > /dev/null 2>&1
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (cannot fetch flow v29 $C)" > "$OUT/result.txt"; exit 0; }
git -c advice.detachedHead=false checkout -q --detach "$C" || { echo "status=FLOW-FAILED (checkout of $C)" > "$OUT/result.txt"; exit 0; }
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || { echo "status=FLOW-FAILED (build/frontend refill)" > "$OUT/result.txt"; exit 0; }
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_*
NT=$SHARED/npnr/tc/a20
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/npnr/tc/a20)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "5a88e16fa83e80b8" ] || { echo "status=FLOW-FAILED (tc/a20 is not 5a88e16fa83e80b8)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on a20)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
T=$(( TASK + OFF ))
KS=(collatz collatz64 countloop fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift)
K=${KS[$(( (T - 1) % 12 ))]}; S=$(( (T - 1) / 12 + 1 ))
declare -A FX=([collatz]=58110f2acd46da6c [collatz64]=e3db4f57d41a2f1f [countloop]=1f7cb5c104017c45 [fold64]=9b78b58daeabb5d9 [horner]=986bffa3f910baa5 [iterative_division]=7830a89e164d2a88 [lfsrfind]=b4ff5c110074b44e [quadrec]=cf10e02fbf353fb2 [sqrtsub]=7208849b862f1f18 [twoloops]=7eb408f5b0ac96dd [varshift]=23db0d33ca32d9f1 [xorshift]=8264e764f0a7a453)
FXS=$(cd build/frontend/$K && find . -type f | LC_ALL=C sort | xargs md5sum | md5sum | cut -c1-16)
[ "$FXS" = "${FX[$K]}" ] || { echo "status=FLOW-FAILED (build/frontend/$K is not flow v29's fixture: $FXS)" > "$OUT/result.txt"; exit 0; }
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1
echo "np_ab_a20 task $T kernel $K seed $S (flow v29 $(git rev-parse --short HEAD); fixtures $FXS; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
for TG in "" _u4; do
  N=su; D=$OUT; [ -n "$TG" ] && { N=u4; D=$OUT/u4; }
  [ -d "$RUNS/suite/${K}_$S$TG" ] || continue
  mkdir -p "$D/auto"
  cp "$RUNS/suite/${K}_$S$TG/"*.txt "$D/" 2>/dev/null
  cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$D/auto/" 2>/dev/null
  rm -f "$D/auto/"place_*.txt "$D/auto/"stk_*.txt "$D/auto/"rck_*.txt "$D/auto/"dck_*.txt
  cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$D/" 2>/dev/null
done
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
}
main "$@"
