#!/bin/bash
# census.sh LIST OUT CPU -- fdiag.py (HEAD vs patched rule F t_back, sign-off twin, guards 0) at slow and fast on every
# rcache entry of LIST (one .rc path per line); resumable (an entry with OUT/<key>/done is skipped).
L=$1; O=$2; C=$3
export TMPDIR=/tmp/bot/tmp/pf PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
mkdir -p $O
while read -r rc; do
  key=$(basename $rc .rc); d=$O/$key
  [ -f $d/done_p3 ] && continue
  mkdir -p $d; x=/tmp/bot/tmp/pf/cz_$C/$key; rm -rf /tmp/bot/tmp/pf/cz_$C; mkdir -p $x
  ( cd $x && zstd -dc $rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf ) 2> $d/extract.err
  j=$(ls $x/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
  if [ ! -s $x/r/xray.sdf ] || [ -z "$j" ]; then echo "no xray.sdf or json" > $d/skip; touch $d/done_p3; rm -rf $x; continue; fi
  md5sum $x/r/xray.sdf $j | awk '{print $1}' | tr '\n' ' ' > $d/md5.txt
  for c in slow fast; do
    timeout 1200 taskset -c $C python3 /tmp/bot/tmp/pf/bin/frdiag.py /tmp/bot/tmp/wt_pf $x/r/xray.sdf $j $c $x/w_$c > $d/r_$c.tsv 2> $d/r_$c.err
    echo "rc=$?" >> $d/r_$c.err
  done
  rm -rf $x; touch $d/done_p3
  echo "$(date -u +%T) $key $(grep -vc "^#" $d/r_slow.tsv) rows"
done < $L
echo ALLDONE $(date -u +%T)
