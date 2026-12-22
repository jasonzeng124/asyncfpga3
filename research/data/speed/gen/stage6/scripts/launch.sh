#!/bin/bash
# launch.sh NAME SPEC REF [ENV...] -- one local gs_task_keep.sh run (gen_suite's body, big files kept) into
# /tmp/bot/runs/gen_s6/local/NAME, with this helper's worktree generator (stage 6 edits).  As gen_suite's launch4.sh.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
WD=$SHARED/helpers/gen_s6; N=$1; SPEC=$2; REF=$3; shift 3
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_s6 GS_J=1 JOBS=1 GS_KEEP=1
L=/tmp/bot/runs/gen_s6/local; mkdir -p $TMPDIR $L; cd /tmp/bot/runs/gen_s6/wt_run
rm -rf $L/$N; git worktree prune
BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $L/$N.toolchain 2>&1 || { echo "toolchain.sh FAILED" > $L/$N.out; exit 1; }
S0=$(date +%s)
env "$@" research/data/speed/gen/suite/gs_task_keep.sh "$SPEC" "$REF" $L/$N > $L/$N.out 2>&1
echo "wall $(( $(date +%s) - S0 )) s" >> $L/$N.out
