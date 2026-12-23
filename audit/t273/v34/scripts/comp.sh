#!/usr/bin/env bash
# comp.sh: own composition check of v34 landing.patch.
# A = 9a1333c2b2 + 11 parts in order (committed copies, read from 5b6a08845e's tree)
# B = 9a1333c2b2 + landing.patch;  C = 5b6a08845e;  also A26 = 26ab27ce75 + parts (land34's base)
set -euo pipefail
R=/tmp/bot/repo; W=/tmp/bot/t273/v34/comp; O=/tmp/bot/t273/v34/out/comp; P=/tmp/bot/t273/v34/post
L=research/data/signoff/v34/land34
PARTS="research/data/signoff/racemc_sd0/racemc_sd0.patch research/data/signoff/a115_raw/a115_raw.patch research/data/signoff/R1/rulefast/combined_at_a3cb.patch research/data/signoff/R1/ixrow_v2/ixrow_v2.patch research/data/benchclk/benchclk.patch research/data/benchclk/v2/benchclk_v2.patch research/data/signoff/sosize/v3/sosize_B_v34_combined.patch research/data/signoff/sosize/v4/derive_ro.patch $L/parts/rejudge_corners_v2.patch $L/parts/ixtwin.patch $L/parts/station_row_report.patch"
rm -rf $W; mkdir -p $W $O
for base in 9a1333c2b2 26ab27ce75; do
  for arm in parts landing; do
    d=$W/${arm}_$base; mkdir -p $d; git -C $R archive $base | tar -x -C $d
    if [ $arm = parts ]; then
      for p in $PARTS; do (cd $d && git apply --check $P/$p && git apply $P/$p) || { echo "FAIL apply $p at $base"; exit 3; }; done
    else
      (cd $d && git apply --check $P/$L/landing.patch && git apply $P/$L/landing.patch) || { echo "FAIL landing at $base"; exit 3; }
    fi
  done
  echo "== base $base: parts vs landing (diff -r, whole tree)"; diff -r $W/parts_$base $W/landing_$base && echo IDENTICAL
done
# files touched by parts
for p in $PARTS; do grep -E '^\+\+\+ b/' $P/$p | sed 's#^+++ b/##; s#\t.*##'; done | sort -u > $O/part_files.txt
grep -E '^\+\+\+ b/' $P/$L/landing.patch | sed 's#^+++ b/##; s#\t.*##' | sort -u > $O/landing_files.txt
echo "part files $(wc -l < $O/part_files.txt), landing files $(wc -l < $O/landing_files.txt)"; diff $O/part_files.txt $O/landing_files.txt && echo "same file set"
# C vs B: code (non-data) differences
d=$W/post; mkdir -p $d; git -C $R archive 5b6a08845e | tar -x -C $d
diff -rq $W/landing_9a1333c2b2 $d | sed "s#$W/##g" > $O/post_vs_landing_files.txt || true
wc -l < $O/post_vs_landing_files.txt
