#!/bin/bash
# desktop reference for np_build_a20's proof: v14 binary_search s1, sizer off, tc/a20, on claude/npnr's tree; twice.
P=$HOME/dev2/proj/afpga-npnr; cd $P/repo
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
for i in 1 2; do
  TC=$P/tc/a20 ALLOW_SLOW=1 BQ_RUNS=$P/runs/a20ref/$i BQ_LANE=bq nice -n 10 research/tools/suite/board_rebuild.sh \
    research/data/suite/board/v14_1b/binary_search.spec > $P/scratch/a18chk/ref20_$i.txt 2>&1 &
done; wait
for i in 1 2; do echo "run $i: $(tail -1 $P/scratch/a18chk/ref20_$i.txt | cut -c1-120) | bench $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" $P/runs/a20ref/$i/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log | tail -1) | fasm $(md5sum < $P/runs/a20ref/$i/wt/bq/cells/build/hw/binary_search_bench_gen/binary_search_bench_gen.fasm | cut -c1-8)"; done
