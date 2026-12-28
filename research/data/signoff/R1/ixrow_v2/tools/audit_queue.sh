#!/bin/bash
# ixrow v2: HEAD (5d295773a7) vs v2 corner_audit, both bands, --no-size, on the rebuilt shipped routes; one run at a time
# on CPUs 54-55 (run_ca.sh), the job cgroup read before each run; starts after the rebuild queue's last route.
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
B=/tmp/bot/tmp/ixbq; W=/tmp/bot/tmp/ixv2; RUN=$W/tools/run_ca.sh
declare -A TASK=([sqrtsub]=106 [usqrt]=178 [ipow]=66 [digitsum]=42)
until grep -q "^exit digitsum" $B/queue.log; do sleep 60; done
for k in ${KS:-sqrtsub usqrt ipow digitsum}; do
  t=${TASK[$k]}; D=${k}_bench_gen; RD=$W/route_$k; O=$W/ca_$k
  want=$(sed -n 's/^SDF=//p' /tmp/bot/tmp/wt_ixrun/research/data/ixrow_spec/${k}_s1.spec)
  got=$(md5sum < $B/hw/bq_${k}_1/$D.sdf | cut -c1-8)
  if [ "$want" != "$got" ]; then echo "SKIP $k: sdf $got, want $want $(date -u +%FT%TZ)"; continue; fi
  mkdir -p $RD/seed1/pnr $O
  ln -sf $B/hw/bq_${k}_1/${D}_routed.untrimmed.json $RD/seed1/pnr/soak_routed.json
  ln -sf $B/r/bq_${k}_1/xray.sdf $RD/seed1/pnr/soak_xray.sdf
  git -C /tmp/bot/tmp/wt_ixrow show origin/claude/cluster:results/fofall_a1/$t/auto/su/sizes_1.vh > $RD/seed1/pnr/sizes.vh || { echo "SKIP $k: no sizes"; continue; }
  for b in 0.31 0.20; do
    for arm in head v2; do
      tree=/tmp/bot/tmp/wt_ixhead; [ $arm = v2 ] && tree=/tmp/bot/tmp/wt_ixrow
      while [ $(( $(cat $M) / 1073741824 )) -ge 58 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
      echo "start $k $arm $b sdf $got $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB"
      bash $RUN $tree $RD $b $O/${arm}_$b --no-size
      echo "end $k $arm $b $(date -u +%FT%TZ) $(tail -2 $O/${arm}_$b.txt | tr '\n' ' ')"
    done
  done
done
echo "ALL DONE $(date -u +%FT%TZ)"
