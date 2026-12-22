#!/usr/bin/env bash
# harness2.sh: T2 (spaces, with stubdyn_sp) and T4 (script symlinked into another tree, no spaces) redone.
A=/tmp/bot/t270/a110; X=$A/reexec; L=$X/logs
source <(sed -n '/^summ()/,/^}/p;/^clean()/p' $X/harness.sh)
SP="$X/sp ace/tree a110"
rm -rf "$SP/build/frontend/gy7"
( cd $X/stubdyn && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash "../sp ace/tree a110/bdc/frontend.sh" gy7 ) > $L/t2b.log 2>&1
summ T2b_spaces_stubbed $? $L/t2b.log "$SP" gy7
rm -rf $A/tree_a110/build/frontend/gy7 $X/tree_x/build/frontend/gy7
( cd $X/tree_x && clean FE_UNROLL_N=1 FE_EXITMERGE=1 timeout 600 bash bdc/frontend.sh gy7 ) > $L/t4b.log 2>&1; rc=$?
summ T4b_symlinked_script_parent $rc $L/t4b.log $X/tree_x gy7
summ T4b_symlinked_script_child $rc $L/t4b.log $A/tree_a110 gy7
echo "   T4b: files in tree_x/build/frontend/gy7/comp: $(ls $X/tree_x/build/frontend/gy7/comp | tr '\n' ' ')"
