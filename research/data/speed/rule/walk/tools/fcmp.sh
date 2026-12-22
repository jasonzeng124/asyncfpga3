#!/bin/bash
# fcmp.sh DIR... -- forks' skew.walk dict-build cost (profile build with fault counters) per run dir
for d in "$@"; do f0=$(ls $d/st.* | sort -t. -k2 -n | head -1); echo "$(basename $d) $(ls $d/st.* | wc -l) procs $(cat $d/time_0.31.txt 2>/dev/null): $(ls $d/st.* | grep -v "^$f0$" | xargs cat | awk '$1=="W"{n++; reach+=$5; fd+=$19; td+=$14; tl+=$13; tt+=$16} END{printf "fork W calls %d, dict %.1f s (%d faults), ns/pin %.0f, loop %.1f s, walk total %.1f s", n, td/1e9, fd, td/(reach+1), tl/1e9, tt/1e9}')"; done
