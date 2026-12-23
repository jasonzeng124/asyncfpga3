#!/bin/bash
# one local start of vdynr.sh (today's resume path) for a measurement; arg 1 = start index
cd /tmp/bot/tmp/wt_ckpt
export TMPDIR=/tmp/bot/tmp/ck TASK=${TASK:-19} VR_TAG=ck RQ=ck_local JOBS=${MJOBS:-2}
export RUNS=/tmp/bot/tmp/ck/m1/r OUT=/tmp/bot/tmp/ck/m1/out$1
mkdir -p $RUNS $OUT
echo "start $1 $(date -u +%FT%TZ) $(date +%s)" >> /tmp/bot/tmp/ck/m1/starts.log
bash research/data/validation/vdynr.sh
echo "end $1 $(date -u +%FT%TZ) $(date +%s)" >> /tmp/bot/tmp/ck/m1/starts.log
