#!/bin/bash
# localrun.sh K S -- flow v30 (vbuild.sh's export line, minus the farm memo: AUTO_PROVED_RW unset) on K seed S in the
# rommem worktree, through research/tools/suite/suite_one.sh K S NDRAWS MAXIT.  Vectors from research/data/rommem/vec.
K=$1; S=$2; ND=${3:-4}; MI=${4:-4}
WD=$SHARED/helpers/rommem; cd $WD/wt || exit 1
export TMPDIR=/tmp/bot/tmp/rommem RUNS=$WD/runs; mkdir -p $RUNS $TMPDIR
NT=$SHARED/research_tc/npnr_a18; export TC=$NT
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr not 8eb763d9512916cd"; exit 1; }
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $RUNS/toolchain_${K}_$S.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
unset NEXTPNR_ASYNC_GRAPH
$WD/scripts/prepwt.sh sl_${K}_$S > $RUNS/prepwt_${K}_$S.txt 2>&1 || { echo "prepwt FAILED"; cat $RUNS/prepwt_${K}_$S.txt; exit 1; }
cp research/data/rommem/vec/$K.hex research/data/suite/vec/$K.hex
export CA_JOBS=${JOBS:-2} DRAW_JOBS=${JOBS:-2} PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1
echo "localrun $K s$S: worktree $(git rev-parse --short HEAD) + uncommitted rommem files copied into lane sl_${K}_$S ($(cat $RUNS/prepwt_${K}_$S.txt)); fixture md5 $(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16); start $(date -u +%FT%TZ)" > $RUNS/task_${K}_$S.txt
research/tools/suite/suite_one.sh "$K" "$S" $ND $MI > $RUNS/summary_${K}_$S.txt 2>&1
echo "end $(date -u +%FT%TZ)" >> $RUNS/task_${K}_$S.txt
