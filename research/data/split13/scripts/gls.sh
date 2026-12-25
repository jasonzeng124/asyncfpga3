#!/bin/bash
# gls.sh RUN K S MODE -- routed GLS of a finished run's shipped route (its HWDIR, the suite's vectors / expected values
# from the C / final arrays / runs per batch), research/tools/eventgraph/bench_gate.sh with GATE_ANNOTATE=1 (ANNOTATE_DONE,
# SDF warnings counted), CPUs 18-20.  MODE: max (SLOW_MAX) | min (FAST_MIN) | neg:B (every arc at SLOW_MAX, the moved
# region's matched-delay chain LUTs (umuli0 / the moved multiply's udly) at band B: fast_min + B*(slow_max - fast_min)) |
# scale:F (SLOW_MAX, the same chain's arcs times F, gen.py's GLS_SCALE_INST: a line shortened to F of its delay) |
# dscale:F (SLOW_MAX, the moved region's datapath cells -- umuli0's DSP48s, carries, LUTs, not its line or join -- times F).
set -uo pipefail
RUN=$1 K=$2 S=$3 MODE=$4
X=/tmp/bot/tmp/sp13x/$RUN; C=$X/c; RUNS=$X/runs
L=$(grep -h "^CLEAN it=\|^NOT CLEAN it=" $RUNS/auto/su_${K}_$S/result.txt | tail -1 | grep -o 'it=[0-9]*' | cut -d= -f2)
[ -n "$L" ] || L=$(sed -n 's/.* it=\([0-9]*\) .*/\1/p' $X/out/result.txt | head -1)
HW=$RUNS/hw/su_${K}_${S}_$L; SO=$RUNS/suite/${K}_$S
V=kernels/$K/vec.hex; [ -f $C/$V ] || V=research/data/suite/vec/$K.hex
NR=$(sed -n 's/^nondegen: GATE_NRUNS [0-9]* -> \([0-9]*\).*/\1/p' "$SO/oracle.note" 2>/dev/null | tail -1)
W=/tmp/bot/tmp/sp13x/gls_${RUN}_${REG:+${REG}_}${MODE/:/_}; rm -rf $W; mkdir -p $W
cd $C || exit 1
export TMPDIR=/tmp/bot/tmp/sp13_t GATE_ANNOTATE=1 GATE_TBATCH=1200000 ${NR:+GATE_NRUNS=$NR}
[ -s "$SO/memexp.txt" ] && export GATE_MEMEXP=$SO/memexp.txt
case $MODE in
  max|min) COL=$MODE;;
  neg:*) B=${MODE#neg:}; COL=env
         python3 research/tools/band_inst_list.py "$HW/${K}_bench_gen_routed.json" 'udut\.'"${REG:-umuli0}"'\.udly\.chain\.g\[\d+\]\.u$' "$B" $W/moved.band > $W/band.log 2>&1 || exit 1
         export GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0 GLS_SDF_BAND_INST=@$W/moved.band
         unset GLS_SCATTER GLS_SCATTER_REGION;;
  scale:*) F=${MODE#scale:}; COL=max   # SLOW_MAX, the moved chain's LUT arcs (and the wires into them) times F: a shorter line
         python3 research/tools/band_inst_list.py "$HW/${K}_bench_gen_routed.json" 'udut\.'"${REG:-umuli0}"'\.udly\.chain\.g\[\d+\]\.u$' 1 $W/moved.band > $W/band.log 2>&1 || exit 1
         export GLS_SCALE_INST=$(awk '!/^#/ {printf "%s%s:'"$F"'", (n++ ? "," : ""), $1}' $W/moved.band)
         unset GLS_SCATTER GLS_SCATTER_REGION;;
  dscale:*) F=${MODE#dscale:}; COL=max  # SLOW_MAX, the moved region's DATAPATH (umuli0's cells but its line and join: DSP48s,
         # carries, LUTs) times F: the product late against its request, line as routed
         python3 research/tools/band_inst_list.py "$HW/${K}_bench_gen_routed.json" 'udut\.'"${REG:-umuli0}"'\.(?!udly\.|ujoin\.)' 1 $W/moved.band > $W/band.log 2>&1 || exit 1
         export GLS_SCALE_INST=$(awk '!/^#/ {printf "%s%s:'"$F"'", (n++ ? "," : ""), $1}' $W/moved.band)
         unset GLS_SCATTER GLS_SCATTER_REGION;;
esac
echo "gls $RUN $K s$S it=$L mode=$MODE hw=$HW nruns=${NR:-2} memexp=${GATE_MEMEXP:-none} start $(date -u +%FT%TZ)" > $W/info.txt
taskset -c 18-20 research/tools/eventgraph/bench_gate.sh "$HW" "${K}_bench_gen" "$W/w" "$V" "$SO/exp.txt" "$COL" > $W/verdict.txt 2>&1
echo "rc $? end $(date -u +%FT%TZ)" >> $W/info.txt
tail -1 $W/verdict.txt
