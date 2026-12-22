#!/bin/bash
# T268 Q5: val_dyn_pr's saved prime sweeps (the cache val_dyn_pr2 resumes from). For every saved row: the run's log is
# complete (DYNSUMMARY + $finish) and the judge file's first line gives the row's fields; logs without a row listed.
for s in 1 2 3 4; do D=$SHARED/local_parts/val_dyn/dynstate/val_prime_s${s}_x2; S=$D/sweep
  echo "== s$s"; cat $D/resume.log; cat $D/route.md5
  awk -F'\t' '{c[$3]++} END {for (k in c) printf "%s %d  ", k, c[k]; print ""}' $S/sweep.tsv
  sort -t$'\t' -k1,1n -k2,2n $S/sweep.tsv | awk -F'\t' '{printf "%s/%s:%s ", $1,$2,$3} END{print ""}'
  n=0; bad=0
  while IFS=$'\t' read -r p m v c r wr wc h eb co wa ran w; do n=$((n+1)); L=$S/p${p}_m$m.log; J=$S/p${p}_m$m.judge
    grep -q DYNSUMMARY $L && grep -q 'finish called' $L || { echo "  p$p m$m: log incomplete"; bad=$((bad+1)); }
    hj=$(head -1 $J)
    [[ "$hj" == *"calls=$c right=$r wrong_result=$wr wrong_cycles=$wc hang=$h echo_bad=$eb collision=$co wrong_array=$wa ran=$ran"*"VERDICT $v" ]] \
      || { echo "  p$p m$m: judge/row mismatch: $hj"; bad=$((bad+1)); }
  done < $S/sweep.tsv
  echo "  rows=$n bad=$bad"
  for f in $S/p*.log; do b=$(basename $f .log); awk -F'\t' '{print "p"$1"_m"$2}' $S/sweep.tsv | grep -qx "$b" || echo "  log without row: $b ($(wc -c < $f) bytes)"; done
done
