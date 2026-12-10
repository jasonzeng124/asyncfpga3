#!/usr/bin/env bash
# rtl_check.sh KERNEL MLIR WORK -- RTL (research/tools/suite/rtl_bench.sh, the cells' simulation models, zero wire
# delay) of the handshake MLIR against KERNEL's C: the vectors and the oracle are the ones suite_one.sh picks for the
# kernel (the same case table, copied), the expected values are compiled from the C at run time (never recorded from a
# run), with the BDC_* knobs of flow v15's export line (research/cluster/requests/suite13t_s5a_v15u2.sh), BDC_AUTO=1.
# Prints rtl_bench.sh's line.  The repo root is this script's ../../..; MLIR may be anywhere.
set -uo pipefail
K=$1; M=$(readlink -f "$2"); W=$3; mkdir -p "$W"; W=$(cd "$W" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd)
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  isprime) V=research/data/alltable/isp17.hex; OR="research/tools/fifteen/kernel_oracle.sh isprime";;
  gcd) V=research/data/suite/vec/gcd8.hex; OR="research/data/gcd_draws/gcd_oracle.sh";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex
     OR="research/tools/suite/oracle.sh $K";;
esac
MEMEXP=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then   # memory vectors: suite_one.sh's memory oracle and read-back
  ( cd "$R" && ORACLE_RUNS=${GATE_NRUNS:-2} ORACLE_MEMOUT="$W/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > "$W/exp.txt" 2> "$W/oracle.err" || { echo "$K rtl NO-ORACLE ($(head -1 "$W/oracle.err"))"; exit 2; }
  MEMEXP=$W/memexp.txt
else
  ( cd "$R" && $OR < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err" || { echo "$K rtl NO-ORACLE ($(head -1 "$W/oracle.err"))"; exit 2; }
  [ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "$K rtl NO-ORACLE (line count)"; exit 2; }
fi
export BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2
RTL_MLIR=$M "$R/research/tools/suite/rtl_bench.sh" "$K" "$R/$V" "$W/exp.txt" "$W/rtl" $MEMEXP
