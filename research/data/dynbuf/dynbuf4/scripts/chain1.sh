#!/bin/bash
# chain1.sh -- from 17:00:00Z (CPUs 16-17): Task B rebuilds f20a 7 (u8) and f22b 180 (x2), then the edn22 RTL scan.
S=/tmp/bot/tmp/dynbuf4/scripts; L=/tmp/bot/tmp/dynbuf4/chain1.log
end=$(date -d 2026-12-23T17:00:00Z +%s)
: # start at once (CPUs 16-17 released early, main session 16:1xZ)
echo "chain1 start $(date -u +%FT%TZ) free: $(free -g | awk '/Mem/ {print $7}') GB avail" >> $L
$S/rebuild_b.sh b_f20a_7 dynbuf_f20a 7 >> $L 2>&1
$S/rebuild_b.sh b_f22b_180 dynbuf_f22b 180 >> $L 2>&1
echo "rtl scan start $(date -u +%FT%TZ)" >> $L
$S/scan_edn22.sh /tmp/bot/tmp/dynbuf4/regr/new/routes_edn22.tsv /tmp/bot/tmp/wt_dynbuf4_b /tmp/bot/tmp/dynbuf4/scan_edn22.out >> $L 2>&1
echo "chain1 end $(date -u +%FT%TZ)" >> $L
