#!/bin/bash
for rt in collatz27_r1 dot227_r2; do
  for arm in base big zero nolag off; do
    s=$(date +%s); AUD_FOLD=$arm /tmp/bot/a27/run_ca.sh /tmp/bot/mut /tmp/bot/a27/routes/$rt /tmp/bot/a27/mut/$rt/$arm; echo "$rt $arm $(( $(date +%s) - s ))s"
  done
done
