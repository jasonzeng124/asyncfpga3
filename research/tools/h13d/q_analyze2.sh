#!/usr/bin/env bash
# q_analyze2.sh K:S... -- as q_analyze.sh, for two or more workers on one list: a worker takes a graph by mkdir
# $D.lockdir (atomic) and skips it if another worker holds it or its .s13d.json exists (written only on success).
cd /tmp/bot/tmp/s13d
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}
  if [ "$K" = dot2 ] || [ "$K" = memsum ]; then
    D=eg_h13b/${K}_s$S
    [ -s $D.s13d.json ] && continue
    while [ ! -s /tmp/bot/tmp/h13b/eg/${K}_s${S}_flow/check.txt ] && [ ! -s $D/check.txt ]; do sleep 60; done
    mkdir $D.lockdir 2>/dev/null || continue
    [ -s $D/check.txt ] || { mkdir -p $D; cp /tmp/bot/tmp/h13b/eg/${K}_s${S}_flow/* $D/; }
  else
    D=eg/${K}_s$S
    [ -s $D.s13d.json ] && continue
    while [ ! -s $D/check.txt ] && [ ! -e bq/fail_${K}_$S ] && ! grep -q "stack $K s$S " q.log; do sleep 30; done
    [ -s $D/check.txt ] || { echo "$(date -u +%FT%TZ) analyze $K s$S: no graph" >> analyze.log; continue; }
    mkdir $D.lockdir 2>/dev/null || continue
  fi
  [ -s $D.s13d.json ] && continue
  scripts/analyze.sh $D $K $S
done
