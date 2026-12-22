#!/bin/bash
# fe1x.sh LANE K F (fe1.sh + formal's gy7 / gv1 / gx129 kernels from $T/src/xk.tar) -- one frontend run: the lane's tree ($T/src/LANE.tar = bdc + kernels: base = HEAD 91c8d404a9, v1 / v2 =
# HEAD + that variant's landing patch) in a fresh scratch dir, kernel K, form F (x2 / u4 = FE_UNROLL_N=4 / p8 = FE_PRED_K=8 /
# u8 = FE_UNROLL_N=8), Dynamatic linked from /tmp/bot/repo/dynamatic. Keeps rc, log.txt, comp/ in $T/fe/LANE/K_F/.
# Extra environment (e.g. FE_EXITMERGE_NEG) is passed through. Prints one line.
LANE=$1; K=$2; F=$3; T=/tmp/bot/tmp/emland
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; u8) E=FE_UNROLL_N=8;; n1) E=FE_UNROLL_N=1;; *) echo "$K $F BAD-FORM"; exit 1;; esac
S=$(mktemp -d $T/scr.XXXXXX); tar -x -C "$S" -f $T/src/$LANE.tar; tar -x -C "$S" -f $T/src/xk.tar; ln -s "$(readlink -f /tmp/bot/repo/dynamatic)" "$S/dynamatic"
cd "$S" || exit 1
t0=$(date +%s); env $E TMPDIR=$T timeout 1800 bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?; t1=$(date +%s)
O=${OUTROOT:-$T/fe/$LANE}/${K}_$F; rm -rf "$O"; mkdir -p "$O"; echo "$rc $((t1-t0))" > "$O/rc"; cp log.txt "$O/log.txt"
[ -d build/frontend/$K/comp ] && cp -r build/frontend/$K/comp "$O/comp"
H=build/frontend/$K/comp/handshake_transformed.mlir
echo "$LANE $K $F rc=$rc t=$((t1-t0))s md5=$([ -s $H ] && md5sum < $H | cut -c1-8) :: $(tail -1 build/frontend/$K/comp/exitmerge.txt 2>/dev/null | cut -c1-300)"
cd /; rm -rf "$S"
