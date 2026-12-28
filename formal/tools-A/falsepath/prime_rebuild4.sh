#!/bin/bash
# formal A104 (on call 12-22): prime x2 seeds 1-4 rebuilt as vedge.sh step 1 does (board_rebuild.sh on the spec, the x2
# fixture as build/frontend/prime/comp, the vec file), one research worktree per seed at $REV.
set -uo pipefail
REV=${REV:-e77100a821}
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
one() {
  s=$1; W=/tmp/a-work/prime/wt$s; O=/tmp/a-work/prime/s$s; mkdir -p $O
  [ -d $W ] || git -C /tmp/rs worktree add -f --detach $W $REV -q
  cd $W
  export TMPDIR=/tmp/bot/tmp/a/s$s; mkdir -p $TMPDIR
  TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "s$s toolchain.sh FAILED"; return 1; }
  V=research/data/validation; FXD=build/frontend/prime/comp
  rm -rf $FXD && mkdir -p $FXD && cp $V/fixtures/frontend/prime/comp/* $FXD/
  [ -f $V/vec/prime.hex ] && [ ! -e kernels/prime ] && cp $V/vec/prime.hex research/data/suite/vec/prime.hex
  echo "s$s start $(date -u +%T) fixture $(md5sum < $FXD/handshake_transformed.mlir | cut -c1-8)"
  BQ_RUNS=$O/bq BQ_LANE=fa$s research/tools/suite/board_rebuild.sh $V/specs/x2/prime_s$s.spec > $O/rebuild.txt 2>&1 < /dev/null
  echo "s$s rc=$? $(date -u +%T) sdf $(md5sum < $O/bq/hw/bq_prime_$s/prime_bench_gen.sdf 2>/dev/null | cut -c1-8) spec $(grep '^SDF=' $V/specs/x2/prime_s$s.spec)"
  tail -2 $O/rebuild.txt
}
for s in 1 2 3 4; do one $s & sleep 5; done
wait
echo ALLDONE $(date -u +%T)
