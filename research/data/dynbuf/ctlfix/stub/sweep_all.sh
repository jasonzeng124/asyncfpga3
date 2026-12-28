#!/usr/bin/env bash
# sweep_all.sh ARM -- every exp38.py vector dir (72 kernel/fronts): the real judge on a correct stub circuit (must be
# ok/ok), and, on every memory kernel, each one-line broken judge on the same correct circuit (must be BAD where the
# defect can matter: firstarray needs >= 2 arrays, call0arrays >= 2 calls)
ARM=$1; cd /tmp/bot/tmp/ctlfix/neg && source lib.sh
echo "## sweep_all ARM $ARM $(date -u +%FT%TZ)"
for d in $V/*/; do kf=$(basename "$d"); [ -f "$d/vec.exp" ] || continue
  na=$(tr ',' '\n' < "$d/memgeo" | grep -c .); nc=$(grep -c . "$d/vec.exp")
  one "$kf" "s_$kf" real '{"edge_ps": 4000}' | sed "s/\$/ | arrays $na calls $nc/"
  [ "$na" -gt 0 ] || continue
  for j in prefix2 nocycles firstarray call0arrays; do
    one "$kf" "s_${kf}_$j" $j '{"edge_ps": 4000}' | sed "s/\$/ | arrays $na calls $nc/"
  done
done
