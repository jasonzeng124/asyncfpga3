#!/bin/bash
# census.sh LIST OUT CPUS -- v341d_census.py at slow and fast, with part (3) on (new) and off (old), on every rcache entry of
# LIST (one .rc path per line); resumable (an entry with OUT/<key>/done is skipped).  nice 2 on CPUS.
L=$1; O=$2; C=$3
export TMPDIR=/tmp/bot/tmp/v341d/t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
TOOL=/tmp/bot/tmp/v341d/keep_tools/v341d_census.py; TREE=/tmp/bot/tmp/wt_v341d
mkdir -p $O
while read -r rc; do
  key=$(basename $rc .rc); d=$O/$key
  [ -f $d/done ] && continue
  mkdir -p $d; x=/tmp/bot/tmp/v341d/cz2/$key; rm -rf /tmp/bot/tmp/v341d/cz2; mkdir -p $x
  ( cd $x && zstd -dc $rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf ) 2> $d/extract.err
  j=$(ls $x/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
  if [ ! -s $x/r/xray.sdf ] || [ -z "$j" ]; then echo "no xray.sdf or json" > $d/skip; touch $d/done; rm -rf $x; continue; fi
  md5sum $x/r/xray.sdf $j | awk '{print $1}' | tr '\n' ' ' > $d/md5.txt
  for c in slow fast; do
    for u in new old; do
      if [ $u = old ]; then ou=1; else ou=0; fi
      V341D_OLD_UNESCAPE=$ou timeout 2400 nice -n 2 taskset -c $C python3 $TOOL $TREE $x/r/xray.sdf $j $c $x/w_$c > $d/${c}_$u.tsv 2> $d/${c}_$u.err
      echo "rc=$?" >> $d/${c}_$u.err
    done
  done
  rm -rf $x; touch $d/done
  echo "$(date -u +%T) $key $(grep -c '^F' $d/slow_new.tsv) rows"
done < $L
echo ALLDONE $(date -u +%T)
