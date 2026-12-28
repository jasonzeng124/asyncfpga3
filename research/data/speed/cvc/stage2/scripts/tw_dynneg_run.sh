#!/bin/bash
# gen_cover's injected RAM-clock controls on fill s1 (neg2: both RAM clock ICBUFs -> 4434 ps; neg4: those clocks inverted;
# stage4/REPORT.md section 3), where the generator's ICBUF wake order decides the order of RAMB18 VIOLATION lines: does CVC
# side with vvp (then it would have caught stage 3's netlist-order bug, 153 / 145 lines misordered) or not?
# CVC via dyn_cmp.sh on a copy (edited netlist_baked.v from neg*_fill/B/gls, the rest = fill_s1); vvp = gen_cover's runs.
set -u
D=/tmp/bot/speed/cvc/tw/dynneg; C=/tmp/bot/speed/cvc/scripts; GC=$SHARED/helpers/gen_cover; F=/tmp/bot/speed/cvc/tw/dynmem/fill_s1
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64 DYN38_J=1 DYN_CMP_REUSE_VVP=1 DYN38_META_SEED=0
cd $D; echo "start $(date -u +%T)" > status; : > rows.txt
for n in neg2 neg4 neg neg3; do
  N=$GC/${n}_fill; B=$D/${n}_B; O=$D/${n}_cmp
  mkdir -p $B/gls $O/sw_vvp $O/img_vvp/gls
  for f in nwords tcall.hex vec.hex vec.exp est.txt memgeo mem host; do cp -r $F/$f $B/; done
  cp $N/B/gls/netlist_baked.v $B/gls/; cp $F/gls/dyn38_mem.v $B/gls/
  cmp -s $N/B/gls/dyn38_mem.v $F/gls/dyn38_mem.v || echo "$n: dyn38_mem.v differs from fill_s1's" >> status
  ln -sfn $N/B/gls/run_baked.vvp $O/img_vvp/gls/run_baked.vvp
  cp $N/vvp/p9605_m0.log $N/vvp/p9605_m0.judge $O/sw_vvp/
  grep -q "VERDICT PASS" $O/sw_vvp/p9605_m0.judge && cp -r $N/vvp/mem_p9605_m0 $O/sw_vvp/
  bash $C/dyn_cmp.sh $B $O 9605 > $n.out 2>&1
  v=$N/vvp/p9605_m0.log; c=$O/sw_cvc/p9605_m0.log
  for g in final/gs_${n}_fill ${n}_fill/gs_fwd ${n}_fill/gs_rev; do
    echo "$(bash $C/threeway.sh "$n gen=$g" $v $c $GC/$g/p9605_m0.log) | VIOLATION lines vvp $(grep -c VIOLATION $v) cvc $(grep -c VIOLATION $c) gen $(grep -c VIOLATION $GC/$g/p9605_m0.log) | judge vvp/cvc $(cmp -s $N/vvp/p9605_m0.judge $O/sw_cvc/p9605_m0.judge && echo same || echo DIFF)" >> rows.txt
  done
  rm -f $O/img_cvc/gls/cvcsim; echo "$n done $(date -u +%T)" >> status
done
echo done >> status
