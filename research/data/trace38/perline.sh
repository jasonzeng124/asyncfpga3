#!/bin/bash
# perline.sh SPEC K S TASKDIR BASERUNG MACRO LEN [META] -- one per-line rung (valslow2's usqrt USELECT7 test): the farm
# edge task's BASERUNG trims with the one line MACRO (BD_SZ_BRIDGE_I_UDUT_<MACRO>) set to LEN, its bits by mkrung.sh
# from the rebuilt route ($WD/bq/K_sS), judged exactly as edge_task.sh judges a rung (margin_gate.sh at meas, the
# farm task's exp.txt, GATE_TBATCH as edge_task's rule from the farm's ship run, +META_SEED=META when META > 0).
# -> $WD/perline/K_sS/BASERUNG_MACRO_LEN/{rung.txt,h/,g_mMETA/verdict.txt}; one line appended to $WD/perline.log.
set -uo pipefail
WD=$SHARED/helpers/trace38; SPEC=$1; K=$2; S=$3; T=$4; BR=$5; M=$6; L=$7; META=${8:-0}
cd $WD/wt; export TMPDIR=/tmp/bot/tmp/trace38 KE_D=${K}_bench_gen OE_TC=$SHARED/research_tc/npnr_a18 TC=$SHARED/research_tc/npnr_a18
O=$WD/perline/${K}_s$S/${BR}_${M}_$L; mkdir -p $O
grep -q "^BD_SZ_BRIDGE_I_UDUT_$M=" $T/rungs/$BR.txt || { echo "perline: $M not in $BR"; exit 1; }
sed "s/^BD_SZ_BRIDGE_I_UDUT_$M=.*/BD_SZ_BRIDGE_I_UDUT_$M=$L/" $T/rungs/$BR.txt > $O/rung.txt
[ -s $O/h/md5.txt ] || research/tools/ouredge/mkrung.sh $SPEC $WD/bq/${K}_s$S/hw/bq_${K}_$S $O/rung.txt $O/h > $O/mkrung.log 2>&1
TB=$(python3 - "$T/g/ship_m0/benchres.txt" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
)
V=$(sed -n 's/.*vectors \([^ ]*\) .*/\1/p' $T/log.txt | head -1); [ -n "$V" ] || V=kernels/$K/vec.hex
pa=""; [ "$META" = 0 ] || pa="+META_SEED=$META"
W=$O/g_m$META; rm -rf $W; mkdir -p $W
GATE_PLUSARGS=$pa GATE_TBATCH=$TB research/tools/margin/margin_gate.sh $O/h $K $V $T/exp.txt $W/meas meas < /dev/null 2>&1 | tail -1 > $W/verdict.txt
grep -E '^BENCHRES' $W/meas/env/run.log > $W/benchres.txt 2>/dev/null
find $W/meas -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' \) -delete 2>/dev/null
lat=$(grep -o "latmin=[0-9]*" $W/benchres.txt | awk -F= '{s+=12*$2} END{print s}')
echo "$(date -u +%FT%TZ) $K s$S $BR $M=$L META $META: $(head -1 $W/verdict.txt | cut -c1-110) lat_sum=$lat tbatch=$TB fasm=$(awk '{print $4}' $O/h/md5.txt)" >> $WD/perline.log
