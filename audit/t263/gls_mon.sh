#!/usr/bin/env bash
# T263: one route at one corner, judged by the audit: gls_mon.sh HWDIR DESIGN VEC OWN_EXP COL OUT
#  1. research's bench_gate.sh builds the env (bits-decoded netlist, prjxray SDF at COL) and gives its verdict (kept);
#  2. gen_selmon.py writes the audit's select monitor for every bd_steer / bd_mux LUT of that netlist;
#  3. the same simulation (build_ps.sh's compile line, bench_gate.sh's plusargs) with the monitor, judged against the
#     audit's own oracle OWN_EXP (one result word per vector line), plus RISK / MIN lines (selmon_sum.py).
HW=$1; D=$2; VEC=$(readlink -f $3); EXP=$(readlink -f $4); COL=$5; O=$6; mkdir -p $O; O=$(cd $O && pwd)
T=$(dirname $(readlink -f $0)); R=${RC:-/tmp/bot/rc}; G=$R/cells/gls; CD=${COL/:/_}
( cd $R && bash research/tools/eventgraph/bench_gate.sh $HW $D $O/env $VEC $EXP $COL > $O/bench_gate_$CD.txt 2>&1 )
E=$O/env/$CD; BJ=$(ls $HW/${D}_routed.json); BV=$(ls $HW/*_kernel_bench.v | head -1)
python3 $T/gen_selmon.py $BJ $BV $E $O/selmon_$CD.v > $O/selmon_$CD.map
MON=""; for f in mon_gen.v runt_mon.v; do [ -f "$E/$f" ] && MON="$MON $E/$f"; done
cd $E && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o $O/mon_$CD.vvp $G/ps/tb_ps.v netlist_split.v $G/prims.v $G/ps/ps7_bench.v $MON $O/selmon_$CD.v > $O/mon_build_$CD.log 2>&1 || { echo "COMPILE-FAIL $COL" > $O/sum_$CD.txt; exit 1; }
vvp $O/mon_$CD.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=${TBATCH:-1200000} +TEND=2000000000 > $O/mon_$CD.log 2>&1
rm -f $O/mon_$CD.vvp
python3 $T/selmon_sum.py $O/mon_$CD.log $EXP "$COL" "$(tail -1 $O/bench_gate_$CD.txt | cut -c1-120)" > $O/sum_$CD.txt
