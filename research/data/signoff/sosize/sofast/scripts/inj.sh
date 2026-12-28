#!/usr/bin/env bash
# inj.sh NAME HWDIR K OUT TAG -- the same-route NEG: bench_gate.sh COL=env (via capmon.sh) on one built route with
#   min0     every arc at band 0 (= FAST_MIN), nothing injected: must reproduce the route's min run (control of the path)
#   mininj   min0 + the port-A uco chains' instances (IOPATH + interconnect into them) at band -0.37 (~1/3 of FAST_MIN)
#   worstctl bench_gate's worst exactly (chains 0.21, CARRY4 / F7 / FF / RAMB at 1, rest 0.288, wire scatter 0.126 seed 1,
#            region 0.02): must reproduce the route's worst run
#   worstinj worstctl with the port-A uco chains at band -0.30 (~1/3 of their 0.21 delay)
#   min00 / worst00 / max00: the corner with the port-A uco chains at band -0.48 (~5 % of FAST_MIN: the line ~gone)
#   max1     every arc at band 1 (= SLOW_MAX): must reproduce the route's max run;  maxinj  max1 + the uco chains at band -0.03 (~1/3)
# Vectors / expected values as gls.sh (the route's res dir must have exp.txt / memexp.txt from its gls.sh run).
set -uo pipefail
R=/tmp/bot/tmp/wt_sofast_h; n=$1 HW=$2 K=$3 O=$4 TAG=$5; mkdir -p "$O/$TAG"; cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 PYTHONHASHSEED=1
SRC=/tmp/bot/tmp/sof/res/$n; [ -s $SRC/exp.txt ] || { echo "no $SRC/exp.txt"; exit 1; }
V=$(sed -n 's/^[^ ]* vec \([^ ]*\) .*/\1/p' $SRC/vec.txt)
J=$HW/${K}_bench_gen_routed.json; B=$O/$TAG/bands; mkdir -p $B
UCO='\.umem[0-9]+\.uco\.chain\.g\[\d+\]\.u$'
python3 research/tools/band_inst_list.py $J "$UCO" X $B/uco.band > /dev/null
python3 research/tools/band_inst_list.py $J '\.chain\.g\[\d+\]\.u$' 0.21 $B/chains.band > /dev/null
case $TAG in
  min0) export GLS_SDF_FIELD=band GLS_SDF_BAND=0;;
  mininj) sed 's/ X$/ -0.37/' $B/uco.band > $B/inj.band; export GLS_SDF_FIELD=band GLS_SDF_BAND=0 GLS_SDF_BAND_INST=@$B/inj.band;;
  min00) sed 's/ X$/ -0.48/' $B/uco.band > $B/inj.band; export GLS_SDF_FIELD=band GLS_SDF_BAND=0 GLS_SDF_BAND_INST=@$B/inj.band;;
  max00) sed 's/ X$/ -0.48/' $B/uco.band > $B/inj.band; export GLS_SDF_FIELD=band GLS_SDF_BAND=1 GLS_SDF_BAND_INST=@$B/inj.band;;
  max1) export GLS_SDF_FIELD=band GLS_SDF_BAND=1;;
  maxinj) sed 's/ X$/ -0.03/' $B/uco.band > $B/inj.band; export GLS_SDF_FIELD=band GLS_SDF_BAND=1 GLS_SDF_BAND_INST=@$B/inj.band;;
  worstctl|worstinj|worst00)
    if [ $TAG != worstctl ]; then
      IB=-0.30; [ $TAG = worst00 ] && IB=-0.48
      awk -v ib=$IB 'NR == FNR {u[$1] = 1; next} {print $1, ($1 in u) ? ib : $2}' $B/uco.band $B/chains.band > $B/inj.band
    else cp $B/chains.band $B/inj.band; fi
    export GLS_SDF_FIELD=band GLS_SDF_BAND=0.288 GLS_SDF_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 \
           GLS_SDF_BAND_INST=@$B/inj.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=1;;
  *) echo "TAG?"; exit 2;;
esac
echo "$n $TAG: $(wc -l < $B/uco.band) uco chain instances; inj.band $( [ -f $B/inj.band ] && md5sum < $B/inj.band | cut -c1-8)" > $O/$TAG/what.txt
( [ -s $SRC/memexp.txt ] && export GATE_MEMEXP=$SRC/memexp.txt
  export GATE_ANNOTATE=1 GATE_STOP_FIRST=1 GATE_TBATCH=1200000
  /usr/bin/time -o "$O/$TAG/time.txt" -f "%e s wall %U+%S cpu %M KB" \
    research/tools/regionmon/capmon.sh "$HW" "${K}_bench_gen" "$R/$V" "$SRC/exp.txt" env "$O/$TAG/run" ) > "$O/$TAG/out.txt" 2>&1
d=$O/$TAG/run
echo "$n $TAG | $(tail -1 $d/gate_env.txt | cut -c1-300) | $(grep -o 'kwin_call_sum_ps=[^ ]*' $d/env/env/kwin.txt 2>/dev/null) | $(sed 's/^[a-z]* cap: //' $d/cap_env.txt 2>/dev/null)" | tee -a $O/inj_lines.txt
grep -h "GLS_SDF_BAND_INST" $d/env/env.build.log $d/env/env/*.log 2>/dev/null | head -2 >> $O/$TAG/what.txt
