#!/bin/bash
# collect.sh -- reruns the FINAL annot_gate.py on every route's WORK (Dynamatic: dynb/NAME/gls with netlist_baked.v;
# ours: ours/NAME/w/draw_10101 with netlist_split.v + class.tsv) -> annotate_final.log, and prints one row per route:
# iverilog's gate verdict (annotate_ivl.log, gls38's rule) vs the generator gate's (final), SAME / DIFFERENT.
set -uo pipefail
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; AG=$SH/helpers/gen_annot/wt/research/data/speed/gen/annot_gate.py
T=/tmp/bot/tmp/gen_annot
v() {  # v LOG -> PASS|FAIL by gls38's rule
  local d w; d=$(grep -c ANNOTATE_DONE "$1" 2>/dev/null); w=$(grep -ciE 'SDF (WARNING|ERROR)' "$1" 2>/dev/null)
  { [ "${d:-0}" != 0 ] && [ "${w:-1}" = 0 ]; } && echo "PASS(DONE=$d,warn=$w)" || echo "FAIL(DONE=$d,warn=$w)"
}
printf "%-24s %-9s %-9s %-36s %-20s %-20s %-5s %s\n" route sdf fasm "patched script's own verdict" "iverilog gate" "generator gate" same "gen gate: GENANNOT summary (final gate) | gen s | iverilog gate s (compile+vvp, wall)"
row() {  # row NAME WORK NETLIST [CLASS] JUDGE
  local n=$1 w=$2 nl=$3 cl=$4 j=$5 s=$6 f=$7
  ( cd $w && /usr/bin/time -f "%e" -o gen_final.time python3 $AG . $nl $cl > annotate_final.log 2>&1 )
  local iv gv; iv=$(v $w/annotate_ivl.log); gv=$(v $w/annotate_final.log)
  local same=DIFF; [ "${iv%%(*}" = "${gv%%(*}" ] && same=SAME
  printf "%-24s %-9s %-9s %-36s %-20s %-20s %-5s %s | %s | %s\n" "$n" "$s" "$f" "$j" "$iv" "$gv" "$same" \
    "$(grep -m1 -E '^GENANNOT (DONE|REFUSED)' $w/annotate_final.log | sed 's/^GENANNOT //')" "$(cat $w/gen_final.time)" "$(grep -oP 'ivl gate \K\d+' $(dirname $(dirname $w))/src.txt 2>/dev/null || grep -oP 'ivl gate \K\d+' $(dirname $w)/src.txt)"
  grep '^unused (named' $w/annotate_final.log | sed 's/^/    /'
}
for d in $T/dynb/*/; do
  n=$(basename $d); [ -f $d/gls/annotate_ivl.log ] || { echo "$n: no iverilog gate log"; continue; }
  s=$(grep -oP 'sdf \K\w+' $d/src.txt | head -1); f=$(grep -oP 'fasm \K\w+' $d/src.txt | head -1)
  j="$(grep -oP 'gls38 rc=\d+' $d/src.txt)"
  row "$n" $d/gls netlist_baked.v "" "$j" "$s" "$f"
done
for d in $T/ours/*/; do
  n=$(basename $d); w=$d/w/draw_10101; [ -f $w/annotate_ivl.log ] || { echo "$n: no iverilog gate log"; continue; }
  s=$(grep -oP 'sdf \K\w+' $d/src.txt | head -1); f=$(grep -oP 'fasm \K\w+' $d/src.txt | head -1)
  j="bench $(grep -oP 'bench_gate rc=\d+ \d+ s: \K(PASS|FAIL|HANG)\S* \S+' $d/src.txt)"; grep -q 'void kernel WITHOUT GATE_MEMEXP' $d/src.txt && j="$j (void kernel, run unchecked)"
  row "$n" $w netlist_split.v netlist_split.v.class.tsv "$j" "$s" "$f"
done
