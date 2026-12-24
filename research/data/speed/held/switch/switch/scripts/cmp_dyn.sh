#!/bin/bash
# cmp_dyn.sh K -- sweep38's files, vvp arm against gen arm, per period: the run log (.log), judge38's output (.judge),
# the array dumps (mem_p*_m*/, kept for passing runs), the sweep.tsv row without its wall_s column. Byte compare; ONE
# normalization, on the .log only: the build-dir path .../dyn/K/vvp/ -> .../dyn/K/gen/ (the two arms are two copies of one
# build dir, and the host prints its own path in the $readmemh warnings and the $finish line). Plus gls38's provenance.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; A=$WD/dyn/$1/vvp/sweep; B=$WD/dyn/$1/gen/sweep
for l in $A/p*_m*.log; do b=$(basename $l .log); p=${b#p}; p=${p%_m*}; m=${b##*_m}
  s="$1 $b"
  sed "s|/dyn/$1/vvp/|/dyn/$1/gen/|g" $l | cmp -s - $B/$b.log && s="$s log=same-after-path-norm($(wc -l < $l)l)" || s="$s log=DIFF"
  cmp -s $A/$b.judge $B/$b.judge && s="$s judge=same" || s="$s judge=DIFF"
  if [ -d $A/mem_$b ] || [ -d $B/mem_$b ]; then diff -rq $A/mem_$b $B/mem_$b > /dev/null 2>&1 && s="$s mem=same($(ls $A/mem_$b | wc -l)f)" || s="$s mem=DIFF"; else s="$s mem=none-both"; fi
  ra=$(awk -F'\t' -v p=$p -v m=$m '$1==p && $2==m' $A/sweep.tsv | cut -f1-12); rb=$(awk -F'\t' -v p=$p -v m=$m '$1==p && $2==m' $B/sweep.tsv | cut -f1-12)
  [ -n "$ra" ] && [ "$ra" = "$rb" ] && s="$s row=same" || s="$s row=DIFF"
  echo "$s | $(head -1 $A/$b.judge | cut -c1-100)"
done
G=$WD/dyn/$1; sed "s|/dyn/$1/vvp/|/dyn/$1/gen/|g" $G/vvp/gls/provenance.txt | cmp -s - $G/gen/gls/provenance.txt && echo "$1 gls provenance.txt same-after-path-norm" || echo "$1 gls provenance.txt DIFF"
