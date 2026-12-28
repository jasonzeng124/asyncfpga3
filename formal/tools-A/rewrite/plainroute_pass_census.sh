#!/bin/bash
# census: plain_route_pass.py (one test per run, up to 4 runs) on every research fixture
RS=${RS:?research checkout with cloud/fixtures}; T=$(cd "$(dirname "$0")" && pwd); W=${W:-/tmp/prc}; mkdir -p $W; export PATH=$HOME/.elan/bin:$PATH
out=$W/census.tsv; : > $out
for d in $RS/cloud/fixtures/frontend/*/; do
  k=$(basename $d); f=$d/comp/handshake_transformed.mlir; [ -f $f ] || continue
  fm=$(md5sum < $f | cut -c1-32); cur=$f; n=0; msgs=""
  for p in 1 2 3 4; do
    o=$W/$k.p$p.mlir
    m=$(BDC_AUTO=1 BDC_RING_FUSE=0 timeout 900 python3 $T/plain_route_pass.py $cur $o --keep $W/k_${k}_$p --bdc $RS/bdc 2>&1); rc=$?
    msgs="$msgs $(echo "$m" | grep -E 'refused|REFUSED|PROVED|no match' | tr '\n' '|' | cut -c1-200)"
    [ $rc = 0 ] || break
    cur=$o; n=$((n+1))
  done
  om=$(md5sum < $cur | cut -c1-32)
  if [ $n -gt 0 ]; then st="PROVED ($n edit(s))"; else st="none"; fi
  printf "%s\t%s\t%s\t%s\t%s\n" "$fm" "$k" "$st" "$om" "$(echo "$msgs" | cut -c1-400)" >> $out
done
echo DONE >> $out
