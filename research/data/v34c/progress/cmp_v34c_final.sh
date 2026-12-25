#!/bin/bash
# cmp_v34c.sh -- v34c results on origin/claude/cluster vs the v34.1b draft collect (research/data/v34/table_draft/v34_routes.tsv)
# cmp_v34c_final.sh (main, 12-25): cmp_v34c.sh with the resume parts v34c1_l_r1 / _r2 / _r3 included (regex (_r[0-9]+)?); a resume replaces a task that left no result.txt, so no row repeats.
# by row=: row, kernel form seed, v34c status/clean, v34.1b clean(nextpnr), fasm equal?, kwin_smax ratio v34c / v34.1b, v34.1b why
cd "$(dirname "$0")/../../../.." || exit 1; git fetch -q origin claude/cluster
B=research/data/v34/table_draft/v34_routes.tsv; T=$(mktemp)
for f in $(git ls-tree -r --name-only origin/claude/cluster results/ | grep -E '^results/v34c[12]_[a-z0-9]+(_r[0-9]+)?/[0-9]+/result.txt$'); do
  l=$(git show origin/claude/cluster:$f | head -1)
  g(){ echo "$l" | tr ' ' '\n' | grep -m1 "^$1=" | cut -d= -f2; }
  echo -e "$f\t$(g row)\t$(g kernel)\t$(g form)\t$(g seed)\t$(g status)/$(g clean)\t$(g kwin_smax_ps)\t$(g fasm)\t$(g sdf)"
done | sort -t$'\t' -k2,2n > "$T"
awk -F'\t' 'NR==FNR{if(FNR==1){for(i=1;i<=NF;i++)h[$i]=i; next} b[$h["row"]]=$h["clean"] "\t" $h["kwin_smax_ps"] "\t" $h["fasm"] "\t" $h["nextpnr"] "\t" $h["why"]; next}
 {split(b[$2],x,"\t"); same=(x[3]==$8)?"FASM_EQ":"fasm_diff"; r=(x[2]+0>0 && $7+0>0)?$7/x[2]:0
  printf "%s\t%s %s s%s\t%s\tv341b=%s(%s)\t%s\t%.4f\t%s\n",$2,$3,$4,$5,$6,x[1],substr(x[4],1,8),same,r,x[5]}' "$B" "$T"
rm -f "$T"
