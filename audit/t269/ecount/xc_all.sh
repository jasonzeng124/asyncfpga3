#!/bin/bash
# T269 ecount: FAST_MIN raw corner_audit of route NAME with the instrumented skew.py copy (catree_x), dumping the
# request / select walks of EVERY rule-E row (XC_PINS=ALL) -> xc/NAME.jsonl (for request-line attribution, lines_of.py)
cd /tmp/bot/t269/ecount; N=$1; mkdir -p xc; rm -f xc/$N.jsonl
XC_DUMP=/tmp/bot/t269/ecount/xc/$N.jsonl XC_PINS=ALL CT=/tmp/bot/t269/ecount/catree_x CAROOT=cax CAP=1 \
  ./ca_run.sh $N /tmp/bot/t269/ecount/out/$N/sizes_shipped.vh fastmin 1.0,1.0
echo "$N xc done $(date -u +%H:%M) $(wc -l < xc/$N.jsonl) walks" >> logs/xc.txt
