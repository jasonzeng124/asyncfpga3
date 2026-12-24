#!/bin/bash
# stop_suite.sh STAGE_PID [--dry]: stop only board_suite and its descendants under my stage script; the stage
# script then carries on to its closing rings. Parent first, so that it cannot start another kernel.
P=$1
S=$(pgrep -P "$P" -f 'board_suite\.sh' | head -n 1); [ -n "$S" ] || { echo "no board_suite under $P"; exit 1; }
tree() { echo "$1"; for c in $(pgrep -P "$1"); do tree "$c"; done; }
L=$(tree "$S"); ps -o pid,ppid,args -p "$(echo $L | tr ' ' ,)" | cut -c1-140
[ "$2" = --dry ] && exit 0
kill $L 2>/dev/null; sleep 10; for p in $L; do kill -0 $p 2>/dev/null && { echo "still alive: $p"; kill -9 $p; }; done; exit 0
