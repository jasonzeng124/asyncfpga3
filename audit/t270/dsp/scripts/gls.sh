#!/bin/bash
# gls.sh TAG WT K REC NAME SDF B CH [CELLS] -- one GLS of a rebuilt route (bq_TAG) as the flow's m50 draw runs it
# (bench_gate.sh, decoded bits, 2 runs per call, the C oracle incl. arrays), but at FIXED bands and no scatter:
# LUT / wire band B, delay chains CH, CARRY4 / F7 / RAMB / FF from bench_gate_m50.sh's formulas at B with the strata
# midpoints (no jitter), unless CELLS (GLS_SDF_BAND_CELL text) is given. SDF = the xray SDF to judge (copied in as the
# route's). REC = the farm record dir (exp.txt, memexp.txt).
set -u
TAG=$1; WT=$2; K=$3; REC=$4; NAME=$5; SDF=$6; B=$7; CH=$8; CELLS=${9:-}
O=/tmp/bot/t270/dsp/gls_$TAG/$NAME; BQ=/tmp/bot/t270/dsp/bq_$TAG; HW=$(ls -d $BQ/hw/bq_${K}_*); D=${K}_bench_gen
rm -rf $O; mkdir -p $O; cp $SDF $O/xray.sdf
if [ -z "$CELLS" ]; then CELLS=$(python3 - $B <<'PY'
import sys
xr = float(sys.argv[1])
s36 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)
yc = (s36 * (0.30 + 0.365 * 0.70) - 0.30) / 0.70; yf = (s36 * (0.296 + 0.32 * 0.704) - 0.296) / 0.704
s50 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2285)
c = lambda y0, rho: max(0.0, (s50 * (rho + y0 * (1 - rho)) - rho) / (1 - rho))
print("CARRY4=%.4f,SELMUX2_1=%.4f,SLICE_FFX=%.4f,RAMB18E1_RAMB18E1=%.4f" % (yc, yf, c(0.41, 102 / 322.), c(0.30, 585 / 2454.)))
PY
); fi
V=research/data/suite/vec/$K.hex; [ -f $WT/kernels/$K/vec.hex ] && V=kernels/$K/vec.hex; V=${VEC:-$V}
cd $WT
python3 research/tools/band_inst_list.py "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' $CH $O/chains.band > /dev/null
echo "$NAME: band $B chains $CH cells $CELLS sdf $SDF ($(md5sum < $SDF | cut -c1-8))" > $O/setup.txt
export TC=$SHARED/research_tc/npnr_a18 GATE_RUNTS=1 TMPDIR=/tmp/bot/t270/dsp/tmp_gls; [ -f $REC/memexp.txt ] && export GATE_MEMEXP=$REC/memexp.txt
mkdir -p $TMPDIR
export GLS_SDF_FIELD=band GLS_SDF_BAND=$B GLS_SDF_BAND_CELL=$CELLS GLS_SDF_BAND_INST=@$O/chains.band
timeout 7200 research/tools/eventgraph/bench_gate.sh "$HW" "$D" "$O" "$WT/$V" "$REC/exp.txt" env > $O/gate.txt 2>&1
echo "$NAME :: $(tail -n 1 $O/gate.txt)" | tee -a $O/setup.txt
grep -h '^BENCHRES\|^BENCHMEM ' $O/env/run.log 2>/dev/null | sed 's/sig=[0-9a-f]* //' | cut -c1-260 > $O/benchres.txt
rm -f $O/env/*.vvp $O/env/netlist*.v $O/env/dump.vcd 2>/dev/null
