#!/usr/bin/env bash
# watch.sh -- when a build line "== NAME end" appears in a worker log, put "post.sh NAME K START" at the TOP of the queue
S=/tmp/bot/tmp/sof; T=$S/tools; Q=$S/bq.txt; DONE=$S/posted.txt; touch $DONE
declare -A ST=([lfsrfind_1]=research/data/tripfuse/board_cutall/lfsrfind_s1_start.vh [collatz_1]=research/data/pred8v29/specs/collatz_s1_start.vh
  [mul_example_1]=research/data/tripfuse/board_cutall/mul_example_s1_start.vh [gather_4]=research/data/tripfuse/board_cutall/gather_s4_start.vh)
while true; do
  for n in $(grep -ho "^== [hp]_[a-z_]*_[0-9]* end" $S/bq_w*.log 2>/dev/null | awk '{print $2}'); do
    grep -qx "$n" $DONE && continue
    k=${n#?_}; K=${k%_*}
    line="$T/post.sh $n $K /tmp/bot/tmp/wt_sofast_h/${ST[$k]}"
    exec 8> "$Q.lock"; flock 8; { echo "$line"; cat $Q; } > $Q.new && mv $Q.new $Q; flock -u 8; exec 8>&-
    echo "$n" >> $DONE; echo "$(date -u +%FT%TZ) queued $line" >> $S/watch.log
  done
  [ -f $S/watch.stop ] && exit 0
  sleep 30
done
