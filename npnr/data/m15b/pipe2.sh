#!/usr/bin/env bash
# pipe2.sh -- m15b pass 2, on the final npnr-m15 (06d434c8: + elem_arc memoized): stream A (CPUs 6-7): chk_m15b.sh on the
# 15 rounds, then drv_m15b.sh, then the unit cases; stream L (CPUs 4-5): after pass 1's lanes (runs/m15b/lanes.done),
# their records into runs/m15b/pass1, the three pre-builds again (builds_m15b.sh), then lanes_m15b.sh d e.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15b; S=$D/scratch/m15b
( CPUS=6-7 bash $S/chk_m15b.sh cl_r1 cl_r4 a1_r1 if3_r1 lf_r1 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 tm_r1 tm_r2 tm_r3 tm_r4
  mkdir -p $O/pass1; mv $O/drv $O/drv.log $O/drv.done $O/drv.out $O/pass1/ 2>/dev/null
  CPUS=6,7 bash $S/drv_m15b.sh > $O/drv.out 2>&1
  (cd $S/unit && nice -n 10 taskset -c 6,7 python3 mkcases.py $O/unit $D/runs/m15/npnr/xilinx/rulec/polf_test > out.txt 2>&1; echo "unit rc $?" >> $O/pipe2.log)
  touch $O/pipe2A.done ) &
( while [ ! -e $O/lanes.done ]; do sleep 15; done
  mkdir -p $O/pass1/lanes; mv $O/lanes.log $O/lanes.done $O/lanes.out $O/e4_lane.out $O/e4_cmp_*.txt $O/d_*.out $O/d_*_env.txt $O/d_keep $O/stage_m152.out $O/pass1/lanes/ 2>/dev/null
  mv $O/tm_m15t_e4 $O/pass1/lanes/ 2>/dev/null
  mv $O/builds.log $O/builds.done $O/builds.out $O/make_*.log $O/toolchain_* $O/pass1/ 2>/dev/null
  CPUS=4-5 J=2 bash $S/builds_m15b.sh > $O/builds.out 2>&1
  LANE_CPUS=4,5 bash $S/lanes_m15b.sh d e > $O/lanes.out 2>&1
  touch $O/pipe2L.done ) &
wait
