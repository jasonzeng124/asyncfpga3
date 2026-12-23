#!/bin/bash
# cmpstep_dg.sh DG LANDED O -- dg_task.sh's compare code run on a COPY of a landed local dg_task run (gsx helper, 2026-12-22;
# audit T268's cmpstep.sh idea applied to the Dynamatic body).  The code under test is cut verbatim from DG at run time:
# from the line 'erc=$?' (right after edge38.sh) to the end of the file -- the ref-only runs, the rows compare, edge /
# flip, step 5 (the fresh vvp periods and cmprun) and the status -- plus DG's own functions cmprun and (v2) logok / named
# / gclass / pfx.  Only the two simulators are stubbed, as functions replacing grun / vrun: each copies the landed
# run's log and memory dumps (vv/gen, vv/vvp, else the generator's search log edge/sweep -- so a vvp stub prints the
# generator's lines, as in gs's c15 controls), applies the control's edit, writes an rc, and judges the log with
# judge38.py itself (LANDED/b is the build dir).  The generator's search (edge38.sh) is the landed edge/ directory, edited
# by the control.  Traces are not part of the harness (DG_TRACE=0).
# Controls (environment): CTL_G="pP_mM" + CTL_G_SED: a sed script on the generator's log of that run; CTL_GRC="pP_mM RC K"
# (rc 4/5: the first K lines and a named refusal on stderr; 4u: rc 4 with 'bad event 7'; else a crash line; RC 0 with
# K: the first K lines only); CTL_V="pP_mM" + CTL_V_SED; CTL_VDROP=pP_mM (that fresh vvp fails: no log, rc 1);
# CTL_MEM="pP_mM": one byte of one generator memory dump changed; CTL_ERC=N (edge38's rc); CTL_SEARCH="pP_mM KIND K": the
# generator's search stopped at that row by edge38.sh's GENSIM line (KIND refused = rc 4 named, failed = rc 139), the
# rows after it removed, edge.txt / flip.judge / sweep_sorted.tsv gone; CTL_SROW="pP_mM COL VALUE": one column of one row
# of the generator's sweep.tsv changed (after the search, before the compare).
set -uo pipefail
DG=$(readlink -f "$1"); L=$(readlink -f "$2"); O=$3
rm -rf "$O"; mkdir -p "$O"; O=$(cd "$O" && pwd)
R=$(cd "$(dirname "$DG")/../../../../../.." && pwd); GEN=$R/research/data/speed/gen; SU=$GEN/suite; DY=$SU/dyn
D38=$R/research/tools/dyn38; G=$R/cells/gls; B=$O/b
cp -r "$L/ref" "$L/edge" "$O/"; cp "$L/edge.log" "$O/edge.log"; cp -r "$L/b" "$O/b"
K=$(grep -oP 'kernel=\K\S+' "$L/result.txt"); S=$(grep -oP 'seed=\K\S+' "$L/result.txt"); F=$(grep -oP 'form=\K\S+' "$L/result.txt")
PART=$(grep -oP 'part=\K\S+' "$L/result.txt"); RSRC=landed:$L
J=2; NVV=2; TRON=0; TRPS=3000000; TRMAX=40000000; OPT=-O1; GM=-; GMD5=-; GC=-; NP=-; RCK=ok; SIM=$O/sim
TIMEFORMAT='%R %U %S'
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
NOTE=$O/notes.txt; : > "$NOTE"; note() { echo "$*" >> "$NOTE"; log "NOTE $*"; }
tm() { shift; "$@"; }
fin() { echo "== FIN status=$1 $2"; echo "== rows"; cut -c1-200 "$O/rows.tsv" 2>/dev/null | awk -F'\t' '$3 != "SAME"' | head -12
  echo "== vvp_cmp"; cut -c1-220 "$O/vvp_cmp.txt" 2>/dev/null; echo "== notes"; cut -c1-220 "$NOTE"; exit 0; }
rkv() { grep -oP "(?<=\b$1=)\S+" "$O/ref/result.txt" | head -1; }
cutfn() { awk -v n="$1() {" 'index($0, n) == 1 {f = 1} f {print} f && /^}/ {exit}' "$DG"; }
for fn in logok named gclass pfx cmprun; do eval "$(cutfn $fn)"; done
RSW=1; [ -s "$O/ref/sweep_sorted.tsv" ] || RSW=0
JREF=$(sed -n 's/^jref //p' "$L/edge_sim.txt"); RPL=full; [ -n "$JREF" ] && [ "$JREF" != none ] || { JREF=4; RPL=partial; }
if [ "$(awk -F'\t' 'NR == 2 {print $9}' "$O/ref/edge.txt")" != NA ]; then TRP=$(awk -F'\t' 'NR == 2 {print $9}' "$O/ref/edge.txt"); else TRP=$(awk -F'\t' 'NR == 2 {print $8}' "$O/ref/edge.txt"); fi
src() {   # src SIDE pP_mM: the landed run to copy (vv/SIDE, else the generator's search)
  if [ -f "$L/vv/$1/$2.log" ]; then echo "$L/vv/$1"; elif [ -f "$L/edge/sweep/$2.log" ]; then echo "$L/edge/sweep"; elif [ -f "$L/extra/$2.log" ]; then echo "$L/extra"; fi
}
grun() {   # the generator stub
  local d=$1 p=$2 m=$3 n=p$2_m$3 s rc=0 k; local Lg=$d/$n.log M=$d/mem_$n; s=$(src gen "$n")
  rm -rf "$M"; mkdir -p "$M"; cp "$s/$n.log" "$Lg"; [ -d "$s/mem_$n" ] && cp -r "$s/mem_$n/." "$M/"; : > "$d/$n.err"
  [ "${CTL_G:-}" = "$n" ] && sed -i -e "$CTL_G_SED" "$Lg"
  if [ "${CTL_MEM:-}" = "$n" ]; then f=$(ls "$M" | head -1); [ -n "$f" ] && sed -i '1s/[0-9a-f]/X/' "$M/$f"; fi
  set -- ${CTL_GRC:-}
  if [ "${1:-}" = "$n" ]; then
    rc=$2; k=${3:-}; [ -n "$k" ] && { head -"$k" "$Lg" > "$Lg.t"; mv "$Lg.t" "$Lg"; }
    case $rc in 4|5) echo "x in a vector word: not covered" >> "$d/$n.err";; 4u) echo "bad event 7" >> "$d/$n.err"; rc=4;; 0) ;; *) echo "Segmentation fault (stub)" >> "$d/$n.err";; esac
  fi
  echo "$rc" > "$d/$n.rc"
  python3 "$D38/judge38.py" "$Lg" "$B" "$B/est.txt" --memout "$M" > "$d/$n.judge"
}
vrun() {   # the fresh vvp stub
  local d=$1 p=$2 m=$3 n=p$2_m$3 s; local Lv=$d/$n.log M=$d/mem_$n; s=$(src vvp "$n")
  rm -rf "$M"; mkdir -p "$M"
  if [ "${CTL_VDROP:-}" = "$n" ]; then echo "vvp: stub failure" > "$Lv"; echo 1 > "$d/$n.rc"
  else cp "$s/$n.log" "$Lv"; [ -d "$s/mem_$n" ] && cp -r "$s/mem_$n/." "$M/"; [ "${CTL_V:-}" = "$n" ] && sed -i -e "$CTL_V_SED" "$Lv"; echo 0 > "$d/$n.rc"; fi
  python3 "$D38/judge38.py" "$Lv" "$B" "$B/est.txt" --memout "$M" > "$d/$n.judge"
}
# AUDIT (t270 sw): CTL_NOIMG=1 -> dg_task.sh's OWN vrun (vvp -n run_baked.vvp in $B/gls), with no image there
if [ "${CTL_NOIMG:-0}" = 1 ]; then rm -f "$B/gls/run_baked.vvp"; eval "$(cutfn vrun)"; fi
# the control's edits to the generator's search (edge38.sh's outputs)
ERC=${CTL_ERC:-0}
if [ -n "${CTL_SEARCH:-}" ]; then
  set -- $CTL_SEARCH; n=$1; kind=$2; k=${3:-2}; p=${n#p}; p=${p%_m*}; m=${n#*_m}; W=$O/edge/sweep
  awk -F'\t' -v p="$p" -v m="$m" '{print} $1 == p && $2 == m {exit}' "$W/sweep.tsv" > "$W/s.t"; mv "$W/s.t" "$W/sweep.tsv"
  head -"$k" "$W/$n.log" > "$W/l.t"; mv "$W/l.t" "$W/$n.log"
  if [ "$kind" = refused ]; then echo "x in a vector word: not covered" > "$W/$n.err"; echo "VERDICT GENSIM-REFUSED run: x in a vector word: not covered" > "$W/$n.judge"; v=GENSIM-REFUSED; CTL_GRC="$n 4 $k"
  else echo "Segmentation fault (stub)" > "$W/$n.err"; echo "VERDICT GENSIM-FAILED rc 139: Segmentation fault (stub)" > "$W/$n.judge"; v=GENSIM-FAILED; CTL_GRC="$n 139 $k"; fi
  awk -F'\t' -v OFS='\t' -v p="$p" -v m="$m" -v v="$v" '$1 == p && $2 == m {$3 = v; for (i = 4; i <= 12; i++) $i = ""} {print}' "$W/sweep.tsv" > "$W/s.t"; mv "$W/s.t" "$W/sweep.tsv"
  rm -f "$W/sweep_sorted.tsv" "$O/edge/edge.txt" "$O/edge/flip.judge"
  echo "GENSIM-REFUSED period $n: $(sed 's/^VERDICT //' "$W/$n.judge")" >> "$O/edge.log"; ERC=1
fi
if [ -n "${CTL_SROW:-}" ]; then
  set -- $CTL_SROW; p=${1#p}; p=${p%_m*}; m=${1#*_m}
  for f in sweep.tsv sweep_sorted.tsv; do [ -f "$O/edge/sweep/$f" ] || continue
    awk -F'\t' -v OFS='\t' -v p="$p" -v m="$m" -v c="$2" -v x="$3" '$1 == p && $2 == m {$c = x} {print}' "$O/edge/sweep/$f" > "$O/s.t"; mv "$O/s.t" "$O/edge/sweep/$f"; done
fi
export CTL_GRC
SEC=$(awk 'index($0, "erc=$?") == 1 {f = 1} f' "$DG")
[ -n "$SEC" ] || { echo "== HARNESS-ERROR no 'erc=\$?' line in $DG"; exit 1; }
eval "( exit $ERC ); $SEC"
echo "== HARNESS-ERROR the cut section ended without fin"
