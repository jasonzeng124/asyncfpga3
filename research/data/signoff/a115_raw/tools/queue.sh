#!/usr/bin/env bash
# queue.sh -- one run at a time: plain runs (before, raw) then the sign-off at raw, gather_s4 and mul_s1; cgroup check before each
cg() { d=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543; echo "cgroup rss $(awk '/^total_rss /{print int($2/1048576)}' $d/memory.stat) MB cache $(awk '/^total_cache /{print int($2/1048576)}' $d/memory.stat) MB"; }
A=/tmp/bot/tmp/a6
for n in gather_s4 mul_s1; do
  for t in before raw; do
    echo "plain $t $n start $(date -u +%T) $(cg)"; rm -rf $A/plain/$t/$n
    $A/sh/run_ca.sh $A/trees/$t $n $A/plain/$t/$n
    echo "plain $t $n end $(date -u +%T) $(tail -2 $A/plain/$t/$n.txt | tr '\n' ' ')"
  done
done
for n in gather_s4 mul_s1; do
  o=$A/runs/raw/$n; rm -rf $o; mkdir -p $o
  echo "signoff raw $n start $(date -u +%T) $(cg)"
  $A/sh/run_so.sh $A/trees/raw $n $o > $A/runs/raw_$n.log 2>&1
  (cd $A/routes && python3 $A/trees/raw/research/tools/signoff_joindip.py $o > $o/joindip.txt 2>&1)
  echo "signoff raw $n end $(date -u +%T) $(tail -1 $A/runs/raw_$n.log)"
done
