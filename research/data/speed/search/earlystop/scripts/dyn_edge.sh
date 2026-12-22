#!/bin/bash
# dyn_edge.sh BUILD OUTBASE -- research/tools/dyn38/edge38.sh (the switched tree + earlystop patch, $WD/wt) on one Dynamatic
# build dir rebuilt by that tree's gls38.sh, twice at DYN38_J=4 (the farm's JOBS for val_dyn): OUTBASE_stop (DYN38_STOP
# default = 1) and OUTBASE_full (DYN38_STOP=0, today's runs), on 2 CPUs (taskset; the row set depends on J, not on CPUs).
set -u
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop
export TMPDIR=/tmp/bot/tmp/earlystop TC=$HOME/dev2/lib/fpgatoolchain
B=$1 O=$2; cd $WD/wt
for arm in stop full; do
  st=1; [ $arm = full ] && st=0
  /usr/bin/time -f "%e %U %S" -o "${O}_$arm.time" env DYN38_J=4 DYN38_STOP=$st taskset -c ${CPUS:-13-14} research/tools/dyn38/edge38.sh "$B" "${O}_$arm" > "${O}_$arm.log" 2>&1
  echo "$(date -u +%FT%TZ) $arm rc=$? $(cat "${O}_$arm.time"): $(tail -1 "${O}_$arm/edge.txt")"
done
