#!/bin/bash
# rtl_ab.sh -- research/tools/suite/rtl_bench.sh (zero-wire-delay RTL over cells/sim's primitive models, the gate's PS
# model and verdict code) on varshift's x4 emission, control and dctl arm, with the shipped spec's ENV and MLIR; expected
# values from the C (research/tools/suite/oracle.sh -> $WD/vec/varshift.exp).
WD=$SHARED/helpers/dctl; R=$WD/wt; cd $R
SPEC=research/data/tripfuse/board_comp/varshift_s1.spec
XE=$(sed -n 's/^ENV=//p' $SPEC); M=$R/$(sed -n 's/^MLIR=//p' $SPEC)
export TMPDIR=/tmp/bot/tmp/dctl
for arm in ctl dctl; do
  extra=""; [ $arm = dctl ] && extra="BDC_DCTL_LINKS=ulink_n_trueResult_24"
  ( env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE $extra RTL_MLIR=$M nice -n 5 research/tools/suite/rtl_bench.sh varshift \
      $WD/vec/varshift.hex $WD/vec/varshift.exp /tmp/bot/tmp/dctl/rtl_$arm > $WD/rtl_$arm.txt 2>&1 ) &
done
wait
cat $WD/rtl_ctl.txt $WD/rtl_dctl.txt
