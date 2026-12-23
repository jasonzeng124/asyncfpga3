#!/bin/bash
# the round of start-tests at one stack patch: TAGSUFFIX STACKPATCH
set -uo pipefail
S=$1; P=$2; D=$SHARED/helpers/dyntool/keep/t3/drafts; R=/tmp/bot/tmp/wt_l341b/research/cluster/requests
B=/tmp/bot/tmp/l341b/bin
$B/st.sh f22clk342_$S $D/dynbuf_f22clk.sh 342 $P
$B/st.sh f20clk489_$S $D/dynbuf_f20clk.sh 489 $P
$B/st.sh ednarc8_$S $R/dynbuf_ednarc.sh 8 $P
[ "${WITH_PORTB:-1}" = 1 ] && $B/st.sh portb672_$S $D/dynbuf_f22clk.sh 672 $P
echo ST_ALL_DONE $(date -u +%T)
