#!/usr/bin/env bash
# emit_bisect.sh GOOD BAD SPEC [FXROOT] -- first commit (first-parent order, touching bdc/ or the fixture) in GOOD..BAD
# whose emission (emit_md5.sh) differs from GOOD's.  Linear scan with binary search over the touching commits.
set -uo pipefail
G=$1; B=$2; S=$3; FX=${4:-cloud/fixtures/frontend}; E=/tmp/bot/tmp/repro_tools/emit_md5.sh
K=$(sed -n 's/^K=//p' $S); M=$(sed -n 's/^MLIR=//p' $S); [ "$M" = - ] && M=$FX/$K
ref=$(FXROOT=$FX $E $G $S | cut -d' ' -f2-)
mapfile -t C < <(git -C /tmp/bot/repo rev-list --reverse $G..$B -- bdc "$M" research/tools/fifteen)
lo=0; hi=$((${#C[@]} - 1))
[ $hi -lt 0 ] && { echo "no touching commit"; exit 0; }
last=$(FXROOT=$FX $E ${C[$hi]} $S | cut -d' ' -f2-); [ "$last" = "$ref" ] && { echo "SAME through $B"; exit 0; }
while [ $lo -lt $hi ]; do m=$(( (lo + hi) / 2 )); x=$(FXROOT=$FX $E ${C[$m]} $S | cut -d' ' -f2-)
  if [ "$x" = "$ref" ]; then lo=$((m + 1)); else hi=$m; fi; done
echo "first differing: $(git -C /tmp/bot/repo log -1 --format='%h %ad %s' --date=iso ${C[$lo]} | cut -c1-160) [ref $ref]"
