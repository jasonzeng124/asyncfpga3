#!/bin/bash
# rebuild_tf.sh WORKTREE OUTDIR SPEC... -- audit T262: board_rebuild.sh (research's, the route under test) on each
# tripfuse spec (research/data/tripfuse/board/<spec>.spec) in turn; report to OUTDIR/<spec>.rebuild.txt, routed json /
# sdf under OUTDIR/bq.
W=$1; O=$2; shift 2; mkdir -p "$O"; cd "$W" || exit 1
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH
for s in "$@"; do
  K=$(sed -n 's/^K=//p' research/data/tripfuse/board/$s.spec | head -1)
  for fx in frontend frontend_u4; do
    [ -f cloud/fixtures/$fx/$K/comp/handshake_transformed.mlir ] || continue
    mkdir -p build/$fx/$K/comp; cp cloud/fixtures/$fx/$K/comp/handshake_transformed.mlir build/$fx/$K/comp/
  done
  date -u +%FT%TZ > "$O/$s.start"
  PNR_TIMEOUT=21600 BQ_RUNS=$O/bq BQ_LANE=rb research/tools/suite/board_rebuild.sh research/data/tripfuse/board/$s.spec > "$O/$s.rebuild.txt" 2>&1 < /dev/null
  date -u +%FT%TZ > "$O/$s.end"
done
