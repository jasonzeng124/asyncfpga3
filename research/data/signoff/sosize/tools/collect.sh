#!/usr/bin/env bash
# collect.sh -- the result table: per route before/after (b) rows below 0 at SLOW/FAST (signoff_audit summary), elements,
# sizer rounds, kernel window, md5s
S=/tmp/bot/tmp/ss; R=/tmp/bot/tmp/wt_sosize
row() { # summary.txt -> "slow (a)/(b) worst ; fast ..."
  for c in slow fast; do f=$1/$c/summary.txt; [ -f $f ] || f=$1/summary.txt
    l=$(grep -h "^$c: " $f 2>/dev/null | head -1)
    echo -n "$c: $(echo "$l" | sed -n 's/^[a-z]*: \([0-9]*\) gating rows; below 0: (a) \([0-9]*\) (worst \([^)]*\)) (b) \([0-9]*\) (worst \([^)]*\)).*/n=\1 a=\2(\3) b=\4(\5)/p')  "
  done; echo; }
while read n K S0 spec; do
  echo "== $n"
  echo -n " before verdict: "; row $S/so_before/$n
  echo -n " after  verdict: "; row $S/so_after/$n
  st=$(sed -n 's/^SIZES=//p' $R/$spec); tr=$(sed -n 's/^TRIMS=//p' $R/$spec)
  b=$S/before/$n/seed1/pnr/sizes.vh; [ $n = gather_s4 ] && b=$S/beforeh/$n/seed1/pnr/sizes.vh; a=$S/afterr/$n/seed1/pnr/sizes.vh
  hs=$S/bq/sizer/bq_${K}_$S0/summary.txt; [ $n = gather_s4 ] && hs=$S/bqh/sizer/bq_${K}_$S0/summary.txt
  [ -f $hs ] && grep -v "failed\|missed\|below fmin" $hs | sed "s/^/ HEAD sizer: /"
  [ -f $a ] && { echo -n " cost (vs as-routed before): "; python3 $S/tools/cost.py $b $a | head -1
                 [ -n "$tr" ] && [ "$tr" != - ] && { echo -n " cost (vs shipped, trims applied): "; python3 $S/tools/cost.py $b $a $R/$tr | head -1; }; }
  [ -f $S/after/sizer/af_${K}_$S0/summary.txt ] && sed 's/^/ after sizer: /' $S/after/sizer/af_${K}_$S0/summary.txt
  for w in kw_before kw_after; do v=$S/$w/$n/verdict.txt; [ -f $v ] && echo " $w: $(tail -1 $v | cut -c1-60) $(grep -o 'kwin_call_sum_ps=[^ ]*' $S/$w/$n/w/env/kwin.txt 2>/dev/null) $(head -1 $S/$w/$n/time.txt)"; done
  cat $S/afterr/$n/md5.txt 2>/dev/null | sed 's/^/ /'
  for t in so_before so_after; do [ -f $S/$t/$n/time.txt ] && echo " $t time: $(tr '\n' ' ' < $S/$t/$n/time.txt)"; done
done <<'L'
lfsr_s1 lfsrfind 1 research/data/tripfuse/board_cutall/lfsrfind_s1.spec
collatz_s1 collatz 1 research/data/pred8v29/specs/collatz_s1.spec
mul_s1 mul_example 1 research/data/tripfuse/board_cutall/mul_example_s1.spec
fold64_s1 fold64 1 research/data/tripfuse/board_comp/fold64_s1.spec
gather_s4 gather 4 research/data/tripfuse/board_cutall/gather_s4.spec
L
