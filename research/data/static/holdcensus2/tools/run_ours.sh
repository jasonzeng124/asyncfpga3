#!/bin/bash
# run_ours.sh NAME GDIR K -- hold_fast (exact CRPR, U=0) on one of OUR shipped routes, with the dynsta flow's own
# calculator: awt (ec1908c88c + 9 dynsta patches) xray_delay.py (XRAY_DB_ORDER=1, npnr_a21's prjxray) -> clock_crpr.py -> hold_fast.py
N=$1; G=$2; K=$3; A=/tmp/bot/tmp/sta/hc2/awt; O=/tmp/bot/tmp/sta/hc2/ours/$N; mkdir -p $O
export TMPDIR=/tmp/bot/tmp/sta/tmp PYTHONPATH=$SHARED/research_tc/npnr_a21/openxc7-src/prjxray XRAY_DB_ORDER=1
J=$G/${K}_bench_gen_routed.json; S=$G/${K}_bench_gen.sdf
md5sum $J $S | sed "s|$G/||" > $O/inputs.md5
t0=$(date +%s)
nice python3 $A/cells/gls/fid/xray_delay.py --routed $J --sdf $S --out $O/xray.sdf --arcs $O/arcs.tsv > $O/xray.log 2>&1 || { echo "$N xray_delay FAILED: $(tail -1 $O/xray.log)"; exit 1; }
nice python3 $A/research/tools/static/clock_crpr.py $J --out $O/crpr.json --arcs $O/arcs.tsv > $O/crpr.log 2>&1 || echo "$N clock_crpr FAILED: $(tail -1 $O/crpr.log)"
C=(); [ -s $O/crpr.json ] && C=(--crpr $O/crpr.json)
nice python3 $A/research/tools/static/hold_fast.py $O/xray.sdf --arcs $O/arcs.tsv "${C[@]}" --uncertainty 0 --json $O/hold.json --worst 10 > $O/hold.txt 2>&1 || echo "$N hold_fast FAILED: $(tail -1 $O/hold.txt)"
echo "$N done $(( $(date +%s) - t0 ))s: $(python3 -c "
import json; d=json.load(open('$O/hold.json')); e=d.get('exact')
print('verdict', d['verdict'], 'exact', e and e['worst_slack_ps'], 'nfail', e and e['n_fail'], 'same', d['same']['worst_slack_ps'], 'crpr', d['crpr']['worst_slack_ps'])" 2>&1)"
