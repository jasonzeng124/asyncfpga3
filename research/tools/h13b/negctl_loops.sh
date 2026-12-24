#!/usr/bin/env bash
# negctl_loops.sh [--tools DIR] GRAPHDIR... -- eg_split.py's CHECK on every graph unplanted, then with a dropped arc and a +1 ns offset
# (helper h13b): the unplanted must PASS (where eventgraph's own check passes), both planted must FAIL.
S=$(dirname "$0"); T=""; if [ "${1:-}" = --tools ]; then T="--tools $2"; shift 2; fi
for pl in none drop offset; do
  if [ $pl = none ]; then a=""; else a="--plant $pl"; fi
  python3 $S/eg_split.py $T $a "$@" | grep '^== [a-z0-9_]*_s[0-9]' | sed "s/^/[$pl] /" | cut -c1-230
done
