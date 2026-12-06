#!/usr/bin/env bash
# tools-A/race/bandscreen.sh MDIR OUT [BAND.json]   (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic, bound logic as
# in B's steersafe.py / outsafe.py (Lean SettleAll / ChainHold / SteerSettle) and tools-A/race/ramsafe.py)
#
# Every structural race bound formal has, on one decoded route, twice: over prjxray's whole band (Spec.Adm's corners
# c in {0, 1}: the fast and slow corners) and at the board's MEASURED band (tools-A/band/pin_band.py with BAND.json,
# default tools-A/band/band_1129b.json (revision b, audit T191): c = 0 tonight's operating point, c = 1 August's). MDIR is a decode dir as
# racescreen.sh (j/w/m) or memtask.sh (mt/w/m) leaves it: net.json, bnd.json, routed.json.
#   steers: B's steersafe.py --auto (every ucond_br steer: condition settled before the request)
#   output: B's outsafe.py (out0's data before out0's request)
#   rams:   ramsafe.py (every RAMB18 port's setup race from each claim), only if the route has RAMs
#   holds:  holdsafe.py (every Muller link stage's hold race, research's rule H), plain and with --exit (rule H's premise)
# Prints one line: route | full band: steers / output / rams min kappa_lo | measured band: the same; details in OUT/.
# MUX=1 (2026-11-29, A75): steersafe also bounds every 2-way mux join's select race (--mux); needed for research's
# BDC_STORE_LOOPTOKEN rings (their muxes on the merges' indices). Off by default, so earlier tables stay comparable.
# BANDONLY=1: the measured band only (the full-band column says "not run"); BANDDIR=NAME: its output dir (default band),
# and the line goes to OUT/bandscreen_NAME.txt.
set -uo pipefail
M=$(readlink -f "$1"); O=$(mkdir -p "$2" && readlink -f "$2"); H=$(cd "$(dirname "$0")" && pwd); F=$(cd "$H/../.." && pwd)
B=${3:-$F/tools-A/band/band_1129b.json}
BD=${BANDDIR:-band}
mkdir -p "$O/full" "$O/$BD/m"
for f in "$M"/*; do b=$(basename "$f"); [ "$b" = net.json ] || ln -sf "$(readlink -f "$f")" "$O/$BD/m/$b"; done
python3 "$H/../band/pin_band.py" "$M/net.json" "$B" "$O/$BD/m/net.json" > "$O/$BD/pin.txt" 2>&1 || { echo "$(basename "$M") | pin_band failed"; exit 1; }
ln -sfn "$M" "$O/full/m"
row() {   # $1 = dir with m/
  local d=$1 ss os rs sr
  timeout 3000 python3 "$F/tools-B/auto/steersafe.py" "$d/m" --auto ${MUX:+--mux} > "$d/steersafe.txt" 2>&1
  # A93: the same screen under the Lean extraction's premise (an opened latch's data rooted at its source, routing counted)
  timeout 3000 python3 "$F/tools-B/auto/steersafe.py" "$d/m" --auto ${MUX:+--mux} --srcroot > "$d/steersafe_src.txt" 2>&1
  sr=$(grep -o 'min kappa_lo -\?[0-9.]*' "$d/steersafe_src.txt" | head -1 | awk '{print $3}')
  timeout 2400 python3 "$F/tools-B/auto/outsafe.py" "$d/m" > "$d/outsafe.txt" 2>&1
  ss=$(grep -o 'min kappa_lo -\?[0-9.]*' "$d/steersafe.txt" | head -1 | awk '{print $3}')
  [ -n "$ss" ] || ss=$(grep -o '^steers [0-9]*' "$d/steersafe.txt" | head -1)
  os=$(grep -o 'kappa_lo -\?[0-9.]*' "$d/outsafe.txt" | awk '{print $2}' | sort -g | head -1)
  if python3 -c "import json,sys; sys.exit(0 if any(g['kind']=='ram' for g in json.load(open('$d/m/net.json'))['gates']) else 1)"; then
    timeout 2400 python3 "$H/ramsafe.py" "$d/m" > "$d/ramsafe.txt" 2>&1
    rs=$(grep -o '^rams.*' "$d/ramsafe.txt" | head -1)
  else rs="no RAM"; fi
  timeout 2400 python3 "$H/holdsafe.py" "$d/m" --top 400 > "$d/holdsafe.txt" 2>&1
  timeout 2400 python3 "$H/holdsafe.py" "$d/m" --top 400 --exit > "$d/holdsafe_exit.txt" 2>&1
  hs=$(grep -o '^stages.*' "$d/holdsafe.txt" | sed 's/stages \([0-9]*\) (with latches), bounded [0-9]*, min kappa_lo/\1 stages, min/')
  hp=$(python3 -c "
import re,sys
for f in sys.argv[1:]:
    ks=[min([float(x) for x in re.findall(r'kappa_lo (-?[0-9.]+)', l)] or [9.0]) for l in open(f) if 'latches:' in l]   # 'never': no data can change
    print('%d/%d' % (sum(1 for k in ks if k > 0), len(ks)), end=' ')
" "$d/holdsafe.txt" "$d/holdsafe_exit.txt")
  echo "steers ${ss:-?} / output ${os:-none} / ${rs:-ramsafe failed} / link holds bounded ${hp:-?}(plain / exit premise) / steers, Lean's premise ${sr:-?}"
}
if [ -n "${BANDONLY:-}" ]; then full="not run"; else full=$(row "$O/full"); fi
band=$(row "$O/$BD")
TXT="$O/bandscreen.txt"; [ "$BD" = band ] || TXT="$O/bandscreen_$BD.txt"
echo "${NAME:-$(basename "$O")} | full band: $full | measured band ($(basename "$B" .json)): $band" | tee "$TXT"
