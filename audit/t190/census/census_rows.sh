#!/bin/bash
# T190: re-run chosen rows of formal's plainroute_pass_census.sh by hand. Same loop as the census script (up to 4 runs
# of plain_route_pass.py per kernel, each on the previous output, BDC_AUTO=1 BDC_RING_FUSE=0, --bdc research's bdc),
# but plain_route_pass.py is run through prp_wrap.py (its two `lake` calls -> the auditor's lean + oleans).
# usage: census_rows.sh WORKDIR kernel...
RS=/tmp/bot/wt-r190; W=$1; shift; mkdir -p $W; out=$W/census.tsv; : > $out
for k in "$@"; do
  d=$RS/cloud/fixtures/frontend/$k; f=$d/comp/handshake_transformed.mlir; [ -f $f ] || { echo "$k: no fixture"; continue; }
  fm=$(md5sum < $f | cut -c1-32); cur=$f; n=0; msgs=""
  for p in 1 2 3 4; do
    o=$W/$k.p$p.mlir
    m=$(BDC_AUTO=1 BDC_RING_FUSE=0 timeout 900 python3 -B /tmp/bot/repo/audit/t190/gen/prp_wrap.py $cur $o --keep $W/k_${k}_$p --bdc $RS/bdc 2>&1); rc=$?
    echo "$m" > $W/$k.p$p.log
    msgs="$msgs $(echo "$m" | grep -E 'refused|REFUSED|PROVED|no match' | tr '\n' '|' | cut -c1-200)"
    [ $rc = 0 ] || break
    cur=$o; n=$((n+1))
  done
  om=$(md5sum < $cur | cut -c1-32)
  if [ $n -gt 0 ]; then st="PROVED ($n edit(s))"; else st="none"; fi
  printf "%s\t%s\t%s\t%s\t%s\n" "$fm" "$k" "$st" "$om" "$(echo "$msgs" | cut -c1-400)" >> $out
done
echo DONE >> $out
