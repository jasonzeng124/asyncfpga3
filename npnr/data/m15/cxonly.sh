#!/usr/bin/env bash
# cxonly.sh ID... -- land.sh --rows' C++ half only (cmp15.sh + round15.sh) against the reference already in
# runs/m15/land/6b2bd388111/ref/ID (research's Python at 6b2bd388111 does not depend on our drivers): re-runs tm_r1, whose
# rows were first taken with the drivers built from the edited tree before the commit c082ee83.  Appends to rows.log.
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m15pre; L=$D/runs/m15/land/6b2bd388111; W=$L/tree; RC=$D/runs/m15/npnr/xilinx/rulec
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1 CPUS=${CPUS:-2,3}
log() { echo "$(date -u +%T) $*" >> $L/rows.log; }
log "## rows at 6b2bd388111 with the drivers in runs/m15/npnr/xilinx/rulec ($(git -C $D/runs/m15/npnr rev-parse --short HEAD)) (C++ half only, reference kept)"
for id in "$@"; do
  REFD=$L/ref CXD=$L/cx RES=$W BIN=$RC/rulec_size HOW="--how --fam E,A,B,J,C,Ch,S,W,F,F'" bash $S/cmp15.sh $id "slow fast" land > $L/cmp_$id.txt 2>&1
  log "$id ref $(cat $L/ref/$id/status.txt): cmp $(grep -c 'RESULT SAME' $L/cmp_$id.txt)/2 RESULT SAME, $(grep -c DIFFER $L/cmp_$id.txt) DIFFER lines; $(grep -E "^(F'?|W) +checked" $L/cmp_$id.txt | awk '{printf "%s %s/%s eq, %s one-run; ", $1, $7, $4, $22}')"
  RES=$W REFD=$L/ref RND=$L/rnd RBIN=$RC/rulec_round_compat bash $S/round15.sh $id land > $L/round_$id.txt 2>&1
  log "  round: $(head -1 $L/round_$id.txt | cut -c1-140); $(grep -c SAME $L/round_$id.txt) SAME / $(grep -c DIFFER $L/round_$id.txt) DIFFER: $(grep DIFFER $L/round_$id.txt | sed 's/^ *//; s/ DIFFER.*//' | tr '\n' ' ')"
  find $L/cx $L/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
