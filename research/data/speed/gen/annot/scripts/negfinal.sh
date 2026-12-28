#!/bin/bash
# negfinal.sh -- the FINAL annot_gate.py on every negative-control dir (neg/A_crcu8_s1_x2/*: Dynamatic, netlist_baked.v;
# negs/lfsr_s1/*: ours, split) -> annotate_final.log; one block per control: the edit, iverilog's gate (annotate_ivl.log,
# gls38's rule), the generator gate (final) with its refusal classes.
AG=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/research/data/speed/gen/annot_gate.py
T=/tmp/bot/tmp/gen_annot
v() { local d w; d=$(grep -c ANNOTATE_DONE "$1" 2>/dev/null); w=$(grep -ciE 'SDF (WARNING|ERROR)' "$1" 2>/dev/null)
      { [ "${d:-0}" != 0 ] && [ "${w:-1}" = 0 ]; } && echo "PASS (ANNOTATE_DONE $d, SDF warning/error lines $w)" || echo "FAIL (ANNOTATE_DONE $d, SDF warning/error lines $w)"; }
one() {  # one DIR NETLIST [CLASS]
  local d=$1; ( cd $d && python3 $AG . $2 $3 > annotate_final.log 2>&1 )
  echo "== $(basename $d)  [$(basename $(dirname $d))]"
  grep -v '^gen.py rc\|^names.map' $d/edit.txt | sed 's/^/   edit: /' | cut -c1-200
  grep -h '^gen.py rc' $d/edit.txt | sed 's/^/   /' | cut -c1-200
  echo "   iverilog gate: $(v $d/annotate_ivl.log)  $(grep -E 'vvp rc' $d/annotate_ivl.log)"
  grep -iE 'SDF (WARNING|ERROR)|^WARNING' $d/annotate_ivl.log | head -2 | sed 's#/orcd[^ ]*/##; s/^/      /' | cut -c1-200
  echo "   generator gate: $(v $d/annotate_final.log)"
  grep -m1 -E '^GENANNOT (DONE|REFUSED)' $d/annotate_final.log | grep -oE '[0-9]+ refused.*|0 refused' | sed 's/^/      /'
  grep '^SDF WARNING' $d/annotate_final.log | head -2 | sed 's/^/      /' | cut -c1-220
}
for d in $T/neg/A_crcu8_s1_x2/*/; do one ${d%/} netlist_baked.v; done
for d in $T/negs/lfsr_s1/*/; do one ${d%/} netlist_split.v netlist_split.v.class.tsv; done
