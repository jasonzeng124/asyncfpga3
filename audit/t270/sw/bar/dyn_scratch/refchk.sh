#!/bin/bash
# refchk.sh PARTDIR TASK PART N: ref file vs its source (git @ fe726f6ca8 / dir at farm commit), and task route files vs ref
R=/tmp/bot/t270/sw/tmp/cl/results; G=/tmp/bot/repo; FC=$5
read -r _ _ K S F _ _ _ SRC _ < <(awk -F'\t' -v n=$4 -v p=$3 '!/^#/ && $1==n && $2==p' routes_dyn.tsv)
RF=$(mktemp); git -C $G show $FC:research/data/speed/gen/suite/dyn/ref/${K}_s${S}_$F.ref > $RF
sec() { awk -v n="=== $1" '$0 == n {f = 1; next} /^=== / {f = 0} f' $RF; }
echo "== $1/$2 $K s$S $F src=$SRC; ref line1: $(head -1 $RF | cut -c1-150)"
for fn in result.txt task.txt route.txt sta.txt edge.txt sweep_sorted.tsv flip.judge gls_provenance.txt; do
  case "$SRC" in
    origin/*) b=${SRC#*:}; src=$(git -C $G show fe726f6ca8:$b/$fn 2>/dev/null);;
    dir:*) src=$(git -C $G show $FC:${SRC#dir:}/$fn 2>/dev/null);;
    *) src=;;
  esac
  r=$(sec $fn)
  if [ -n "$src$r" ]; then [ "$src" = "$r" ] && st=ref=src || st=REF!=SRC; printf ' %s(%dl,%s)' $fn $(printf '%s\n' "$r" | grep -c .) $st; fi
done; echo
echo " ref task.txt: $(sec task.txt | head -2 | tr '\n' ' ' | cut -c1-200)"
echo " ref result: $(sec result.txt | cut -c1-200)"
T=$R/$1/$2
nobit() { sed -E 's/; bit [0-9a-f]{8}$//'; }
[ -n "$(sec route.txt)" ] && { cmp -s <(nobit < $T/route.txt) <(sec route.txt | nobit) && echo " route.txt-nobit SAME: $(cat $T/route.txt | cut -c1-120) | ref bit $(sec route.txt | grep -oP 'bit \K\S+')" || echo " route.txt DIFF"; }
[ -n "$(sec sta.txt)" ] && { cmp -s $T/sta.txt <(sec sta.txt) && echo " sta.txt SAME ($(wc -l < $T/sta.txt) l; md5 $(md5sum < $T/sta.txt | cut -c1-8))" || echo " sta.txt differs (ok-names?) $(diff $T/sta.txt <(sec sta.txt) | grep -c '^<')"; }
[ -n "$(sec gls_provenance.txt)" ] && { cmp -s <(grep -E '^(names|netlist|delays|memories|annotate): ' $T/gls_provenance.txt) <(sec gls_provenance.txt | grep -E '^(names|netlist|delays|memories|annotate): ') && echo " gls_provenance lines SAME ($(grep -cE '^(names|netlist|delays|memories|annotate): ' $T/gls_provenance.txt))" || echo " gls_provenance DIFF"; sec gls_provenance.txt | grep -iE 'vvp|iverilog|nextpnr|^route' | head -3 | cut -c1-160 | sed 's/^/  ref prov: /'; }
grep -oP 'edge_ps=\S+ first_fail_ps=\S+' <(sec result.txt) | sed 's/^/ ref: /'; sed -n 2p $T/gen_edge.txt | cut -f8,9,15 | sed 's/^/ gen edge,ff,runs: /'
rm -f $RF
