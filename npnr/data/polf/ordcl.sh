#!/usr/bin/env bash
# ordcl.sh -- the second tie the order probe found: countloop round 1 (cl_r1: rulec_round_compat --order name differs from
# --order cpython at SLOW).  The name-ordered Python reference runs/polf/ref2/cl_r1 (refpolf2.sh at runs/polf/res2), then
# C++ name orders against it (rulec_size --line-order canonical [--set-order canonical]; rulec_round_compat --order name)
# and the Python orders against each other.  Out runs/polf/ord_cl.txt.  CPUs 6-7.
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/polf; X="--no-fprime --no-elem-arc"
cd $N
RES=$N/runs/polf/res2 REFO=$N/runs/polf/ref2 bash $S/refpolf2.sh cl_r1 > $N/runs/polf/refcl2.log 2>&1
{
echo "## the Python: ref (res, CPython order) vs ref2 (res2, name order)"
for c in slow fast; do
  diff <(grep define runs/polf/ref/cl_r1/rule_$c/sizes.vh) <(grep define runs/polf/ref2/cl_r1/rule_$c/sizes.vh) > /dev/null \
    && echo "$c sizes.vh SAME" || { echo "$c sizes.vh DIFFER:"; diff <(grep define runs/polf/ref/cl_r1/rule_$c/sizes.vh) <(grep define runs/polf/ref2/cl_r1/rule_$c/sizes.vh) | cut -c1-160; }
done
for r in ref ref2; do echo "$r status $(cat runs/polf/$r/cl_r1/status.txt)"; done
echo; echo "## C++ rulec_size (name orders) vs ref2"
REFD=$N/runs/polf/ref2 RES=$N/runs/polf/res2 bash $S/cmppolf.sh cl_r1 "slow fast" onm $X --line-order canonical
REFD=$N/runs/polf/ref2 RES=$N/runs/polf/res2 bash $S/cmppolf.sh cl_r1 "slow fast" onc $X --line-order canonical --set-order canonical
echo; echo "## C++ round --order name vs ref2"
RES=$N/runs/polf/res2 REFD=$N/runs/polf/ref2 bash $S/roundpolf2.sh cl_r1 rnm --order name --no-rev-check $X
} > $N/runs/polf/ord_cl.txt 2>&1
rm -rf $N/runs/polf/cx/cl_r1/on?_gate
grep -E '^##|^==|RESULT|sizes.vh|status|DIFFER' $N/runs/polf/ord_cl.txt | cut -c1-200
