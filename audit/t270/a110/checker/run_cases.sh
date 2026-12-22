#!/usr/bin/env bash
# run_cases.sh CHECKER: runs the checker on every cases/*.mlir; prints name, truth, rc, verdict, first line of output
cd "$(dirname "$0")"
CHK=${1:-samecond_check.landed.py}
while IFS=$'\t' read -r name truth note; do
  out=$(timeout 20 python3 -I "$CHK" "cases/$name.mlir" 2>&1); rc=$?
  case "$truth:$rc" in
    MISCOMPILE:1) v="caught";;
    MISCOMPILE:2) v="refused-unreadable(fail-closed)";;
    MISCOMPILE:0) v="MISSED";;
    SAFE_SAME:1) v="over-fire(harmless: canonicalize folds it)";;
    SAFE_SAME:0) v="pass";;
    OK:0) v="pass";;
    OK:1) v="FALSE-FIRE";;
    OK:2) v="spurious-refusal";;
    NOTREAL:*) v="n/a(rc=$rc)";;
    LOUD_FAIL:0) v="ignored(lowering rejects switch anyway)";;
    *) v="other";;
  esac
  printf '%-24s %-11s rc=%s %-42s | %s | %s\n' "$name" "$truth" "$rc" "$v" "$note" "$(echo "$out" | tail -1 | cut -c1-110)"
done < expect.tsv
