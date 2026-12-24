#!/bin/bash
# second pass (dyn_cmp.sh with the $writememh guard): CVC arm rebuilt; vvp sweeps reused where present (DYN_CMP_REUSE_VVP).
# Waits for the prim chain (core cap).
set -u
D=/tmp/bot/speed/cvc/tw/dynmem; C=/tmp/bot/speed/cvc/scripts
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64 DYN38_J=1 DYN_CMP_REUSE_VVP=1
while kill -0 $(cat /tmp/bot/speed/cvc/prim/pid) 2>/dev/null; do sleep 20; done
cd $D; echo "start $(date -u +%T)" > status
DYN38_META_SEED=0 bash $C/dyn_cmp.sh fill_s1 fill_cmp 9605 9580 > fill_m0.out 2>&1; echo "fill m0 $(date -u +%T)" >> status
DYN38_META_SEED=2 bash $C/dyn_cmp.sh fill_s1 fill_cmp 9580 > fill_m2.out 2>&1; echo "fill m2 $(date -u +%T)" >> status
rm -f fill_cmp/img_cvc/gls/cvcsim
DYN38_META_SEED=0 bash $C/dyn_cmp.sh loop_path_s1 lp_cmp 9905 9930 > lp_m0.out 2>&1; echo "lp m0 $(date -u +%T)" >> status
DYN38_META_SEED=1 bash $C/dyn_cmp.sh loop_path_s1 lp_cmp 9905 > lp_m1.out 2>&1; echo "lp m1 $(date -u +%T)" >> status
rm -f lp_cmp/img_cvc/gls/cvcsim
echo done >> status
