#!/usr/bin/env bash
# T269: run the lines of g/queue.txt ("TAG VEC KIND ARGS...") through point.sh, at most 4 point.sh at once (my 4 cores);
# a line is taken when a slot frees; lines appended later are picked up; stops when the file is exhausted for 20 min.
E=/tmp/bot/t269/esplit; Q=$E/g/queue.txt; D=$E/g/queue.done; touch $Q $D
export MONGEN=$E/scripts/mon_pair.py MONPAIRS=$E/rows/pairs_all.txt TBATCH=${TBATCH:-100000} SIMTO=${SIMTO:-4000}
idle=0
while [ $idle -lt 240 ]; do
  n=$(pgrep -u $(id -u) -f 'scripts/point.sh' | wc -l)
  next=$(grep -v -x -F -f $D $Q | grep -v '^#' | head -1)
  if [ -n "$next" ] && [ $n -lt $(cat $E/g/slots 2>/dev/null || echo 3) ]; then
    echo "$next" >> $D; set -- $next; TB=$TBATCH
    case $1 in TB=*) TB=${1#TB=}; shift;; esac; TAG=$1      # optional leading TB=<ns>: this line's TBATCH
    ( TBATCH=$TB bash $E/scripts/point.sh "$@" > $E/g/$TAG.nohup 2>&1 & ); idle=0; sleep 5; continue
  fi
  [ -z "$next" ] && idle=$((idle + 1)); sleep 5
done
