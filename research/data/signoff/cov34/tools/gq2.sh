#!/usr/bin/env bash
# gq2.sh WAITPID -- after WAITPID: iir s1 max again (the first was stopped to change the monitor), A (prime s1, monitor at
# ucond_br15's race pins and the latch ulink_n43__0_folink) and D (iterative_sqrt s1, rule W monitor at umux3's 17
# acknowledges), each at max and min.
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
while kill -0 "$1" 2>/dev/null; do sleep 20; done
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw
$S/gls.sh iir_s1_mon iir $H/bq_iir_1 max PS_MON_GEN=$S/mon_iir.py
for c in max min; do $S/gls.sh prime_s1_mon prime $H/bq_prime_1001 $c PS_MON_GEN=$S/mon_prime.py; done
for c in max min; do $S/gls.sh iterative_sqrt_s1_mon iterative_sqrt $H/bq_iterative_sqrt_1001 $c PS_MON_GEN=$S/mon_isqrt.py; done
echo "GQ2 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
