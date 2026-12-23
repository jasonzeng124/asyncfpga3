#!/bin/bash
# rtl_all.sh: the sample (ctl, sel, wrong) then every other v30 kernel (sel), one at a time; results in rtl/summary.txt
B=/tmp/bot/tmp/selfork; S=$B/scripts/rtl_one.sh; O=$B/rtl; mkdir -p $O
SAMPLE="twoloops fill collatz64 binary_search loop_path countloop"
for k in $SAMPLE; do for a in ctl sel wrong; do
  [ -f $O/${k}_$a/done ] && continue
  nice -n 5 $S $k $a $O > $O/${k}_$a.line 2>&1; head -1 $O/${k}_$a.line >> $O/summary.txt; touch $O/${k}_$a/done
done; done
for k in $(awk -F'\t' 'NR>1 && $5==1 {print $4}' /tmp/bot/repo/research/data/headline38/ours_v30.tsv | sort -u); do
  case " $SAMPLE " in *" $k "*) continue;; esac
  for a in sel ctl; do
    [ -f $O/${k}_$a/done ] && continue
    nice -n 5 $S $k $a $O > $O/${k}_$a.line 2>&1; head -1 $O/${k}_$a.line >> $O/summary.txt; touch $O/${k}_$a/done
  done
done
echo ALLDONE >> $O/summary.txt
