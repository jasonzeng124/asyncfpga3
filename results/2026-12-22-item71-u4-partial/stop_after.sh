#!/bin/bash
# afpga 12-22 23:05: finish 73b seed 3 and item 71's current route, then stop both (no seed 4, no further u4 routes).
H=$(cd "$(dirname "$0")" && pwd)
mine() { tr '\0' ' ' < /proc/$1/cmdline 2>/dev/null | grep -q "$2"; }
( n=$(grep -c PASS ~/board_suite_u4.log)
  while mine 112556 stage71 && [ "$(grep -cE ': (PASS|FAIL|HANG|NOT RUN)' ~/board_suite_u4.log)" -le $n ]; do sleep 20; done
  mine 112556 stage71 && kill -TERM -- -112556 && echo "71 stopped $(date -u +%T)"
  sleep 20; . $H/common_71.sh; ring u4_after; echo "71 ring after done" ) &
( while mine 64819 stage73b && ! grep -q '== seed 3 done' ~/runs/stage73b_resume.out; do sleep 30; done
  mine 64819 stage73b && kill -TERM -- -64819 && echo "73b stopped after seed 3 $(date -u +%T)" ) &
wait
echo "stop_after done $(date -u +%T)"
