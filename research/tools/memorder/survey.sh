#!/usr/bin/env bash
# survey.sh -- step 1 of PROGRAM "memory ordering without a full LSQ": the force-mc fixtures of Dynamatic's LSQ tests
# (research/tools/suite/dyn_forcemc.sh, run from the tree that has dynamatic/build; build/frontend is only read), their
# deps lists, and what bdc/emit.py says on each. Writes build/forcemc/<K>/ and prints one block per test.
set -uo pipefail
W=$(cd "$(dirname "$0")/../../.." && pwd)
SRC=${FORCEMC_FROM:-/tmp/bot/repo}            # the tree with dynamatic/build (read only: its script writes only OUT)
NAMES=$(awk 'NR>1{print $1}' "$W/research/data/suite/dyn/forcemc.tsv")
[ -n "${SURVEY_NAMES:-}" ] && NAMES=$SURVEY_NAMES
if [ ! -d "$W/build/forcemc" ]; then
  "$SRC/research/tools/suite/dyn_forcemc.sh" "$W/build/forcemc" $NAMES > "$W/build/forcemc.log" 2>&1
  echo "forcemc rc=$? ($(grep -c handshake_transformed "$W/build/forcemc.log") fixtures)"
fi
for n in $NAMES; do
  F=$W/build/forcemc/$n/handshake_transformed.mlir
  echo "== $n"
  [ -s "$F" ] || { echo "  NO FIXTURE"; continue; }
  python3 - "$F" <<'PY'
import re, sys
for line in open(sys.argv[1]):
    m = re.search(r'= (load|store|mem_controller)\b', line) or re.search(r'handshake\.(load|store|mem_controller)\b', line)
    if not m: continue
    nm = re.search(r'handshake\.name = "([^"]+)"', line); bb = re.search(r'handshake\.bb = (\d+)', line)
    dp = re.search(r'deps = (#handshake<deps\[.*?\]>)', line)
    print("  %-14s %-14s bb=%-3s %s" % (m.group(1), nm.group(1) if nm else "?", bb.group(1) if bb else "?", dp.group(1) if dp else ""))
PY
  ( cd "$W" && taskset -c 74-81,86-89,92-95 python3 bdc/emit.py "$F" --no-top --host-mem -o /tmp/bot/mo_tmp_$n.v ) > /tmp/bot/mo_tmp_$n.log 2>&1
  rc=$?; echo "  emit rc=$rc $( [ $rc = 0 ] || tail -1 /tmp/bot/mo_tmp_$n.log | cut -c1-400)"
  rm -f /tmp/bot/mo_tmp_$n.v /tmp/bot/mo_tmp_$n.log
done
