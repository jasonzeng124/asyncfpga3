#!/bin/bash
# fe1.sh LANE K F -- (land4gh; emland's fe1.sh) one frontend run of the lane's tree ($T/src/LANE.tar = bdc + kernels:
# base = HEAD 5636d4ccfe, v33 = HEAD + the v33 landing code) in a fresh scratch dir, kernel K, form F (x2 / u4 =
# FE_UNROLL_N=4 / p8 = FE_PRED_K=8 / u8 = FE_UNROLL_N=8), Dynamatic linked from /tmp/bot/repo/dynamatic.
# Keeps rc, log.txt, comp/ in ${OUTROOT:-$T/fe/LANE}/K_F/. Extra environment is passed through. Prints one line.
LANE=$1; K=$2; F=$3; T=/tmp/bot/tmp/land4gh_tmp; TO=${FE_TIMEOUT:-1800}
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; u8) E=FE_UNROLL_N=8;; n1) E=FE_UNROLL_N=1;; *) echo "$K $F BAD-FORM"; exit 1;; esac
S=$(mktemp -d $T/scr.XXXXXX); tar -x -C "$S" -f $T/src/$LANE.tar; ln -s "$(readlink -f /tmp/bot/repo/dynamatic)" "$S/dynamatic"
cd "$S" || exit 1
t0=$(date +%s); env $E TMPDIR=$T timeout $TO bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?; t1=$(date +%s)
O=${OUTROOT:-$T/fe/$LANE}/${K}_$F; rm -rf "$O"; mkdir -p "$O"; echo "$rc $((t1-t0))" > "$O/rc"; cp log.txt "$O/log.txt"
[ -d build/frontend/$K/comp ] && cp -r build/frontend/$K/comp "$O/comp"
H=build/frontend/$K/comp/handshake_transformed.mlir
echo "$LANE $K $F rc=$rc t=$((t1-t0))s md5=$([ -s $H ] && md5sum < $H | cut -c1-8) :: pf: $(tail -1 build/frontend/$K/comp/prefetch.txt 2>/dev/null | cut -c1-200) :: em: $(tail -1 build/frontend/$K/comp/exitmerge.txt 2>/dev/null | cut -c1-200)"
cd /; rm -rf "$S"
