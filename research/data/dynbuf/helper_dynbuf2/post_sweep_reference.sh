#!/bin/bash
# post_sweep.sh OUTROOT [--partial] -- after dynbuf_milp: check $SHARED/dyn38/milp_out holds an arm for every CP of every
# milp_tasks.tsv row (--partial: list what is missing and go on), stage every distinct placement (stage2.py ->
# $SHARED/dyn38/front_milp, never rewriting a staged dir), summarize, write waves f20 / f22 / alt (mkreq.py) under
# OUTROOT (a repo-relative tree), sha256sum -c the fronts manifest from $SHARED/dyn38, and check every row of every wave:
# its front dir exists and has exactly the files its manifest lines name.
set -euo pipefail
S=/tmp/bot/tmp/dynbuf2; . $S/scripts/env.sh
F=$1; PART=${2:-}; OUT=$F/research/data/dynbuf; REQ=$F/requests; D=${DYN38:-$SHARED/dyn38}; MO=$D/milp_out   # DYN38: a test root
T=$S/deliv1/research/data/dynbuf
mkdir -p $OUT $REQ
miss=0
while IFS=$'\t' read -r n kf k form front fx algo cps; do
  for cp in ${cps//,/ }; do [ -f "$MO/$kf/${algo}_$cp.tar.gz" ] || { echo "missing $kf ${algo}_$cp (task $n)"; miss=$((miss + 1)); }; done
done < <(grep -v '^#' $T/milp_tasks.tsv) > $OUT/missing_arms.txt
echo "missing arms: $miss"
[ $miss = 0 ] || [ "$PART" = --partial ] || { head -5 $OUT/missing_arms.txt; exit 1; }
python3 $S/scripts/stage2.py $T/scope_all.tsv $MO $D/front_milp $OUT
python3 $S/scripts/summarize.py $OUT
cp $S/scripts/header_vars_milp.txt $OUT/header_vars.txt 2> /dev/null || printf 'STHEAD\tpending\nSTRESULT\tpending\nSTTIME\tpending\nSTRSS\tpending\nMANDATE\tpending\n' > $OUT/header_vars.txt
python3 $S/scripts/mkreq.py f20 $T/scope_all.tsv $OUT/placements.tsv $OUT $REQ > /dev/null
( cd $D && sha256sum -c --quiet $OUT/fronts_manifest.sha256 ) > $OUT/manifest_check.txt 2>&1 || { echo "fronts manifest check FAILED"; head $OUT/manifest_check.txt; exit 1; }
sed -i "s|^MANDATE\t.*|MANDATE\t$(date -u +%FT%TZ), $(wc -l < $OUT/fronts_manifest.sha256) files|" $OUT/header_vars.txt
for w in f20 f22 alt; do python3 $S/scripts/mkreq.py $w $T/scope_all.tsv $OUT/placements.tsv $OUT $REQ; done
for w in f20 f22 alt; do
  grep -v '^#' $OUT/routes_$w.tsv | while IFS=$'\t' read -r n K s f FR MF e _ _ tb; do
    [ -d "$D/$FR/$K" ] || { echo "routes_$w row $n: no $D/$FR/$K"; exit 1; }
    m=$(grep -cF "  ./$FR/$K/" $OUT/fronts_manifest.sha256 || true)
    nf=$(cd "$D/$FR/$K" && find . -type f | wc -l)
    [ "$nf" = "$m" ] || { echo "routes_$w row $n: $nf staged files, $m manifest lines"; exit 1; }
  done
done
# om rows of the earlier wave must still find their lines in the grown manifest
grep -v '^#' $T/routes_om.tsv | cut -f2,5 | sort -u | while IFS=$'\t' read -r K FR; do
  grep -qF "  ./$FR/$K/" $OUT/fronts_manifest.sha256 || { echo "om $FR/$K lost its manifest lines"; exit 1; }
done
echo "post_sweep $(date -u +%FT%TZ): $(ls $REQ | tr '\n' ' ')"
