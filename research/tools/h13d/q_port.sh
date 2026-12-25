#!/usr/bin/env bash
# q_port.sh K:S... -- s13d_port.py (memory-port rows P1 / P2) on each graph once its s13d_storage.py json exists; the
# graph dir is the json's own "graph" (the fold for a stride-2 graph); a worker takes a graph by mkdir port/K_sS.lock
cd /tmp/bot/tmp/s13d; mkdir -p port
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}
  if [ "$K" = dot2 ] || [ "$K" = memsum ]; then D=eg_h13b/${K}_s$S; else D=eg/${K}_s$S; fi
  [ -s port/${K}_s$S.json ] && continue
  while [ ! -s $D.s13d.json ] && ! grep -q "analyze $K s$S: no graph" analyze.log; do sleep 60; done
  [ -s $D.s13d.json ] || continue
  python3 -c "import json,sys; sys.exit(0 if json.load(open(sys.argv[1]))['check_pass'] else 1)" $D.s13d.json || continue
  mkdir port/${K}_s$S.lock 2>/dev/null || continue
  GD=$(python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['graph'])" $D.s13d.json)
  F=farm/${K}_s$S; it=$(grep '^CLEAN it=' $F/result.txt | tail -1 | sed -E 's/^CLEAN it=([0-9]+).*/\1/')
  taskset -c 18-20 python3 scripts/s13d_port.py $GD $F/sizes_$it.vh $D.s13d.json port/${K}_s$S.json > port/${K}_s$S.txt 2>&1
  echo "$(date -u +%FT%TZ) port $K s$S rc=$? $(grep -c '^  p' port/${K}_s$S.txt) rows" >> port.log
done
