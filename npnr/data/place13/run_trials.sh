#!/bin/bash
# npnr place13: placement trials with the place13 build (knobs), after the rebuild queue
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=~/dev2/proj/afpga-npnr/runs/place13/tc BQ_RUNS=~/dev2/proj/afpga-npnr/runs/place13/bqt BQ_LANE=place13t KEEP=~/dev2/proj/afpga-npnr/runs/place13/trials TMPDIR=~/dev2/proj/afpga-npnr/runs/place13/tmp
unset SHARED RCACHE_DIR
while ! grep -q "varshift_s2 rc" ~/dev2/proj/afpga-npnr/runs/place13/rebuild.out; do sleep 30; done
cd ~/dev2/proj/afpga-npnr/runs/place13/rs
S=~/dev2/proj/afpga-npnr/scratch/place13
for t in "$@"; do
  L=${t%%:*}; rest=${t#*:}; SPEC=${rest%%:*}; KV=${rest#*:}
  K=$(sed -n 's/^K=//p' $S/specs/$SPEC.spec)
  VEC=~/dev2/proj/afpga-npnr/runs/place13/rs/kernels/$K/vec.hex taskset -c 6-7 $S/trial.sh $L $S/specs/$SPEC.spec $(echo $KV | tr ',' ' ')
done
