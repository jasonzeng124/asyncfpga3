#!/bin/bash
# all_tasks.sh NAME CHECKOUT TASKS_DIR OUT_ROOT [VAR=VALUE...] -- run_one.sh on every task (3 at a time), then one TSV
# line per task in OUT_ROOT/NAME.tsv: task reproduced J rec_edge rec_ff edge ff rec_runs runs rec_wall wall nm_rec nm
# negctl flip missing_irrelevant missing_undecided same_row_except(12,15,16) same_row
S=$(cd "$(dirname "$0")" && pwd); N=$1; C=$2; TD=$3; OR=$4; shift 4
mkdir -p "$OR/$N"
for kv in "$@"; do export "$kv"; done
ls "$TD" | xargs -P "${STUB_P:-3}" -I{} "$S/run_one.sh" "$C" "$TD/{}" "$OR/$N/{}"
for t in $(ls "$TD"); do
  a=$(cat "$TD/$t/edge_row.txt"); b=$(tail -1 "$OR/$N/$t/edge.txt" 2>/dev/null)
  ex() { cut -f1-11,13,14,17 <<< "$1"; }
  mi=$(grep -c failed-other-meta "$OR/$N/$t/missing.txt" 2>/dev/null); mu=$(grep -c NO-FAIL-AT-P "$OR/$N/$t/missing.txt" 2>/dev/null)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$t" "$(cat $TD/$t/reproduced)" "$(cat $TD/$t/J)" \
    "$(cut -f8 <<< "$a")" "$(cut -f9 <<< "$a")" "$(cut -f8 <<< "$b")" "$(cut -f9 <<< "$b")" "$(cut -f15 <<< "$a")" "$(cut -f15 <<< "$b")" \
    "$(cut -f16 <<< "$a")" "$(cut -f16 <<< "$b")" "$(cut -f12 <<< "$a")" "$(cut -f12 <<< "$b")" "$(cut -f13 <<< "$b")" "$(cut -f14 <<< "$b")" \
    "${mi:-0}" "${mu:-0}" "$([ "$(ex "$a")" = "$(ex "$b")" ] && echo yes || echo no)" "$([ "$a" = "$b" ] && echo yes || echo no)"
done > "$OR/$N.tsv"
echo "$N: $(wc -l < "$OR/$N.tsv") tasks; same EDGE/FIRST_FAIL: $(awk -F'\t' '$4 == $6 && $5 == $7' "$OR/$N.tsv" | wc -l); same row: $(awk -F'\t' '$19 == "yes"' "$OR/$N.tsv" | wc -l); same row but nm/runs/wall: $(awk -F'\t' '$18 == "yes"' "$OR/$N.tsv" | wc -l)"
