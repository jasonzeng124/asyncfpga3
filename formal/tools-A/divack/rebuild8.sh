#!/bin/bash
# formal A105 (on call 12-22, Q6/Q7): if_loop_3 and prime x2 seeds 1-4 rebuilt as board_rebuild.sh does on the shipped
# spec (spec sizes), but with research's divack.patch (research/data/divack/divack.patch) applied to bdc + corner_audit,
# committed locally in a detached base worktree. Purpose: the routed uhold LUT6_2 halves (site, pins) and the ack cut.
set -uo pipefail
REV=${REV:-17e4f2fe68}
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
B=/tmp/a-work/dvk/base
if [ ! -d $B ]; then
  git -C /tmp/rs worktree add -f --detach $B $REV -q
  (cd $B && git apply research/data/divack/divack.patch && git -c user.name=formal -c user.email=formal@local commit -qam "local: divack.patch (formal A105 check, not pushed)")
fi
BASE=$(git -C $B rev-parse HEAD); echo "base $BASE"
one() {
  k=$1; s=$2; W=/tmp/a-work/dvk/wt_${k}_$s; O=/tmp/a-work/dvk/${k}_s$s; mkdir -p $O
  [ -d $W ] || git -C /tmp/rs worktree add -f --detach $W $BASE -q
  cd $W
  export TMPDIR=/tmp/bot/tmp/a/${k}$s; mkdir -p $TMPDIR
  TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "$k s$s toolchain.sh FAILED"; return 1; }
  V=research/data/validation; FXD=build/frontend/$k/comp
  rm -rf $FXD && mkdir -p $FXD && cp $V/fixtures/frontend/$k/comp/* $FXD/
  [ -f $V/vec/$k.hex ] && [ ! -e kernels/$k ] && cp $V/vec/$k.hex research/data/suite/vec/$k.hex
  echo "$k s$s start $(date -u +%T) uhold-lines $(grep -c LUT6_2 bdc/compute.py)"
  BQ_RUNS=$O/bq BQ_LANE=dv$k$s research/tools/suite/board_rebuild.sh $V/specs/x2/${k}_s$s.spec > $O/rebuild.txt 2>&1 < /dev/null
  echo "$k s$s rc=$? $(date -u +%T) sdf $(md5sum < $O/bq/hw/bq_${k}_$s/${k}_bench_gen.sdf 2>/dev/null | cut -c1-8) spec $(grep '^SDF=' $V/specs/x2/${k}_s$s.spec)"
  tail -2 $O/rebuild.txt
}
for k in if_loop_3 prime; do for s in 1 2 3 4; do one $k $s & sleep 3; done; done
wait
echo ALLDONE $(date -u +%T)
