#!/bin/bash
# start-tests of dynbuf_edn22 at head 7f292b2b034 (rows 15 then 4), sequential on CPUs 16-17
S=/tmp/bot/tmp/dynbuf4/scripts
for t in 15 4; do STSUF=_h2 $S/start_test2.sh /tmp/bot/tmp/dynbuf4/sth/dynbuf_edn22.sh $t /tmp/bot/tmp/dynbuf4/st_files_h; done
echo "ALL DONE $(date -u +%FT%TZ)"
