#!/bin/bash
# build_env.sh R HW D NAME -- gs_task.sh's envb (bench_gate's meas env: xray, fasm2net, equiv, gen.py, gsplit) into envs/NAME
set -uo pipefail
R=$1; H=$2; D=$3; N=$4; W=/tmp/bot/tmp/genfast/envb/$N; E=/tmp/bot/tmp/genfast/envs/$N
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18; PX=$TC/openxc7-src/prjxray
G=$R/cells/gls; PS=$G/ps; mkdir -p $W/env $E; TIMEFORMAT='%R %U %S'
{ time {
  PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$H/${D}_routed.json" --sdf "$H/$D.sdf" --out "$W/xray.sdf" > $W/xray.log 2>&1
  python3 "$G/fid/fasm2net.py" --ps7 --bit "$H/$D.bit" --out "$W/env/fid" --names "$H/${D}_routed.json" --sdf "$W/xray.sdf" > $W/fasm2net.log 2>&1
  python3 "$G/fid/fasm_equiv.py" "$H/${D}_routed.json" "$W/env/fid/fasm_routed.json" "$W/env/fid/routes.tsv" "$W/env/fid/stubs.tsv" --out "$W/env/fid/equiv.txt" --max 4 > $W/equiv.log 2>&1
  cp "$W/env/fid/fasm_routed.json" "$W/env/routed.json"; cp "$W/env/fid/fasm.sdf" "$W/env/routed.sdf"
  export GLS_SDF=$W/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX GLS_WORK=$W/env
  export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
  unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION PS_RUNTS PS_MON_GEN PS_BUNDLE
  ( cd $W/env && python3 "$G/gen.py" > gen.log 2>&1 && python3 "$PS/gsplit.py" "$W/env" "$H/${D}_routed.json" netlist_split.v > gsplit.log 2>&1 )
} ; } 2> $W/env.time
cp $W/env/netlist_split.v $E/ && grep -o 'VERDICT.*' $W/env/fid/equiv.txt > $E/equiv.txt; echo "$N $(tail -1 $W/env.time) $(cat $E/equiv.txt)"
rm -rf $W
