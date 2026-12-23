#!/usr/bin/env bash
while kill -0 2288213 2>/dev/null; do sleep 15; done
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt && TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd BQ_RUNS=/tmp/bot/runs/gen_vcd/bq BQ_LANE=gvx4 /usr/bin/time -v -o /tmp/bot/runs/gen_vcd/rb/brl_s4_p8.time research/tools/suite/board_rebuild.sh research/data/pred8v29/specs/branchloop_s4.spec > /tmp/bot/runs/gen_vcd/rb/brl_s4_p8.txt 2>&1
echo "$(date -u +%FT%TZ) p8 rebuild rc=$?" >> /tmp/bot/runs/gen_vcd/rb/brl_s4_p8.txt
