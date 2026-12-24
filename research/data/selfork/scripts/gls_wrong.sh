#!/bin/bash
# gls_wrong.sh TAG K [COLS] -- the routed negative control: a copy of runs_TAG/hw/bq_K_1 with ONLY the init links'
# reset value inverted (wrong_bits.py: routed JSON + FASM, then fasm2frames / xc7frames2bit as trim_shrink.sh does; the
# placement, routing and SDF are the arm's), through bench_gate.sh at each corner (same vectors and expected values as
# gls_corners.sh, which must have run first: out/TAG/exp.txt).  It must FAIL.  Verdicts in out/TAG/gls_wrong.txt.
set -uo pipefail
TAG=$1; K=$2; COLS=${3:-max min}; B=/tmp/bot/tmp/selfork; R=$B/wt
export TMPDIR=$B/tmp TC=$SHARED/research_tc/npnr_a18
TCD=$TC; P=xc7z010clg400-1; DB=$TCD/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TCD/openxc7-src/prjxray
H=$B/runs_$TAG/hw/bq_${K}_1; D=${K}_bench_gen; O=$B/out/$TAG; WH=$B/runs_$TAG/wronghw
[ -f $O/exp.txt ] || { echo "no exp.txt (run gls_corners.sh first)"; exit 1; }
rm -rf $WH; mkdir -p $WH
for f in $H/*; do case $f in *.untrimmed.*|*.prev.*) ;; *) [ -f "$f" ] && ln -s "$f" $WH/;; esac; done
rm -f $WH/${D}_routed.json $WH/$D.fasm $WH/$D.bit $WH/$D.frames
REPO=$R python3 $B/scripts/wrong_bits.py $H/${D}_routed.json $H/$D.fasm $WH/${D}_routed.json $WH/$D.fasm > $O/wrong_bits.txt 2>&1 \
  || { echo "wrong_bits FAILED" | tee -a $O/gls_wrong.txt; exit 1; }
PYTHONPATH="$PX:$TCD/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" $WH/$D.fasm > $WH/$D.frames 2> $O/wrong_frames.log \
  && "$TCD/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file $WH/$D.frames --output_file $WH/$D.bit > $O/wrong_bit.log 2>&1 \
  || { echo "bitstream FAILED" | tee -a $O/gls_wrong.txt; exit 1; }
cmp -s $H/$D.bit $WH/$D.bit && { echo "wrong bit == arm bit: no change" | tee -a $O/gls_wrong.txt; exit 1; }
echo "$(date -u +%FT%TZ) bits: arm $(md5sum < $H/$D.bit | cut -c1-12) wrong $(md5sum < $WH/$D.bit | cut -c1-12); fasm lines differing $(diff $H/$D.fasm $WH/$D.fasm | grep -c '^<')" >> $O/gls_wrong.txt
unset GATE_MEMEXP; [ -f $O/memexp.txt ] && export GATE_MEMEXP=$O/memexp.txt
V=$(grep -o 'VEC=[^ ]*' $O/vec.txt 2>/dev/null | cut -d= -f2)
[ -n "$V" ] || { echo "no out/TAG/vec.txt"; exit 1; }
for c in $COLS; do
  W=$B/runs_$TAG/gw/$c; rm -rf $W; mkdir -p $W
  [ -f $B/runs_$TAG/g/$c/xray.sdf ] && cp $B/runs_$TAG/g/$c/xray.sdf $W/xray.sdf   # the arm's prjxray SDF: same route
  line=$(cd $R && GATE_ANNOTATE=1 GATE_RUNTS=1 GATE_NRUNS=2 nice -n 5 research/tools/eventgraph/bench_gate.sh $WH $D $W $V $O/exp.txt $c 2>&1 | tail -1)
  echo "$(date -u +%FT%TZ) $TAG WRONG $K $c :: $line" >> $O/gls_wrong.txt
  cp $W/$c/annotate.log $O/wrong_annotate_$c.log 2>/dev/null; cp $W/$c/run.log $O/wrong_run_$c.log 2>/dev/null
done
