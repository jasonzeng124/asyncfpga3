#!/usr/bin/env bash
# proof3.sh TCDIR OUTDIR: np_build_a17's reported re-place proof, run on the desktop for its expected md5s. v14_1b
# binary_search (seed 1, bench clock 77.74 MHz) with NEXTPNR_SIZER_FMIN=78 (misses), NEXTPNR_SIZER_REPLACE=1 (one
# re-place, seed 101) and NEXTPNR_SIZER=/bin/false (the sizer fails at once: the route stays as routed).
D=~/dev2/proj/afpga-npnr; TCX=$1; B3=$2; mkdir -p "$B3"
cd $D/wt/res17 || exit 1
. ~/.venvs/afpga/bin/activate
export ALLOW_SLOW=1 XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
NEXTPNR_SIZER=/bin/false NEXTPNR_SIZER_DIR=$B3/sizer NEXTPNR_SIZER_FMIN=78 NEXTPNR_SIZER_REPLACE=1 TC=$TCX BQ_RUNS=$B3 BQ_LANE=bq \
  nice -n 10 research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b/binary_search.spec > "$B3/replace.txt" 2>&1
grep -h "re-place\|sizer: \|Max frequency for clock 'fclk0" "$B3"/wt/bq/cells/build/hw/binary_search_bench_gen/pnr.log | cut -c1-200
echo "board_rebuild: $(tail -1 "$B3/replace.txt" | cut -c1-160)"
echo "untrimmed fasm $(md5sum < "$B3"/hw/bq_binary_search_1/binary_search_bench_gen.fasm 2>/dev/null | cut -c1-8)"
cat "$B3/sizer/summary.txt"; ls "$B3/sizer"
echo "P3 DONE"
