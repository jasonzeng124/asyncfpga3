#!/usr/bin/env bash
# q2.sh LANE NAME1:SPEC ...: second pass of in-place sizing, done right (p2.sh's first run was flawed: 1-element starts,
# and tc/x31 had the re-route crash). Start sizes = the sizes pass 1's sized route HAS (size_io.py cur of its routed
# json over pass 1's start file), every 1 raised to 2 as auto_size.sh's AUTO_INPLACE floors starts; so the placement is
# made for (about) the final netlist. Then sz_full.sh (tc/x32, same spec: structure, seed, MLIR rewrite) sizes it in
# place again and runs the full stack. One line per kernel in scratch/p2/res2.txt.
D=~/dev2/proj/afpga-npnr; LANE=$1; shift; R=$D/wt/res17s; OUT=$D/scratch/p2/res2.txt
. ~/.venvs/afpga/bin/activate
for a in "$@"; do
  N1=${a%%:*}; SPEC=${a#*:}; B=$(basename "$SPEC" .spec)
  S1=$D/runs/sz/start_$B.vh; S2=$D/runs/sz/start2_$B.vh
  RJ=$(ls "$D"/runs/sz/hw/$N1/*_routed.json | head -1)
  python3 "$D/repo/npnr/tools/size_io.py" cur "$R" "$RJ" "$S1" "$S2.raw" > /dev/null || { echo "$N1 size_io failed" >> "$OUT"; continue; }
  sed -E 's/^(`define BD_SZ_BRIDGE_I_UDUT_[A-Za-z0-9_]+[[:space:]]+)1([[:space:]]|$)/\12\2/' "$S2.raw" > "$S2"
  e1=$(awk '/^`define BD_SZ_BRIDGE_I_UDUT_/{s+=$3} END{print s}' "$S1"); e2=$(awk '/^`define BD_SZ_BRIDGE_I_UDUT_/{s+=$3} END{print s}' "$S2")
  t0=$(date +%s)
  out=$(LANE=$LANE SZ_TC=$D/tc/x32 "$D/scratch/sizing/sz_full.sh" "${N1}_q2" "$SPEC" "$S2" 2>&1)
  echo "$out" > "$D/scratch/p2/${N1}_q2.log"
  fin=$(echo "$out" | grep -E "^${N1}_q2 [0-9a-f]{8} P=" | tail -1 | cut -c1-120)
  ev=$(grep -c '^round' "$D/runs/sz/sizer_${N1}_q2/summary.txt" 2>/dev/null)
  last=$(grep final "$D/runs/sz/sizer_${N1}_q2/summary.txt" 2>/dev/null | tail -1 | grep -o '^round [0-9]* [a-z]*\|elements [0-9]*' | tr '\n' ' ')
  echo "$B pass1 $N1 | start1 sum $e1 start2 sum $e2 | q2 evals $ev $last| seeds $(tr '\n' ' ' < "$D/runs/sz/${N1}_q2.seeds.txt") | $fin | $(( $(date +%s) - t0 ))s" >> "$OUT"
done
echo "Q2 $LANE DONE" >> "$OUT"
