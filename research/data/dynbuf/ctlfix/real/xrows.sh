#!/bin/bash
# xrows.sh -- dynfair's 6 rows (cycles=X / uppercase X at P/2) re-judged from the farm's own files (origin/claude/cluster):
# the P/2 log, the build's vec.exp / est.txt / memgeo, mem/ from exp38.py on the same base front (HEAD's for HEAD's judge,
# the patched one's for the patched judge; the farm keeps no mem/ and no dumps of a failing run)
C=/tmp/bot/tmp/ctlfix; X=$C/xrows; G="git -C /tmp/bot/repo"
for wt in dynbuf_f22a:2 dynbuf_f22b:112 dynbuf_f22b:250 dynbuf_f22b:274 dynbuf_f22b:294 dynbuf_f22c:437 dynbuf_f22b:184 dynbuf_f22b:191; do
  w=${wt%%:*}; t=${wt#*:}; r=results/$w/$t
  res=$($G show origin/claude/cluster:$r/result.txt); k=$(grep -oP 'kernel=\K\S+' <<< "$res"); s=$(grep -oP 'seed=\K\S+' <<< "$res")
  fr=$(grep -oP 'front=\K\S+' <<< "$res"); bf=${fr#front_milp/}; bf=${bf%%__*}
  pn=$($G show origin/claude/cluster:$r/ctl/sweep/sweep.tsv | awk -F'\t' '$2 == 0 {print $1}' | sort -n | head -1)
  for A in head new; do d=$X/${w}_${t}_$A; rm -rf $d; mkdir -p $d
    for f in vec.exp est.txt memgeo; do $G show origin/claude/cluster:$r/dyn38/${k}_s$s/$f > $d/$f; done
    [ -d $C/vec_$A/$bf@$k/mem ] && cp -r $C/vec_$A/$bf@$k/mem $d/
    cmp -s $d/vec.exp $C/vec_$A/$bf@$k/vec.exp || echo "  note: $w $t vec.exp differs from vec_$A/$bf@$k"
    $G show origin/claude/cluster:$r/ctl/sweep/p${pn}_m0.log > $d/pn.log
  done
  hj=$(python3 $C/neg/src_head/judge38.py $X/${w}_${t}_head/pn.log $X/${w}_${t}_head $X/${w}_${t}_head/est.txt --memout $X/none 2>&1 | head -1 | grep -oP 'VERDICT .{0,70}')
  nj=$(python3 /tmp/bot/tmp/wt_ctlfix/research/tools/dyn38/judge38.py $X/${w}_${t}_new/pn.log $X/${w}_${t}_new $X/${w}_${t}_new/est.txt --memout $X/none 2>&1)
  echo "$w $t $k P/2=$pn farm: $(grep -oP 'ctl_neg=\S+' <<< "$res" | cut -c1-70) | HEAD judge: $hj | patched: $(head -1 <<< "$nj" | grep -oP 'right=\d+|wrong_\w+=[1-9]\d*|hang=[1-9]\d*|collision=[1-9]\d*|VERDICT .{0,60}' | tr '\n' ' ')| $(sed -n 2p <<< "$nj" | cut -c1-90)"
done
