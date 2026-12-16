#!/bin/bash
# finalize.sh -- copy the ladder's records from the scratch dir ($O, default /tmp/bot/runs/ouredge) into
# research/data/ouredge/ (small text only): ladder.tsv, roles.tsv, prediction.tsv, the GLS's BENCHRES lines and verdict
# per rung (benchres/), every rung's trims (rungs/), the knife-edge rule's iteration log, final lines.tsv and report head
# (ke/), the META-seed runs, the col_wide.hex runs (_wide), the rebuild / verification lines, item 63's collatz
# BENCHRES lines, compare.py's output.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}; D=$R/research/data/ouredge; T=$R/research/tools/ouredge
mkdir -p "$D/ke" "$D/benchres" "$D/rungs" "$D/item63"
python3 "$T/collect.py" "$O" > "$D/ladder.md"; cp "$O/ladder.tsv" "$D/"
cp "$O/roles.tsv" "$D/"; python3 "$T/mkpred.py" "$O/ladder.tsv" "$O/roles.tsv" "$O" > "$D/prediction.tsv"
cp "$O/toolchain_a13.txt" "$D/"; [ -f "$O/verify_wide.txt" ] && cp "$O/verify_wide.txt" "$D/"
for s in 1 2 3 4; do
  st=$(cat "$O/s$s/ke/ke_step.txt"); cp "$O/s$s/ke/log.txt" "$D/ke/s${s}_log.txt"
  cp "$O/s$s/ke/step_$st/ca/rule/lines.tsv" "$D/ke/s${s}_lines.tsv"
  sed -n '1,/^NEGATIVE/p' "$O/s$s/ke/step_$st/ca/rule/report.txt" > "$D/ke/s${s}_report_head.txt"
  mkdir -p "$D/rungs/s$s"; cp "$O/s$s/rungs/"*.txt "$D/rungs/s$s/"
  for g in "$O/s$s"/*/gls "$O/s$s"/*/gls_m* "$O/s$s"/*/gls_wide* "$O/s$s"/*/gls_killed*; do
    [ -f "$g/meas/env/run.log" ] || continue
    r=$(basename "$(dirname "$g")"); t=$(basename "$g"); t=${t#gls}
    { echo "# collatz s$s rung $r${t:+ ($t)}: $(cat "$g/verdict.txt" 2>/dev/null); fasm $(awk '{print $4}' "$O/s$s/$r/hw/md5.txt")"
      grep '^BENCHRES' "$g/meas/env/run.log"; } > "$D/benchres/s${s}_$r$t.txt"
  done
  grep '^BENCHRES' "$O/item63/collatz_s$s.board.log" > "$D/item63/collatz_s$s.board.log"
done
cat "$O/q.txt.log" "$O/qm.txt.log" "$O/qw.txt.log" "$O/qw2.txt.log" > "$D/gls_runs.log"
for s in 1 2 3 4; do echo "s$s $(tail -1 "$O/bq/s${s}_ship.rebuild.txt")"; done > "$D/rebuilds.txt"
tac /tmp/bot/runs/ouredge_vf/verify.txt | awk '!seen[$1 " " $2]++' | tac | sort -k2,2 -s > "$D/verify.txt"   # the last check of each (role, seed)
python3 "$T/compare.py" "$O/ladder.tsv" "$O/roles.tsv" "$D/item63" > "$D/compare.txt"
echo "finalize: $(ls "$D/benchres" | wc -l) GLS records, $(ls "$D"/rungs/s*/ | wc -l) rung lines"
