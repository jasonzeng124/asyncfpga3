#!/usr/bin/env bash
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt && TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd BQ_RUNS=/tmp/bot/runs/gen_vcd/bq BQ_LANE=gvdm /usr/bin/time -v -o /tmp/bot/runs/gen_vcd/rb/divmods_s1.time research/tools/suite/board_rebuild.sh research/data/suite/board/v20/divmods_s1.spec > /tmp/bot/runs/gen_vcd/rb/divmods_s1.txt 2>&1
echo "$(date -u +%FT%TZ) divmods rebuild rc=$?" >> /tmp/bot/runs/gen_vcd/rb/divmods_s1.txt
