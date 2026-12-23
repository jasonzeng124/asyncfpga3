#!/bin/bash
# rb.sh TREE SPEC BQDIR LANE [fresh] -- board_rebuild.sh of TREE on SPEC (npnr_a18), timed; fresh: --fresh with a private
# rcache dir (never writes the shared cache)
T=$1; SPEC=$(readlink -f "$2"); BQ=$3; LANE=$4; FR=${5:-}
mkdir -p "$BQ"; BQ=$(cd "$BQ" && pwd); cd "$T" || exit 1
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/rf/t BQ_FASM_REPORT=1 COLUMNS=1000
[ -n "$FR" ] && export RCACHE_DIR=/tmp/bot/tmp/rf/rcache_priv
echo "rb $(date -u +%FT%TZ) tree $T head $(git rev-parse --short=10 HEAD) dirty $(git diff --stat | tail -1) spec $SPEC fresh=${FR:-0} nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" > "$BQ/rb_task.txt"
/usr/bin/time -f "%e %U %S %M" -o "$BQ/time.txt" env BQ_RUNS="$BQ" BQ_LANE="$LANE" taskset -c 16-18 \
  research/tools/suite/board_rebuild.sh ${FR:+--fresh} "$SPEC" > "$BQ/rebuild.txt" 2>&1 < /dev/null
echo "rc=$? end $(date -u +%FT%TZ)" >> "$BQ/rb_task.txt"
