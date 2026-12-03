#!/usr/bin/env bash
# p3b.sh TCDIR: np_build_a18's proof 3 with a forced miss: v14_1b binary_search, TARGET_MHZ=100 (--freq 100), a sizer that
# never runs (/bin/false), PNR_TIMEOUT 3600: re-placed while the bench clock misses 100. From repo/ (claude/npnr).
D=~/dev2/proj/afpga-npnr; TCX=$1; O=$D/scratch/a18; B=$D/runs/a18p/p3b
cd $D/repo || exit 1
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 ALLOW_SLOW=1
unset NEXTPNR_SIZE_SET
TARGET_MHZ=100 PNR_TIMEOUT=3600 NEXTPNR_SIZER=/bin/false NEXTPNR_SIZER_DIR=$B/sizer TC=$TCX BQ_RUNS=$B BQ_LANE=a18p3b \
  nice -n 10 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > $O/p3b.txt 2>&1
L=$B/wt/a18p3b/cells/build/hw/binary_search_bench_gen/pnr.log
echo "P3b: $(tail -1 $O/p3b.txt | cut -c1-120); re-places $(grep -c 're-place: attempt [0-9] of 8 starts' $L); summary: $(tr '\n' ';' < $B/sizer/summary.txt); $(grep -o 'TIMING FAILED: [0-9.]* MHz < [0-9.]*' $L | head -1); fasm $(md5sum < $B/hw/bq_binary_search_1/binary_search_bench_gen.fasm 2>/dev/null | cut -c1-8)" >> $O/res.txt
echo "P3B DONE" >> $O/res.txt
