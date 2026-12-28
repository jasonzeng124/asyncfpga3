#!/bin/bash
# scan_edn22.sh ROUTES WT OUT -- the RTL scan (default wrapper) of every row of routes_edn22.tsv, x2 rows then x4 rows
# (dynsta_route.sh's VAL block: build/frontend/<K>/comp from the validation fixture, frontend_u4's
# handshake_transformed.mlir for x4), 2 at a time on CPUs 16-17; a row whose default fails gets a port-B run.
set -uo pipefail
RT=$1; export WT=$2; OUT=$3; S=/tmp/bot/tmp/dynbuf4/scripts; : > $OUT
sed -n '1,/^echo "rtl: /p' $WT/research/tools/dyn38/build38.sh > $WT/research/tools/dyn38/build38_rtl.sh
tail -1 $WT/research/tools/dyn38/build38_rtl.sh | grep -q '^echo "rtl: ' || { echo "cut failed"; exit 1; }
VF=$WT/research/data/validation/fixtures
for F in x2 x4; do
  for k in $(grep -v '^#' $RT | awk -F'\t' -v f=$F '$4 == f {print $2}' | sort -u); do
    mkdir -p $WT/build/frontend/$k/comp && cp $VF/frontend/$k/comp/* $WT/build/frontend/$k/comp/
    [ $F = x4 ] && cp $VF/frontend_u4/$k/comp/handshake_transformed.mlir $WT/build/frontend/$k/comp/handshake_transformed.mlir
  done
  grep -v '^#' $RT | awk -F'\t' -v f=$F 'BEGIN{OFS="\t"} $4 == f {print $1, $2, $4, $5, $7}' \
    | taskset -c 16-17 xargs -P 2 -L 1 bash -c "$S/rtl_one.sh \$0 \$1 \$2 \$3 \$4 0" >> $OUT
done
# port B for the rows whose default did not pass
awk -F'\t' '$9 != "VERDICT PASS"' $OUT > $OUT.fail
echo "default done $(date -u +%FT%TZ): $(grep -c . $OUT) rows, $(grep -c . $OUT.fail) not PASS"
