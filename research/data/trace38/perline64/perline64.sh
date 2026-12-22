#!/bin/bash
# perline64.sh LEN [META] -- one per-line rung on fold64 s1 (research/data/trace38/perline.sh, adapted): the edge task's
# rung d4 (research/data/tripfuse/local_comp2_t1: edge=d4 first_fail=d5, nextpnr 8eb763d9512916cd) with the ONE line
# UXORI7 (BD_SZ_BRIDGE_I_UDUT_UXORI7, 81 at d4) set to LEN and every other line at d4; its bits by mkrung.sh from
# trace38's INPLACE rebuild of the route (sdf 5c7e9768 = spec), judged exactly as edge_task.sh's judge(): margin_gate.sh
# at meas against exp.txt (edge_task.sh section 2: suite_one.sh's case -> research/tools/suite/oracle.sh fold64 <
# kernels/fold64/vec.hex, the C), GATE_TBATCH 62784 ns (the edge task's log: "GATE_TBATCH for the rungs below"),
# +META_SEED=META when META > 0, an empty verdict re-judged up to 3 times (edge_task.sh's rule).
# Inputs from $SHARED/helpers/trace38 are read only.  -> $WD/perline/fold64_s1/d4_UXORI7_LEN/{rung.txt,h/,g_mMETA/};
# one line appended to $WD/perline64.log (perline.sh's format; lat_sum = edge_task.sh's latsum).
set -uo pipefail
WD=$SHARED/helpers/perline64; T3=$SHARED/helpers/trace38
K=fold64; S=1; BR=d4; M=UXORI7; L=$1; META=${2:-0}
SPEC=research/data/tripfuse/board_comp/fold64_s1.spec; T=$WD/task; BQ=$T3/bq/fold64_s1/hw/bq_fold64_1; TB=62784
V=kernels/fold64/vec.hex
cd $WD/wt; mkdir -p /tmp/bot/tmp/perline64
export TMPDIR=/tmp/bot/tmp/perline64 KE_D=${K}_bench_gen OE_TC=$SHARED/research_tc/npnr_a18 TC=$SHARED/research_tc/npnr_a18
O=$WD/perline/${K}_s$S/${BR}_${M}_$L; mkdir -p $O
grep -q "^BD_SZ_BRIDGE_I_UDUT_$M=" $T/rungs/$BR.txt || { echo "perline64: $M not in $BR"; exit 1; }
sed "s/^BD_SZ_BRIDGE_I_UDUT_$M=.*/BD_SZ_BRIDGE_I_UDUT_$M=$L/" $T/rungs/$BR.txt > $O/rung.txt
[ -s $O/h/md5.txt ] || research/tools/ouredge/mkrung.sh $SPEC $BQ $O/rung.txt $O/h > $O/mkrung.log 2>&1
pa=""; [ "$META" = 0 ] || pa="+META_SEED=$META"
W=$O/g_m$META; rm -rf $W; mkdir -p $W
if [ -s $O/h/md5.txt ]; then
  for try in 1 2 3; do
    GATE_PLUSARGS=$pa GATE_TBATCH=$TB research/tools/margin/margin_gate.sh $O/h $K $V $T/exp.txt $W/meas meas < /dev/null 2>&1 | tail -1 > $W/verdict.txt
    [ -s $W/verdict.txt ] && break
    echo "$(date -u +%FT%TZ) empty verdict L=$L META=$META try $try: $(tail -1 $W/meas/xray.log 2>/dev/null | cut -c1-120)" >> $WD/perline64.retry.log
    [ $try -lt 3 ] && { rm -rf $W/meas; sleep $((30 * try)); }
  done
else
  echo "MKRUNG-FAILED $(tail -1 $O/mkrung.log)" > $W/verdict.txt
fi
grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' $W/meas/env/run.log > $W/benchres.txt 2>/dev/null
find $W/meas -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' \) -delete 2>/dev/null
find $W/meas -type d -name fid -exec rm -rf {} + 2>/dev/null
lat=$(python3 - "$W/benchres.txt" <<'PY'
import re, sys
per = {}
for l in open(sys.argv[1]):
    d = dict(re.findall(r"(\w+)=(\S+)", l))
    if l.startswith("BENCHRES") and "batch" in d and "latmin" in d:
        per[int(d["batch"])] = int(d["latmin"]) * 12
print(sum(per.values()) if per else "NA")
PY
)
echo "$(date -u +%FT%TZ) $K s$S $BR $M=$L META $META: $(head -1 $W/verdict.txt | cut -c1-110) lat_sum=$lat tbatch=$TB fasm=$(awk '{print $4}' $O/h/md5.txt 2>/dev/null)" >> $WD/perline64.log
