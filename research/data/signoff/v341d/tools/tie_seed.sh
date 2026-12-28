#!/bin/bash
# tie_seed.sh KEY... -- can the tie comparison fail?  tie_run.py (SLOW twin base run) on HEAD and on HEAD + part1 with
# PYTHONHASHSEED 2 and 3 (the sample ran 1): HEAD's rows / texts may move with the hash seed (the ORDER HAZARD), HEAD +
# part1's must not.  Compares each against the same tree's seed-1 result from tie_sample.sh.
cd /tmp/bot/tmp/v341d
export TMPDIR=/tmp/bot/tmp/v341d/t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1
for key in "$@"; do
  d=/tmp/bot/tmp/v341d/tie/$key; rc=$SHARED/rcache/$key.rc; x=/tmp/bot/tmp/v341d/tz/$key; rm -rf /tmp/bot/tmp/v341d/tz; mkdir -p $x
  ( cd $x && zstd -dc $rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf ) 2> $d/extract_seed.err
  j=$(ls $x/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
  for s in 2 3; do
    for t in head tie; do
      PYTHONHASHSEED=$s timeout 3600 nice -n 4 taskset -c 30,31 python3 keep_tools/tie_run.py /tmp/bot/tmp/v341d/tree_$t $x/r/xray.sdf $j slow $d/${t}_h$s > $d/${t}_h$s.out 2> $d/${t}_h$s.err
      python3 keep_tools/tie_cmp.py $d/$t/result.json $d/${t}_h$s/result.json > $d/cmp_${t}_h1_vs_h$s.txt 2>&1
      echo "$(date -u +%T) $key $t seed1 vs seed$s: $(head -1 $d/cmp_${t}_h1_vs_h$s.txt)"
    done
  done
  rm -rf $x
done
echo ALLDONE $(date -u +%T)
