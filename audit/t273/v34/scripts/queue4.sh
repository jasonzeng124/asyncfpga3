#!/usr/bin/env bash
# queue4.sh: trace-only tree ng5 (post + hit counters in lap_cut_fp / median_hop_inc, no behaviour change), S mode on
# tm12 and prime: which fork-only branches run at all; each run's output also compared with post (must be SAME).
V=/tmp/bot/t273/v34; cd $V
for x in "tm12_s1:research/data/validation/specs/x2/test_memory_12_s1.spec" "prime_s1:research/data/validation/specs/x2/prime_s1.spec"; do
  rt=${x%%:*}; rm -f tmp/ng5_trace.txt
  scripts/run_arm.sh $rt ${x#*:} ng5 S
  echo "trace $rt: $(awk '{print $1, $2}' tmp/ng5_trace.txt 2>/dev/null | sed -E 's/ [0-9]+$//' | sort | uniq -c | tr '\n' ';')"
  echo "trace $rt pids: $(awk '{print $NF}' tmp/ng5_trace.txt 2>/dev/null | sort -u | wc -l)"
  python3 scripts/cmp.py S $rt post ng5 > out/diff/TRACE_S_${rt}_ng5.txt 2>&1; tail -1 out/diff/TRACE_S_${rt}_ng5.txt
done
echo QUEUE4 DONE
