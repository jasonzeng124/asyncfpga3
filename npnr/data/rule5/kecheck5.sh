#!/usr/bin/env bash
# kecheck5.sh (old = head + task patches, scratch/rv/old; new = + walkc + rule3 + rule4 + rule5, scratch/rv/dev9): research's knife-edge rule environment (research/tools/ouredge/ke_rule.sh: one measured band 0.2305, every
# guard off, CA_TRIM=1, CA_JOBS=2) on 4 prepared rounds, old tree (research head, wt/rshead) vs new (scratch/rv/pt); every
# output file and ca.txt compared after normalizing paths and dropping the WALL and "skew: walk()" lines
cd ~/dev2/proj/afpga-npnr/scratch/prof; . ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
O=$(cd ~/dev2/proj/afpga-npnr/scratch/rv/old && pwd); N=$(cd ~/dev2/proj/afpga-npnr/scratch/rv/dev9 && pwd)
one() {  # one ROUTE TREE TAG
  local H=$PWD/out/ke5/$1/hw; mkdir -p "$H"; ln -sf "$PWD/in/$1/routed.json" "$H/x_routed.json"
  local t0=$(date +%s)
  KE_D=x nice -n 10 "$2/research/tools/ouredge/ke_rule.sh" "$H" "$PWD/in/$1/xray.sdf" "$PWD/in/$1/sizes.vh" "$PWD/out/ke5/$1/$3" \
    > "$PWD/out/ke5/$1/$3.txt" 2>&1
  echo $(( $(date +%s) - t0 )) > "$PWD/out/ke5/$1/t_$3"
}
for pair in collatz_s1_szm fir_s1_sz xorshift_s1_szm bs1_sz1; do
  for r in $pair; do one $r "$O" old & one $r "$N" new & done; wait
done
for r in collatz_s1_szm fir_s1_sz xorshift_s1_szm bs1_sz1; do
  B=$PWD/out/ke5/$r
  norm() { sed -e "s|$B/old|@OUT|g; s|$B/new|@OUT|g; s|$O|@TREE|g; s|$N|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() /d' "$1"; }
  bad=""
  for f in $( { (cd $B/old/rule && find . -type f); (cd $B/new/rule && find . -type f); } | sort -u) ; do
    [ -f $B/old/rule/$f ] && [ -f $B/new/rule/$f ] && cmp -s <(norm $B/old/rule/$f) <(norm $B/new/rule/$f) || bad="$bad,${f#./}"
  done
  cmp -s <(norm $B/old/ca.txt) <(norm $B/new/ca.txt) || bad="$bad,ca.txt"
  echo "$r ke: ${bad:-SAME} (old $(cat $B/t_old) s, new $(cat $B/t_new) s; $(tail -1 $B/new.txt))"
done
grep -h "skew: walk" out/ke5/*/new/ca.txt out/ke5/*/old/ca.txt | sort | uniq -c
