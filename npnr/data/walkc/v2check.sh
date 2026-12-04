#!/usr/bin/env bash
# v2check.sh: (1) bs1 0.31 under walkc v1 and v2 side by side; (2) shadow check of v2 on the 22 band runs; (3) shadow off
cd ~/dev2/proj/afpga-npnr/scratch/prof
W1=~/dev2/proj/afpga-npnr/wt/walkc; W2=~/dev2/proj/afpga-npnr/wt/walkc2
uptime
CA_R=$W1 nice -n 10 ./ca2.sh in/bs1_sz1 out/t1/bs1_sz1 0.31 & CA_R=$W2 nice -n 10 ./ca2.sh in/bs1_sz1 out/t2/bs1_sz1 0.31 & wait
./cmpout.sh out/base/bs1_sz1 out/t2/bs1_sz1 | tail -1
python3 ~/dev2/proj/afpga-npnr/repo/npnr/data/walkc/shadow.py $W2/cells/verify/skew.py
mkdir -p out/sh3
WSHADOW=$PWD/out/sh3/s ./batch.sh shd3 $W2 7 > out/shd3.log 2>&1
git -C $W2 checkout cells/verify/skew.py
tail -1 out/shd3.log
cat out/sh3/s.* | awk '{c[$1]++} END {for (k in c) print k, c[k]}'
for r in $(ls out/shd3); do ./cmpout.sh out/base/$r out/shd3/$r | tail -1; done
grep -h "skew: walk" out/shd3/*/ca_*.txt | sort | uniq -c
git -C $W2 status --short
