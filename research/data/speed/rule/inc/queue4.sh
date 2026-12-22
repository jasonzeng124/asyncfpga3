#!/bin/bash
# queue4.sh -- after the usqrt 0.20 chain ($1), queue3 ($2) and the horner r5 measurement ($3): horner r5 full compare
# (warm from r4's file), then the knife-edge chain on usqrt, then fibcall 0.31 (+r1 r3). 2 cores.
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/keep
for p in "$@"; do while kill -0 $p 2>/dev/null; do sleep 5; done; done
$K/hfull.sh r5 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/r4file horner_r5_full
$K/ke_chain.sh usqrt r1 r2 r3 r4
$K/cmp_chain.sh fibcall 0.31 +r1 r3
echo QUEUE4 DONE $(date -u +%H:%M)
