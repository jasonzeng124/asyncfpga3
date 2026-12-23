#!/bin/bash
# cmp_rj.sh A B -- compare two rj_task.sh OUT dirs (the same route re-judged two ways). Exit 0 = every verdict file is
# byte-identical and result.txt is equal once the fields that name HOW the route was obtained are dropped (tries=
# rebuild= build_tree= xray= wall_s=, and reason= of a CLEAN line is '-' anyway); exit 1 = a difference (listed).
# Files that must be identical: what the re-judge decides from (gating.tsv, both bands' verdict / negative / report,
# race.txt, racek.txt, ceret.txt / ceret.tsv, sizes_judged.vh). A file missing on one side is a difference; missing on
# both is listed as absent (not a pass by itself: gating.tsv and the verdicts must exist). report_<band>.txt names
# corner_audit's work dir ($RUNS/ca/...): compared with that root masked, and said so.
set -uo pipefail
A=$1; B=$2; bad=0
rr() { sed -E 's#[^ ]*/(ca/rj_[^/ ]*)#RUNS/\1#g' "$1"; }   # corner_audit's report names its work dir: $RUNS/ca/rj_K_S_0/...
for f in gating.tsv verdict_0.20.tsv verdict_0.31.tsv negative_0.20.tsv negative_0.31.tsv report_0.20.txt report_0.31.txt \
         race.txt racek.txt ceret.txt ceret.tsv sizes_judged.vh; do
  if [ -f "$A/$f" ] && [ -f "$B/$f" ]; then
    if cmp -s "$A/$f" "$B/$f"; then echo "SAME   $f $(md5sum < "$A/$f" | cut -c1-8)"
    elif case $f in report_*) true;; *) false;; esac && [ "$(rr "$A/$f")" = "$(rr "$B/$f")" ]; then
      echo "SAME   $f once the RUNS root in its header paths is masked ($(grep -c . "$A/$f") lines)"
    else echo "DIFFER $f"; bad=1; fi
  elif [ -f "$A/$f" ] || [ -f "$B/$f" ]; then echo "DIFFER $f (only on one side)"; bad=1
  else echo "absent $f"; case $f in gating.tsv|verdict_*) bad=1;; esac; fi
done
norm() { sed -E 's/ (tries|rebuild|build_tree|xray|wall_s)=[^ ]*//g' "$1"; }
if [ -f "$A/result.txt" ] && [ -f "$B/result.txt" ] && [ "$(norm "$A/result.txt")" = "$(norm "$B/result.txt")" ]; then
  echo "SAME   result.txt (less tries/rebuild/build_tree/xray/wall_s)"
else echo "DIFFER result.txt"; diff <(norm "$A/result.txt" | tr ' ' '\n') <(norm "$B/result.txt" | tr ' ' '\n') | head -10; bad=1; fi
for f in A B; do d=${!f}; echo "$f: $(grep -o 'status=[^ ]*\|tries=[^ ]*\|rebuild=[^ ]*\|build_tree=[^ ]*\|xray=[^ ]*\|wall_s=[^ ]*' "$d/result.txt" | tr '\n' ' ')"; done
[ $bad = 0 ] && echo "VERDICT SAME" || echo "VERDICT DIFFERS"
exit $bad
