#!/bin/bash
# emitcheck3.sh WT OUTDIR -- emitcheck.sh (this directory) with the x8 forms added (joinrecut3, for suitejoin3.patch, which
# carries u8val_after_both.patch): u8 K for each K whose genfx_forms.txt "u8 KEPT" md5 differs from its "u4 KEPT" md5 (the x8
# forms the join moves to cloud/fixtures/frontend_u8; a missing copy shows as FAILED / DIFF). Otherwise unchanged:
# bdc emission (suite_one.sh's: bdc/auto.py, then BDC_AUTO=1 bdc/emit.py --no-top, under flow v30's
# BDC_ export knobs) of every fixture the suitejoin patch moves, on its OLD path (research/data/validation/fixtures/...) and
# its NEW path (cloud/fixtures/...), in the patched worktree WT, each in the same compile dir (as suite_one.sh's $O/compile);
# one line per fixture: md5s of the input, auto.mlir and kernel.v, SAME/DIFF (kernel.v, whole file).
WT=$1; OD=$2; mkdir -p "$OD"; cd "$WT" || exit 1
export BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 \
  BDC_MEM_TOKLINK_DEPTH=2 BDC_MEM_FASTFALL=2 BDC_AUTO_REWRITES=0 BDC_STORE_LOOPTOKEN_MC=1
one() {
  local form=$1 k=$2 sub=frontend; [ "$form" = x2 ] || sub=frontend_$form
  local old=research/data/validation/fixtures/$sub/$k/comp/handshake_transformed.mlir new=cloud/fixtures/$sub/$k/comp/handshake_transformed.mlir
  local r=""
  for side in old new; do
    local fx; [ $side = old ] && fx=$old || fx=$new
    # one compile dir for both sides (as suite_one.sh's \$O/compile): emit.py's header names auto.mlir's path, never the fixture's
    local c=$OD/compile_${form}_$k d=$OD/${form}_${k}_$side; rm -rf $c $d; mkdir -p $c
    ( python3 bdc/auto.py "$fx" $c/auto.mlir > $c/log 2>&1 && BDC_AUTO=1 python3 bdc/emit.py $c/auto.mlir --no-top -o $c/kernel.v >> $c/log 2>&1 ) \
      && r="$r $side:in=$(md5sum < $fx | cut -c1-8),auto=$(md5sum < $c/auto.mlir | cut -c1-8),v=$(md5sum < $c/kernel.v | cut -c1-8)" || r="$r $side:FAILED($(grep -E 'Error' $c/log | tail -1 | cut -c1-80))"
    mv $c $d
  done
  if [ -s $OD/${form}_${k}_old/kernel.v ] && cmp -s $OD/${form}_${k}_old/kernel.v $OD/${form}_${k}_new/kernel.v; then v=SAME; else v=DIFF; fi
  echo "$form $k $v ::$r"
}
export -f one; export OD
{ for k in $(ls research/data/validation/fixtures/frontend); do echo "x2 $k"; done
  for f in u4 p8; do for k in $(ls research/data/validation/fixtures/frontend_$f); do echo "$f $k"; done; done
  G=research/data/validation/fixtures/genfx_forms.txt
  for k in $(ls research/data/validation/fixtures/frontend_u8); do
    m8=$(grep "^$k u8 KEPT" $G | grep -o "md5=[0-9a-f]*"); m4=$(grep "^$k u4 KEPT" $G | grep -o "md5=[0-9a-f]*")
    [ -n "$m8" ] && [ "$m8" != "$m4" ] && echo "u8 $k"
  done; } \
  | xargs -P 3 -L 1 bash -c 'one "$0" "$1"' | sort
