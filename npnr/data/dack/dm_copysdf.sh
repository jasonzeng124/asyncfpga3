#!/usr/bin/env bash
# copy each dm_py round's xray.sdf (the lane deletes a round's copy later) to runs/dack/xray/dm_rN.sdf; exits when the lane does
D=$HOME/dev2/proj/afpga-npnr; Z=$D/runs/dack/dm_py/lane/sizer/bq_divmods_1
until grep -q "dm_after done" $D/runs/dack/dm_py.out 2>/dev/null; do
  for f in $Z/r*/xray.sdf; do [ -s "$f" ] || continue; r=$(basename $(dirname $f)); o=$D/runs/dack/xray/dm_$r.sdf
    [ -s $o ] && [ $(stat -c %s $o) = $(stat -c %s $f) ] || cp $f $o; done; sleep 15; done
