#!/bin/bash
# finalize.sh -- copy the logs and per-kernel results into keep/, assemble REPORT.md, write keep/MANIFEST.txt
# (repo path research/data/trace38/<same relative path>).
WD=$SHARED/helpers/trace38; cd $WD
mkdir -p keep/out/dynall keep/out/dyn
cp rebuild.log rung.log perline.log trace.log toolchain.txt chain.log c64ladder.log keep/out/ 2>/dev/null
cp dyn/*.est.txt keep/out/dyn/ 2>/dev/null; cp dynall/*.est.txt dynall/log.txt keep/out/dynall/ 2>/dev/null
for v in perline/*/*/g_m*/verdict.txt; do [ -f "$v" ] || continue; d=keep/out/perline/${v#perline/}; mkdir -p $(dirname $d); cp $v $d; done
$WD/keep/assemble.sh; cp REPORT.md keep/REPORT.md
rm -rf keep/__pycache__
( echo "# trace38 deliverables: file in \$SHARED/helpers/trace38/keep -> repo path (research/data/trace38/...)"
  cd keep; find . -type f ! -name MANIFEST.txt | sort | sed 's#^\./##' | while read f; do echo "$f -> research/data/trace38/$f"; done ) > keep/MANIFEST.txt
echo "$(date -u +%FT%TZ) finalize: $(grep -c . keep/MANIFEST.txt) lines in MANIFEST" >> trace.log
