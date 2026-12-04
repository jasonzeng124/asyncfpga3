#!/usr/bin/env bash
# rtl.sh KERNEL_V OUTDIR -- RTL check of a hand-written collatz kernel on col18 (17 calls) and col_wide_rev (16 calls),
# expected values from the C (research/tools/fifteen/kernel_oracle.sh), tb_rtl.v here; prints one line per vector file.
set -uo pipefail
V=$(readlink -f "$1"); O=$2; R=$(cd "$(dirname "$0")/../../.." && pwd); mkdir -p "$O"; O=$(cd "$O" && pwd)
iverilog -gspecify -g2012 -o "$O/tb.vvp" "$R/research/tools/unroll_collatz/tb_rtl.v" "$V" "$R"/cells/rtl/*.v \
  "$R/cells/sim/bd_prims_sim.v" > "$O/iverilog.log" 2>&1 || { echo "$V: iverilog FAILED ($O/iverilog.log)"; exit 1; }
for f in research/data/eventgraph/gate/col18.hex research/data/ouredge/col_wide_rev.hex; do
  b=$(basename "$f" .hex)
  ( cd "$R" && research/tools/fifteen/kernel_oracle.sh collatz < "$f" ) > "$O/$b.exp" || { echo "$b NO-ORACLE"; continue; }
  [ "$(grep -c . "$O/$b.exp")" = "$(grep -c . "$R/$f")" ] || { echo "$b NO-ORACLE"; continue; }
  vvp -n "$O/tb.vvp" +VEC="$R/$f" +EXP="$O/$b.exp" +N="$(grep -c . "$R/$f")" > "$O/$b.log" 2>&1
  echo "$(basename "$V") $b: $(grep -E '^RTL (PASS|FAIL|TIMEOUT)' "$O/$b.log" || echo 'NO VERDICT')"
done
