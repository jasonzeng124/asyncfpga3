#!/usr/bin/env bash
# rtl.sh OUTDIR [CUTFALL 0|1] [LOGIC_PS] -- RTL check of the two-phase collatz (research/data/twophase/collatz_2p.v +
# cells/bd_tp.v) on col18 (17 calls) and col_wide_rev (16 calls), expected values from the C (kernel_oracle.sh), with
# research/tools/unroll_collatz/tb_rtl.v (the bench's call protocol; not edited) on the cells' simulation models
# (cells/rtl/*.v, cells/sim/bd_prims_sim.v: every LUT one BD_LUT6_PS + BD_ROUTE_PS arc).  LOGIC_PS (default 0): the
# datapath's output delayed by that much (TP_RTL_LOGIC_PS), so the matched delay has something to cover.  CUTFALL=1:
# the negative control, the matched delay's FALL cut to one element (rise unchanged).  Prints one line per vector file.
set -uo pipefail
O=$1; CF=${2:-0}; LP=${3:-0}; R=$(cd "$(dirname "$0")/../../.." && pwd); mkdir -p "$O"; O=$(cd "$O" && pwd)
D=$R/research/data/twophase
sed "s/parameter DELAY_ULOOP_CUTFALL = 0/parameter DELAY_ULOOP_CUTFALL = $CF/" "$D/collatz_2p.v" > "$O/kernel.v"
cat "$D/cells/bd_tp.v" >> "$O/kernel.v"
DEF=(); [ "$LP" != 0 ] && DEF=(-DTP_RTL_LOGIC_PS=$LP)
iverilog -gspecify -g2012 "${DEF[@]}" -o "$O/tb.vvp" "$R/research/tools/unroll_collatz/tb_rtl.v" "$O/kernel.v" "$R"/cells/rtl/*.v \
  "$R/cells/sim/bd_prims_sim.v" > "$O/iverilog.log" 2>&1 || { echo "iverilog FAILED ($O/iverilog.log)"; exit 1; }
for f in research/data/eventgraph/gate/col18.hex research/data/ouredge/col_wide_rev.hex; do
  b=$(basename "$f" .hex)
  ( cd "$R" && research/tools/fifteen/kernel_oracle.sh collatz < "$f" ) > "$O/$b.exp" || { echo "$b NO-ORACLE"; continue; }
  [ "$(grep -c . "$O/$b.exp")" = "$(grep -c . "$R/$f")" ] || { echo "$b NO-ORACLE"; continue; }
  vvp -n "$O/tb.vvp" +VEC="$R/$f" +EXP="$O/$b.exp" +N="$(grep -c . "$R/$f")" > "$O/$b.log" 2>&1
  echo "cutfall=$CF logic_ps=$LP $b: $(grep -E '^RTL (PASS|FAIL|TIMEOUT)' "$O/$b.log" || echo 'NO VERDICT') $(grep -c '^BAD' "$O/$b.log") bad"
done
