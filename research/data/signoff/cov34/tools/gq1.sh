#!/usr/bin/env bash
# gq1.sh WAITPID -- the cov34 GLS queue after WAITPID: B (iir s1, latch monitor at ulink_n5), C (fold64 s1, monitor at
# ulink_n53__4 stage 0/1), D (iterative_sqrt s1, runts), each at max and min.
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
while kill -0 "$1" 2>/dev/null; do sleep 20; done
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw
for c in max min; do $S/gls.sh iir_s1_mon iir $H/bq_iir_1 $c PS_MON_GEN=$S/mon_iir.py; done
for c in max min; do $S/gls.sh fold64_s1_mon fold64 $H/bq_fold64_1 $c PS_MON_GEN=$S/mon_fold64.py; done
for c in max min; do $S/gls.sh iterative_sqrt_s1 iterative_sqrt $H/bq_iterative_sqrt_1001 $c; done
echo "GQ1 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
