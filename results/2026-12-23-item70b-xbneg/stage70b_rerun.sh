#!/bin/bash
# Items 70b then 70 (research run order 2026-12-23 00:10 UTC), ring before/after each. Rebuilds at nice 10.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_70b.sh
export TC=$HOME/dev2/proj/afpga-npnr/tc/x34
S=research/tools/suite; B=research/data/suite/board
echo "== 70b start $(date -u +%F' '%T) tree $(git -C $W rev-parse --short HEAD)"
ring c_before retry
cd $W; cells/verify/toolchain.sh > cells/$L/toolchain_70b_rerun.txt 2>&1 || { echo "toolchain FAILED"; exit 1; }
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
( cd cells && ring c_after )
echo "== 70b session done $(date -u +%T)"
