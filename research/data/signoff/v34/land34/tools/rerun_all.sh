#!/usr/bin/env bash
# rerun_all.sh PARTS_FILE ARM -- repeat land34's whole test run for a part list. To add a part, copy parts11.txt (the v3 stack), add one
# line (name, then an absolute path or a repo-relative path to the patch), and run this with a new ARM name (e.g. s12).
# Needs: wt_l34h, a worktree at the base (HEAD); /tmp/bot/tmp/wt_l34_ARM, a worktree for the stack (created at the base if
# missing); the route dirs prep_routes.sh / ixtwin.sh made under /tmp/bot/tmp/l34/{so/routes,ix_digitdiv,ix_prime}.
# The HEAD and parts-1-5 arms of the re-judge are not rerun: they are in /tmp/bot/tmp/l34/rj/{head,s5}.
# Steps, each logged to out/ARM_*.txt:
#   1 mkstack.sh   landing.patch (out/landing.patch) + rule_code
#   2 run_unit.sh  R1 constructed, cells/verify, ix_onedge, sosize/judge unit tests with their NEGs, test_collect_rejudge
#   3 beq9.sh      B vs the sizer (test_b_equal / test_equal at both corners, the VARIANT=a NEG, test_fork_eq +--neg)
#                  on lfsr_s1, mul_s1, digitdiv_s1
#   4 test_ixtwin  digitdiv and prime at SLOW and FAST, plus --neg (it must FAIL); ixsplit.py against the band re-judge
#   5 rjx.sh       static re-judge of the 7 rj_ship_a routes (49 136 210 81 178 190 167), then rjcmp2.py (ARMS=head s5 ARM)
# Run separately: benchclk.sh (about 10 min; only if bench_gate.sh / kwin_sum.py / cells/gls change) and
# derive_ro_route.sh BEFORE AFTER (part 7's route test), halfread.sh TREE (part 5b: test_halfread.sh), test_bc2.sh PATCHED
# BASE HW OUT (part 5b), p10.sh (part 10: B with and without it, JSON equal but for parts_terms), rjeq.py rj ARM_A ARM_B N...
set -uo pipefail
P=$(readlink -f "$1"); ARM=$2; L=/tmp/bot/tmp/l34; T=$L/tools; W=/tmp/bot/tmp/wt_l34_$ARM; O=$L/out
[ -d $W ] || git -C /tmp/bot/tmp/wt_l34h worktree add -q --detach $W HEAD
cp -r /tmp/bot/tmp/wt_l34h/build/frontend $W/build/ 2>/dev/null || { mkdir -p $W/build && cp -r /tmp/bot/tmp/wt_l34h/build/frontend $W/build/; }
$T/mkstack.sh $P $W > $O/${ARM}_mkstack.txt 2>&1 || { echo "mkstack FAILED: $O/${ARM}_mkstack.txt"; exit 1; }
cp $O/landing.patch $O/landing_$ARM.patch; md5sum $O/landing_$ARM.patch; (cd $W && research/tools/static/rule_code.sh)
TESTS_TREE=$W $T/run_unit.sh $W $ARM > $O/${ARM}_unit.log 2>&1; grep -c '^exit 0' $O/unit_$ARM.txt
for r in lfsr_s1 mul_s1 digitdiv_s1; do $T/beq9.sh $r $W > $O/${ARM}_beq_$r.txt 2>&1; done
. $T/so_env.sh
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1
for k in digitdiv:136 prime:210; do for c in slow fast; do for g in "" --neg; do
  d=$L/ixt/${k%:*}_${c}_$ARM${g:+neg}; rm -rf $d; mkdir -p $d
  taskset -c 19-21 python3 $T/test_ixtwin.py $W $L/ix_${k%:*}/route/seed1 $c $d $g > $d/out.txt 2> $d/err.txt
  echo "${k%:*} $c $ARM$g rc $?: $(tail -1 $d/out.txt | cut -c1-200)"
  [ -z "$g" ] && { b=0.20; [ $c = fast ] && b=0.31; python3 $T/ixsplit.py $d/rule/verdict.tsv $L/rj/s5/${k#*:}/verdict_$b.tsv | tail -1; }
done; done; done > $O/${ARM}_ixtwin.txt 2>&1
$T/rjx.sh $ARM $W 49 136 210 81 178 190 167 > $O/rj_$ARM.txt 2>&1
ARMS="head s5 $ARM" python3 $T/rjcmp2.py $L/rj 49 136 210 81 178 190 167 > $O/${ARM}_rjcmp.txt
echo "rerun_all $ARM done $(date -u +%T): $O/${ARM}_*.txt"
