#!/bin/bash
# formal A105: the PORT DONE model's runs (portdone_model.py), 8 in parallel, each stopped at PD_MAXSTATES states
# (a stopped run reports the violations found up to there: BFS, so each trace is a shortest one); -> portdone_runs.out
cd "$(dirname "$0")"
export PD_MAXSTATES=${PD_MAXSTATES:-1500000}
PD=RT_CAP,RT_DCO,RT_DSETUP,RT_FB,RT_HOLD,RT_HP,RT_UCAP
TD=$PD,RT_HQ,RT_MHH
drop() { echo "$1" | tr , '\n' | grep -vx "$2" | paste -sd, ; }
W=/tmp/a-work/pdruns; rm -rf $W; mkdir -p $W
{
echo "pd full $PD"; echo "neg full $PD"; echo "today full $TD"
for r in RT_DSETUP RT_HOLD RT_DCO RT_CAP RT_FB RT_HP RT_UCAP; do echo "pd full $(drop $PD $r)"; done
for r in RT_HQ RT_MHH; do echo "today full $(drop $TD $r)"; done
echo "pd ack $PD"; echo "pd ack $PD,RT_MFORK"; echo "pd ack $PD,RT_MFORK,RT_HQ"; echo "today ack $TD"
echo "pd req $PD,RT_MFORK,RT_HQ"; echo "today req $TD"
echo "pda full $TD"; echo "pda ack $TD"; echo "pda ack $PD,RT_MHH"
} | awk '{print NR, $0}' | xargs -P 8 -L 1 sh -c 'python3 portdone_model.py "$1" "$2" "$3" > '$W'/run_$(printf %02d $0).txt 2>&1'
cat $W/run_*.txt > portdone_runs.out
