#!/bin/bash
# run_gls.sh ARM -- trace37's meas_dump.sh (paths -> the exitmerge worktree) + calltrace.py on gls/hw_ARM -> gls/ARM
G=/tmp/bot/tmp/exitmerge/gls; A=$1; export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/exitmerge
cd $SHARED/helpers/exitmerge/wt
TC=$SHARED/research_tc/npnr_a18 bash $G/scripts/meas_dump.sh $G/hw_$A binary_search research/data/suite/vec/binary_search.hex $G/$A > $G/$A.meas_dump.out 2>&1
python3 $G/scripts/calltrace.py $G/$A $G/hw_$A/binary_search_bench_gen_routed.json > $G/$A/calltrace.txt 2> $G/$A/calltrace.err
echo "$(date -u +%FT%TZ) $A done: $(cat $G/$A/annotate.txt 2>/dev/null)" >> $G/gls.log
