#!/bin/bash
# exact.sh BIN_REF BIN FIXTURE PERIOD OUTROOT CASE... -- exactness of a killed-and-resumed run against an uninterrupted one.
# REF: BIN_REF (the unpatched simulator) uninterrupted. CASE = comma-separated kill times in seconds (e.g. "5" or
# "5,20": killed 5 s into the first start, 20 s into the second, then run to the end), or "none" (BIN uninterrupted).
# Each start is run1.sh (sweep38.sh's command: the log truncated and the array-dump dir emptied before the run).
# Compared byte for byte with REF: the log, every array dump, judge38.py's verdict line; and no .ckpt left at the end.
BR=$1; BIN=$2; B=$3; P=$4; O=$5; shift 5
H=/tmp/bot/tmp/ck; J=/tmp/bot/tmp/wt_ckpt/research/tools/dyn38/judge38.py
row() { python3 "$J" "$1/p${P}_m0.log" "$B" "$B/est.txt" --memout "$1/mem_p${P}_m0" 2>&1 | head -1; }
if [ ! -s "$O/REF/p${P}_m0.log" ]; then rm -rf "$O/REF"; "$H/run1.sh" "$BR" "$B" "$O/REF" "$P"; fi
RR=$(row "$O/REF")
echo "REF $(basename "$(dirname "$BR")") p$P: $RR"
for c in "$@"; do
  D=$O/case_$(echo "$c" | tr ',' '_'); rm -rf "$D"; mkdir -p "$D"; : > "$D/starts.txt"; n=0
  if [ "$c" != none ]; then
    for t in $(echo "$c" | tr ',' ' '); do
      n=$((n + 1))
      setsid "$H/run1.sh" "$BIN" "$B" "$D" "$P" > /dev/null 2>&1 < /dev/null & pid=$!
      sleep "$t"; sid=$(ps -o sid= -p $pid | tr -d ' ')
      [ -n "$sid" ] && kill -9 $(ps -o pid= -s "$sid") 2>/dev/null; wait $pid 2>/dev/null
      echo "start $n killed at ${t}s: $(grep -h 'gensim:' "$D/p${P}_m0.err" | tr '\n' ' ') ckpt=$(ls -la "$D/mem_p${P}_m0.ckpt" 2>/dev/null | awk '{print $5}')" >> "$D/starts.txt"
    done
  fi
  "$H/run1.sh" "$BIN" "$B" "$D" "$P"
  echo "final start: $(grep -h 'gensim:' "$D/p${P}_m0.err" | grep -v events | tr '\n' ' ')" >> "$D/starts.txt"
  r=$(row "$D"); lg=SAME; cmp -s "$O/REF/p${P}_m0.log" "$D/p${P}_m0.log" || lg=DIFF
  mm=SAME; diff -rq "$O/REF/mem_p${P}_m0" "$D/mem_p${P}_m0" > /dev/null || mm=DIFF
  vd=SAME; [ "$r" = "$RR" ] || vd=DIFF
  left=$(ls "$D"/*.ckpt* 2>/dev/null | wc -l)
  echo "CASE $c: log $lg, dumps $mm ($(ls "$D/mem_p${P}_m0" | wc -l) files), verdict $vd, ckpt files left $left"
  sed 's/^/    /' "$D/starts.txt"
done
