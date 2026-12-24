#!/usr/bin/env bash
# auditor's stub of research/tools/dyn38/sweep38.sh BUILD OUT PERIOD... (written for audit T272 A3, not research's stub).
# Emulates one GLS run per period from a DUT model, then judges it with the judge38.py beside this file and appends a
# 15-column row to OUT/sweep.tsv in sweep38.sh's format. DUT model: BUILD/dut.json (see dut.py). Like sweep38.sh, the
# array dumps of a non-PASS run are deleted.
B=$1; O=$2; shift 2; mkdir -p "$O"; D=$(cd "$(dirname "$0")" && pwd)
[ -f "$B/sweep_exit1" ] && { echo "stub: sweep crashes before any run"; exit 1; }
for p in "$@"; do
  M=$O/mem_p${p}_m0; rm -rf "$M"; mkdir -p "$M"
  python3 -I "$D/dut.py" "$B" "$p" "$O/p${p}_m0.log" "$M" || { echo "dut.py failed"; exit 1; }
  python3 "$D/judge38.py" "$O/p${p}_m0.log" "$B" "$B/est.txt" --memout "$M" > "$O/p${p}_m0.judge" 2>&1
  h=$(head -1 "$O/p${p}_m0.judge"); grep -q "VERDICT PASS" <<< "$h" || rm -rf "$M"
  printf '%s\t0\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t1\tstub\t-\n' "$p" "$(grep -oP 'VERDICT \K[\w-]+' <<< "$h")" \
    "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" \
    "$(grep -oP 'collision=\K\d+' <<< "$h")" "$(grep -oP 'wrong_array=\K\d+' <<< "$h")" "$(grep -oP 'ran=\K\d+' <<< "$h")" >> "$O/sweep.tsv"
  echo "$h"
done
