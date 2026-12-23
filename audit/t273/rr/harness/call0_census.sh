#!/usr/bin/env bash
# For each of the 72 vec dirs and 6 route texts: HEAD dyn_ctl's flip choice; does ANY control (flip or coverage = last call) target call 0?
cd /tmp/bot/t273/rr
for d in vec/*@*/; do kf=$(basename $d); [ "$kf" = tm12x4@front_val ] && continue
  n=$(wc -w < $d/vec.exp); b=/tmp/bot/t273/rr/tmpb/$kf; rm -rf $b; mkdir -p $b/route; cp $d/vec.exp $d/memgeo $b/; ln -s $(readlink -f $d/mem) $b/mem
  cs=""; for r in 1 2 3 4 5 6; do echo "route r$r bit $RANDOM" > $b/route/route.txt; echo "route r$r" > $b/route/route.txt; c=$(python3 scripts/choice_new.py $b 2>&1 | head -1); cs="$cs $(echo $c | cut -d' ' -f1-2)"; done
  echo "$kf calls=$n choices:$cs"
done
