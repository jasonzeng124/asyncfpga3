#!/bin/bash
# the 5 shipped routes with a full final sizer round on disk (rebuilt earlier by other helpers; sdf = the spec's SDF).
# Small routes first, with the control (ctl: must reproduce the round's lines.tsv); the two big x8 routes rule-off only.
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
export WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
keep/rerun_ca.sh binary_search_hl37_s1 /tmp/bot/speed/cvc/lc/t1/runs/bq/sizer/bq_binary_search_1/r4 research/data/tripfuse/board_cutall/binary_search_s1.spec
keep/rerun_ca.sh test_memory_12_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_12_s1/sizer/bq_test_memory_12_1/r4 research/data/validation/specs/x2/test_memory_12_s1.spec
keep/rerun_ca.sh test_memory_18_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_18_s1/sizer/bq_test_memory_18_1/r3 research/data/validation/specs/x2/test_memory_18_s1.spec
MODES=nom keep/rerun_ca.sh quadrec_u8m_s4 /tmp/bot/edge/quadrec_s4/bq/sizer/bq_quadrec_4/r5 research/data/unroll8/specs/quadrec_s4.spec
MODES=nom keep/rerun_ca.sh horner_u8m_s2 /tmp/bot/edge/horner_s2/bq/sizer/bq_horner_2/r5 research/data/unroll8/specs/horner_s2.spec
echo ALLDONE $(date -u +%T)
