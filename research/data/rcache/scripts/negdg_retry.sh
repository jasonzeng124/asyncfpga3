#!/bin/bash
# negdg_retry.sh MODE TAG -- test_dg_negctl.sh MODE a 136 on the landed tree, from a saved good entry, retried (max 3) when
# the Dynamatic image's yosys hangs in its first ABC pass (synth.log ends at "Extracting gate netlist" for > 120 s; seen
# 5 times in 11 builds here on 2026-12-23, never in the cache's code): the attempt is killed and recorded, not counted.
MODE=$1; TAG=$2; WD=$SHARED/helpers/rcache; W3=/tmp/bot/tmp/rcache/wt3; export RCACHE_DIR=$WD/cache_land
NM=d_lfsrfind_s1_x2_6e5d2244_94c53d90; GOOD=/tmp/bot/tmp/rcache/dyn_good_94c53d90.rc
kt() { for c in $(ps -o pid= --ppid $1); do kt $c; done; kill $1 2>/dev/null; }
for i in 1 2 3; do
  W=/tmp/bot/tmp/rcache/${TAG}_a$i; rm -rf "$W"; mkdir -p "$W/tmp"
  rm -f "$RCACHE_DIR/$NM.rc"; cp "$GOOD" "$RCACHE_DIR/$NM.rc.tmp.restore" && mv "$RCACHE_DIR/$NM.rc.tmp.restore" "$RCACHE_DIR/$NM.rc"
  ( cd $W3 && TMPDIR=$W/tmp DG_J=1 JOBS=1 exec research/tools/rcache/test_dg_negctl.sh "$MODE" a 136 "$W" ) > "$WD/runs/${TAG}_a$i.txt" 2>&1 < /dev/null &
  P=$!; hung=0
  while kill -0 $P 2>/dev/null; do
    sleep 10
    S=$W/dg/dyn38/lfsrfind_s1/route/synth.log
    if [ -f "$S" ] && tail -1 "$S" | grep -q 'Extracting gate netlist' && [ $(( $(date +%s) - $(stat -c %Y "$S") )) -gt 120 ]; then
      hung=1; echo "$(date -u +%TZ) attempt $i: yosys hung at the ABC pass (synth.log still for > 120 s): killed" >> "$WD/runs/$TAG.log"; kt $P; break
    fi
  done
  wait $P 2>/dev/null
  if [ $hung = 0 ]; then echo "$(date -u +%TZ) attempt $i finished" >> "$WD/runs/$TAG.log"; cp "$WD/runs/${TAG}_a$i.txt" "$WD/runs/$TAG.txt"; break; fi
done
