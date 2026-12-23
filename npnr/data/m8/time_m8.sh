#!/usr/bin/env bash
# time_m8.sh -- m8 check 4 (speed): offline compat rounds (rulec_round_compat, --threads 1 = one thread per band, the two
# bands at once: 2 cores, pinned to CPUs 6,7), M7b vs m8, alternating pairs, on M7b's time_m7b.sh A inputs:
# countloop s1 round 4 (M5's cl_fk lane r4, the only countloop round with its xray SDF left) and test_memory_10 r4
# (runs/m5b/in/tm_r4), the lane's environment (SZ_R = runs/m5b/resR1).  m8 runs with --no-rev-check (its REV is research
# c100d8aad5's; resR1's files are refused otherwise; check_race_rev is then skipped too: the same race work, unchecked).
# Horner: no horner round with its routed JSON and xray SDF is left (runs/m7b/rd and the pruned hn_c7b lane keep only
# arcs.tsv and outputs), so none is timed.  Then the outputs, m8 vs M7b, file by file (cmp_rd8.sh).
set -u
D=$HOME/dev2/proj/afpga-npnr; R=$D/scratch/m8/round_m8.sh; CL=$D/runs/m5/cl_fk/lane/sizer/bq_countloop_1
M7=$D/runs/m7b/npnr/xilinx/rulec; M8=$D/runs/m8/npnr/xilinx/rulec
CS=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; TS=$D/runs/m5b/resR1/research/data/suite/board/tree/test_memory_10_s2.spec
for k in 1 2; do
  for v in m7b:$M7: m8:$M8:--no-rev-check; do t=${v%%:*}; r=${v#*:}; b=${r%%:*}; a=${r#*:}
    BIN_ARGS=$a $R $b/rulec_round_compat co_${t}_cl4_t1_$k $CL/r4 4 $CS 1
  done
done
for v in m7b:$M7: m8:$M8:--no-rev-check; do t=${v%%:*}; r=${v#*:}; b=${r%%:*}; a=${r#*:}
  BIN_ARGS=$a $R $b/rulec_round_compat co_${t}_tm4_t1_1 $D/runs/m5b/in/tm_r4 4 $TS 1
  BIN_ARGS=$a $R $b/rulec_round fl_${t}_cl4_t1_1 $CL/r4 4 $CS 1
done
for x in co_%s_cl4_t1_1 co_%s_cl4_t1_2 co_%s_tm4_t1_1 fl_%s_cl4_t1_1; do
  $D/scratch/m8/cmp_rd8.sh $(printf $x m7b) $(printf $x m8)
done
for d in $D/runs/m8/rd/*/; do t=$(basename $d); echo "$t: $(cat $d/time.txt); $(grep -E 'stage (rule|race)' $d/out.txt | tr -s ' ' | tr '\n' ';')"; done
