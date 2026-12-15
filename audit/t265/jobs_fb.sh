#!/usr/bin/env bash
# T265: job lines for the fuzz fixtures, fallback forms first (T263's 49, audit/t263/res/cmp_emit.txt "fallback"):
# flow pair (old + knobs / new), v28 (old, no knob), and the base-fusion mutants' trees (flow env, no knob); then every
# other fixture's flow pair.  usage: jobs_fb.sh > jobs_fz2.txt
T=/tmp/bot/t265; FX=$T/fz/fx; O=$T/emf
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
one() { f=$1; n=fz/$f
  echo "/tmp/bot/w_old $FX/$f.mlir $O/${f}__flow__old $n|flow|old $FLOW BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3"
  echo "/tmp/bot/w_new $FX/$f.mlir $O/${f}__flow__new $n|flow|new $FLOW"; }
for f in $(cat $T/fb_forms.txt); do one $f
  echo "/tmp/bot/w_old $FX/$f.mlir $O/${f}__v28__old fz/$f|v28|old $FLOW"
  for m in m9_base_max64 m10_base_trip m11_base_sib m12_base_cast m14_base_ring; do
    echo "/tmp/bot/wm_$m $FX/$f.mlir $O/${f}__${m}__mut fz/$f|$m|mut $FLOW"; done; done
for p in $FX/*.mlir; do f=$(basename $p .mlir); grep -qx "$f" $T/fb_forms.txt || one $f; done
