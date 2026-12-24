#!/bin/bash
# mk_localship.sh BIT SPEC OUTDIR -- DRY-RUN ONLY: a ship_bit.sh-shaped OUTDIR (ship.txt + K_sS.bit.xz.b64) made from a bit
# another helper's local board_rebuild.sh already made (its .fasm beside it must be the spec's judged FASM), standing in
# for a farm ship task. SOURCE= names the bit it came from.
set -euo pipefail
B=$1; SPEC=$2; O=$3; R=/tmp/bot/tmp/boardtool/wt; mkdir -p "$O"
get() { sed -n "s/^$1=//p" "$R/$SPEC" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM); d=$(dirname "$B"); n=$(basename "$B" .bit)
sdf=$(md5sum < "$d/$n.sdf" | cut -c1-8); fa=$(md5sum < "$d/$n.fasm" | cut -c1-32)
[ "$sdf" = "$WS" ] && [ "${fa:0:8}" = "$WF" ] || { echo "mk_localship: $B is sdf $sdf fasm ${fa:0:8}, the spec's $WS $WF"; exit 1; }
F=${K}_s$S.bit.xz.b64
P=$(python3 "$R/research/tools/suite/bitcfg.py" pack "$B" "$O/$F")
BC=$(echo "$P" | sed -n 's/^BITCFG=\([0-9a-f]*\) .*/\1/p'); XZ=$(echo "$P" | sed -n 's/.* xz=\([0-9]*\).*/\1/p')
printf '%s\n' "# mk_localship.sh $(date -u +%FT%TZ) (DRY RUN: from another helper's local rebuild)" "SPEC=$SPEC" "K=$K" "SEED=$S" \
  "SDF=$sdf" "FASM=$fa" "FASM_CHECKED=yes (= the spec's $WF)" "BITCFG=$BC" "FILE=$F" "FILE_MD5=$(md5sum < "$O/$F" | cut -c1-32)" \
  "XZ_BYTES=$XZ" "TREE=local" "NEXTPNR=8eb763d9512916cd" "PRJXRAY_SEGBITS=?" "SOURCE=$B" > "$O/ship.txt"
echo "mk_localship: $K s$S BITCFG $BC xz $XZ from $B"
