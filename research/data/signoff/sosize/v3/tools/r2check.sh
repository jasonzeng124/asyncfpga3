#!/usr/bin/env bash
# B_v34's signoff_verdict.sh (no CA_FAST memo: fresh processes) on the e2e's round-2 route, where the sizer's dip gate
# failed closed on A'j ucmpi2 (walk_derive inconsistency): does the verdict's joindip fail closed there too?
. /tmp/bot/tmp/s3/env.sh
O=/tmp/bot/tmp/s3/r2check
PYTHONPATH=$TC/openxc7-src/prjxray python3 /tmp/bot/tmp/wt_sov3/cells/gls/fid/xray_delay.py --routed $O/routed.json \
  --sdf $O/nextpnr.sdf --out $O/xray.sdf > $O/xray.log 2>&1 || { echo "xray_delay failed"; exit 1; }
/tmp/bot/tmp/wt_sov3/research/tools/verdict/signoff_verdict.sh $O/routed.json $O/xray.sdf $O/v > $O/verdict.txt 2>&1
tail -1 $O/verdict.txt; cat $O/v/time.txt; cat $O/v/joindip.log
