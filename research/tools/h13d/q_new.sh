#!/usr/bin/env bash
# q_new.sh K:S... -- s13d_new.py (the pipeline-split row new_all0) on each graph once its s13d_storage.py json exists;
# the graph dir is the json's own "graph" (the fold for a stride-2 graph); output GRAPH.s13d_new.json / .s13d_new.txt
cd /tmp/bot/tmp/s13d
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}
  if [ "$K" = dot2 ] || [ "$K" = memsum ]; then D=eg_h13b/${K}_s$S; else D=eg/${K}_s$S; fi
  [ -s $D.s13d_new.json ] && continue
  while [ ! -s $D.s13d.json ] && ! grep -q "analyze $K s$S: no graph" analyze.log; do sleep 60; done
  [ -s $D.s13d.json ] || continue
  GD=$(python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['graph'])" $D.s13d.json)
  F=farm/${K}_s$S; it=$(grep '^CLEAN it=' $F/result.txt | tail -1 | sed -E 's/^CLEAN it=([0-9]+).*/\1/')
  taskset -c 18-20 python3 scripts/s13d_new.py $GD $F/sizes_$it.vh $D.s13d.json $D.s13d_new.json > $D.s13d_new.txt 2>&1
  echo "$(date -u +%FT%TZ) new $K s$S rc=$? $(head -1 $D.s13d_new.txt | cut -c1-200)" >> new.log
done
