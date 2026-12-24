#!/bin/bash
# finish_s3.sh -- share_test_2 s3's board_rebuild (runs/s3_s7) ran without BQ_FASM_REPORT=1 and stopped at the placeholder
# fasm check (FASM=00000000), AFTER its sdf check passed (b78570a8) and every recorded trim applied.  This runs
# board_rebuild.sh's own remaining lines (67-88: fasm md5, the check with BQ_FASM_REPORT=1, bitstream, ffmux_scan, copy)
# on that build dir, with the variables board_rebuild.sh set, and writes the rebuild.txt gs_task's GS_BQ reads.
set -uo pipefail
T=/tmp/bot/tmp/gendport; R=$T/wt_run7; B=$R/research/tools/suite/board_rebuild.sh
SPEC=$R/research/data/tripfuse/board_comp/share_test_2_s3.spec
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 BQ_FASM_REPORT=1
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM)
RUNS=$T/runs/s3_s7/bq; N=bq_${K}_$S; D=${K}_bench_gen; H=$RUNS/hw/$N
cd "$R" || exit 1
"$R/cells/verify/toolchain.sh" > /dev/null 2>&1 || { echo "finish_s3: toolchain.sh FAILED"; exit 1; }
sdf=$(md5sum < "$H/$D.sdf" | cut -c1-8)
[ "$sdf" = "$WS" ] || { echo "finish_s3: sdf $sdf, not $WS"; exit 1; }
grep -q '^REFUSED' "$H/trim.log" && { echo "finish_s3: trims refused"; exit 1; }
cp $T/runs/s3_s7/rebuild.txt $T/runs/s3_s7/rebuild_orig.txt 2>/dev/null
{ echo "finish_s3.sh: board_rebuild.sh lines 67-88 rerun with BQ_FASM_REPORT=1 on $H (the first run stopped at the placeholder fasm check; sdf $sdf checked)"
  source <(sed -n '67,88p' "$B")
} > $T/runs/s3_s7/rebuild.txt 2>&1
cat $T/runs/s3_s7/rebuild.txt
