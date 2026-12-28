#!/bin/bash
# controls.sh -- controls of the compare tool (rulec_cmp.py) on corpus round usqrt_s1_x2_r1 (REF = its pack):
#  pos   the held stack tree (rulefast7_v3 + rulefast8_c + rule_dict) run on the corpus inputs: must be OUTCOME=SAME and
#        EXACT=SAME (rc 0);
#  neg2  a copy of the reference with ONE line one element longer (in both bands' and the merged sizes.vh), on a line
#        bound with >= 2 ps left (not at an element boundary): must not pass (OUTCOME=TRACE, rc 1);
#  neg3  HEAD with --a-frac 0.02 (rule A's guard 3 % -> 2 %: a plausible port slip): must not pass (rc != 0);
#  neg1  HEAD with --a-min 51 (rule A's guard floor 50 -> 51 ps): a 1 ps change, under the 22:25 bar it may pass as
#        SAME / NEAR; reported to show what the tool tolerates, not a control that must fail.
#  hs2   HEAD with PYTHONHASHSEED=2 instead of 1 (only Python's set iteration order changes), on usqrt_s1_x2_r1 and
#        fibcall_r1: measures how much the proposals depend on set order (the ORDER HAZARD of SPEC 50_sizing.md S.2).
set -uo pipefail
C=$SHARED/helpers/rulepar/keep/corpus/usqrt_s1_x2_r1.tar.xz; W=/tmp/bot/tmp/rulepar/rulec/ctl; RT=/tmp/bot/tmp/rulepar/rulec/tools
RUNROOT=/tmp/bot/tmp/rulepar/corpus/work/usqrt_s1_x2_r1
export TMPDIR=/tmp/bot/tmp/rulepar/tmp
mkdir -p $W; cd $W
$RT/cand_run.sh /tmp/bot/tmp/rulepar/wt $C $W/pos
$RT/cand_run.sh /tmp/bot/tmp/rulepar/old $C $W/neg3 --a-frac 0.02
$RT/cand_run.sh /tmp/bot/tmp/rulepar/old $C $W/neg1 --a-min 51
PHS=2 $RT/cand_run.sh /tmp/bot/tmp/rulepar/old $C $W/hs2
F=$SHARED/helpers/rulepar/keep/corpus/fibcall_r1.tar.xz; [ -e $F ] && PHS=2 $RT/cand_run.sh /tmp/bot/tmp/rulepar/old $F $W/hs2_fib
rm -rf $W/neg2; x=$(mktemp -d); tar -C $x -xJf $C; R=$x/usqrt_s1_x2_r1; cp -r $R $W/neg2
mac=$(awk -F'\t' 'NR>1 && $8 ~ /^bound by .* \([0-9]+ ps left\)$/ {n=$8; sub(/.*\(/,"",n); sub(/ ps left\)$/,"",n); if (n+0 >= 2) {print $1; exit}}' $R/rule_0.31/lines.tsv)
for f in rule_0.20/sizes.vh rule_0.31/sizes.vh rule/sizes.vh; do
  awk -v m="$mac" '{ if ($1 == "`define" && $2 == m) { n = $3 + 1; sub("`define[ \t]+" m "[ \t]+[0-9]+", "`define " m " " n) } print }' $R/$f > $W/neg2/$f; done
rm -rf $x
{ echo "# $(date -u +%FT%TZ) controls on usqrt_s1_x2_r1 (rulec_cmp.py, OUTCOME bar of 22:25 UTC)"
  echo -n "pos : "; python3 -I $RT/rulec_cmp.py $C $W/pos --cand-tree /tmp/bot/tmp/rulepar/wt; echo "  rc=$? (must be 0, EXACT=SAME)"
  echo -n "neg2: "; python3 -I $RT/rulec_cmp.py $C $W/neg2 --cand-root $RUNROOT; echo "  rc=$? (must be != 0; line $mac +1)"
  echo -n "neg3: "; python3 -I $RT/rulec_cmp.py $C $W/neg3 --cand-tree /tmp/bot/tmp/rulepar/old; echo "  rc=$? (must be != 0)"
  echo -n "neg1: "; python3 -I $RT/rulec_cmp.py $C $W/neg1 --cand-tree /tmp/bot/tmp/rulepar/old; echo "  rc=$? (information)"
  echo -n "hs2 : "; python3 -I $RT/rulec_cmp.py $C $W/hs2 --cand-tree /tmp/bot/tmp/rulepar/old; echo "  rc=$? (information: set order only)"
  [ -d $W/hs2_fib ] && { echo -n "hs2_fib: "; python3 -I $RT/rulec_cmp.py $F $W/hs2_fib --cand-tree /tmp/bot/tmp/rulepar/old; echo "  rc=$? (information: set order only)"; }
  for c in neg2 neg3 neg1 hs2; do echo "-- $c outcome items (first 25):"; python3 -I $RT/rulec_cmp.py $C $W/$c -v --cand-root $([ $c = neg2 ] && echo $RUNROOT || echo $W/$c) | grep -E "^  (NEAR|TRACE|DIFF) " | head -25; done
  [ -d $W/hs2_fib ] && { echo "-- hs2_fib outcome items (first 25):"; python3 -I $RT/rulec_cmp.py $F $W/hs2_fib -v | grep -E "^  (NEAR|TRACE|DIFF) " | head -25; }
  for c in pos neg3 neg1 hs2; do echo "$c CPU: $(cat $W/$c/time_0.20.txt) | $(cat $W/$c/time_0.31.txt)"; done
} > $W/controls.txt 2>&1
