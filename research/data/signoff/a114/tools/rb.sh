#!/usr/bin/env bash
# rb.sh SPEC LANE -- board_rebuild.sh of one spec in the a114 rebuild tree (npnr_a18), 3 cores
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/a114_tmp BQ_RUNS=/tmp/bot/runs/a114/bq BQ_LANE=$2 BQ_FASM_REPORT=1
cd /tmp/bot/tmp/wt_a114_rb
echo "start $1 $(date -u +%FT%TZ)"
taskset -c 16,17,18 research/tools/suite/board_rebuild.sh "$1"
echo "rc=$? end $(date -u +%FT%TZ)"
