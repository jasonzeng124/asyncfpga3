#!/bin/bash
# v2 (12ea26fb68) worker on the if_loop_3 round-1 patched route: pos_v2 as built; pos_pin with the routed JSON's
# uhold$LUT5 ports A5 / A2 swapped (the ack no longer on the LUT6 half's A-pin in the JSON): no cut expected.
cd /tmp/bot/runs/divack_wt2; export TMPDIR=/tmp/bot/tmp/divack
SPEC='{"a_frac":0.03,"a_min":50,"glo":0.97,"ghi":1.03,"drop_const":true,"rule_a_link":true,"osc":[],"cut":[],"drop":[],"keep_logs":true}'
for d in pos_v2 pos_pin; do
  rm -f /tmp/bot/tmp/divack/$d/dbg.txt
  CA_DEBUG_FOREIGN=/tmp/bot/tmp/divack/$d/dbg.txt python3 research/tools/corner_audit.py --_worker /tmp/bot/tmp/divack/$d/soak.sdf "$SPEC" > /tmp/bot/tmp/divack/$d/out.json 2> /tmp/bot/tmp/divack/$d/err.txt; echo "$d rc=$? $(date -u +%H:%M:%S)"
done
