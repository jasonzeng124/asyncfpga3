#!/bin/bash
# cbc_check.sh FX OUTDIR -- on-merges with the cluster dynamatic-opt vs the CBC build; prints "same|DIFF|FAIL FX"
FX=$1; O=$2; mkdir -p "$O"; DYN=$HOME/dynamatic
A=(--handshake-set-buffering-properties=version=fpga20 "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json")
$DYN/build/bin/dynamatic-opt "$FX" "${A[@]}" > "$O/a.mlir" 2> "$O/a.err"; ra=$?
$SHARED/dynbuf_tc/bin/dynamatic-opt "$FX" "${A[@]}" > "$O/b.mlir" 2> "$O/b.err"; rb=$?
if [ $ra != 0 ] || [ $rb != 0 ]; then echo "FAIL($ra,$rb) $FX"; elif cmp -s "$O/a.mlir" "$O/b.mlir"; then echo "same $FX"; else echo "DIFF $FX"; fi
rm -f "$O/a.mlir" "$O/b.mlir"
