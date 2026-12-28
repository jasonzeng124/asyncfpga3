#!/bin/bash
# farm_index.sh [REF] > FARM.tsv -- census_s7.py's FARM_TSV: one line per farm task of the generator's suites
# (gensuite_* / gendyn_*) on REF (default origin/claude/cluster): request, task, task.txt's first line, result.txt's first line.
REF=${1:-origin/claude/cluster}
for q in $(git ls-tree --name-only "$REF" results/ | grep -oP '^results/\Kgen(suite|dyn)_\w+$'); do
  for t in $(git ls-tree --name-only "$REF" "results/$q/" | sed -n "s|^results/$q/\([0-9]*\)$|\1|p" | sort -n); do
    tk=$(git show "$REF:results/$q/$t/task.txt" 2>/dev/null | head -1 | tr '\t' ' ')
    r=$(git show "$REF:results/$q/$t/result.txt" 2>/dev/null | head -1 | tr '\t' ' ')
    printf '%s\t%s\t%s\t%s\n' "$q" "$t" "$tk" "$r"
  done
done
