#!/usr/bin/env bash
# slow_peaks.sh ARM_DIR -- prjxray SDF (xray_delay.py) -> SLOW_MAX everywhere (corner_sdf.py --band 1) -> tighten.py rule A
set -u
A=$1; WT=${WT:-/tmp/bot/tmp/wt_s11}; G=${G:-gls}; S=${S:-slow}; TCI=/home/afpga/dev2/lib/fpgatoolchain
mkdir -p $A/$S
X=$A/$G/xray.sdf
if [ ! -s "$X" ]; then X=$A/$S/xray.sdf
  PYTHONPATH=$TCI/openxc7-src/prjxray taskset -c 55,119 python3 $WT/cells/gls/fid/xray_delay.py --routed $A/varshift_bench_gen_routed.json --sdf $A/varshift_bench_gen.sdf --out $X > $A/$S/xray.log 2>&1 || { echo xray failed; exit 1; }
fi
taskset -c 55,119 python3 $WT/research/tools/corner_sdf.py $X $A/varshift_bench_gen_routed.json $A/$S/slowmax.sdf --band 1 > $A/$S/corner.log 2>&1 || { echo corner failed; tail -3 $A/$S/corner.log; exit 1; }
ln -sf $A/varshift_bench_gen_routed.json $A/$S/slowmax_routed.json
cd $WT/cells && taskset -c 55,119 python3 verify/tighten.py $A/$S/slowmax.sdf > $A/$S/tighten_slowmax.log 2>&1
echo "tighten rc=$?"
