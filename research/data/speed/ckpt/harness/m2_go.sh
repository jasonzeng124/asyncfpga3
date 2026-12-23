#!/bin/bash
# one local start of vdynr.sh (today's resume path) for a measurement; arg 1 = start index
cd /tmp/bot/tmp/wt_ckpt
export TMPDIR=/tmp/bot/tmp/ck TASK=${TASK:-19} VR_TAG=ck2 RQ=ck_local JOBS=${MJOBS:-2}
export RUNS=/tmp/bot/tmp/ck/m2/r OUT=/tmp/bot/tmp/ck/m2/out$1
mkdir -p $RUNS $OUT
echo "start $1 $(date -u +%FT%TZ) $(date +%s)" >> /tmp/bot/tmp/ck/m2/starts.log
bash /tmp/bot/tmp/ck/m2/vdynr_ck.sh
echo "end $1 $(date -u +%FT%TZ) $(date +%s)" >> /tmp/bot/tmp/ck/m2/starts.log
