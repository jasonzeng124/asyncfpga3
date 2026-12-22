#!/bin/bash
# build_at.sh LABEL W SEED CPUS [VAR=VAL ...] -- build38.sh (8acc13adfc worktree, as run38.sh calls it) of fold64 from the staged
# x4 export into work dir W (the path matters: it is what differs between the local runner and the farm), pinned to CPUS
# (taskset list). Records md5s of the route products and keeps small files in $WD/out/LABEL.
set -uo pipefail
L=$1; W=$2; S=$3; CPUS=$4; shift 4
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/dynroute; T=/tmp/bot/tmp/dynroute
K=${K:-fold64}; FR=$SHARED/dyn38/front_u4
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} TMPDIR=$T/tmp SHARED
O=$WD/out/$L; rm -rf "$W" "$O"; mkdir -p "$O" "$(dirname "$W")"
echo "label $L W $W seed $S cpus $CPUS env $* start $(date -u +%FT%TZ) LC_ALL=${LC_ALL:-} LANG=${LANG:-}" > $O/run.txt
( cd $T/t8 && env "$@" taskset -c $CPUS research/tools/dyn38/build38.sh "$FR/$K" "$K" "$W" "$S" ) > $O/build.log 2>&1
echo "rc=$? end $(date -u +%FT%TZ)" >> $O/run.txt
( cd $W/route && md5sum dynsil_top.fasm dynsil_top.sdf dynsil_top.bit dynsil_top.json dynsil_top_routed.json ) > $O/md5.txt
( cd $W && md5sum dynsil_top.v v/*.v vec.hex tcall.hex memgeo nwords 2>/dev/null ) > $O/inputs.md5
cp $W/route/route.txt $W/route/fasm_audit.log $W/exp.log $W/toolchain.txt $O/ 2>/dev/null
cp $W/route/pnr.log $W/route/synth.log $O/ 2>/dev/null; gzip -f $O/pnr.log $O/synth.log
# path-normalised md5s: the work dir string replaced by W
for f in dynsil_top.sdf dynsil_top.json dynsil_top_routed.json; do echo "$(sed "s|$W|@W@|g" $W/route/$f | md5sum | cut -c1-32)  $f (path-normalised)"; done >> $O/md5.txt
echo "path occurrences: sdf $(grep -c "$W" $W/route/dynsil_top.sdf) json $(grep -c "$W" $W/route/dynsil_top.json)" >> $O/md5.txt
cat $O/route.txt; cat $O/md5.txt
