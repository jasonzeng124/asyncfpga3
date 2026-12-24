#!/bin/bash
# seed.sh SPEC BQ_RUNS -- fill SPEC's routed-file cache entry from a board_rebuild.sh work dir that already holds the route
# (BQ_RUNS/hw/bq_K_S with the .untrimmed json / fasm board_rebuild.sh keeps, BQ_RUNS/r/bq_K_S/xray.sdf, and for INPLACE=1
# BQ_RUNS/sizer/bq_K_S), packed with the same members board_rebuild.sh packs. Refused unless the SDF md5 is the spec's and
# the work dir's rebuild ran to its end (the trimmed bit beside the untrimmed one). The entry is then checked on every
# load exactly as a filled one (the spec's SDF, the trims, the trimmed-fasm md5), so a wrong seed is refused and rebuilt
# there. $TC: the toolchain that routed it (its nextpnr fingerprint is in the key). An existing entry is left alone.
set -uo pipefail
SPEC=$(readlink -f "$1"); BQ=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); RC=$R/research/tools/rcache/rcache.py
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM); IP=$(get INPLACE)
N=bq_${K}_$S; D=${K}_bench_gen; H=$BQ/hw/$N; RD=$BQ/r/$N; SDZ=$BQ/sizer/$N
RCN=$(python3 "$RC" key-ours "$SPEC") || { echo "seed: no key ($RCN)"; exit 3; }
python3 "$RC" check "$RCN" > /dev/null 2>&1 && { echo "seed: $RCN exists (left alone)"; exit 0; }
for f in "$D.sdf" "$D.untrimmed.fasm" "${D}_routed.untrimmed.json" "$D.bit"; do [ -s "$H/$f" ] || { echo "seed: no $f in $H"; exit 2; }; done
sdf=$(md5sum < "$H/$D.sdf" | cut -c1-8); [ "$sdf" = "$WS" ] || { echo "seed: sdf $sdf, not the spec's $WS"; exit 2; }
fa=$(md5sum < "$H/$D.fasm" | cut -c1-8)
[ "$WF" = 00000000 ] || [ "$fa" = "$WF" ] || { echo "seed: trimmed fasm $fa, not the spec's $WF"; exit 2; }
# the prjxray SDF made again with this checkout's xray_delay.py, in a private dir (the source dir is not written;
# board_rebuild.sh keeps the code's md5 beside it, r/xray_tool.txt)
XT=$(cat "$R"/cells/gls/fid/*.py 2>/dev/null | md5sum | cut -c1-16)
XD=$(mktemp -d "${TMPDIR:-/tmp}/seed_r.XXXXXX"); trap 'rm -rf "$XD"' EXIT
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$H/${D}_routed.untrimmed.json" \
  --sdf "$H/$D.sdf" --out "$XD/xray.sdf" > "$XD/xray.log" 2>&1 || { echo "seed: xray_delay.py failed ($(tail -1 "$XD/xray.log"))"; exit 2; }
echo "$XT" > "$XD/xray_tool.txt"; RD=$XD
# the members: board_rebuild.sh's fill, line for line
PA=("hw/$D.sdf=$H/$D.sdf" "hw/$D.fasm=$H/$D.untrimmed.fasm" "hw/${D}_routed.json=$H/${D}_routed.untrimmed.json" "r/=$RD/")
for f in "$D.untrimmed.bit:$D.bit" "${K}_kernel_bench.v" build.log ffmux.txt; do
  [ -f "$H/${f%%:*}" ] && PA+=("hw/${f##*:}=$H/${f%%:*}")
done
if [ "$IP" = 1 ]; then
  [ -d "$SDZ" ] || { echo "seed: INPLACE=1 and no $SDZ"; exit 2; }
  for f in "$SDZ"/*; do [ -f "$f" ] && PA+=("sizer/$(basename "$f")=$f"); done
  ZL=$(ls -d "$SDZ"/r[0-9]* 2>/dev/null | sort -V | tail -1)
  for f in sizes.vh status.txt sizer.log chains.tsv race.txt race_pad.txt racek.txt xray.log "$ZL"/ca_*.txt; do
    f=$(basename "$f"); [ -n "$ZL" ] && [ -f "$ZL/$f" ] && PA+=("sizer/$(basename "$ZL")/$f=$ZL/$f")
  done
fi
python3 "$RC" put "$RCN" --kind ours --meta "spec=${SPEC#$R/}" --meta "sdf=$sdf" --meta "fasm=$fa" --meta "seeded_from=$BQ" "${PA[@]}"
