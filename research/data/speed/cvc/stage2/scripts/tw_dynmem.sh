#!/bin/bash
# Dynamatic images WITH memories (gen_cover's fill s1 / loop_path s1: dyn38_mem.v fills and dumps RAMB18 / LUTRAM contents
# hierarchically): vvp (sweep38.sh) and CVC (dyn_cmp.sh) at the periods / META seeds gen_cover's generator ran. Waits for
# the neg chain first (core cap).
set -u
D=/tmp/bot/speed/cvc/tw/dynmem; C=/tmp/bot/speed/cvc/scripts
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64 DYN38_J=1
while kill -0 $(cat /tmp/bot/speed/cvc/tw/neg/pid) 2>/dev/null; do sleep 20; done
cd $D; echo "start $(date -u +%T)" > status
DYN38_META_SEED=0 bash $C/dyn_cmp.sh fill_s1 fill_cmp 9605 9580 > fill_m0.out 2>&1; echo "fill m0 $(date -u +%T)" >> status
DYN38_META_SEED=2 bash $C/dyn_cmp.sh fill_s1 fill_cmp 9580 > fill_m2.out 2>&1; echo "fill m2 $(date -u +%T)" >> status
rm -f fill_cmp/img_cvc/gls/cvcsim
DYN38_META_SEED=0 bash $C/dyn_cmp.sh loop_path_s1 lp_cmp 9905 9930 > lp_m0.out 2>&1; echo "lp m0 $(date -u +%T)" >> status
DYN38_META_SEED=1 bash $C/dyn_cmp.sh loop_path_s1 lp_cmp 9905 > lp_m1.out 2>&1; echo "lp m1 $(date -u +%T)" >> status
rm -f lp_cmp/img_cvc/gls/cvcsim
echo done >> status
