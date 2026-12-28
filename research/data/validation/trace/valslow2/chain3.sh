#!/bin/bash
# chain3.sh -- after chain2's last rebuild (crcu8): seed 1 of ns_search and crc32buf rebuilt with research/data/ffmem/ffm.patch
# committed in a second local worktree ($WD/wtf, never pushed; keep/rebuild_ffm.sh), one at a time. The sdf cannot match the
# spec (another circuit): board_rebuild.sh stops at its sdf check with the sized, untrimmed (= ship, TRIMS=-) route in
# bqf/K_s1/hw/bq_K_1, which is what gets traced (ship vs the v30 ship rung, same seed).
WD=$SHARED/helpers/valslow2
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
until grep -q " crcu8 s1 " $WD/rebuild.log 2>/dev/null; do sleep 20; done
lg "chain3 start (ffm rebuilds)"
$WD/keep/rebuild_ffm.sh x2 ns_search 1; lg "ffm ns_search: $(tail -1 $WD/rebuild_ffm.log | cut -c1-120)"
$WD/keep/rebuild_ffm.sh x2 crc32buf 1; lg "ffm crc32buf: $(tail -1 $WD/rebuild_ffm.log | cut -c1-120)"
