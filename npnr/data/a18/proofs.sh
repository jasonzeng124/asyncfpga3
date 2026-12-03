#!/usr/bin/env bash
# proofs.sh TCDIR: np_build_a18's three proofs, run from repo/ (claude/npnr: the tree the farm job runs) with TCDIR,
# to get their expected results. P1: v14_1b binary_search rebuilt (sizer off); P2: the fixed 4-line edit
# (NEXTPNR_SIZE_SET); P3: a sizer that never runs (/bin/false), re-placed while the bench clock misses --freq 83.
D=~/dev2/proj/afpga-npnr; TCX=$1; O=$D/scratch/a18
cd $D/repo || exit 1
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 ALLOW_SLOW=1
unset NEXTPNR_SIZER NEXTPNR_SIZE_SET
SP=research/data/suite/board/v14_1b/binary_search.spec
B=$D/runs/a18p; mkdir -p $B
( TC=$TCX BQ_RUNS=$B/p1 BQ_LANE=a18p1 nice -n 10 research/tools/suite/board_rebuild.sh $SP > $O/p1.txt 2>&1
  echo "P1: $(tail -1 $O/p1.txt | cut -c1-160); bench $(grep -oP "(?<=Max frequency for clock 'fclk0_bufg': )[0-9.]+" $B/p1/wt/a18p1/cells/build/hw/binary_search_bench_gen/pnr.log | tail -1)" >> $O/res.txt ) &
( NEXTPNR_SIZE_SET=$D/repo/npnr/data/sizing/sizeset_v14bs1.tsv TC=$TCX BQ_RUNS=$B/p2 BQ_LANE=a18p2 nice -n 10 research/tools/suite/board_rebuild.sh $SP > $O/p2.txt 2>&1
  echo "P2: $(tail -1 $O/p2.txt | cut -c1-160); untrimmed fasm $(md5sum < $B/p2/hw/bq_binary_search_1/binary_search_bench_gen.fasm 2>/dev/null | cut -c1-8); $(grep -h 'sizer: NEXTPNR_SIZE_SET' $B/p2/wt/a18p2/cells/build/hw/binary_search_bench_gen/pnr.log | cut -c1-200 | sed 's#/[^ ]*/##')" >> $O/res.txt ) &
( PNR_TIMEOUT=3600 NEXTPNR_SIZER=/bin/false NEXTPNR_SIZER_DIR=$B/p3/sizer TC=$TCX BQ_RUNS=$B/p3 BQ_LANE=a18p3 nice -n 10 research/tools/suite/board_rebuild.sh $SP > $O/p3.txt 2>&1
  echo "P3: $(tail -1 $O/p3.txt | cut -c1-120); re-places $(grep -c 're-place: attempt [0-9] of 8 starts' $B/p3/wt/a18p3/cells/build/hw/binary_search_bench_gen/pnr.log); summary: $(tr '\n' ';' < $B/p3/sizer/summary.txt); $(grep -o 'TIMING FAILED: [0-9.]* MHz < [0-9.]*' $B/p3/wt/a18p3/cells/build/hw/binary_search_bench_gen/pnr.log | head -1)" >> $O/res.txt ) &
wait; echo "PROOFS DONE" >> $O/res.txt
