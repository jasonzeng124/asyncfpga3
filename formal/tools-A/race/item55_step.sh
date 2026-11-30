#!/bin/bash
# board item 55, one step: collatz64 s1 v10 (item 44's route), UCMPI2 = $1 elements. As item54_step.sh, with audit
# T221's lesson: UCMPI2's fork feeds three steers (ucond_br5 / br6 / br7, each joined with a second token), so every one
# of them (both LUT halves) gets the screen's bound and a Lean emit at kappa 1/20 and 0.
#   research's margin_step.sh (rs14: margin_step / trim_lines byte-identical with research head ef9f87f200) on my rebuild
#   of item 44's route (sdf de88e329, trimmed fasm 9b93469d = item 55's judged bits), then formal's decode + screen +
#   draws (racescreen.sh), the measured band (bandscreen.sh), and lean_steerrace.py per steer half.
set -u
L=$1; A=/tmp/a-work; I=$A/i55/s$L; mkdir -p $I
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} RS=$A/rs14 DRAW_DOUT=23000 BQ_LANE=i55_$L
BASE=$A/i44/collatz64
( cd $A/rs14 && bash research/tools/margin/margin_step.sh research/data/suite/board/suite_v10/collatz64.spec $BASE/bq BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $I/ms ) > $I/step.txt 2>&1
H=$I/ms/hw/bq_collatz64_1; W=$I/hw; mkdir -p $W/gen
cp $H/collatz64_bench_gen.bit $H/collatz64_bench_gen.fasm $H/collatz64_bench_gen.sdf $H/collatz64_bench_gen_routed.json $W/
cp $BASE/bq/hw/bq_collatz64_1/collatz64_bench_gen.json $W/; cp $BASE/bq/hw/bq_collatz64_1/gen/*.v $W/gen/
bash /tmp/bot/repo/formal/tools-B/auto/racescreen.sh collatz64 $W $I/rs > $I/rs.log 2>&1
M=$I/rs/j/w/m
if [ -f $M/net.json ]; then (unset XRAY_DB; NAME=s$L bash /tmp/bot/repo/formal/tools-A/race/bandscreen.sh $M $I/bs > $I/bs.log 2>&1); fi
for b in 5 6 7; do for h in 5 6; do for k in 1/20 0/20; do
  kk=$(echo $k | tr / _)
  python3 /tmp/bot/repo/formal/tools-A/race/lean_steerrace.py $I/bs/band/m "ucond_br$b\.u\\\$LUT$h" --out $I/br${b}_l${h}_$kk.lean --ns X --kappa $k --slices 4 > $I/lean_br${b}_l${h}_$kk.log 2>&1
done; done; done
{
  echo "UCMPI2=$L | $(tail -1 $I/step.txt | cut -c1-170)"
  echo "  draws: $(grep -o 'draws.*' $I/rs/racescreen.txt 2>/dev/null | head -1 | cut -c1-80) | band: $(grep -o 'measured band (band_1129b): steers [^|]*' $I/bs.log | head -1)"
  for b in 5 6 7; do for h in 5 6; do
    s=$(grep "^ucond_br$b.u\$LUT$h " $I/bs/band/steersafe.txt 2>/dev/null | grep -o 'slack [-+0-9]* / [-+0-9]* ps (kappa_lo [-0-9.]*)' | head -1)
    echo "  br$b L$h screen: ${s:-none} | Lean k1/20: $(grep -o 'min margin [-+0-9]* ps\|NOT EMITTED.*' $I/lean_br${b}_l${h}_1_20.log | head -1) k0: $(grep -o 'min margin [-+0-9]* ps\|NOT EMITTED.*' $I/lean_br${b}_l${h}_0_20.log | head -1)"
  done; done
} > $I/row.txt
