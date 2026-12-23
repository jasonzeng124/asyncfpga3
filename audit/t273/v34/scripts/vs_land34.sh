#!/usr/bin/env bash
# vs_land34.sh ROUTE TASK: my J post outputs vs land34's committed v3 re-judge s11/TASK (gating.tsv, verdict_{slow,fast}.tsv)
V=/tmp/bot/t273/v34; L=$V/post/research/data/signoff/v34/land34/results/rj/s11/$2
for f in gating.tsv verdict_slow.tsv verdict_fast.tsv; do
  if cmp -s $V/work/J/$1/post/$f $L/$f; then echo "$1 vs s11/$2 $f IDENTICAL"; else echo "$1 vs s11/$2 $f DIFFERENT"; diff $V/work/J/$1/post/$f $L/$f | head -6 | cut -c1-200; fi
done
