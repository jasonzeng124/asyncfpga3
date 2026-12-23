#!/usr/bin/env bash
# time_m7b.sh [A|B|C] -- M7b check 2 (speed) and P1d (the offline compat round, M7b vs M5b, every file):
#  A  offline rounds (round_m7b.sh), --threads 1 (two bands at once: 2 cores), M5b vs M7b, flow builds (rulec_round) on
#     M5's countloop s1 rounds cl_fk r1 / r4 (r4 = rv_t0's route) and tm_r4 (test_memory_10 r4), compat builds
#     (rulec_round_compat) on cl_fk r4 and tm_r4
#  B  one band (0.20) of cl_fk r1 and r4 (rulec_size, flow semantics, INCR) at 1 and 2 threads, M5b vs M7b
#  C  offline flow rounds at --threads 2 (4 cores, short), M5b vs M7b, cl_fk r1 and r4
#  D  B's band runs with M6's and M7's own rulec_size (runs/m7/bin/rulec_size.base = M6 + M7's counters; runs/m7/npnr's
#     = npnr-m7): their rules are M5's (no verdict / rule S / triage), so not the same rows -- only whether M7's ratio
#     carried over to M7b
#  H  offline rounds on horner x8 s2 (the hn_c7b lane's kept rounds r1 and r4), --threads 1, M5b vs M7b, flow builds;
#     r4 also with the compat builds (every file compared)
set -u
D=$HOME/dev2/proj/afpga-npnr; R=$D/scratch/m7b/round_m7b.sh; CL=$D/runs/m5/cl_fk/lane/sizer/bq_countloop_1
M5=$D/runs/m5/npnr/xilinx/rulec; M7=$D/runs/m7b/npnr/xilinx/rulec
CS=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; TS=$D/runs/m5b/resR1/research/data/suite/board/tree/test_memory_10_s2.spec
case ${1:-A} in
  A)
    for v in m5b:$M5 m7b:$M7; do t=${v%%:*}; b=${v#*:}
      $R $b/rulec_round fl_${t}_cl1_t1 $CL/r1 1 $CS 1
      $R $b/rulec_round fl_${t}_cl4_t1 $CL/r4 4 $CS 1
      $R $b/rulec_round fl_${t}_tm4_t1 $D/runs/m5b/in/tm_r4 4 $TS 1
      $R $b/rulec_round_compat co_${t}_cl4_t1 $CL/r4 4 $CS 1
      $R $b/rulec_round_compat co_${t}_tm4_t1 $D/runs/m5b/in/tm_r4 4 $TS 1
    done ;;
  B|D)
    VS="m5b:$M5/rulec_size m7b:$M7/rulec_size"; [ $1 = D ] && VS="m6:$D/runs/m7/bin/rulec_size.base m7:$D/runs/m7/npnr/xilinx/rulec/rulec_size"
    for r in 1 4; do
      mkdir -p $D/runs/m7b/c2/cl$r
      [ -f $D/runs/m7b/c2/cl$r/soak_0.20.sdf ] || $M7/rulec_round --corner $CL/r$r/xray.inproc.sdf $CL/r$r/routed.json 0.20 $D/runs/m7b/c2/cl$r/soak_0.20.sdf --m36 > /dev/null
      for v in $VS; do t=${v%%:*}; b=${v#*:}
        for th in 1 2; do O=$D/runs/m7b/c2/cl$r/${t}_t$th; rm -rf $O; mkdir -p $O
          /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o $O/time.txt nice -n 10 $b \
            --sdf $D/runs/m7b/c2/cl$r/soak_0.20.sdf --json $CL/r$r/routed.json --sizes $CL/r$r/sizes.vh --band 0.20 \
            --out $O/rule_0.20 --route $D/runs/m7b/c2/cl$r/seed1 --guard-lo 0.90 --guard-hi 1.10 --mode incr --threads $th \
            --line-order canonical --set-order canonical > $O/stdout.txt 2>&1
          echo "cl$r $t threads $th: $(cat $O/time.txt); $(grep -m1 '^total' $O/stdout.txt)"
        done
      done
    done ;;
  H)
    HN=$D/runs/m7b/hn_c7b/lane/sizer/bq_horner_2; HS=$D/runs/m5b/resR1/research/data/suite/board/u8s1/horner_s2.spec
    for v in m7b:$M7 m5b:$M5; do t=${v%%:*}; b=${v#*:}
      $R $b/rulec_round fl_${t}_hn1_t1 $HN/r1 1 $HS 1
      $R $b/rulec_round fl_${t}_hn4_t1 $HN/r4 4 $HS 1
      $R $b/rulec_round_compat co_${t}_hn4_t1 $HN/r4 4 $HS 1
    done ;;
  C)
    for v in m5b:$M5 m7b:$M7; do t=${v%%:*}; b=${v#*:}
      $R $b/rulec_round fl_${t}_cl1_t2 $CL/r1 1 $CS 2
      $R $b/rulec_round fl_${t}_cl4_t2 $CL/r4 4 $CS 2
    done ;;
esac
