#!/bin/bash
# verify.sh: independent re-check of every task with a result.txt against its .ref (files published by the farm)
R=/tmp/bot/t270/sw/tmp/cl/results; RD=/tmp/bot/t270/research/research/data/speed/gen/suite/dyn/ref
awk -F'\t' '$3!="NO-RESULT"' tab.tsv | while IFS=$'\t' read -r p t st k s f rest; do
  T=$R/$p/$t; RF=$RD/${k}_s${s}_$f.ref
  sec() { awk -v n="=== $1" '$0 == n {f = 1; next} /^=== / {f = 0} f' $RF; }
  o=""
  if [ -n "$(sec route.txt)" ]; then cmp -s <(sed -E 's/; bit [0-9a-f]{8}$//' $T/route.txt) <(sec route.txt | sed -E 's/; bit [0-9a-f]{8}$//') && o="$o route=Y" || o="$o route=N"; else o="$o route=-"; fi
  if [ -n "$(sec sta.txt)" ]; then cmp -s $T/sta.txt <(sec sta.txt) && o="$o sta=Y" || o="$o sta=N"; else o="$o sta=-"; fi
  if [ -n "$(sec gls_provenance.txt)" ]; then cmp -s <(grep -E '^(names|netlist|delays|memories|annotate): ' $T/gls_provenance.txt) <(sec gls_provenance.txt | grep -E '^(names|netlist|delays|memories|annotate): ') && o="$o prov=Y" || o="$o prov=N"; else o="$o prov=-"; fi
  [ "$st" = NO-CHECK ] && [ ! -f $T/rows.tsv ] && { echo "$p $t $st $k s$s $f$o (not run)"; continue; }
  # rows
  nd=$(awk -F'\t' 'NR>1 && $3!="SAME"' $T/rows.tsv | wc -l); nr=$(awk -F'\t' 'NR>1' $T/rows.tsv | wc -l)
  # gen sweep vs ref sweep, cols 1-12 independent of rows.tsv
  if [ -n "$(sec sweep_sorted.tsv)" ]; then
    gs=$(cut -f1-12 $T/gen_sweep_sorted.tsv | sort); rs=$(sec sweep_sorted.tsv | cut -f1-12 | sort)
    [ "$gs" = "$rs" ] && o="$o sweep=Y" || o="$o sweep=N($(comm -13 <(echo "$rs") <(echo "$gs") | wc -l)gen-only,$(comm -23 <(echo "$rs") <(echo "$gs") | wc -l)ref-only)"
  fi
  if [ -n "$(sec edge.txt)" ]; then
    [ "$(sec edge.txt | sed -n 1p)" = "$(sed -n 1p $T/gen_edge.txt)" ] && o="$o e1=Y" || o="$o e1=N"
    [ "$(sec edge.txt | sed -n 2p | cut -f1-15,17)" = "$(sed -n 2p $T/gen_edge.txt | cut -f1-15,17)" ] && o="$o e2=Y" || o="$o e2=N($(diff <(sec edge.txt | sed -n 2p | tr '\t' '\n') <(sed -n 2p $T/gen_edge.txt | tr '\t' '\n') | grep -c '^<'))"
  fi
  if [ -n "$(sec flip.judge)" ]; then cmp -s $T/gen_flip.judge <(sec flip.judge) && o="$o flip=Y" || o="$o flip=N"; fi
  nv=$(grep -c . $T/vvp_cmp.txt); ok=$(grep -c 'log=SAME.*judge=SAME mem=SAME' $T/vvp_cmp.txt)
  tr=$(tail -1 $T/trace_cmp.txt 2>/dev/null)
  echo "$p $t $st $k s$s $f$o rowsnonSAME=$nd/$nr vvp=$ok/$nv trace=$tr"
done
