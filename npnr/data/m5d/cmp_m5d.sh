#!/usr/bin/env bash
# cmp_m5d.sh BIN OUTNAME MODE ID... -- M5d (cmp_m5b.sh with the references and outputs under runs/m5d): M5b check 1: rulec_size on each reference job's inputs (runs/m5b/ref/ID: the
# corner SDF research's corner_audit.py wrote, the routed JSON, the round's sizes.vh), both bands, merged; then
# rulec_cmp.py --exact (sizes / negatives / lines), cmp4.py (verify rows, dependencies) and verdict.tsv byte for byte.
# MODE compat: --py-round, CPython line / set order, CHECK (every 8th sensitivity run and every verify run also FULL).
# MODE flow: full precision, canonical orders, INCR (the flow build's semantics).  Out: runs/m5b/OUTNAME/ID/.
set -u
BIN=$1; ON=$2; MODE=$3; shift 3
D=$HOME/dev2/proj/afpga-npnr; S4=$D/scratch/rulec4
. ~/.venvs/afpga/bin/activate
case $MODE in
  compat) A=(--mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython) ;;
  flow) A=(--mode incr --threads 1 --line-order canonical --set-order canonical) ;;
  *) echo "MODE compat|flow"; exit 2 ;;
esac
for id in "$@"; do
  R=$D/runs/${REFBASE:-m5d}/${REF:-ref}/$id; C=$D/runs/m5d/$ON/$id   # REF / REFBASE: another reference set (default runs/m5d/ref: the pin 5b6a08845e)
  rm -rf "$C"; mkdir -p "$C"
  for b in 0.20 0.31; do
    /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$C/time_$b.txt" \
      nice -n 10 "$BIN" --sdf "$R/rule_$b/soak.sdf" --json "$R/seed1/pnr/soak_routed.json" --sizes "$R/seed1/pnr/sizes.vh" \
      --band $b --out "$C/rule_$b" --route "$C/seed1" --guard-lo 0.90 --guard-hi 1.10 "${A[@]}" > "$C/stdout_$b.err" 2>&1 \
      || echo "$id $b rulec_size FAILED: $(tail -1 "$C/stdout_$b.err")"
  done
  mkdir -p "$C/rule"; "$BIN" --merge "$C/rule" "$C/rule_0.20" "$C/rule_0.31" > /dev/null 2>&1
  { python3 "$S4/rulec_cmp.py" "$R" "$C" --exact -v; python3 "$S4/cmp4.py" "$R" "$C"
    for b in 0.20 0.31; do
      if cmp -s "$R/rule_$b/verdict.tsv" "$C/rule_$b/verdict.tsv"; then echo "VERDICT $b SAME"
      else echo "VERDICT $b DIFF"; diff "$R/rule_$b/verdict.tsv" "$C/rule_$b/verdict.tsv" | head -20; fi
    done; } > "$C/cmp.txt" 2>&1
  echo "$id $MODE: $(grep -m1 -oE "OUTCOME=([^ ]+|[^ ]+ [^ ]+\)) EXACT=[^ ]+" "$C/cmp.txt" | cut -c1-120) | $(tail -n +1 "$C/cmp.txt" | grep -E 'VERIFY=' | cut -c1-80) | $(grep -c 'VERDICT .* SAME' "$C/cmp.txt")/2 verdict SAME | rulec wall $(cat "$C"/time_*.txt | awk '{s+=$2} END {print s}') s"
done
