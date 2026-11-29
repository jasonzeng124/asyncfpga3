#!/usr/bin/env bash
# tools-A/race/bandscreen.sh MDIR OUT [BAND.json]   (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic, bound logic as
# in B's steersafe.py / outsafe.py (Lean SettleAll / ChainHold / SteerSettle) and tools-A/race/ramsafe.py)
#
# Every structural race bound formal has, on one decoded route, twice: over prjxray's whole band (Spec.Adm's corners
# c in {0, 1}: the fast and slow corners) and at the board's MEASURED band (tools-A/band/pin_band.py with BAND.json,
# default tools-A/band/band_1129.json: c = 0 tonight's operating point, c = 1 August's). MDIR is a decode dir as
# racescreen.sh (j/w/m) or memtask.sh (mt/w/m) leaves it: net.json, bnd.json, routed.json.
#   steers: B's steersafe.py --auto (every ucond_br steer: condition settled before the request)
#   output: B's outsafe.py (out0's data before out0's request)
#   rams:   ramsafe.py (every RAMB18 port's setup race from each claim), only if the route has RAMs
# Prints one line: route | full band: steers / output / rams min kappa_lo | measured band: the same; details in OUT/.
set -uo pipefail
M=$(readlink -f "$1"); O=$(mkdir -p "$2" && readlink -f "$2"); H=$(cd "$(dirname "$0")" && pwd); F=$(cd "$H/../.." && pwd)
B=${3:-$F/tools-A/band/band_1129.json}
mkdir -p "$O/full" "$O/band/m"
for f in "$M"/*; do b=$(basename "$f"); [ "$b" = net.json ] || ln -sf "$(readlink -f "$f")" "$O/band/m/$b"; done
python3 "$H/../band/pin_band.py" "$M/net.json" "$B" "$O/band/m/net.json" > "$O/band/pin.txt" 2>&1 || { echo "$(basename "$M") | pin_band failed"; exit 1; }
ln -sfn "$M" "$O/full/m"
row() {   # $1 = dir with m/
  local d=$1 ss os rs
  timeout 3000 python3 "$F/tools-B/auto/steersafe.py" "$d/m" --auto > "$d/steersafe.txt" 2>&1
  timeout 2400 python3 "$F/tools-B/auto/outsafe.py" "$d/m" > "$d/outsafe.txt" 2>&1
  ss=$(grep -o 'min kappa_lo -\?[0-9.]*' "$d/steersafe.txt" | head -1 | awk '{print $3}')
  [ -n "$ss" ] || ss=$(grep -o '^steers [0-9]*' "$d/steersafe.txt" | head -1)
  os=$(grep -o 'kappa_lo -\?[0-9.]*' "$d/outsafe.txt" | awk '{print $2}' | sort -g | head -1)
  if python3 -c "import json,sys; sys.exit(0 if any(g['kind']=='ram' for g in json.load(open('$d/m/net.json'))['gates']) else 1)"; then
    timeout 2400 python3 "$H/ramsafe.py" "$d/m" > "$d/ramsafe.txt" 2>&1
    rs=$(grep -o '^rams.*' "$d/ramsafe.txt" | head -1)
  else rs="no RAM"; fi
  echo "steers ${ss:-?} / output ${os:-none} / ${rs:-ramsafe failed}"
}
full=$(row "$O/full"); band=$(row "$O/band")
echo "${NAME:-$(basename "$O")} | full band: $full | measured band ($(basename "$B" .json)): $band" | tee "$O/bandscreen.txt"
