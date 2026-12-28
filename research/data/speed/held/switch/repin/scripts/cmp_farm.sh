#!/bin/bash
# cmp_farm.sh OUTDIR REF -- a local re-pinned body's OUT against the farm's stored result REF (origin/claude/cluster:results/RQ/N)
# SAME = all of: result line (every field but sim_wall_s), edge.txt (text line; TSV row but col 16 sim_wall_s), sweep_sorted.tsv
# cols 1-12 row by row (period, META, verdict, calls, right, wrong_result, wrong_cycles, hang, echo_bad, collision, wrong_array,
# ran: judge38's output per run), flip.judge byte for byte where the farm kept it; plus the route (route.txt without the bit
# field, sta.txt, gls provenance's names / netlist / delays / memories / annotate lines) and rtl_judge.txt. Prints one line per
# item and a last line "VERDICT SAME|DIFFERS (items)". Exit 0 SAME, 1 DIFFERS.
set -uo pipefail
O=$1; REF=$2; G=/tmp/bot/repo; bad=""
rf() { git -C $G show "$REF/$1" 2>/dev/null; }
item() {   # item NAME LOCAL_CMD REF_CMD
  local n=$1 a b; a=$(eval "$2"); b=$(eval "$3")
  if [ -z "$b" ]; then echo "  $n: farm kept none (not compared)"; return; fi
  if [ "$a" = "$b" ]; then echo "  $n: SAME ($(printf '%s\n' "$a" | wc -l) lines)"
  else echo "  $n: DIFFERS"; diff <(printf '%s\n' "$b") <(printf '%s\n' "$a") | head -8 | sed 's/^/      /'; bad="$bad $n"; fi
}
nowall() { sed -E 's/ sim_wall_s=[0-9]+//'; }
echo "cmp_farm $O vs $REF ($(git -C $G rev-parse --short=10 origin/claude/cluster))"
item result "grep -h status= $O/result.txt | head -1 | nowall" "rf result.txt | grep status= | head -1 | nowall"
item edge_text "head -n -1 $O/edge.txt" "rf edge.txt | head -n -1"
item edge_row "tail -1 $O/edge.txt | cut -f1-15,17-" "rf edge.txt | tail -1 | cut -f1-15,17-"
item sweep_rows_c1_12 "cut -f1-12 $O/sweep_sorted.tsv" "rf sweep_sorted.tsv | cut -f1-12"
item flip.judge "cat $O/flip.judge 2>/dev/null" "rf flip.judge"
item route_nobit "sed -E 's/; bit [0-9a-f]{8}\$//' $O/route.txt" "rf route.txt | sed -E 's/; bit [0-9a-f]{8}\$//'"
item sta "cat $O/sta.txt" "rf sta.txt"
item gls_prov "grep -E '^(names|netlist|delays|memories|annotate): ' $O/gls_provenance.txt" "rf gls_provenance.txt | grep -E '^(names|netlist|delays|memories|annotate): '"
item rtl_judge "cat $O/rtl_judge.txt" "rf rtl_judge.txt"
r=$(cut -f1,2 $O/sweep_sorted.tsv 2>/dev/null | wc -l); v=$(cut -f3 $O/sweep_sorted.tsv 2>/dev/null | sort | uniq -c | tr -s ' ' | tr '\n' ',')
echo "  rows here $r (verdicts:$v)"
if [ -z "$bad" ]; then echo "VERDICT SAME"; exit 0; else echo "VERDICT DIFFERS (${bad# })"; exit 1; fi
