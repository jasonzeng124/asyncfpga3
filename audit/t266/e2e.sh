#!/usr/bin/env bash
# T266: research/tools/suite/suite_x4.sh (flow v30, unmodified) end to end on one (kernel, seed) in its OWN clean worktree
# of commit C (default ca6b90703a, the v30 adoption), NO fusion caps in the environment (the default under test), the
# request environment of research/data/pred8v29/pred8_v29.sh (its export line, copied below), TC = npnr_a18 with
# cells/verify/toolchain.sh passing.  Fresh build/frontend from cloud/fixtures/frontend (as the request bodies do).
# usage: e2e.sh K S [C]  -> /tmp/bot/t266/e2e/K_S.txt (task line, result.txt, result_x2.txt, each form's result line,
#        the default fixture's md5 before / after against cloud/fixtures)
K=$1; S=$2; C=${3:-ca6b90703a}; WT=/tmp/bot/we_${K}_$S; O=/tmp/bot/t266/e2e; mkdir -p $O
git -C /tmp/bot/repo worktree add -f --detach $WT $C -q 2>/dev/null || true
cd $WT || exit 1
[ -e dynamatic ] || ln -s /home/afpga/dynamatic dynamatic
rm -rf build/frontend; mkdir -p build/frontend/$K/comp
cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/
export TC=$SHARED/research_tc/npnr_a18 RUNS=/tmp/bot/t266/runs_${K}_$S
unset BDC_MAX_FUSE_NODES BDC_RING_FUSE_MAX NEXTPNR_ASYNC_GRAPH
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1
OUT=$O/${K}_$S.txt
echo "head $(git rev-parse --short HEAD) dirty=$(git status --porcelain | grep -v 'dynamatic\|^?? build' | wc -l) toolchain=$(bash cells/verify/toolchain.sh > $O/${K}_$S.tc.txt 2>&1; echo $?) caps_env=$(env | grep -c 'FUSE_NODES\|RING_FUSE_MAX') fixture_before=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8) start=$(date -u +%FT%TZ)" > $OUT
bash research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > $O/${K}_$S.summary.txt 2>&1
echo "exit $? end=$(date -u +%FT%TZ) fixture_after=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8) cloud=$(md5sum < cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8) p8fx=$(md5sum < cloud/fixtures/frontend_p8/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8)" >> $OUT
for f in "" _u4 _p8; do echo "result$f: $(cat $RUNS/suite/${K}_$S$f/result.txt 2>/dev/null)"; done >> $OUT
echo "result_x2: $(cat $RUNS/suite/${K}_$S/result_x2.txt 2>/dev/null)" >> $OUT
echo "E2EDONE $K $S" >> $O/done.txt
