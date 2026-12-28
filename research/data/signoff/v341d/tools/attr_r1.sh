#!/bin/bash
# attr_r1.sh -- which part moves which row: tie_run.py (SLOW twin base run, every rule's rows) on polf's if_loop_3 s1 r1
# route (if3r1, xray.sdf 14e12a9b) with HEAD, HEAD+part2, HEAD+part3 and the full patch; compared against HEAD.
cd /tmp/bot/tmp/v341d
export TMPDIR=/tmp/bot/tmp/v341d/t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1
O=/tmp/bot/tmp/v341d/attr; mkdir -p $O
for t in head p3 p2 full; do
  case $t in full) tr=/tmp/bot/tmp/wt_v341d;; *) tr=/tmp/bot/tmp/v341d/tree_$t;; esac
  [ -f $O/$t/result.json ] || timeout 3600 nice -n 3 taskset -c 30,31 python3 keep_tools/tie_run.py $tr if3r1/xray.sdf if3r1/routed.json slow $O/$t > $O/$t.out 2> $O/$t.err
  [ $t = head ] || { python3 keep_tools/tie_cmp.py $O/head/result.json $O/$t/result.json > $O/cmp_head_vs_$t.txt 2>&1; echo "$(date -u +%T) head vs $t: $(head -1 $O/cmp_head_vs_$t.txt)"; }
done
echo ALLDONE $(date -u +%T)
