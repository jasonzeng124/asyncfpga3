#!/usr/bin/env bash
# rtl2.sh OUTDIR [x1|x4] [CUTFALL 0|1] [LOGIC_PS] -- rtl.sh for the fix round's ring (research/data/twophase/ring_2p5.v
# + uloop_x1.v or uloop_x4.v + cells/bd_tp.v + cells/bd_tp2.v; README RESULT 2).  Otherwise rtl.sh: col18 and
# col_wide_rev, expected values from the C (kernel_oracle.sh), research/tools/unroll_collatz/tb_rtl.v on the cells'
# simulation models; LOGIC_PS = the datapath's output delayed by that much; CUTFALL=1 = the negative control.
set -uo pipefail
O=$1; X=${2:-x1}; CF=${3:-0}; LP=${4:-0}; R=$(cd "$(dirname "$0")/../../.." && pwd); mkdir -p "$O"; O=$(cd "$O" && pwd)
D=$R/research/data/twophase
sed "s/parameter DELAY_ULOOP_CUTFALL = 0/parameter DELAY_ULOOP_CUTFALL = $CF/" "$D/ring_2p5.v" > "$O/kernel.v"
cat "$D/uloop_$X.v" "$D/cells/bd_tp.v" "$D/cells/bd_tp2.v" >> "$O/kernel.v"
DEF=(); [ "$LP" != 0 ] && DEF=(-DTP_RTL_LOGIC_PS=$LP)
iverilog -gspecify -g2012 "${DEF[@]}" -o "$O/tb.vvp" "$R/research/tools/unroll_collatz/tb_rtl.v" "$O/kernel.v" "$R"/cells/rtl/*.v \
  "$R/cells/sim/bd_prims_sim.v" > "$O/iverilog.log" 2>&1 || { echo "iverilog FAILED ($O/iverilog.log)"; exit 1; }
for f in research/data/eventgraph/gate/col18.hex research/data/ouredge/col_wide_rev.hex; do
  b=$(basename "$f" .hex)
  ( cd "$R" && research/tools/fifteen/kernel_oracle.sh collatz < "$f" ) > "$O/$b.exp" || { echo "$b NO-ORACLE"; continue; }
  [ "$(grep -c . "$O/$b.exp")" = "$(grep -c . "$R/$f")" ] || { echo "$b NO-ORACLE"; continue; }
  vvp -n "$O/tb.vvp" +VEC="$R/$f" +EXP="$O/$b.exp" +N="$(grep -c . "$R/$f")" > "$O/$b.log" 2>&1
  echo "$X cutfall=$CF logic_ps=$LP $b: $(grep -E '^RTL (PASS|FAIL|TIMEOUT)' "$O/$b.log" || echo 'NO VERDICT') $(grep -c '^BAD' "$O/$b.log") bad"
done
