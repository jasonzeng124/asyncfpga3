#!/bin/bash
# build_draw_k.sh TAG SPEC DRAWS -- build_draw.sh for any kernel (K from SPEC; vectors / oracle as suite_one.sh picks
# them for K). Rebuild SPEC's route (board_rebuild_nc.sh: board_rebuild.sh, sdf reported not checked
# when SPEC names 00000000), then bench_gate_m50.sh draws (GATE_RUNTS=1, as suite_one.sh's DRAW_MODEL=m50 draw()), the
# draw 10403 also with GATE_ANNOTATE=1; then a start-up VCD run of draw 10403 (gen_xdump.py hook, 0..XDUMP_PS).
set -uo pipefail
TAG=$1; SPEC=$2; DRAWS=$3
WD=$SHARED/helpers/idxreset; R=$WD/wt
export TMPDIR=/tmp/bot/tmp/idxreset TC=$SHARED/research_tc/npnr_a18
export BQ_RUNS=/tmp/bot/tmp/idxreset/runs_$TAG BQ_LANE=idx$TAG BQ_FASM_REPORT=1 RUNS=/tmp/bot/tmp/idxreset/runs_$TAG
O=$WD/out_$TAG; mkdir -p "$O"
K=$(sed -n "s/^K=//p" "$SPEC"); S=$(sed -n "s/^SEED=//p" "$SPEC"); D=${K}_bench_gen; N=bq_${K}_$S; H=$BQ_RUNS/hw/$N
echo "$(date -u +%FT%TZ) start $TAG $SPEC head $(git -C $R rev-parse --short HEAD)" >> "$O/log.txt"
TC=$TC BD_TOOLCHAIN_LOG=/dev/null "$R/cells/verify/toolchain.sh" > "$O/toolchain.txt" 2>&1 || { echo "toolchain FAILED" >> "$O/log.txt"; exit 1; }
echo "toolchain ok nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> "$O/log.txt"
"$R/research/tools/suite/board_rebuild_nc.sh" "$SPEC" > "$O/rebuild.txt" 2>&1; rc=$?; echo "rebuild rc=$rc $(tail -1 "$O/rebuild.txt")" >> "$O/log.txt"
[ "$rc" = 0 ] || { echo "rebuild FAILED: no draws" >> "$O/log.txt"; exit 1; }
[ -f "$H/$D.bit" ] || { echo "no bit" >> "$O/log.txt"; exit 1; }
cp "$H/${D}_routed.json" "$H/$D.sdf" "$O/" 2>/dev/null; cp "$BQ_RUNS/$N.build.txt" "$O/build.txt" 2>/dev/null
grep -h "sized in place\|SIZER\|round" "$BQ_RUNS"/hw/$N/build.log 2>/dev/null | tail -3 >> "$O/log.txt"
case $K in   # research/tools/suite/suite_one.sh's choice
  collatz) V=$R/research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  ipow) V=$R/research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  *) V=$R/kernels/$K/vec.hex; [ -f "$V" ] || V=$R/research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
( cd "$R" && $OR < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" || { echo "oracle FAILED" >> "$O/log.txt"; exit 1; }
for k in $DRAWS; do
  W=$BQ_RUNS/g/d$k; rm -rf "$W"; mkdir -p "$W"
  A=0; [ "$k" = "${ANN_DRAW:-10403}" ] && A=1
  g=$(GATE_ANNOTATE=$A GATE_RUNTS=1 "$R/research/tools/corner/bench_gate_m50.sh" "$H" "$D" "$W" "$V" "$O/exp.txt" "$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$W/draw_$k.txt" 2>/dev/null) $(grep -o 'model m50 .*' "$W/draw_$k.txt" 2>/dev/null) :: ${g:-none}" | tee -a "$O/draws.txt" >> "$O/log.txt"
  grep '^BENCHRES' "$W"/env/run.log 2>/dev/null | sed 's/sig=[0-9a-f]* //' > "$O/benchres_$k.txt"
  cp "$W"/env/runts.txt "$O/runts_$k.txt" 2>/dev/null; cp "$W"/env/annotate.log "$O/annotate_$k.log" 2>/dev/null
done
# start-up trace: draw 10403 again with a VCD of tb_ps.dut's nets from 0 to XDUMP_PS, then $finish
W=$BQ_RUNS/g/x${XDRAW:-10403}; rm -rf "$W"; mkdir -p "$W"
XDUMP_PS=${XDUMP_PS:-3300000} PS_MON_GEN=$R/research/data/unroll8/xtrace/gen_xdump.py GATE_RUNTS=1 \
  "$R/research/tools/corner/bench_gate_m50.sh" "$H" "$D" "$W" "$V" "$O/exp.txt" "${XDRAW:-10403}" > "$O/xdump_run.txt" 2>&1
echo "xdump rc=$? $(ls -la $W/env/xdump.vcd 2>/dev/null | awk '{print $5}')" >> "$O/log.txt"
echo "$(date -u +%FT%TZ) done $TAG" >> "$O/log.txt"
