#!/bin/bash
# gen_cover's stage-4 extra Dynamatic memory routes (binary_search / if_loop_1 / if_loop_2 s1, lowest PASS + first FAIL
# period at META 0; stage4/checks/more_dyn_mem.txt): CVC through dyn_cmp.sh against gen_cover's OWN vvp runs (gen_more/K/vvp,
# from the image's run_baked.vvp, linked here so dyn_cmp compiles no second vvp) and generator runs (gen_more/K/sweep).
# Inputs copied from $SHARED/helpers/gen_cover/dyn/K_s1. One core.
set -u
D=/tmp/bot/speed/cvc/tw/dynmore; C=/tmp/bot/speed/cvc/scripts; GC=$SHARED/helpers/gen_cover
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64 DYN38_J=1 DYN_CMP_REUSE_VVP=1 DYN38_META_SEED=0
cd $D; echo "start $(date -u +%T)" > status; : > rows.txt
for kp in "binary_search 6375 6350" "if_loop_1 7000 6975" "if_loop_2 7200 7175"; do
  set -- $kp; k=$1; shift; S=$GC/dyn/${k}_s1; B=$D/${k}_s1; O=$D/${k}_cmp; G=$GC/gen_more/$k
  mkdir -p $B/gls $O/sw_vvp $O/img_vvp/gls
  for f in nwords tcall.hex vec.hex vec.exp est.txt memgeo mem host; do cp -r $S/$f $B/; done
  cp $S/gls/netlist_baked.v $S/gls/dyn38_mem.v $B/gls/
  ln -sfn $S/gls/run_baked.vvp $O/img_vvp/gls/run_baked.vvp
  for p in "$@"; do
    cp $G/vvp/p${p}_m0.log $G/vvp/p${p}_m0.judge $O/sw_vvp/
    grep -q "VERDICT PASS" $O/sw_vvp/p${p}_m0.judge && cp -r $G/vvp/mem_p${p}_m0 $O/sw_vvp/   # sweep38 keeps PASS dumps only
  done
  bash $C/dyn_cmp.sh $B $O "$@" > $k.out 2>&1
  for p in "$@"; do
    v=$G/vvp/p${p}_m0; c=$O/sw_cvc/p${p}_m0; g=$G/sweep/p${p}_m0
    j=$(cmp -s $v.judge $c.judge && cmp -s $c.judge $g.judge && echo "judge38 x3 same" || echo "judge38 DIFF")
    a="arrays: FAIL run (sweep38 keeps no CVC dumps)"
    if grep -q "VERDICT PASS" $v.judge; then
      n=0; bad=""
      for f in $(ls $G/vvp/mem_p${p}_m0 $O/sw_cvc/mem_p${p}_m0 $G/sweep/mem_p${p}_m0 2>/dev/null | grep -v ':$' | sort -u); do
        n=$((n+1))
        x=$(grep -v '^//' $G/vvp/mem_p${p}_m0/$f 2>/dev/null | md5sum); y=$(grep -v '^//' $O/sw_cvc/mem_p${p}_m0/$f 2>/dev/null | md5sum); z=$(grep -v '^//' $G/sweep/mem_p${p}_m0/$f 2>/dev/null | md5sum)
        [ "$x" = "$y" ] && [ "$y" = "$z" ] || bad="$bad $f"
      done
      a="arrays vvp/cvc/gen $( [ -z "$bad" ] && echo "same ($n files)" || echo "DIFF:$bad")"
    fi
    echo "$(bash $C/threeway.sh "Dynamatic ${k}_s1 (memories) p${p}_m0 [$(head -1 $v.judge | grep -o 'right=[0-9]* .*VERDICT [A-Z]*' | sed 's/ wrong.*VERDICT/ VERDICT/')]" $v.log $c.log $g.log) | $j | $a | vvp = gen_cover's" >> rows.txt
  done
  rm -f $O/img_cvc/gls/cvcsim; echo "$k done $(date -u +%T)" >> status
done
echo done >> status
