#!/usr/bin/env bash
# T269 esplit: one GLS point.  usage: point.sh TAG VECFILE KIND [ARGS]
#   KIND min                 FAST_MIN (column 1 of the route's prjxray SDF)
#   KIND split KR KS LIST    FAST_MIN with LIST's request-side arcs x KR and select-side arcs x KS (sdf_split.py)
#   KIND meas | slowmax      the flow's uniform corners as research/tools/corner/p_corner.sh sets them (no scatter)
#   KIND draw K              farm draw K of research/tools/corner/bench_gate_m50.sh (m50; region 0.02, wire 0.126, seed K)
# -> g/TAG.log, g/TAG.judge (judge.py against our oracle)
set -u
TAG=$1; VEC=$2; KIND=$3; shift 3; E=/tmp/bot/t269/esplit; HW=$E/hw; S=$E/scripts
for v in $(env | grep -o '^GLS_[A-Z_]*'); do unset $v; done
case $KIND in
  min) export GLS_SDF_FIELD=min;;
  split) KR=$1; KS=$2; LIST=$3; mkdir -p $E/sdf
         python3 $S/sdf_split.py $HW/xray.sdf $E/sdf/$TAG.sdf $LIST $KR $KS > $E/sdf/$TAG.txt
         export GSDF=$E/sdf/$TAG.sdf GLS_SDF_FIELD=min;;
  meas) python3 $E/src/research/tools/band_inst_list.py $HW/prime_bench_gen_routed.json '\.chain\.g\[\d+\]\.u$' 0.2305 $E/g/${TAG}_chains.band > /dev/null
        export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 \
               GLS_SDF_BAND_INST=@$E/g/${TAG}_chains.band;;
  slowmax) export GLS_SDF_FIELD=max;;
  draw) K=$1; read -r XC XR YC YF YR YFF ST <<< "$(python3 $S/m50_params.py prime_bench_gen $K)"
        python3 $E/src/research/tools/band_inst_list.py $HW/prime_bench_gen_routed.json '\.chain\.g\[\d+\]\.u$' $XC $E/g/${TAG}_chains.band > /dev/null
        export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$YFF,RAMB18E1_RAMB18E1=$YR \
               GLS_SDF_BAND_INST=@$E/g/${TAG}_chains.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K;;
  *) echo "KIND?"; exit 2;;
esac
mkdir -p $E/g
bash $S/gls.sh $TAG $VEC
python3 $S/judge.py $VEC $E/g/$TAG.log > $E/g/$TAG.judge 2>&1
[ "$KIND" = split ] && cat $E/sdf/$TAG.txt >> $E/g/$TAG.judge
grep -E 'delays:|GLS_SDF_BAND_INST:|vvp wall|BUILD_FAIL|mon_steer|mon_latch' $E/g/$TAG.log >> $E/g/$TAG.judge
rm -f $E/sdf/$TAG.sdf
echo "$TAG $KIND $* : $(head -1 $E/g/$TAG.judge)" >> $E/g/points.txt
