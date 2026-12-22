#!/bin/bash
# parse_am.py over the 5 full final-round reports on disk -> keep/am_rows_full.tsv
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan; : > keep/am_rows_full.tsv
while read name rd kv; do for c in 0.20 0.31; do python3 -I keep/parse_am.py $name $rd/ca/rule_$c/report.txt $kv $c >> keep/am_rows_full.tsv; done; done <<EOT
quadrec_u8m_s4 /tmp/bot/edge/quadrec_s4/bq/sizer/bq_quadrec_4/r5 /tmp/bot/edge/quadrec_s4/bq/hw/bq_quadrec_4/quadrec_kernel_bench.v
binary_search_hl37_s1 /tmp/bot/speed/cvc/lc/t1/runs/bq/sizer/bq_binary_search_1/r4 /tmp/bot/speed/cvc/lc/t1/runs/bq/hw/bq_binary_search_1/binary_search_kernel_bench.v
horner_u8m_s2 /tmp/bot/edge/horner_s2/bq/sizer/bq_horner_2/r5 /tmp/bot/edge/horner_s2/bq/hw/bq_horner_2/horner_kernel_bench.v
test_memory_12_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_12_s1/sizer/bq_test_memory_12_1/r4 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_12_s1/hw/bq_test_memory_12_1/test_memory_12_kernel_bench.v
test_memory_18_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_18_s1/sizer/bq_test_memory_18_1/r3 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_18_s1/hw/bq_test_memory_18_1/test_memory_18_kernel_bench.v
EOT
# 03:30 UTC: + hl37 branchloop s3, rebuilt here (keep/rebuild_branchloop.sh; sdf f85c9d49 = spec; lines == farm's)
for c in 0.20 0.31; do python3 -I keep/parse_am.py branchloop_hl37_s3 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/sizer/bq_branchloop_3/r4/ca/rule_$c/report.txt /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/hw/bq_branchloop_3/branchloop_kernel_bench.v $c >> keep/am_rows_full.tsv; done
