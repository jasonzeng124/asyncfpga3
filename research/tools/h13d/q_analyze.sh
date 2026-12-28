#!/usr/bin/env bash
# q_analyze.sh K:S... -- analyze.sh on each graph as the stack queue finishes it (eg/K_sS/check.txt), or on helper h13b's
# graph for dot2 / memsum (copied read-only from /tmp/bot/tmp/h13b/eg/K_sS_flow into eg_h13b/K_sS).  Skips a graph whose
# .s13d.txt already exists (delete it to redo).
cd /tmp/bot/tmp/s13d
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}
  if [ "$K" = dot2 ] || [ "$K" = memsum ]; then
    D=eg_h13b/${K}_s$S
    while [ ! -s /tmp/bot/tmp/h13b/eg/${K}_s${S}_flow/check.txt ] && [ ! -s $D/check.txt ]; do sleep 60; done
    [ -s $D/check.txt ] || { mkdir -p $D; cp /tmp/bot/tmp/h13b/eg/${K}_s${S}_flow/* $D/; }
  else
    D=eg/${K}_s$S
    while [ ! -s $D/check.txt ] && [ ! -e bq/fail_${K}_$S ] && ! grep -q "stack $K s$S " q.log; do sleep 30; done
    [ -s $D/check.txt ] || { echo "$(date -u +%FT%TZ) analyze $K s$S: no graph" >> analyze.log; continue; }
  fi
  [ -s $D.s13d.txt ] && grep -q split_ $D.s13d.txt && continue
  scripts/analyze.sh $D $K $S
done
