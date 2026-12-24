#!/bin/bash
# launch_v5.sh NAME K F SPEC REF [ENV...] -- one local gs_task.sh run of a validation route into $WD/local/NAME, after
# gensuite_v.sh's prelude (vedge.sh's fixture and vector copies) in the helper's worktree
WD=$SHARED/helpers/gen_suite; N=$1; K=$2; F=$3; SPEC=$4; REF=$5; shift 5
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_suite GS_J=1 JOBS=1
mkdir -p /tmp/bot/tmp/gen_suite; cd /tmp/bot/tmp/gen_suite/wt5 || exit 1
rm -rf $WD/local/$N; git worktree prune; mkdir -p $WD/local/$N.pre
V=research/data/validation
{ grep -qx "$K" research/tools/suite/kernels.txt && { echo "status=NO-CHECK reason=$K-is-a-suite-kernel"; exit 1; }
  FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
    && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
    || { echo "status=NO-CHECK reason=fixture-copy-$K-$F"; exit 1; }
  if [ -f $V/vec/$K.hex ]; then
    [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=NO-CHECK reason=vec-copy"; exit 1; }
  fi
  echo "prelude ok: fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8)"; } > $WD/local/$N.pre/prelude.txt 2>&1 || exit 1
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > /dev/null 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
S0=$(date +%s)
env "$@" research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" $WD/local/$N > $WD/local/$N.out 2>&1
echo "wall $(( $(date +%s) - S0 )) s" >> $WD/local/$N.out
