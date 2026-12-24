#!/bin/bash
# vq.sh B OUTDIR P:M ... -- vvp references one after another (one core)
B=$1; OD=$2; shift 2
for pm in "$@"; do R=$SHARED/helpers/gen_s5/wt $SHARED/helpers/gen_s5/scripts/run_vvp.sh $B ${pm%%:*} ${pm##*:} $OD > /dev/null 2>&1; done
