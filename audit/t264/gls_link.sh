#!/usr/bin/env bash
# T264: one route at one corner with the audit's all-storage bundling monitor: gls_link.sh HWDIR DESIGN VEC OWN_EXP COL OUT
#  1. research's bench_gate.sh builds the env (bits-decoded netlist, prjxray SDF at COL) and gives its verdict (kept; BG_EXP = its exp file if not OWN_EXP);
#  2. gen_linkmon.py writes the monitor for every bd_link / bd_pipe stage of that netlist (sink pins, checked);
#  3. the same simulation (build_ps.sh's compile line, bench_gate.sh's plusargs) with the monitor, judged against the
#     audit's own oracle OWN_EXP when given (else research's exp, said so), plus the monitor summary (linkmon_sum.py).
HW=$1; D=$2; VEC=$(readlink -f $3); EXP=$(readlink -f $4); COL=$5; O=$6; mkdir -p $O; O=$(cd $O && pwd)
T=$(dirname $(readlink -f $0)); R=${RC:-/tmp/bot/rc}; G=$R/cells/gls; CD=${COL/:/_}
[ -d $O/env/$CD ] || ( cd $R && bash research/tools/eventgraph/bench_gate.sh $HW $D $O/env $VEC ${BG_EXP:-$EXP} $COL > $O/bench_gate_$CD.txt 2>&1 )
E=$O/env/$CD; BJ=$(ls $HW/${D}_routed.json); BV=$(ls $HW/*_kernel_bench.v | head -1)
python3 $T/gen_linkmon.py $BJ $BV $E $O/linkmon_$CD.v > $O/linkmon_$CD.map
MON=""; for f in mon_gen.v runt_mon.v; do [ -f "$E/$f" ] && MON="$MON $E/$f"; done
cd $E && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o $O/lm_$CD.vvp $G/ps/tb_ps.v netlist_split.v $G/prims.v $G/ps/ps7_bench.v $MON $O/linkmon_$CD.v > $O/lm_build_$CD.log 2>&1 || { echo "COMPILE-FAIL $COL" > $O/lsum_$CD.txt; exit 1; }
vvp $O/lm_$CD.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=${NRUNS:-2} +VECFILE=$VEC +TBATCH=${TBATCH:-1200000} +TEND=2000000000 $GLS_EXTRA > $O/lm_$CD.log 2>&1
rm -f $O/lm_$CD.vvp
python3 $T/linkmon_sum.py $O/lm_$CD.log $EXP "$COL" "$(tail -1 $O/bench_gate_$CD.txt | cut -c1-160)" $BV > $O/lsum_$CD.txt
