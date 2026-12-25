#!/usr/bin/env bash
# ordlf.sh -- the compat orders by name (v34.1d part 1) on the one known tie, lfsrfind x2 s1 round 1 (npnr/data/lfsr case 1:
# SLOW lines ..._TRUERESULT_24_UACK / _SDELAY, D 949 ps both; CPython's order lowers UACK, the name order SDELAY).
# References (refpolf2.sh lf_r1): runs/polf/ref/lf_r1 = the polf tree runs/polf/res (find_chains in CPython set order,
# PYTHONHASHSEED=1) and runs/polf/ref2/lf_r1 = runs/polf/res2 (the same + find_chains in sorted base-name order, research's
# stated edit `{b: ... for b in sorted(links)}`, emulated: research's v34.1d bytes are not out; storage_nodes() unsorted).
# C++ (npnr-polf standalone drivers, --no-fprime --no-elem-arc as the polf tree has neither):
#   ocp: rulec_size compat orders (cpython / cpython) vs ref        onm: --line-order canonical vs ref2
#   onc: --line-order canonical --set-order canonical vs ref2      xnm: --line-order canonical vs ref (negative control)
#   rounds: rulec_round_compat --order cpython vs ref; --order name vs ref2 (--no-rev-check: the drivers carry res's hash)
# Out: runs/polf/ord_lf.txt.  CPUs 6-7.
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/polf; O=$N/runs/polf/ord_lf.txt; X="--no-fprime --no-elem-arc"
{
echo "## the Python: ref (res, CPython order) vs ref2 (res2, name order)"
for c in slow fast; do
  diff <(grep define $N/runs/polf/ref/lf_r1/rule_$c/sizes.vh) <(grep define $N/runs/polf/ref2/lf_r1/rule_$c/sizes.vh) > /dev/null \
    && echo "$c sizes.vh SAME" || { echo "$c sizes.vh DIFFER:"; diff <(grep define $N/runs/polf/ref/lf_r1/rule_$c/sizes.vh) <(grep define $N/runs/polf/ref2/lf_r1/rule_$c/sizes.vh) | cut -c1-160; }
done
for r in ref ref2; do echo "$r status $(cat $N/runs/polf/$r/lf_r1/status.txt); TRUERESULT_24 at SLOW: $(grep -i 'TRUERESULT_24_\(UACK\|SDELAY\) ' $N/runs/polf/$r/lf_r1/rule_slow/sizes.vh | awk '{print $2, $3}' | tr '\n' ' ')"; done
echo; echo "## C++ rulec_size vs the Python"
bash $S/cmppolf.sh lf_r1 "slow fast" ocp $X
REFD=$N/runs/polf/ref2 RES=$N/runs/polf/res2 bash $S/cmppolf.sh lf_r1 "slow fast" onm $X --line-order canonical
REFD=$N/runs/polf/ref2 RES=$N/runs/polf/res2 bash $S/cmppolf.sh lf_r1 "slow fast" onc $X --line-order canonical --set-order canonical
bash $S/cmppolf.sh lf_r1 "slow fast" xnm $X --line-order canonical
echo; echo "## C++ rounds (rulec_round_compat)"
bash $S/roundpolf2.sh lf_r1 rcp --order cpython $X
RES=$N/runs/polf/res2 REFD=$N/runs/polf/ref2 bash $S/roundpolf2.sh lf_r1 rnm --order name --no-rev-check $X
bash $S/roundpolf2.sh lf_r1 rxn --order name $X
} > $O 2>&1
rm -rf $N/runs/polf/cx/lf_r1/*_gate
grep -E '^##|^==|RESULT|sizes.vh|status' $O | cut -c1-200
