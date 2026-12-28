#!/bin/bash
# xbt.sh -- (c) on the Dynamatic side, on a copy of the earlystop control's xbingcd s1 route (gls built by the chain tree;
# the generator is unchanged by switch_land): sweep38.sh with the switch_land tree, DYN38_J=1, DYN38_STOP default (1):
#   force:  GENSIM_SHADOW=force at 8035 (PASS) and 4000 (expected FAIL, stopped) -> shadow SAME expected on both
#   neg:    GENSIM_SHADOW=force GENSIM_SHADOW_NEG=1 at 8035 -> shadow DIFFERS expected
#   plain:  no knob, periods 8035 8010 7985 7960 -> the hash decides (columns 14-15 stamped)
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wts; B=/tmp/bot/tmp/genbar/sw/dyn/xb; X=/tmp/bot/tmp/genbar/sw/dyn
export SHARED TMPDIR=/tmp/bot/tmp/genbar DYN38_J=1
cd $R || exit 1
for t in "force:8035 4000:GENSIM_SHADOW=force" "neg:8035:GENSIM_SHADOW=force GENSIM_SHADOW_NEG=1" "plain:8035 8010 7985 7960:"; do
  n=${t%%:*}; r=${t#*:}; p=${r%%:*}; e=${r#*:}
  rm -rf $X/s_$n; T0=$(date +%s)
  env $e research/tools/dyn38/sweep38.sh $B $X/s_$n $p > $X/s_$n.out 2>&1
  echo "== $n ($e) rc $? $(( $(date +%s) - T0 )) s"; cat $X/s_$n/sweep.tsv
  for s in $X/s_$n/shadow_*/; do [ -d "$s" ] && echo "  $(basename $s): $(cat $s/result.txt 2>/dev/null) [$(cat $s/vvp.wall 2>/dev/null)]"; done
  awk -F'\t' 'NF >= 15 {print "p" $1 "_m" $2 "\tsim=" $14 " shadow=" $15}' $X/s_$n/sweep.tsv | $R/research/tools/eventgraph/simagg.sh
done
