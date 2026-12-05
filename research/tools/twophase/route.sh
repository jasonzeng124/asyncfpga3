#!/usr/bin/env bash
# route.sh SRC NAME L [CUT] -- a same-route variant of $RUNS/hw/SRC (build.sh here) as $RUNS/hw/NAME, by LUT INIT only
# (same placement, routing and SDF): the one matched delay (BD_SZ_BRIDGE_I_UDUT_ULOOP, built with BD_SYMTRIM) cut to L
# elements by research/tools/auto/trim_lines.py --partial (re-entered at g[N-L] on its side input; the flow's trim);
# CUT=fall (the NEGATIVE CONTROL): then every element after the entry made an AND with the line's input
# (lut_edit.py: INIT 1010 -> 1000, bd_delay's FASTFALL form), so a rising request still crosses all L elements and a
# FALLING one reaches S0 one element after S2's done.  Then fasm2frames + xc7frames2bit and ffmux_scan, as
# research/tools/unroll_collatz/trim_rungs.sh does it.  Prints one line.
set -uo pipefail
S=$1; N=$2; L=$3; CUT=${4:-}; R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/twophase; cd $RUNS; D=collatz_bench_gen
export TC=$SHARED/research_tc/npnr_a18
B=hw/$S; H=hw/$N; P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
rm -rf $H; mkdir -p $H
cp $B/$D.sdf $B/collatz_kernel_bench.v $B/sizes.vh $B/seed.txt $H/; cp $B/xray.sdf $H/ 2>/dev/null
python3 $R/research/tools/auto/trim_lines.py --partial $B/${D}_routed.json $B/$D.fasm $H/${D}_routed.json $H/$D.fasm \
  BD_SZ_BRIDGE_I_UDUT_ULOOP=$L > $H/trim.log 2>&1 || { echo "$N trim FAILED"; exit 1; }
grep -q '^REFUSED' $H/trim.log && { echo "$N trim REFUSED"; exit 1; }
if [ "$CUT" = fall ]; then
  mv $H/${D}_routed.json $H/t.json; mv $H/$D.fasm $H/t.fasm
  python3 $R/research/tools/twophase/lut_edit.py $H/t.json $H/t.fasm $H/${D}_routed.json $H/$D.fasm \
    '^bridge_i\.udut\.uloop\.udly\.chain\.g\[\d+\]\.u$' 1010 1000 > $H/cut.log 2>&1 || { echo "$N cut FAILED"; exit 1; }
  rm -f $H/t.json $H/t.fasm
fi
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 $PX/utils/fasm2frames.py --db-root $DB --part $P $H/$D.fasm > $H/$D.frames 2> $H/frames.log &&
$TC/openxc7/bin/xc7frames2bit --part_file $DB/$P/part.yaml --part_name $P --frm_file $H/$D.frames --output_file $H/$D.bit > $H/bit.log 2>&1 || { echo "$N bit FAILED"; exit 1; }
rm -f $H/$D.frames
python3 $R/research/tools/ffmux_scan.py $H/$D.fasm > $H/ffmux.txt 2>&1 || { echo "$N ffmux_scan flags the fasm"; exit 1; }
echo "$N from $S: ULOOP $L ${CUT:+cut=$CUT }| $(tail -1 $H/trim.log) ${CUT:+| $(tail -1 $H/cut.log)} | bit $(md5sum < $H/$D.bit | cut -c1-8)"
