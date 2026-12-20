#!/usr/bin/env bash
# T266 (copy of T265's): one emission in the flow's form (cells/hw/build_bench.sh: bdc/auto.py, then bdc/emit.py --no-top --host-mem) at
# worktree WT, in a CLEAN environment holding only the given VAR=VALUE words (env -i: no stray BDC_* / BD_* from the shell).
# usage: emit1.sh WT FIXTURE OUTDIR TAG [VAR=VALUE ...]
# prints "TAG | ok|REFUSED <err> | fb N | dut=<md5 of dut.v less its header line> | auto=<md5> | log=<md5 of emit.log, paths
#         and the fallback message's two wordings normalised>"
WT=$1; FX=$2; D=$3; TAG=$4; shift 4
rm -rf $D; mkdir -p $D
( cd $WT && env -i PATH=$PATH HOME=$HOME "$@" python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 && \
  env -i PATH=$PATH HOME=$HOME "$@" python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? = 0 ]; then s=ok; else s="REFUSED $(grep -h 'Error' $D/emit.log $D/auto.log | tail -1 | sed "s#$D#D#g" | cut -c1-160)"; fi
fb=$(cat $D/emit.log $D/auto.log | grep -c "fused as without the knob\|fused as the base fusion")
dut=$( [ -s $D/dut.v ] && tail -n +2 $D/dut.v | md5sum | cut -c1-12 || echo -)
au=$( [ -s $D/auto.mlir ] && md5sum < $D/auto.mlir | cut -c1-12 || echo -)
lg=$(cat $D/auto.log $D/emit.log | sed -e "s#$D#D#g" -e 's/emit: BDC_TRIP_FUSE: @/emit: trip fusion: @/' \
     -e 's/this function is fused as without the knob/this function is fused as the base fusion (_base_fusion)/' | md5sum | cut -c1-12)
echo "$TAG | $s | fb $fb | dut=$dut | auto=$au | log=$lg"
