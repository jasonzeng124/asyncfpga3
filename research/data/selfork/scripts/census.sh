#!/bin/bash
# census.sh OUT: every v30 shipped kernel (ours_v30.tsv seed-1 spec): the flow's emission (memo'd proved rewrite,
# bdc/auto.py, BDC_AUTO=1 + the spec's ENV) three ways: HEAD's bdc (/tmp/bot/repo), this worktree's bdc unset,
# BDC_SEL_INIT=1; plus BDC_SEL_INIT_REPORT=1's plan lines.
OUT=$1; R=/tmp/bot/repo; W=/tmp/bot/tmp/selfork/wt; mkdir -p "$OUT"
export TMPDIR=/tmp/bot/tmp/selfork
for f in $(awk -F'\t' 'NR>1 && $5==1 {print $19}' $R/research/data/headline38/ours_v30.tsv | sort -u); do
  sp=$R/$f; K=$(sed -n 's/^K=//p' $sp); M=$(sed -n 's/^MLIR=//p' $sp); XE=$(sed -n 's/^ENV=//p' $sp)
  form=$(awk -F'\t' -v k=$K 'NR>1 && $4==k && $5==1 {print $18}' $R/research/data/headline38/ours_v30.tsv | head -1)
  [ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
  FX=$R/$M; cache=$(echo "$XE" | tr ' ' '\n' | sed -n 's/^AUTO_PROVED_RW_CACHE=//p')
  im=$(md5sum < "$FX" | cut -c1-32); rw=nomemo
  row=$(awk -F'\t' -v m="$im" '$1 == m' "$R/${cache:-research/data/autorw/cache.tsv}" | head -1)
  if [ -n "$row" ]; then IFS=$'\t' read -r _ _ pv of om fc <<< "$row"; if [ "$pv" != none ]; then FX=$R/$of; rw=$pv; else rw=none; fi; fi
  O=$OUT/${K}_$form; mkdir -p $O
  echo "$K $form $M rw=$rw" > $O/info.txt
  python3 $W/bdc/auto.py "$FX" $O/auto.mlir > $O/auto.log 2>&1 || { echo AUTOFAIL >> $O/info.txt; continue; }
  ( cd $R && env $XE BDC_AUTO=1 python3 bdc/emit.py $O/auto.mlir --no-top -o $O/head.v > $O/head.log 2>&1 ) || echo HEADFAIL >> $O/info.txt
  env $XE BDC_AUTO=1 python3 $W/bdc/emit.py $O/auto.mlir --no-top -o $O/off.v > $O/off.log 2>&1 || echo OFFFAIL >> $O/info.txt
  env $XE BDC_AUTO=1 BDC_SEL_INIT=1 python3 $W/bdc/emit.py $O/auto.mlir --no-top -o $O/on.v > $O/on.log 2>&1 || echo ONFAIL >> $O/info.txt
  env $XE BDC_AUTO=1 BDC_SEL_INIT_REPORT=1 python3 $W/bdc/emit.py $O/auto.mlir --no-top -o $O/rep.v > $O/rep.log 2>&1 || echo REPFAIL >> $O/info.txt
  cmp -s $O/head.v $O/off.v && echo OFF=HEAD >> $O/info.txt || echo OFF!=HEAD >> $O/info.txt
  cmp -s $O/head.v $O/rep.v && echo REP=HEAD >> $O/info.txt || echo REP!=HEAD >> $O/info.txt
  cmp -s $O/off.v $O/on.v && echo ON=OFF >> $O/info.txt || echo ON!=OFF >> $O/info.txt
  grep -h "BDC_SEL_INIT" $O/rep.log >> $O/info.txt
done
