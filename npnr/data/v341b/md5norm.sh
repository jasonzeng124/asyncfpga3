#!/usr/bin/env bash
# md5norm.sh DIR -- before prune_lane.sh: md5 of every round's routed.json (nextpnr's "creator" line, the binary's version,
# normalised as scratch/m5b/cmp_round.py does), arcs.tsv, nextpnr.sdf and the final route's sdf / fasm / routed.untrimmed.json
# under DIR/lane, into DIR/outputs_norm.md5 (path relative to DIR/lane), so two lanes' routes stay comparable after pruning.
set -u
D=$(readlink -f "$1"); L=$D/lane
find "$L" \( -path "$L/sizer/*" -o -path "$L/hw/*" \) -type f \( -name 'routed.json' -o -name 'arcs.tsv' -o -name 'nextpnr.sdf' -o -name '*_bench_gen.sdf' \
     -o -name '*_bench_gen.fasm' -o -name '*_routed.untrimmed.json' -o -name 'chains.tsv' -o -name 'status.txt' \) -printf '%P\n' 2>/dev/null | sort |
while read -r p; do
  case $p in *.json) h=$(sed -E '0,/^  "creator": "[^"]*",$/s//  "creator": "<nextpnr>",/' "$L/$p" | md5sum | cut -c1-32) ;;
             *) h=$(md5sum < "$L/$p" | cut -c1-32) ;; esac
  printf '%s  %s\n' "$h" "$p"
done > "$D/outputs_norm.md5"
echo "md5norm: $(wc -l < "$D/outputs_norm.md5") file(s) in $D/outputs_norm.md5"
