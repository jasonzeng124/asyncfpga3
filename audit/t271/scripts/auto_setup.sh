#!/bin/bash
# auto_setup.sh: until each rebuild log has its "exit" line, wait; then run setup_route.sh once per route.
# Exits when all three are set up, or after 55 minutes.
O=/tmp/bot/t271; S=/tmp/bot/repo/audit/t271/scripts; end=$(( $(date +%s) + 3300 ))
declare -A K=([lfsr_s1]=lfsrfind [mul_s1]=mul_example [gather_s4]=gather)
declare -A P=([lfsr_s1]=research/data/tripfuse/board_cutall/lfsrfind_s1.spec [mul_s1]=research/data/tripfuse/board_cutall/mul_example_s1.spec [gather_s4]=research/data/tripfuse/board_cutall/gather_s4.spec)
while [ $(date +%s) -lt $end ]; do
  left=0
  for t in lfsr_s1 mul_s1 gather_s4; do
    [ -f $O/routes/$t/READY ] || [ -f $O/logs/setup_$t.started ] && continue
    if grep -q '^exit' $O/logs/rebuild_$t.log 2>/dev/null; then
      touch $O/logs/setup_$t.started; $S/setup_route.sh $t ${K[$t]} ${P[$t]} > $O/logs/setup_$t.log 2>&1 &
    else left=1; fi
  done
  wait
  n=$(ls $O/routes/*/READY 2>/dev/null | wc -l); [ $n -ge 3 ] && break
  sleep 60
done
for t in lfsr_s1 mul_s1 gather_s4; do echo "== $t"; tail -4 $O/logs/rebuild_$t.log; cat $O/logs/setup_$t.log 2>/dev/null; done
