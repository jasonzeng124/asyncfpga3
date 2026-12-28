#!/bin/bash
# plumbing test of research/data/heldout5/t2p_v34.sh on a STUB refresh body (no route), clone /tmp/bot/tmp/m2ps2 at
# 8cca605118d + heldout5 + v34 stub; each case: TASK, extra env, the expected result-line pattern.
cd /tmp/bot/tmp/m2ps2 || exit 2
export TMPDIR=/tmp/bot/tmp/m2p RQ=memtree2p_ab
S=/tmp/bot/tmp/m2p/stub; : > $S/results.txt
case1() {  # NAME TASK WANT-REGEX [VAR=VAL ...]
  local n=$1 t=$2 w=$3; shift 3
  rm -rf $S/$n; mkdir -p $S/$n/out $S/$n/runs
  ( export OUT=$S/$n/out RUNS=$S/$n/runs TASK=$t CTL_RULE_CODE=38b998c0e8d1; for kv in "$@"; do export "$kv"; done
    bash research/data/heldout5/t2p_v34.sh > $S/$n/stdout.txt 2>&1 )
  local L; L=$(head -1 $S/$n/out/result.txt 2>/dev/null)
  if echo "$L" | grep -qE "$w"; then r=ok; else r=FAIL; fi
  echo "$r $n (task $t $*): want /$w/ :: $(echo "$L" | cut -c1-330)" >> $S/results.txt
  git worktree prune
}
case1 P1_tm18s1 1 '^status=PASS kernel=test_memory_18 seed=1 form=x2 .*arm=t2p collision_files=0 arm_rule_code=9f881ef517ee ctl_rule_code=38b998c0e8d1 v34_task=3 \|\| suite: '
case1 P2_tm10s1 2 '^status=PASS kernel=test_memory_10 seed=1 .*arm_rule_code=9f881ef517ee .*v34_task=2 '
case1 N1_unset 3 '^ARM-BUILT-CONTROL\? \(kernel.v 04285b92, census t2p 22faf77c, 2parb 0\) status=FLOW-FAILED' STUB_UNSET=1
case1 N2_code 1 '^status=FLOW-FAILED \(v34_code.sh pins 38b998c0e8d1, the control rows are 111111111111\)' CTL_RULE_CODE=111111111111
case1 N3_norow 4 '^status=FLOW-FAILED \(.*has 0 rows for test_memory_18 seed 5'
case1 N4_nocode 1 '^status=FLOW-FAILED \(CTL_RULE_CODE unset' CTL_RULE_CODE=
echo "DONE $(date -u +%H:%M:%SZ)" >> $S/results.txt
