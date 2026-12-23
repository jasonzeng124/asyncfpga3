#!/bin/bash
# rebuild_batch.sh CPU NAME... -- own_rebuild + route_sta (+ meas) for each NAME on one CPU, sequentially
CPU=$1; shift; R=/tmp/bot/t273/b3/rs; T=/tmp/bot/t273/b3/tools
for N in "$@"; do
  SP=$(awk -v n=$N '$1==n {print $2}' $R/research/data/benchclk/tools/routes.txt)
  CPU=$CPU $T/own_rebuild.sh $N $R/$SP
  grep -q '^OK' /tmp/bot/t273/b3/sta/$N/status.txt || continue
  taskset -c $CPU $T/route_sta.sh $N
  K=$(awk '{print $2}' /tmp/bot/t273/b3/sta/$N/status.txt); S=$(awk '{print substr($3,2)}' /tmp/bot/t273/b3/sta/$N/status.txt)
  $T/meas_env.sh $N $K $S $CPU
done
