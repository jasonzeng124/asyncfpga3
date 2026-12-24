#!/usr/bin/env bash
# builds.sh -- check 6: build/dack (flow) then build/dackc (compat) from runs/dack/npnr, each installed as tc/<V>,
# then toolchain.sh on each with BD_TOOLCHAIN_LOG into runs/dack.  Log: runs/dack/builds.out.
set -u
D=$HOME/dev2/proj/afpga-npnr
for V in "$@"; do
  echo "== $V start $(date -u +%H:%M:%S) at $(git -C $D/runs/dack/npnr rev-parse --short HEAD)"
  $D/scratch/dack/build_dack.sh $V || { echo "$V BUILD FAILED"; continue; }
  ( . ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V \
      BD_TOOLCHAIN_LOG=$D/runs/dack/toolchain_$V.log; cd $D/runs/v341b/res/cells && bash verify/toolchain.sh ) \
      > $D/runs/dack/toolchain_$V.txt 2>&1; echo "$V toolchain.sh rc=$?"
  echo "== $V done $(date -u +%H:%M:%S)"
done
