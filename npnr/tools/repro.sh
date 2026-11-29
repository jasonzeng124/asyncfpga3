#!/usr/bin/env bash
# repro.sh VARIANT SPEC: rebuild a board spec's route with the shadow toolchain tc/VARIANT, work files in runs/VARIANT
D=$HOME/dev2/proj/afpga-npnr
V=$1; SPEC=$2
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V BQ_RUNS=$D/runs/$V BQ_LANE=npnr_$V
export BD_TOOLCHAIN_LOG=$D/runs/$V/toolchain.log
mkdir -p $D/runs/$V
cd $D/repo
nice -n 10 research/tools/suite/board_rebuild.sh "$SPEC"
