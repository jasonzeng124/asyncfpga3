#!/usr/bin/env bash
# final_census.sh -- census tables over cens.log + cens2.log (head f21ecea3e632 vs cov34 v1 b6243e8bd180) and cens3_v2.log (v2 rerun)
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/cov34/keep/census; S=/tmp/bot/tmp/cov34/scripts
python3 $S/cens_summary.py $K/cens.log $K/cens2.log > $K/summary_all.txt 2>&1
cat $K/cens.log $K/cens2.log > /tmp/bot/tmp/cov34_t/cens_all.log
python3 $S/rc_table.py /tmp/bot/tmp/cov34_t/cens_all.log $K/rc_table_all.tsv
python3 $S/cens_summary.py $K/cens3_v2.log > $K/summary_v2.txt 2>&1
wc -l $K/rc_table_all.tsv; head -1 $K/summary_all.txt | cut -c1-120
