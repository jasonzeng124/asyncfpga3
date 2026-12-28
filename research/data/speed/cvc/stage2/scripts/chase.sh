#!/bin/bash
# chase.sh NETLIST NET DEPTH T0 T1 OUTDIR VEC TBATCH TEND_NS -- cone monitor of NET under vvp and CVC, the first differing line
C=/tmp/bot/speed/cvc; G=/tmp/bot/repo/cells/gls; N=$1; O=$6; mkdir -p $O/ivl $O/cvc
python3 $C/scripts/cone_mon.py $N $2 $3 $4 $5 $O/conemon.v
cd $O/ivl && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o run.vvp $G/ps/tb_ps.v $N $G/prims.v $G/ps/ps7_bench.v ../conemon.v 2>&1 | grep -v "procedural continuous" | head -3
vvp -n run.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$7 +TBATCH=$8 +TEND=$9 > run.log 2>&1; rm -f run.vvp
cd $O/cvc && python3 -I $C/scripts/cvc_prep.py $G $N . > prep.log && (ulimit -v 14000000; ${CVC:-$C/cvc_fw/build64/cvc64} +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID +define+CVC_NO_SDF +incdir+$O/cvc+ -o cvcsim tb_ps.v $(basename $N) prims.v ps7_bench.v ../conemon.v > compile.log 2>&1)
./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$7 +TBATCH=$8 +TEND=$9 > run.log 2>&1; rm -f cvcsim
cd $O; for s in ivl cvc; do grep "^CM" $s/run.log | sort -s -k2,2n -k3,3 > $s/cm.txt; done
echo "lines ivl $(wc -l < ivl/cm.txt) cvc $(wc -l < cvc/cm.txt)"; diff ivl/cm.txt cvc/cm.txt | head -${DIFFN:-8}
