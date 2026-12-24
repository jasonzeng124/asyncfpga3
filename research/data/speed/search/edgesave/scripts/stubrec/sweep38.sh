#!/usr/bin/env bash
# record stub of research/tools/dyn38/sweep38.sh (edgesave): each (period, META_SEED) asked for is answered with the farm
# task's recorded sweep_sorted.tsv row (STUB_REC, 13 columns, wall included); a pair the record lacks is answered
# STUB_MISSING (fail | pass, default fail) and listed in OUT/missing.txt with whether the record has a failure at that
# period (failed-other-meta: its verdict cannot matter) or not (NO-FAIL-AT-P: the replay is undecided).
# STUB_KILL_AFTER=N: kill the whole search (its process group) once sweep.tsv holds N rows (an interrupted farm task).
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; OD=$(cd "$2" && pwd); shift 2
MS=${DYN38_META_SEED:-0}
[ $# -gt 0 ] || exit 0
for p in "$@"; do
  row=$(awk -F'\t' -v p="$p" -v m="$MS" '$1 == p && $2 == m {print; exit}' "$STUB_REC")
  if [ -z "$row" ]; then
    fo=$(awk -F'\t' -v p="$p" '$1 == p && $3 != "PASS" {f = 1} END {print f ? "failed-other-meta" : "NO-FAIL-AT-P"}' "$STUB_REC")
    echo "$p $MS $fo" >> "$OD/../missing.txt"
    v=FAIL; [ "${STUB_MISSING:-fail}" = pass ] && v=PASS
    row=$(printf '%s\t%s\t%s\t1\t%s\t0\t0\t0\t0\t0\t0\t1\t0' "$p" "$MS" "$v" "$([ $v = PASS ] && echo 1 || echo 0)")
  fi
  echo "$p $MS" >> "$OD/../calls.txt"
  printf 'stub log %s %s\n' "$p" "$MS" > "$OD/p${p}_m$MS.log"
  v=$(cut -f3 <<< "$row"); rm -rf "$OD/mem_p${p}_m$MS"; [ "$v" = PASS ] && mkdir -p "$OD/mem_p${p}_m$MS"
  printf '%s\n' "$row" >> "$OD/sweep.tsv"
  if [ -n "${STUB_KILL_AFTER:-}" ] && [ "$(wc -l < "$OD/sweep.tsv")" -ge "$STUB_KILL_AFTER" ]; then kill -TERM 0; exit 1; fi
done
