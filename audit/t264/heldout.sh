#!/usr/bin/env bash
# T264: one route timed at one draw point of research's m50 delay model, judged by the audit's own oracle:
#   heldout.sh HWDIR DESIGN VEC RES_EXP OWN_EXP K OUT
# research/tools/corner/bench_gate_m50.sh (the draw suite_one.sh used, unmodified, at /tmp/bot/rc = clean HEAD) runs the GLS
# at draw K (K = 10000 + 100 SEED + j; suite_one.sh used j = 1..4, so j >= 5 is a point the x2 / x4 choice never saw: the same
# strata, a fresh point inside each). Its verdict line is kept; the audit's verdict is linkmon_sum.py's own-oracle check of
# the same run.log (every batch DONE, all runs agree, no x in sig, result = OWN_EXP's last run). Latency per vector = latmin
# x 12 ns (host cycles), as suite_one.sh.  Output: OUT/K.txt, one line.
HW=$1; D=$2; VEC=$(readlink -f $3); REXP=$(readlink -f $4); OEXP=$(readlink -f $5); K=$6; O=$7; mkdir -p $O; O=$(cd $O && pwd)
T=$(dirname $(readlink -f $0)); R=${RC:-/tmp/bot/rc}
g=$(cd $R && GATE_RUNTS=1 research/tools/corner/bench_gate_m50.sh $HW $D $O/w$K $VEC $REXP $K 2>&1 | tail -1)
L=$(ls -t $(find $O/w$K -name run.log) 2>/dev/null | head -1)
[ -n "$L" ] || { echo "K=$K NO-RUNLOG | gate: $g" > $O/$K.txt; exit 1; }
own=$(python3 $T/linkmon_sum.py $L $OEXP k$K - | head -1 | sed 's/ | bench_gate: -//')
lat=$(grep '^BENCHRES' $L | sed -n 's/.*batch=\([0-9]*\) .*latmin=\([0-9]*\) .*/\1:\2/p' | awk -F: '{printf("%s%d", (NR > 1 ? "," : ""), $2 * 12)}')
echo "K=$K $own | lat_ns=$lat | gate: $(echo $g | cut -c1-120)" > $O/$K.txt
