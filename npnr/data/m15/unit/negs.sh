#!/usr/bin/env bash
# negs.sh [NEG...] -- check 2: research's negative controls (6b2bd388111 LANDING.md: test_v341d_rule.py's nohopmin, nofprime,
# excuseall, oldunesc; polf's test_rule_f_polarity.py's blind, notap, nobinate, nomin) as CHANGED COPIES of npnr-m15's rule
# port: xilinx/rulec copied to runs/m15/v2/neg/NAME, one mutation applied (negmut.py), polf_test built there (-O0, -j2, CPUs
# 2-3, nice 10), then mkcases_m15.py run on it.  Each NEG must FAIL (exit 1), on the cases listed in negs.txt.  (unsorted, the
# tie order, is a row-level NEG: rulec_size ORD=cpython on cl_r1 / lf_r1, scratch/m15/neg_unsorted.sh.)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m15/unit; O=$D/runs/m15/v2/neg; SRC=$D/runs/m15/npnr/xilinx/rulec
mkdir -p $O
for n in ${@:-nohopmin nofprime excuseall oldunesc blind notap nobinate nomin}; do
  W=$O/$n; rm -rf $W; mkdir -p $W
  cp $SRC/*.cc $SRC/*.h $SRC/Makefile $W/
  python3 -I $S/negmut.py $n $W > $W/mut.txt 2>&1 || { echo "$n: MUTATION FAILED: $(cat $W/mut.txt)"; continue; }
  (cd $W && nice -n 10 taskset -c ${CPUS:-2-3} make -j2 CXXFLAGS="-O0 -std=c++17 -w -ffp-contract=off -DNPNR_TEST_HOOKS" polf_test > build.txt 2>&1) \
    || { echo "$n: BUILD FAILED: $(grep -m2 error $W/build.txt)"; continue; }
  python3 -I $S/mkcases_m15.py $W/cases $W/polf_test > $W/out.txt 2>&1; rc=$?
  echo "$n: rc $rc ($(cat $W/mut.txt | head -1)); $(tail -1 $W/out.txt); failing: $(grep -E '  FAIL  ' $W/out.txt | cut -d: -f1 | tr '\n' ' ')"
  rm -rf $W/cases $W/*.o
done
