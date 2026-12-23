#!/usr/bin/env bash
# threads7.sh BIN OUT BAND -- M7 item 3: rulec_size on horner x8 (M4's inputs, runs/rulec4/horner) at one band with
# 1, 2, 3, 4 sensitivity threads (INCR, the compat flags), one after the other; timing.txt per run, files compared
# with the 1-thread run's.  A short measurement (up to 4 cores for ~1 minute).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; B=$(readlink -f "$1"); mkdir -p "$2"; O=$(readlink -f "$2"); b=$3
H=$D/runs/rulec4/horner
for t in 1 2 3 4; do mkdir -p "$O/t$t/rule_$b"
  /usr/bin/time -f "threads $t: %e s wall, %U s user, %S s sys, %M KB" -o "$O/time_$t.txt" nice -n 10 "$B" \
    --sdf $H/py/rule_$b/soak.sdf --json $H/in/seed1/pnr/soak_routed.json --sizes $H/in/seed1/pnr/sizes.vh --band $b \
    --out "$O/t$t/rule_$b" --route seed1 --mode incr --threads $t --py-round --line-order cpython --set-order cpython \
    > "$O/t$t.err" 2>&1
  same=1; for f in sizes.vh lines.tsv negative_sized.tsv verify.txt report.txt sens.tsv; do
    cmp -s "$O/t1/rule_$b/$f" "$O/t$t/rule_$b/$f" || same=0; done
  echo "$(cat "$O/time_$t.txt") | files vs 1 thread: $([ $same = 1 ] && echo SAME || echo DIFF) | $(grep -E '^(base|sensitivity|verify|total)' "$O/t$t/rule_$b/timing.txt" | tr -s ' ' | tr '\n' ';')"
done
