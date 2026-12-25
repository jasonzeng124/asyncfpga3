#!/usr/bin/env bash
# st.sh [SECS] -- sleep SECS (default 0) or until pipe5.done, then print the m15 v2 status lines new since the last call.
O=$HOME/dev2/proj/afpga-npnr/runs/m15/v2; R=$HOME/dev2/proj/afpga-npnr/runs/m15/land/6b2bd388111/rows.log
end=$(( $(date +%s) + ${1:-0} )); while [ $(date +%s) -lt $end ] && [ ! -e $O/pipe5.done ]; do sleep 5; done
for f in $O/pipe.log $O/lanes.log $R; do n=$(wc -l < $f 2>/dev/null || echo 0); o=$(cat $O/.st_$(basename $f) 2>/dev/null || echo 0)
  [ "$n" -gt "$o" ] && sed -n "$((o+1)),${n}p" $f | cut -c1-330; echo $n > $O/.st_$(basename $f); done
echo "$(date -u +%T) $(uptime | sed 's/.*load/load/') free $(free -g | awk '/Mem/{print $7}') GB"
