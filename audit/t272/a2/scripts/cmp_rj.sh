#!/bin/bash
# cmp_rj.sh ID REQ TASK: the auditor's run (out_rj/ID) against the farm's task dir, file by file (cmp), and the result
# line's fields (all but build_tree / code_head / wall_s / tries / task tags, which name the run).
A=/tmp/bot/t272/a2; M=$A/out_rj/$1; F=/tmp/bot/t272/cl/results/$2/$3
echo "== $1 vs $2/$3"
for f in verdict_0.20.tsv verdict_0.31.tsv gating.tsv negative_0.20.tsv negative_0.31.tsv ceret.txt ceret.tsv ceret_slow_max.tsv race.txt racek.txt sizes_judged.vh trims_applied.txt report_0.20.txt report_0.31.txt ca_0.20.txt ca_0.31.txt; do
  if [ -f "$F/$f" ] && [ -f "$M/$f" ]; then
    if cmp -s "$F/$f" "$M/$f"; then echo "SAME     $f $(md5sum < "$M/$f" | cut -c1-12)"
    elif cmp -s <(sed 's|/tmp/task/runs|RUNS|g' "$F/$f") <(sed "s|$A/runs/$1|RUNS|g" "$M/$f"); then echo "SAME-but-RUNS-path $f"
    else echo "DIFFERS  $f farm $(md5sum < "$F/$f" | cut -c1-12) mine $(md5sum < "$M/$f" | cut -c1-12) ($(diff "$F/$f" "$M/$f" | grep -c '^[<>]') diff lines)"; fi
  else echo "MISSING  $f farm=$([ -f "$F/$f" ] && echo y || echo n) mine=$([ -f "$M/$f" ] && echo y || echo n)"; fi
done
norm() { tr ' ' '\n' | grep -v '^\(build_tree\|code_head\|wall_s\|tries\|task\|set\|form\|src\|mem\)=' | grep -v '^$'; }
diff <(tail -1 "$F/result.txt" | norm) <(tail -1 "$M/result.txt" | norm) > "$M/result_fields.diff" && echo "SAME     result.txt fields (excluding build_tree/code_head/wall_s/tries/task tags)" || { echo "DIFFERS  result.txt fields:"; sed 's/^/    /' "$M/result_fields.diff"; }
