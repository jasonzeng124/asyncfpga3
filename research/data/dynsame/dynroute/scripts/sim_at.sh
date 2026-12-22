#!/bin/bash
# sim_at.sh LABEL W CPU PERIOD_PS [META] -- one GLS run of build dir W at PERIOD_PS through sweep38.sh (8acc13adfc), the
# farm's per-period run + judge; the row and judge go to $WD/out/LABEL/sim_pPERIOD_mMETA.{tsv,judge,log.gz}.
set -uo pipefail
L=$1; W=$2; CPU=$3; P=$4; M=${5:-0}
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/dynroute; T=/tmp/bot/tmp/dynroute
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} TMPDIR=$T/tmp SHARED
O=$WD/out/$L; mkdir -p $O; SD=$T/sim/$L/p${P}_m$M; rm -rf $SD; mkdir -p $SD
echo "start $(date -u +%FT%TZ) W $W P $P META $M cpu $CPU" > $O/sim_p${P}_m$M.run
( cd $T/t8 && DYN38_J=1 DYN38_META_SEED=$M taskset -c $CPU research/tools/dyn38/sweep38.sh "$W" "$SD" "$P" ) > $SD/sweep.out 2>&1
echo "end $(date -u +%FT%TZ) rc=$?" >> $O/sim_p${P}_m$M.run
cp $SD/sweep.tsv $O/sim_p${P}_m$M.tsv; cp $SD/p${P}_m$M.judge $O/sim_p${P}_m$M.judge 2>/dev/null
gzip -c $SD/p${P}_m$M.log > $O/sim_p${P}_m$M.log.gz
