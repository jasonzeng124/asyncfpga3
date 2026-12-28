#!/bin/bash
# emscan.sh LIST OUT -- every input of LIST ("path tag" lines) through em1.sh with each bdc tree of TREES (default: v30 base
# dv so all); one line per input: tag md5_<tree>... Paths are relative to the repo worktree RW.
RW=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/retime/wt; W=/tmp/bot/tmp/retime
TREES=${TREES:-v30 base dv so all}
export TMPDIR=$W
while read -r P T; do
  [ -n "$P" ] || continue
  case $P in /*) FX=$P;; *) FX=$RW/$P;; esac
  l="$T"
  for t in $TREES; do m=$($W/em1.sh $W/trees/$t "$FX" $W/emscan/o/$t/$T); l="$l $t:$m"
    [ "$m" = FAIL ] && l="$l($(grep -E 'Error|error' $W/emscan/o/$t/$T/log | tail -1 | cut -c1-60 | tr ' ' '_'))"
    u=$(grep -c 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' $W/emscan/o/$t/$T/kernel.v 2>/dev/null); s=$(grep -c 'store-only controller' $W/emscan/o/$t/$T/log 2>/dev/null)
    [ "$t" = all ] && l="$l uholdL62:$u so_line:$s"
    rm -f $W/emscan/o/$t/$T/auto.mlir
  done
  echo "$l"
done < "$1" > "$2"
