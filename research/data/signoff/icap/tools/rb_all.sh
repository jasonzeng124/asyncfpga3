#!/usr/bin/env bash
# icap: rebuild the 4 chosen shipped routes one at a time (10 GB budget), clean tree at origin/claude/research
cd /tmp/bot/tmp/wt_icap_rb || exit 1
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/icap_tmp \
  BQ_RUNS=/tmp/bot/runs/icap/bq BQ_LANE=icap1
for s in ${RB_LIST:-gather_s4 mul_example_s1 memsum_s1 binary_search_s1}; do
  echo "$(date -u +%FT%TZ) start $s"
  taskset -c 21-23 /usr/bin/time -v -o /tmp/bot/runs/icap/rb/$s.time research/tools/suite/board_rebuild.sh \
    research/data/tripfuse/board_cutall/$s.spec > /tmp/bot/runs/icap/rb/$s.txt 2>&1
  echo "$(date -u +%FT%TZ) $s rc=$? $(tail -2 /tmp/bot/runs/icap/rb/$s.txt | tr '\n' ' ')"
done
