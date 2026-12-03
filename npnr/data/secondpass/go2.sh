#!/usr/bin/env bash
D=~/dev2/proj/afpga-npnr; V=$D/wt/res17/research/data/suite/board/v16
( "$D/scratch/p2/q2.sh" p2a bs3_rpB:$V/binary_search_s3.spec memsum_s1_sz:$V/memsum_s1.spec horner_s1_szm:$V/horner_s1.spec ) &
( "$D/scratch/p2/q2.sh" p2b collatz_s1_szm:$V/collatz_s1.spec xorshift_s1_szm:$V/xorshift_s1.spec ) &
wait; echo "Q2 ALL DONE" >> "$D/scratch/p2/res2.txt"
