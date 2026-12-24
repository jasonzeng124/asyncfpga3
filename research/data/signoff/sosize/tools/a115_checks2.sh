#!/usr/bin/env bash
# the rebased patch (wt_ss2 = a3cb05fa07 + patch) on lfsr_s1: refactor identity vs A115's own signoff_audit, the sizer's
# base rows vs the verdict, the fork test
. /tmp/bot/tmp/ss/tools/so_env.sh
export SR=/tmp/bot/tmp/wt_ss2; T=/tmp/bot/tmp/ss/a115; B=/tmp/bot/tmp/ss/before; mkdir -p $T
for n in lfsr_s1 gather_s4; do
  :
  [ -f $T/so_head/$n/slow.tsv ] || /tmp/bot/tmp/ss/tools/run_so2.sh $B/$n/seed1 $T/so_head/$n $SR/research/tools/signoff_audit_head.py
  mkdir -p $T/so_pat; rm -rf $T/so_pat/$n; cp -r $T/so_head/$n $T/so_pat/
  rm -f $T/so_pat/$n/*.tsv $T/so_pat/$n/summary.txt
  python3 $SR/research/tools/signoff_audit.py $B/$n/seed1 --out $T/so_pat/$n --corners slow,fast --reuse-runs --prjxray $TC/openxc7-src/prjxray > $T/so_pat/$n/log.txt 2>&1
  for c in slow fast; do cmp -s $T/so_head/$n/$c.tsv $T/so_pat/$n/$c.tsv && echo "$n $c: verdict TSV identical to A115's" || echo "$n $c: verdict TSV DIFFERS from A115's: $(diff <(cut -f1,5,7 $T/so_head/$n/$c.tsv) <(cut -f1,5,7 $T/so_pat/$n/$c.tsv) | grep -c '^>') row(s)"; done
  for c in slow fast; do /tmp/bot/tmp/ss/tools/run_size2.sh $B/$n/seed1 $T/sz/$n $c --no-size; python3 $SR/research/data/signoff/sosize/tests/test_equal.py $T/so_pat/$n/$c.tsv $T/sz/$n/rule_$c | tail -1; done
  python3 $SR/research/data/signoff/sosize/tests/test_fork_eq.py $B/$n/seed1 fast $T/tf/$n > $T/tf_$n.log 2>&1; tail -1 $T/tf_$n.log
done
echo "a115 checks done $(date -u +%T)"
