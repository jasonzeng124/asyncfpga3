#!/bin/bash
# final.sh TAG BASE EXTRA_PATCH... -- land341b: the v34.1b stack = the n6 parts (keep/parts, order of README section 1) +
# EXTRA_PATCHes (rev2fix P1-P4, divack4 last), FULL checkout at BASE in $WT (default /tmp/bot/tmp/wt_l341b), then every
# check (checks.sh all sections) and v33_check on that tree. Start-tests are run separately (st2.sh).
set -uo pipefail
TAG=$1; BASE=$2; shift 2
K=$(dirname $(dirname $(readlink -f $0))); P=$K/parts
FULL=1 WT=${WT:-/tmp/bot/tmp/wt_l341b} bash $K/bin/stack2.sh $TAG $BASE $P/racehole_v34p1.patch $P/carrydi_carry4_di_arcs.patch \
  $P/dynwave_dynsta_xray_delay_recut.patch $P/b2t_carrydi_tests.patch $P/dyntool_portb_readfirst.patch $P/b1_test_readfirst.patch \
  $P/dyntool_dynsta_clockband_landing.patch $P/dynwave_route_body_lc_all.patch $P/b5_ceret_both.patch $P/b6_v4_size_step.patch "$@" || exit 1
grep -q 'STACK STOPPED' /tmp/bot/tmp/l341b/stacks/$TAG/stack.txt && exit 1
WT=${WT:-/tmp/bot/tmp/wt_l341b} bash $K/bin/checks.sh $TAG
C=/tmp/bot/tmp/l341b/stacks/$TAG/checks
( cd ${WT:-/tmp/bot/tmp/wt_l341b} && . research/data/v33/v33_code.sh && v33_check ) > $C/v33.txt 2>&1
echo "$(date -u +%T) v33_check rc=$? | $(tail -1 $C/v33.txt)" | tee -a $C/summary.txt
