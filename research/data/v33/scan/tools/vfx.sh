#!/bin/bash
# vfx.sh K -- (land4gh; emland's vfx.sh) research/data/validation/genfx.sh's x2 run (same scratch path /tmp/bot/tmp/vfx/K_x2,
# same env, same TMPDIR, so frontend.log names the same source path as the committed fixtures'), on the v33 tree
# ($T/src/v33.tar = HEAD 5636d4ccfe + the v33 landing code), writing nothing in the repo: comp/ and frontend.log go to
# $T/vfx/K_x2/ to be placed. (Every changed kernel's u4 / p8 / u8 output equals its x2: no form dir, tools/compare.py.)
K=$1; T=/tmp/bot/tmp/land4gh_tmp; W=/tmp/bot/tmp/vfx/${K}_x2
[ -e $W ] && { echo "$K BUSY: $W exists (someone else's genfx run?)"; exit 1; }
mkdir -p $W; tar -x -C $W -f $T/src/v33.tar; ln -s /tmp/bot/repo/dynamatic $W/dynamatic
cd $W; env TMPDIR=/tmp/bot/tmp timeout 1800 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
H=build/frontend/$K/comp/handshake_transformed.mlir
O=$T/vfx/${K}_x2; rm -rf $O; mkdir -p $O; echo $rc > $O/rc
[ $rc = 0 ] && [ -s $H ] && { cp -r build/frontend/$K/comp $O/comp; cp log.txt $O/frontend.log; }
echo "$K x2 rc=$rc md5=$([ -s $H ] && md5sum < $H | cut -c1-8) :: $(tail -1 build/frontend/$K/comp/prefetch.txt 2>/dev/null | cut -c1-120) :: $(tail -1 build/frontend/$K/comp/exitmerge.txt 2>/dev/null | cut -c1-120)"
cd /; rm -rf $W
