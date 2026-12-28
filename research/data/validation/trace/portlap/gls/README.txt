# portlap GLS A/B (test_memory_12 s1, untrimmed routes, one seed). Run from $WD/wt with SHARED set:
#   GLS_R=$WD/wt TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/portlap keep/gls/meas_dump.sh HW test_memory_12 \
#       $WD/wt/research/data/suite/vec/test_memory_12.hex G
#   SHARED=$SHARED python3 keep/gls/calltrace.py G HW/test_memory_12_bench_gen_routed.json > G/calltrace.txt
#   SHARED=$SHARED python3 keep/gls/rawhops.py G HW/test_memory_12_bench_gen_routed.json 1 > G/rawhops_call1.txt
# base HW = $SHARED/helpers/valslow/bq/test_memory_12_s1/hw/bq_test_memory_12_1  (sdf 36c65f86)
# knob HW = $WD/bq/test_memory_12_s1_pd1/hw/bq_test_memory_12_1                  (BDC_MEM_PORTDONE=1, same spec + seed)
# meas_dump.sh = research/data/validation/trace/valslow/meas_dump.sh with R taken from GLS_R; calltrace.py / rawhops.py
# = valslow's committed copies (they import $SHARED/helpers/valslow/wt/research/tools/itercost read-only).
