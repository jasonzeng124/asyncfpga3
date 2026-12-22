#!/bin/bash
# draw-2 windows (the generator helper's vvp VCDs in /tmp/bot/speed/gen/ref/dump/d2*): 0-3.1 us cut3; 6.90-6.93 us cut3 at
# META 0 and META_SEED 7 (flip-flop metastability draws); 9.40-9.42 us full vectors (the storm). CVC compiled once.
set -u
T=/tmp/bot/speed/cvc/tw/trace; S=/tmp/bot/speed/cvc/scripts; G=/tmp/bot/repo/cells/gls; CV=$SHARED/research_tc/cvc_940440a4/cvc64
X=/tmp/bot/speed/gen/ref; DD=$X/dump; export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo
while kill -0 $(cat $T/pid) 2>/dev/null; do sleep 10; done
cd $T; echo "d2 start $(date -u +%T)" >> status
mkdir -p d2 && python3 -I $S/cvc_prep.py $G /tmp/bot/speed/cvc/tw/q_d2/env/netlist_split.v d2 > d2/prep.log
cp $DD/zz_dump2.v d2/
cd d2 && /usr/bin/time -v -o compile.time $CV +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID +define+CVC_NO_SDF +incdir+$T/d2+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v zz_dump2.v > compile.log 2>&1
one() {  # one NAME VEC FROM TO EXTRA
  /usr/bin/time -v -o run_$1.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$2 +TBATCH=36384 +TEND=2000000000 +DUMP_FROM=$3 +DUMP_TO=$4 $5 > run_$1.log 2>&1
  mv dump2.vcd dump_$1.vcd
  python3 -I $S/vcdcmp.py $DD/d2$1/dump2.vcd dump_$1.vcd $4 > ../d2$1.cmp 2>&1
  [ "$(tail -c 0 ../d2$1.cmp; grep -c IDENTICAL ../d2$1.cmp)" -ge 1 ] && rm -f dump_$1.vcd
  echo "d2$1 done $(date -u +%T)" >> ../status
}
one a $X/cut3.hex 0 3100000 ""
one m $X/cut3.hex 6900000 6930000 ""
one m7 $X/cut3.hex 6900000 6930000 "+META_SEED=7"
one s /tmp/bot/speed/cvc/inputs/vec.hex 9400000 9420000 ""
rm -f cvcsim; echo "d2 all done $(date -u +%T)" >> ../status
