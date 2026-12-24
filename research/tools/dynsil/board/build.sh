#!/usr/bin/env bash
# build.sh KERNEL OUT [SEED] -- the BOARD version of research/tools/dynsil/build.sh: Dynamatic's circuit for KERNEL,
# made exactly as research/tools/suite/dyn_all.sh makes it (hw.mlir's md5 must equal
# research/data/suite/dynamatic/routed/K/hw_mlir_md5.txt), inside research/tools/dynsil/board/board_wrap.py's two-clock
# board wrapper (kernel on FCLK1, AXI3 slave on FCLK0), checked zero-delay, then routed by route.sh (dyn_route.sh's
# flags, --seed SEED, default 1) into a bitstream.
# Vectors (collatz): research/data/eventgraph/gate/col18.hex (the estimator's 17 calls) FOLLOWED BY
# research/data/dynsil/col_wide.hex (16 calls whose trajectories peak in [2^24, 2^31)) = OUT/vec.hex, 33 calls; expected
# results from the C (research/tools/dynsil/oracle.sh) = OUT/vec.exp; expected cycles = the estimator's for the first 17
# (dynamatic_est.py, checked against the exported Verilog by dyn_vsim.py) and C result + 2 for the rest (est_combine.py)
# = OUT/est_all.txt.
# Zero-delay RTL check (wrapper + export + gen_host_board.py's AXI host): every call right (judge.py) and the frequency
# counter within 2 counts, at FCLK1 10 ns and 7.3 ns (FCLK0 10 ns).
# Writes OUT/{hw.mlir, v/, dynb_top.v, kernel, host/, est.txt, est_all.txt, vsim.txt, vec.hex, vec.exp, nwords, rtl/,
# route/}.
set -euo pipefail
K=$1; mkdir -p "$2"; W=$(cd "$2" && pwd); SEED=${3:-1}
R=$(cd "$(dirname "$0")/../../../.." && pwd); D=$R/research/tools/dynsil; B=$D/board
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
NEXTPNR=${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}
DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt
REC=$R/research/data/suite/dynamatic/routed/$K
"$R/cells/verify/toolchain.sh" "$NEXTPNR" > "$W/toolchain.check" 2>&1 || { echo "$K: toolchain.sh FAILED"; exit 1; }
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
"$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2> "$W/dopt.err"
"$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err"
"$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" \
    > "$W/export_impl.mlir" 2>> "$W/dopt.err"
"$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err"
m=$(md5sum < "$W/hw.mlir" | cut -c1-32); mr=$(cut -c1-32 "$REC/hw_mlir_md5.txt")
[ "$m" = "$mr" ] || { echo "$K: hw.mlir md5 $m, the record's $mr: not the circuit the headline routed"; exit 1; }
echo "$m" > "$W/hw_mlir_md5.txt"
rm -rf "$W/v"; python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1
case $K in
  collatz) V=research/data/eventgraph/gate/col18.hex; VW=research/data/dynsil/col_wide.hex; LAW=2;;
  *) echo "$K: no vector files chosen in board/build.sh"; exit 1;;
esac
cat "$R/$V" "$R/$VW" > "$W/vec.hex"
( cd "$R" && python3 research/tools/suite/dynamatic_est.py "$K" "$V" ) > "$W/est.txt" 2>&1
python3 "$R/research/tools/suite/dyn_vsim.py" "$W/v" "$K" "$W/est.txt" --buffered "$W/export.mlir" --vectors "$R/$V" \
    > "$W/vsim.txt" 2>&1 || { echo "$K: dyn_vsim FAILED: $(tail -1 "$W/vsim.txt")"; exit 1; }
"$D/oracle.sh" "$K" < "$W/vec.hex" > "$W/vec.exp"
python3 "$B/est_combine.py" "$W/est.txt" "$W/vec.exp" "$LAW" > "$W/est_all.txt"
python3 "$B/board_wrap.py" "$W/v/$K.v" "$K" > "$W/dynb_top.v" 2> "$W/wrap.log"
echo "$K" > "$W/kernel"
NW=$(grep -oP '\d+(?= argument words)' "$W/wrap.log"); echo "$NW" > "$W/nwords"
python3 "$B/gen_host_board.py" "$W/host"
# zero-delay RTL check of the whole board design (kernel + bridge + the AXI host), at two FCLK1 periods
mkdir -p "$W/rtl"; echo 'module tb; dynb_top top_i (); endmodule' > "$W/rtl/tb.v"
iverilog -g2012 -o "$W/rtl/sim" -s tb "$W/rtl/tb.v" "$W/dynb_top.v" "$W"/v/*.v "$W/host/dynb_ps7_rtl.v" \
    "$W/host/dynb_ps7.v" > "$W/rtl/compile.log" 2>&1
for P in 10000 7300; do
  vvp -n "$W/rtl/sim" +FCLK_PS=$P +NWORDS="$NW" +VECFILE="$W/vec.hex" +TCALL=4000 > "$W/rtl/rtl_$P.log" 2>&1 || true
  python3 "$D/judge.py" "$W/rtl/rtl_$P.log" "$W/vec.exp" "$W/est_all.txt" > "$W/rtl/judge_$P.txt" \
      || { echo "$K: RTL check FAILED at $P ps"; cat "$W/rtl/judge_$P.txt"; exit 1; }
  grep -q "DYNFREQ.* ok=1" "$W/rtl/rtl_$P.log" || { echo "$K: RTL frequency counter FAILED at $P ps"; grep DYNFREQ "$W/rtl/rtl_$P.log"; exit 1; }
  echo "rtl $P ps: $(head -1 "$W/rtl/judge_$P.txt") | $(grep -o 'DYNFREQ.*' "$W/rtl/rtl_$P.log")"
done | tee "$W/rtl/summary.txt"
grep -c "VERDICT PASS" "$W/rtl/summary.txt" | grep -qx 2 || { echo "$K: RTL check FAILED"; exit 1; }
"$B/route.sh" "$W" "$W/route" "$SEED"
