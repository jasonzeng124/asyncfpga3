#!/usr/bin/env bash
# attach.sh [RESULTS_ROOT] -- research's ONE command once ship_v34c and ship_v34cx8 are done (BOARD-QUEUE item 80; helper
# board80). From the repo root of a checkout that has item 80's files (research/data/suite/board/v34c/):
#   1. the two requests' results: RESULTS_ROOT/results/{ship_v34c,ship_v34cx8}/TASK/K_sS/ (default: git archive of
#      origin/claude/cluster into a temp dir, after a fetch);
#   2. research/tools/suite/attach_bits.py --bit-ref research/data/boardtool/bits/item80 on every listed route that left a
#      ship.txt: the bits checked (transport md5, xz CRC, BITCFG = ship.txt's, sdf / trimmed fasm = the source spec's) and
#      written as research/data/boardtool/bits/item80/K_sS.bit.xz, the board spec as research/data/suite/board/v34c/K_sS.spec
#      (the source spec + BIT= / BITCFG= / NEXTPNR=), one SHIPPED.tsv row each;
#   3. every listed route that was NOT attached (no result dir, "NOT SHIPPED (...)", or refused by attach_bits.py) becomes a
#      LEFT_OUT.tsv row "NOT-SHIPPED (<its line>)": it never reaches the board;
#   4. PART<n>.txt = PART<n>.plan less the routes not attached (board_suite.sh's route lists, one per part);
#   5. a final check: every PART route has its spec with BIT / BITCFG, the .bit.xz decodes to that BITCFG, and its kernel has
#      vec/K.hex listed in vec/MD5SUMS.  Prints one summary line; exit 1 if any check failed.
# Run it once: it refuses to start when a board spec (v34c/K_sS.spec) or SHIPPED.tsv is already there.
# A part none of whose routes shipped gets NO PART<n>.txt (the summary says EMPTY): never file it (board_suite.sh with no
# route names runs every spec in the directory).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../../../.." && pwd); cd "$R" || exit 1
D=research/data/suite/board/v34c; B=research/data/boardtool/bits/item80
if ls "$D"/*.spec "$D/SHIPPED.tsv" > /dev/null 2>&1; then echo "attach.sh: $D already has board specs or SHIPPED.tsv: run once only"; exit 1; fi
X=${1:-}
if [ -z "$X" ]; then
  X=$(mktemp -d "${TMPDIR:-/tmp}/attach80.XXXXXX")
  git fetch -q origin claude/cluster || echo "attach.sh: fetch failed: reading the local origin/claude/cluster" >&2
  git archive origin/claude/cluster results/ship_v34c results/ship_v34cx8 | tar -x -C "$X" || { echo "attach.sh: no ship results on origin/claude/cluster"; exit 1; }
fi
mkdir -p "$B"
DIRS=(); declare -A WHY=()
for q in ship_v34c ship_v34cx8; do
  while IFS=$'\t' read -r t n; do
    case $t in '#'*|'') continue;; esac
    s=$X/results/$q/$t/$n
    if [ -s "$s/ship.txt" ]; then DIRS+=("$s")
    elif [ -s "$s/ship_status.txt" ]; then WHY[$n]="$(tail -1 "$s/ship_status.txt" | cut -c1-300) [results/$q/$t]"
    else WHY[$n]="no result dir results/$q/$t/$n ($(tail -1 "$X/results/$q/$t/task.txt" 2>/dev/null | cut -c1-200))"; fi
  done < "$D/${q}_list.txt"
done
python3 research/tools/suite/attach_bits.py --bit-ref "$B" "$D" "$B" "${DIRS[@]}" > "$D/attach.log" 2>&1
grep -E ': REFUSED ' "$D/attach.log" | while read -r l; do echo "$l"; done
while read -r l; do n=${l%%:*}; WHY[$n]="attach_bits.py: ${l#*: }"; done < <(grep -E ': REFUSED ' "$D/attach.log")
for n in "${!WHY[@]}"; do
  f=$(awk -F'\t' -v n="$n" '$1 == n {print $2 "\t" $3 "\t" $4 "\t" $5}' "$D/ROUTES.tsv")
  printf '%s\t%s\tNOT-SHIPPED (%s)\n' "$n" "$f" "${WHY[$n]}"
done | LC_ALL=C sort >> "$D/LEFT_OUT.tsv"
empty=""
for p in "$D"/PART*.plan; do
  o=${p%.plan}.txt; rm -f "$o"
  ok=$(grep -v '^#' "$p" | while read -r n; do [ -f "$D/$n.spec" ] && grep -q '^BITCFG=' "$D/$n.spec" && echo "$n"; done)
  if [ -z "$ok" ]; then empty="$empty $(basename "$o" .txt)"; continue; fi
  { grep '^#' "$p"; echo "# attach.sh: $(echo "$ok" | wc -l) of $(grep -vc '^#' "$p") planned routes shipped (the others: LEFT_OUT.tsv NOT-SHIPPED)"; echo "$ok"; } > "$o"
done
bad=0; nr=0
for o in "$D"/PART*.txt; do
  [ -f "$o" ] || continue
  for n in $(grep -v '^#' "$o"); do
    nr=$((nr + 1)); k=${n%_s*}; sp=$D/$n.spec
    bf=$(sed -n 's/^BIT=//p' "$sp"); bc=$(sed -n 's/^BITCFG=//p' "$sp")
    python3 research/tools/suite/bitcfg.py check "$bf" "$bc" > /dev/null 2>&1 || { echo "attach.sh: $n: $bf does not decode to BITCFG $bc"; bad=$((bad + 1)); }
    w=$(awk -v f="$k.hex" '$2 == f {print $1}' "$D/vec/MD5SUMS"); g=$(md5sum < "$D/vec/$k.hex" 2>/dev/null | cut -c1-32)
    [ -n "$w" ] && [ "$w" = "$g" ] || { echo "attach.sh: $n: vec/$k.hex is not as MD5SUMS lists it"; bad=$((bad + 1)); }
  done
done
echo "attach.sh: $(grep -c ': ATTACHED ' "$D/attach.log") ATTACHED, ${#WHY[@]} NOT-SHIPPED (LEFT_OUT.tsv), $nr routes in $(ls "$D"/PART*.txt 2>/dev/null | wc -l) parts${empty:+ (EMPTY, not to be filed:$empty)}, $bad check failure(s)"
[ "$bad" = 0 ]
