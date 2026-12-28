#!/bin/bash
# no simulation: the 12 Dynamatic memory runs' CVC outputs (tw/dynmem, tw/dynmore) against gen_cover's FINAL-code generator
# runs (final/gs_K_s1: rt.c 6cc66feb = committed f0fcbd8070) and the vvp runs (fill / loop_path: sweep38 here; others: gen_cover's).
set -u
C=/tmp/bot/speed/cvc/scripts; T=/tmp/bot/speed/cvc/tw; GC=$SHARED/helpers/gen_cover
row() {  # row K P_M VVPDIR CVCDIR
  k=$1; pm=$2; v=$3/p$pm; c=$4/p$pm; g=$GC/final/gs_${k}_s1/p$pm
  j=$(cmp -s $v.judge $c.judge && cmp -s $c.judge $g.judge && echo "judge38 x3 same" || echo "judge38 DIFF")
  a="arrays: FAIL run (no CVC dumps kept)"
  if grep -q "VERDICT PASS" $v.judge; then
    n=0; bad=""
    for f in $(ls $3/mem_p$pm $4/mem_p$pm $GC/final/gs_${k}_s1/mem_p$pm 2>/dev/null | grep -v ':$' | sort -u); do
      n=$((n+1)); x=$(grep -v '^//' $3/mem_p$pm/$f 2>/dev/null | md5sum); y=$(grep -v '^//' $4/mem_p$pm/$f 2>/dev/null | md5sum); z=$(grep -v '^//' $GC/final/gs_${k}_s1/mem_p$pm/$f 2>/dev/null | md5sum)
      [ "$x" = "$y" ] && [ "$y" = "$z" ] || bad="$bad $f"
    done
    a="arrays vvp/cvc/gen $( [ -z "$bad" ] && echo "same ($n files)" || echo "DIFF:$bad")"
  fi
  echo "$(bash $C/threeway.sh "final-code gen: Dynamatic ${k}_s1 p$pm [$(head -1 $v.judge | grep -o 'right=[0-9]*') $(head -1 $v.judge | grep -o 'VERDICT [A-Z]*')]" $v.log $c.log $g.log) | $j | $a"
}
for pm in 9605_m0 9580_m0 9580_m2; do row fill $pm $T/dynmem/fill_cmp/sw_vvp $T/dynmem/fill_cmp/sw_cvc; done
for pm in 9905_m0 9930_m0 9905_m1; do row loop_path $pm $T/dynmem/lp_cmp/sw_vvp $T/dynmem/lp_cmp/sw_cvc; done
for kp in "binary_search 6375 6350" "if_loop_1 7000 6975" "if_loop_2 7200 7175"; do set -- $kp; k=$1; shift
  for p in "$@"; do row $k ${p}_m0 $GC/gen_more/$k/vvp $T/dynmore/${k}_cmp/sw_cvc; done; done
