#!/bin/bash
# net traces under CVC on the generator helper's two vvp dump windows (gen = vvp there, its README):
#  horner s2 x8 ship 27-32 us (zz_dump2.v), quadrec s4 x8 d1 cut3 0-3.1 us (zz_dump1.v). Then vcdcmp.py against vvp's VCDs.
set -u
T=/tmp/bot/speed/cvc/tw/trace; S=/tmp/bot/speed/cvc/scripts; G=/tmp/bot/repo/cells/gls; CV=$SHARED/research_tc/cvc_940440a4/cvc64
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo
cd $T; echo "start $(date -u +%T)" > status
mkdir -p hor && python3 -I $S/cvc_prep.py $G /tmp/bot/speed/cvc/hor/ref/env/netlist_split.v hor > hor/prep.log
cp /tmp/bot/speed/gen/routes/hor2s/dump/zz_dump2.v hor/
( cd hor && /usr/bin/time -v -o compile.time $CV +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID +define+CVC_NO_SDF +incdir+$T/hor+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v zz_dump2.v > compile.log 2>&1
  /usr/bin/time -v -o run.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/tmp/bot/speed/gen/routes/hor2s/vec.hex +TBATCH=60000 +TEND=2000000000 +DUMP_FROM=27000000 +DUMP_TO=32000000 > run.log 2>&1; rm -f cvcsim )
python3 -I $S/vcdcmp.py /tmp/bot/speed/gen/routes/hor2s/dump/dump_b.vcd hor/dump2.vcd 32000000 > hor.cmp 2>&1
echo "hor done $(date -u +%T)" >> status
mkdir -p q && python3 -I $S/cvc_prep.py $G /tmp/bot/speed/cvc/ref/env/netlist_split.v q > q/prep.log
cp /tmp/bot/speed/gen/ref/dump/zz_dump1.v q/
( cd q && /usr/bin/time -v -o compile.time $CV +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID +define+CVC_NO_SDF +incdir+$T/q+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v zz_dump1.v > compile.log 2>&1
  /usr/bin/time -v -o run.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/tmp/bot/speed/gen/ref/cut3.hex +TBATCH=36384 +TEND=2000000000 +DUMP_TO=3100000 > run.log 2>&1; rm -f cvcsim )
python3 -I $S/vcdcmp.py /tmp/bot/speed/gen/ref/dump/dump1.vcd q/dump1.vcd 3100000 > q.cmp 2>&1
echo "q done $(date -u +%T)" >> status; echo done >> status
