#!/bin/bash
# Items 70b then 70 (research run order 2026-12-23 00:10 UTC), ring before/after each. Rebuilds at nice 10.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_70b.sh
export TC=$HOME/dev2/proj/afpga-npnr/tc/x34
S=research/tools/suite; B=research/data/suite/board
keep() { while sleep 2400; do cnc board claim afpga-board board --for 3h --note "items 70b/70" >/dev/null; done; }
cnc board claim afpga-board board --for 3h --note "items 70b/70" >/dev/null; keep & K=$!; trap "kill $K 2>/dev/null" EXIT
cp $H/common_70b.sh $H/stage70.sh $L/
echo "== 70b start $(date -u +%F' '%T) tree $(git -C $W rev-parse --short HEAD)"
ring b_before retry
cd $W; cells/verify/toolchain.sh > cells/$L/toolchain_70b.txt 2>&1 || { echo "toolchain FAILED"; exit 1; }
one() { # dir outname kernels...
  d=$1; o=$2; shift 2
  BQ_RUNS=$HOME/runs/bq70b BQ_OUT=$HOME/runs/bq_$o nice -n 10 $S/board_suite.sh $d "$@" > $HOME/board_suite_$o.log 2>&1
  echo "$o exit $?  $(grep '^board_suite:' $HOME/board_suite_$o.log | tail -n 1)"
}
for k in dw it; do
  s=""; [ $k = it ] && s=_it
  one $B/xbneg/x xbneg_x$s au_${k}_s1 au_${k}_s2 au_${k}_s3 au_${k}_s4
  one $B/xbneg/negj xbneg_negj$s au_${k}_s1 au_${k}_s2 au_${k}_s3 au_${k}_s4
  $S/negctl_check.sh $HOME/board_suite_xbneg_negj$s.log $HOME/runs/bq_xbneg_negj$s 4 > $HOME/negctl$s.log 2>&1; echo "negctl$s exit $?  $(tail -n 1 $HOME/negctl$s.log)"
done
( cd cells && ring b_after )
echo "== 70b session done $(date -u +%T)"
W=$HOME/runs/tree_i70; cd $W/cells; L=build/hw/sess1222t; mkdir -p $L
ring x_before retry
cd $W; cells/verify/toolchain.sh > cells/$L/toolchain_70.txt 2>&1 || { echo "toolchain FAILED"; exit 1; }
half() { # name seed-regex
  n=$(ls $B/xblock/*.spec | xargs -n1 basename | sed 's/\.spec$//' | grep -E "_s[$2]\$")
  BQ_RUNS=$HOME/runs/bq70_$1 BQ_OUT=$HOME/runs/bq_xblock_$1 nice -n 10 $S/board_suite.sh $B/xblock $n > $HOME/board_suite_xblock_$1.log 2>&1
  echo "xblock $1 exit $?  $(grep '^board_suite:' $HOME/board_suite_xblock_$1.log | tail -n 1)"
}
half a 12 & P1=$!
half b 34 & P2=$!
wait $P1 $P2
( cd cells && ring x_after )
echo "== 70 session done $(date -u +%F' '%T)"
