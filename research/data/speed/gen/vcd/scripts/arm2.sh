#!/usr/bin/env bash
# arm2.sh TREE SCRIPT HW D OUT VEC [ENV=..] -- run TREE/research/tools/eventgraph/SCRIPT on HW/D into OUT, timed (/usr/bin/time -v -> OUT.time)
set -uo pipefail
T=$1; SC=$2; HW=$3; D=$4; O=$5; V=$6; shift 6
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd
for kv in "$@"; do export "$kv"; done
rm -rf "$O"; mkdir -p "$O"
echo "$(date -u +%FT%TZ) start $T $SC $HW $D $O $V $*" > "$O.arm"
/usr/bin/time -v -o "$O.time" "$T/research/tools/eventgraph/$SC" "$HW" "$D" "$O" "$V" > "$O.out" 2>&1
echo "$(date -u +%FT%TZ) rc=$? done" >> "$O.arm"
