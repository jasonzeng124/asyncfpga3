#!/bin/bash
# neg_b4.sh -- auditor T273 B4: research's collect_rejudge.py at HEAD (route-row check, 44d9dd0b08) vs its parent, on
# COPIES of the farm's rj_ship_{a,ar,x8} result.txt files.  Usage: neg_b4.sh RESEARCH_TREE CLUSTER_RESULTS WORKDIR
# Variants (each prints the attacked rows' status column from collect_rejudge.py --local):
#   same  old vs new output on the unmodified 292 rows (research: "byte-identical to before")
#   M1    swap result.txt of rj_ship_a/50 (mul_example s2) and rj_ship_a/2 (binary_search s2)
#   M2    renumber routes_rj_a.tsv: insert lfsrfind s1 x4 as task 168 (as mkroutes_rj.py would)
#   M3    routes row 2 points at ANOTHER route of the same kernel / seed / form (suite/board/v28, SDF cfcab57d)
#   M4    routes row unchanged, the spec file itself re-pointed in place (SDF= changed, as a re-route overwriting it would)
#   M5    result.txt with the right task/set/kernel/form/seed but a different rule route (sdf= / fasm= of another route)
set -uo pipefail
R=${1:?tree}; CL=${2:?results}; W=${3:?work}
TS=$R/research/tools/static; rm -rf "$W"; mkdir -p "$W"
git -C "$R" show 44d9dd0b08^:research/tools/static/collect_rejudge.py > $W/collect_old.py
copy() { local d=$W/$1/res; for q in rj_ship_a rj_ship_ar rj_ship_x8; do for t in $(ls $CL/$q | grep -E '^[0-9]+$'); do
  mkdir -p $d/$q/$t; [ -f $CL/$q/$t/result.txt ] && cp $CL/$q/$t/result.txt $d/$q/$t/; done; done
  cp $R/research/data/reaudit/routes_rj_{a,ar,x8}.tsv $W/$1/; }
run() { local d=$W/$1 py=${2:-$TS/collect_rejudge.py}
  ( cd $R && python3 $py --local $d/res/rj_ship_a=$d/routes_rj_a.tsv $d/res/rj_ship_ar=$d/routes_rj_ar.tsv \
      $d/res/rj_ship_x8=$d/routes_rj_x8.tsv > $d/out_$(basename $py .py).tsv 2> $d/err_$(basename $py .py).txt ); }
row() { awk -F'\t' -v t="$3" -v q="$2" '$1 == q && $2 == t {print "   " q "/" t ": " $3, $4, $5, $6, "status=" $7, "sdf=" $15}' $W/$1/out_collect_rejudge.tsv; }
copy same; run same; run same $W/collect_old.py
echo "## same: old $(wc -l < $W/same/out_collect_old.tsv) rows, new $(wc -l < $W/same/out_collect_rejudge.tsv) rows; $(cmp -s $W/same/out_collect_old.tsv $W/same/out_collect_rejudge.tsv && echo BYTE-IDENTICAL || echo DIFFER); stderr $(wc -l < $W/same/err_collect_rejudge.txt) lines"
copy M1; M=$W/M1/res; cp $M/rj_ship_a/50/result.txt $W/M1/t50; cp $M/rj_ship_a/2/result.txt $M/rj_ship_a/50/result.txt; cp $W/M1/t50 $M/rj_ship_a/2/result.txt
run M1; echo "## M1 (swap 2 <-> 50)"; row M1 rj_ship_a 50; row M1 rj_ship_a 2
copy M2; awk -F'\t' 'BEGIN {OFS = "\t"} /^#/ {print; next} $1 + 0 == 168 {print "168", "h", "lfsrfind", "1", "x4", "research/data/kwin/cpl/specs/lfsrfind_s1.spec", "-", "cpl", "no", "-", "a"}
  $1 + 0 >= 168 {$1 = $1 + 1} {print}' $R/research/data/reaudit/routes_rj_a.tsv > $W/M2/routes_rj_a.tsv
run M2; echo "## M2 (renumber after 167): CLEAN rows at tasks >= 168: $(awk -F'\t' '$1 == "rj_ship_a" && $2 >= 168 && $7 == "CLEAN"' $W/M2/out_collect_rejudge.tsv | wc -l) (base: $(awk -F'\t' '$1 == "rj_ship_a" && $2 >= 168 && $7 == "CLEAN"' $W/same/out_collect_rejudge.tsv | wc -l)); NO-CHECK route-mismatch: $(grep -c route-mismatch $W/M2/out_collect_rejudge.tsv)"
copy M3; ALT=research/data/suite/board/v28/binary_search_s2.spec
awk -F'\t' -v alt=$ALT 'BEGIN {OFS = "\t"} !/^#/ && $1 == 2 {$6 = alt} {print}' $R/research/data/reaudit/routes_rj_a.tsv > $W/M3/routes_rj_a.tsv
run M3; echo "## M3 (row 2 -> $ALT, its SDF=$(grep -oP '^SDF=\K.*' $R/$ALT); result's sdf=$(grep -oP ' sdf=\K\S+' $W/M3/res/rj_ship_a/2/result.txt))"; row M3 rj_ship_a 2
copy M4; mkdir -p $W/M4/spec; sed 's/^SDF=.*/SDF=deadbeef/' $R/research/data/tripfuse/board_cutall/binary_search_s2.spec > $W/M4/spec/binary_search_s2.spec
awk -F'\t' -v alt=$W/M4/spec/binary_search_s2.spec 'BEGIN {OFS = "\t"} !/^#/ && $1 == 2 {$6 = alt} {print}' $R/research/data/reaudit/routes_rj_a.tsv > $W/M4/routes_rj_a.tsv
run M4; echo "## M4 (row 2's spec re-pointed in place: SDF=deadbeef)"; row M4 rj_ship_a 2
copy M5; f=$W/M5/res/rj_ship_a/2/result.txt; tail -1 $f | sed 's/ sdf=[^ ]*/ sdf=00000000/; s/ fasm=[^ ]*/ fasm=11111111/' > $f.n && mv $f.n $f
run M5; echo "## M5 (row 2's result names another route's sdf / fasm)"; row M5 rj_ship_a 2
