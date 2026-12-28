#!/bin/bash
# runall.sh CLONE HEADS_FILE OUTDIR -- the dry runs of the bodies the guards protect (fofall_ab.sh, divack3_ab.sh), pm_ab.sh
# (join-aware) and v33_build.sh (v33b; join-aware), at H0 / HJ / HJG; then each record against H0's (head subjects and tags
# normalised): SAME / DIFF and HJ's result line.
C=$1; . "$2"; O=$3; mkdir -p "$O"; D=$(cd "$(dirname "$0")" && pwd)
J=( "fof research/data/fofall/fofall_ab.sh 2 138 153 154 169 410 473 481"
    "dv3 research/data/divack3/divack3_ab.sh 21 25 49 53"
    "pm research/data/pmarker/pm_ab.sh 1 29"
    "v33b research/data/v33/v33_build.sh 1 5 9 13" )
for h in H0 HJ HJG; do git -C "$C" checkout -qf "${!h}"
  for j in "${J[@]}"; do set -- $j; tag=$1 body=$2; shift 2
    for t in "$@"; do bash "$D/dr3.sh" "$C" "$body" "$t" "${tag}_${h}_t$t" "$O/raw" > "$O/${tag}_${h}_t$t.txt" 2>&1; done; done; done
norm() { sed -e 's/at [0-9a-f]\{10\} DRY-RUN H[0JG]*: .*/at <head>/' -e 's/checkout: DRY-RUN H[0JG]*:.*; cwd/checkout: <head>; cwd/' -e 's/_H[0JG]*_t/_t/' "$1"; }
for f in "$O"/*_H0_*.txt; do b=$(basename "$f" .txt); hj=${f/_H0_/_HJ_}; hjg=${f/_H0_/_HJG_}
  echo "${b/_H0/}: HJ $(cmp -s <(norm "$f") <(norm "$hj") && echo SAME || echo DIFF) | HJG $(cmp -s <(norm "$f") <(norm "$hjg") && echo SAME || echo DIFF)" \
       "| H0: $(grep -- '--- result.txt' "$f" | cut -c17-90) | HJ: $(grep -- '--- result.txt' "$hj" | cut -c17-90)"
  diff <(norm "$f") <(norm "$hjg") | grep '^[<>]' | sed 's/^/    H0 vs HJG /'
done
