#!/bin/bash
# q4.sh JOBS CPUS... -- corner_audit --no-size (run_ca2.sh) for each line "NAME RD ARM BAND" of JOBS, one lane per CPU
# (line i -> lane i mod n), the job cgroup read before each run (wait while >= 58 GB).  Out: $V/q4/NAME/ARM_BAND.
V=/tmp/bot/tmp/ixv2; M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
declare -A TREE=([head]=/tmp/bot/tmp/wt_ixhead [hv2]=/tmp/bot/tmp/wt_ixv2f [s4]=/tmp/bot/tmp/wt_ixr1b [s4v2]=/tmp/bot/tmp/wt_ixr1)
J=$1; shift; CPUS=("$@"); n=${#CPUS[@]}
lane() { local l=$1 i=0
  while read -r name rd arm band; do
    i=$((i+1)); [ $(( (i-1) % n )) -eq $l ] || continue
    out=$V/q4/$name/${arm}_$band; [ -s $out.txt ] && grep -q "^rc 0" $out.txt && continue
    while [ $(( $(cat $M) / 1073741824 )) -ge 58 ]; do sleep 30; done
    echo "start $name $arm $band cpu ${CPUS[$l]} $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB"
    CPU=${CPUS[$l]} bash $V/tools/run_ca2.sh ${TREE[$arm]} $rd $band $out --no-size
    echo "end $name $arm $band $(date -u +%FT%TZ) $(tail -2 $out.txt | tr '\n' ' ')"
  done < $J; }
for l in $(seq 0 $((n-1))); do lane $l & done; wait; echo "ALL DONE $(date -u +%FT%TZ)"
