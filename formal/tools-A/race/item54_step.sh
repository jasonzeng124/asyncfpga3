#!/bin/bash
# board item 54, one step: UCMPI2 = $1 elements. research's margin_step.sh (from rs14: trim_lines / board_rebuild
# unchanged since) on my rebuild of item 49's route (sdf 2a5c5247, trimmed fasm 90341a4b), then formal's decode +
# screen (racescreen.sh), the measured band (bandscreen.sh), and the weakest steer's Lean margin at kappa 1/20 and 0.
set -u
L=$1; A=/tmp/a-work; I=$A/i54/s$L; mkdir -p $I
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} RS=$A/rs14 DRAW_DOUT=23000 BQ_LANE=i54_$L
BASE=$A/out_v14_1a/collatz_s1
( cd $A/rs14 && bash research/tools/margin/margin_step.sh research/data/suite/board/v14p/collatz.spec $BASE/bq BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $I/ms ) > $I/step.txt 2>&1
H=$I/ms/hw/bq_collatz_1; W=$I/hw; mkdir -p $W/gen
cp $H/collatz_bench_gen.bit $H/collatz_bench_gen.fasm $H/collatz_bench_gen.sdf $H/collatz_bench_gen_routed.json $W/
cp $BASE/hw/collatz_bench_gen.json $W/; cp $BASE/hw/gen/*.v $W/gen/
bash /tmp/bot/repo/formal/tools-B/auto/racescreen.sh collatz $W $I/rs > $I/rs.log 2>&1
M=$I/rs/j/w/m
if [ -f $M/net.json ]; then (unset XRAY_DB; NAME=s$L bash /tmp/bot/repo/formal/tools-A/race/bandscreen.sh $M $I/bs > $I/bs.log 2>&1); fi
for k in 1/20 0/20; do
  python3 /tmp/bot/repo/formal/tools-A/race/lean_steerrace.py $I/bs/band/m 'ucond_br7\.u\$LUT5' --out $I/steer_$(echo $k | tr / _).lean --ns X --kappa $k --slices 4 > $I/lean_$(echo $k | tr / _).log 2>&1
done
echo "UCMPI2=$L | $(tail -1 $I/step.txt | cut -c1-150) | $(grep -o 'draws.*' $I/rs/racescreen.txt 2>/dev/null | head -1 | cut -c1-60) | band: $(grep -o 'measured band (band_1129b): steers [^ ]*' $I/bs.log | head -1) | ucond_br7 Lean k1/20: $(grep -o 'min margin [-+0-9]* ps\|NOT EMITTED.*' $I/lean_1_20.log | head -1) k0: $(grep -o 'min margin [-+0-9]* ps\|NOT EMITTED.*' $I/lean_0_20.log | head -1)" > $I/row.txt
