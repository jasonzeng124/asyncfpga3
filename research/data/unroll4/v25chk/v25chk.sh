#!/bin/bash
#CLUSTER array=1-2 cores=2 mem=16G time=720
# v25chk (LOCAL check, not a farm request): flow v25's per-kernel step research/tools/suite/suite_x4.sh end to end at HEAD,
# flow v24's environment (suite13t_s5a_v24u4r's body with suite_x4.sh in place of suite_one.sh and the flow's own x2 fixture).
# Pass conditions, written before the run (2026-12-08):
#   TASK 1 countloop s5: the x2 run reproduces v24u4r task 25's route (sdf ffc218c2, 3624 ns), oshare >= 0.5, the x4 run
#     reproduces v24u4r task 1's route (sdf 6a953394, 2370 ns), result line form=x4.
#   TASK 2 varshift s5: the x2 run reproduces v24u4r task 45's route, oshare about 0.15-0.17, form=x2, no x4 run.
KS=(countloop varshift)
SS=(5 5)
RQ=v25chk
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name (header)
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v19 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py && grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (not flow v24's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (build/frontend/$K is not the flow's x2 fixture)" > "$OUT/result.txt"; exit 0; }
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24 (no effect on these scalar kernels)
echo "$RQ kernel $K seed $S (flow v25 candidate: suite_x4.sh at $(git rev-parse --short HEAD); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto" "$OUT/u4/auto"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
cp "$RUNS/suite/${K}_${S}_u4/"*.txt "$OUT/u4/" 2>/dev/null
cp "$RUNS/auto/u4_${K}_$S/"*.txt "$RUNS/auto/u4_${K}_$S/"*.vh "$OUT/u4/auto/" 2>/dev/null
rm -f "$OUT"/auto/{place,stk,rck,dck}_*.txt "$OUT"/u4/auto/{place,stk,rck,dck}_*.txt
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
exit 0
