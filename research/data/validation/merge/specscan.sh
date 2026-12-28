#!/bin/bash
# specscan.sh REPO HEAD_A HEAD_B SPECLIST... -- for every spec a waiting request rebuilds (lists of spec paths, column 1),
# the inputs its rebuild reads that the validation join touches, compared between two commits without a checkout:
# the fixture (the spec's MLIR= override, else cloud/fixtures/frontend/K/comp/handshake_transformed.mlir) as a blob id,
# the memo row the flow's lookup returns for that fixture's md5 (first match in the spec's AUTO_PROVED_RW_CACHE, as
# suite_one.sh's awk | head -1), and the vector file suite_one.sh's case block picks (kernels/K/vec.hex, else
# research/data/suite/vec/K.hex) as a blob id. Prints one line per spec that differs and a count.
R=$1; A=$2; B=$3; shift 3; cd "$R" || exit 1
n=0; d=0
for L in "$@"; do
  for SP in $(grep -v '^#' "$L" | cut -f1); do
    n=$((n+1)); s=$(git show "$A:$SP" 2>/dev/null) || { echo "NO-SPEC $SP at $A"; d=$((d+1)); continue; }
    K=$(echo "$s" | sed -n 's/^K=//p' | head -1); ML=$(echo "$s" | sed -n 's/^MLIR=//p' | head -1)
    C=$(echo "$s" | grep -o 'AUTO_PROVED_RW_CACHE=[^ ]*' | head -1 | cut -d= -f2); C=${C:-research/data/autorw/cache.tsv}
    FX=$ML; [ -z "$FX" ] || [ "$FX" = - ] && FX=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
    VF=kernels/$K/vec.hex; git cat-file -e "$A:$VF" 2>/dev/null || VF=research/data/suite/vec/$K.hex
    out=""
    for H in $A $B; do
      fb=$(git rev-parse -q --verify "$H:$FX" 2>/dev/null || echo -); m=$(git show "$H:$FX" 2>/dev/null | md5sum | cut -c1-32)
      row=$(git show "$H:$C" 2>/dev/null | awk -F'\t' -v m="$m" '$1 == m' | head -1)
      vb=$(git rev-parse -q --verify "$H:$VF" 2>/dev/null || echo -)
      out="$out|$fb $(echo "$row" | md5sum | cut -c1-8) $vb"
    done
    a=${out#|}; a=${a%%|*}; b=${out##*|}
    [ "$a" = "$b" ] || { d=$((d+1)); echo "DIFF $SP K=$K fixture $FX: $out"; }
  done
done
echo "specs: $n; inputs differ between $(git rev-parse --short $A) and $(git rev-parse --short $B): $d"
