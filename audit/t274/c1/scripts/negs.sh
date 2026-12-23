#!/bin/bash
# negs.sh: NEG runs of assemble_full_v30.sh on copies of the committed inputs (/tmp/bot/t274/c1/run = git archive of HEAD)
B=/tmp/bot/t274/c1/run; N=/tmp/bot/t274/c1/negs; rm -rf $N; mkdir -p $N
OV=research/data/validation/table/ours_val.tsv
neg() {  # name, python mutation of ours_val.tsv (h = header list, R = rows)
  d=$N/$1; mkdir -p $d; cp -r $B/research $d/
  python3 -I - "$d/$OV" "$2" <<'PY'
import sys
p, code = sys.argv[1], sys.argv[2]
L = open(p).read().rstrip("\n").split("\n"); h = L[0].split("\t"); R = [l.split("\t") for l in L[1:]]
exec(code)
open(p, "w").write("\n".join(["\t".join(h)] + ["\t".join(r) for r in R]) + "\n")
PY
  ( cd $d && bash research/tools/headline38/assemble_full_v30.sh ) > $N/$1.log 2>&1; rc=$?
  echo "$1 rc=$rc :: $(grep -c ': SAME' $N/$1.log) SAME, $(grep -c ': DIFFERS' $N/$1.log) DIFFERS :: $(grep -m1 -E 'Error|dropped|refuse|differ' $N/$1.log | cut -c1-150) :: $(grep -m1 'geomean over 51' $d/research/data/headline38/full_v30/table_s.txt 2>/dev/null | grep -o 'edge: [0-9.]*')"
  rm -rf $d
}
neg POS 'pass'
neg NEG_kwin_one_set 'i=h.index("kwin"); R[5][i]="123456"'
neg NEG_kwedge_last_row 'i=h.index("kwin_edge"); R[-1][i]="99999"'
neg NEG_kwin_NAwhy 'i=h.index("kwin"); R[0][i]="NA(nomon)"'
neg NEG_kwin_empty 'i=h.index("kwtail"); R[0][i]=""'
neg NEG_kwin_all_set 'i=h.index("kwin"); j=h.index("kwin_edge")
for r in R: r[i]="1000"; r[j]="900"'
neg NEG_extra_allNA_col 'h.insert(3,"newcol"); [r.insert(3,"NA") for r in R]'
neg NEG_missing_col 'i=h.index("ke"); h.pop(i); [r.pop(i) for r in R]'
neg NEG_lat_edge_changed 'i=h.index("lat_edge"); k=h.index("kernel"); r=[r for r in R if r[k]=="usqrt"][0]; r[i]=str(int(r[i])*2)'
neg NEG_dup_seed_row 'R.append(list(R[0]))'
neg NEG_reorder_plus_extra 'i=h.index("form"); h.append(h.pop(i)); [r.append(r.pop(i)) for r in R]'
neg NEG_dup_seed_conflict 'k=h.index("kernel"); i=h.index("lat_edge"); r=list([r for r in R if r[k]=="usqrt"][0]); r[i]=str(int(r[i])*3); R.append(r)'
neg NEG_dup_seed_conflict_first 'k=h.index("kernel"); i=h.index("lat_edge"); j=[n for n,r in enumerate(R) if r[k]=="usqrt"][0]; r=list(R[j]); r[i]=str(int(r[i])*3); R.insert(j, r)'
