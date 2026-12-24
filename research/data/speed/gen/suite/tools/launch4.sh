#!/bin/bash
# launch.sh NAME SPEC REF [ENV...] -- one local gs_task.sh run into $WD/local/NAME
WD=$SHARED/helpers/gen_suite; N=$1; SPEC=$2; REF=$3; shift 3
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_suite GS_J=1 JOBS=1
mkdir -p /tmp/bot/tmp/gen_suite; cd $WD/wt4
rm -rf $WD/local/$N; git worktree prune
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > /dev/null 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
S0=$(date +%s)
env "$@" research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" $WD/local/$N > $WD/local/$N.out 2>&1
echo "wall $(( $(date +%s) - S0 )) s" >> $WD/local/$N.out
