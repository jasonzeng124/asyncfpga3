#!/bin/bash
# vspecs.sh REQ... -- board_rebuild.sh specs for OUR GLS edge on the validation routes (research/data/validation/README.md),
# from the farm results of the build requests REQ... (val_build_s1 ...), made exactly as the headline's / unroll8's were:
# research/tools/suite/mk_board_specs.py --inplace --all --stagefix --part-env <the build body> --cache <the memo it used>.
#   - the results are extracted from origin/claude/cluster into /tmp/bot/vfarm (not committed: the farm branch keeps them);
#   - one part per FORM (task.txt "form F"): an x4 / p8 task's result line names the same kernel and seed as its x2 one, and
#     mk_board_specs.py keys routes by (kernel, seed), so the forms are never mixed;
#   - MLIR stays "-" (rw=none on every validation route): research/data/validation/vedge.sh puts the task form's fixture in
#     build/frontend/K, exactly as vbuild.sh did for the build, so the rebuild reads the same input the route was built from;
#   - SIZES / TRIMS are copied to research/data/validation/specs/F/ and the spec points there (a worktree sees them).
# Writes research/data/validation/specs/F/K_sS.spec (+ _start.vh, _trims.txt), specs/log_F.txt (mk_board_specs.py's
# lines), and specs/routes.tsv (every task's result line: request, task, form, kernel, seed, status, lat_call_sum_ns).
set -euo pipefail
R=/tmp/bot/repo; V=$R/research/data/validation; X=/tmp/bot/vfarm
git -C $R fetch -q origin claude/cluster
rm -rf $X; mkdir -p $X/raw
for q in "$@"; do git -C $R archive origin/claude/cluster results/$q | tar -x -C $X/raw; done
: > $X/routes.tsv
for d in $X/raw/results/*/*/; do
  [ -f $d/result.txt ] && [ -f $d/task.txt ] || continue
  q=$(basename $(dirname $d)); t=$(basename $d)
  F=$(grep -o 'form [a-z0-9]*' $d/task.txt | head -1 | cut -d' ' -f2)
  [ -n "$F" ] || { echo "no form in $d/task.txt"; exit 1; }
  mkdir -p $X/part_$F; ln -s ${d%/} $X/part_$F/${q}_$t
  l=$(grep -h 'status=' $d/result.txt | head -1)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$q" "$t" "$F" "$(echo $l | awk '{print $1}')" "$(echo $l | awk '{print $2}')" \
    "$(echo $l | grep -o 'status=[A-Z-]*' | cut -d= -f2)" "$(echo $l | grep -o 'lat_call_sum_ns=[0-9]*' | cut -d= -f2)" >> $X/routes.tsv
done
mkdir -p $V/specs; sort -k4,4 -k5,5n -k3,3 $X/routes.tsv > $V/specs/routes.tsv
for F in $(ls -d $X/part_* | sed 's|.*/part_||'); do
  M=$X/specs_$F; mkdir -p $M; rm -rf $V/specs/$F; mkdir -p $V/specs/$F
  python3 $R/research/tools/suite/mk_board_specs.py $M $X/part_$F --inplace --all --stagefix \
    --part-env $V/vbuild.sh --cache $V/autorw/cache_val.tsv > $V/specs/log_$F.txt 2>&1
  for s in $M/*.spec; do
    [ -f "$s" ] || continue; N=$(basename $s .spec)
    grep -q '^MLIR=-$' $s || { echo "$F/$N: MLIR is not '-' (a proved rewrite?): refused"; exit 1; }
    cp $M/${N}_start.vh $V/specs/$F/${N}_start.vh
    TR=-; [ -f $M/${N}_trims.txt ] && { cp $M/${N}_trims.txt $V/specs/$F/${N}_trims.txt; TR=research/data/validation/specs/$F/${N}_trims.txt; }
    sed -e "1s|\$| [validation, form $F; spec made $(date -u +%F) by research/data/validation/vspecs.sh]|" \
        -e "s|^SIZES=.*|SIZES=research/data/validation/specs/$F/${N}_start.vh|" -e "s|^TRIMS=.*_trims.txt\$|TRIMS=$TR|" \
        $s > $V/specs/$F/$N.spec
    T2=$(grep -oP "^TRIMS=\K.*" $V/specs/$F/$N.spec); [ "$T2" = - ] || [ -f $R/$T2 ] || { echo "$F/$N: TRIMS=$T2 not a repo file"; exit 1; }
  done
  echo "$F: $(ls $V/specs/$F/*.spec 2>/dev/null | wc -l) specs; $(grep -c . $V/specs/log_$F.txt) lines in specs/log_$F.txt"
done
