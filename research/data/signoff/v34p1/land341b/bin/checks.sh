#!/bin/bash
# checks.sh TAG [SECTIONS] -- land341b (re-made 12-23 after the requeue): the checks of README section 2 on stack TAG
# (worktree $WT, default /tmp/bot/tmp/l341b/stacks/TAG/wt; landing.patch next to it). SECTIONS (default all):
# unit rh di rf clk ceret v4 lc. Logs in /tmp/bot/tmp/l341b/stacks/TAG/checks/, one "name rc=N" line per check in summary.txt.
# CPUs 16,80,18,82. The locale test resets its own scratch worktree /tmp/bot/tmp/l341b/lcscratch (never run anything else there).
set -uo pipefail
TAG=$1; SEC=${2:-unit rh di rf clk ceret v4 lc}
O=/tmp/bot/tmp/l341b/stacks/$TAG; W=${WT:-$O/wt}; C=$O/checks; mkdir -p $C
B=$(dirname $(readlink -f $0)); RH=$SHARED/helpers/racehole/keep/tests
export TMPDIR=/tmp/bot/tmp/l341b/tmp COLUMNS=1000 PYTHONDONTWRITEBYTECODE=1; mkdir -p $TMPDIR
TS="taskset -c 16,80,18,82"
r() { local n=$1; shift; ( "$@" ) > $C/$n.txt 2>&1; local rc=$?; echo "$(date -u +%T) $n rc=$rc | $(grep -v '^\s*$' $C/$n.txt | tail -1 | cut -c1-160)" | tee -a $C/summary.txt; }
has() { case " $SEC " in *" $1 "*) return 0;; esac; return 1; }
echo "== checks $TAG at $(git -C $W rev-parse --short=11 HEAD) $(bash -c "cd $W && bash research/tools/static/rule_code.sh .") $(date -u +%FT%TZ)" | tee -a $C/summary.txt
if has rh; then
  r race_disc $TS bash $RH/test_race_disc.sh $W
  r race_unset $TS bash $RH/test_race_unset.sh $W
  r hold_cov_rhpatch env DYNSTA_PATCH=$RH/dyn_sta.patch $TS bash $RH/test_hold_cov.sh $W
  r hold_cov_treepatch env DYNSTA_PATCH=$W/research/data/static/patches/dynsta/dyn_sta.patch $TS bash $RH/test_hold_cov.sh $W
fi
if has di; then
  rm -rf $C/c4di; r carry4_di env TC=$SHARED/research_tc/npnr_a18 $TS bash $W/research/tools/dynsil/carry4_di/test_carry4_di.sh $W $C/c4di
  r carry4_di_pip env TC=$SHARED/research_tc/npnr_a18 $TS bash $W/research/tools/dynsil/test_xray_carry4_di_pip.sh
fi
if has rf; then r portb_readfirst env TC=$SHARED/research_tc/npnr_a18 $TS bash $W/research/tools/dynsil/test_portb_readfirst.sh $W; fi
if has clk; then
  CC=$O/clkcopy; rm -rf $CC; mkdir -p $CC; (cd $W && tar --exclude=.git -cf - .) | (cd $CC && tar -xf -)
  ( cd $CC; export LC_ALL=C; for p in research/data/static/patches/dynsta/*.patch; do git apply --whitespace=nowarn "$p" || echo "LOOP FAIL $p"; done ) > $C/clk_loop.txt 2>&1
  r clockband bash -c "cd $CC && TC=$SHARED/research_tc/npnr_a21 $TS bash research/tools/static/test_dynsta_clockband.sh"
  # dynwave's four guard lines (its dynrj341b drafts, after the patch loop) on the patched copy
  r dynwave_guards bash -c "cd $CC && n=0; grep -q 'driven on the board by a LUT whose function is that' cells/gls/fid/fasm2net.py && n=\$((n+1)); \
    grep -q -- '--clock band' research/tools/static/dynsta_cols.sh && n=\$((n+1)); grep -q 'def carry_di_lines' cells/gls/fid/xray_delay.py && n=\$((n+1)); \
    grep -qF '.WRITE_MODE_B(\\\"READ_FIRST\\\")' research/tools/dyn38/wrap38.py && n=\$((n+1)); echo \"dynwave guards present: \$n/4\"; [ \$n = 4 ]"
  rm -rf $CC
fi
if has ceret; then r ceret_both $TS python3 $W/research/tools/static/test_ceret_both.py $W; fi
if has v4; then
  ( cd $W; F=research/tools/inplace/size_step.sh; cp -p $F $TMPDIR/ss.bak
    a=$(bash research/tools/static/rule_code.sh . | cut -d' ' -f1); echo '# v4 neg' >> $F; b=$(bash research/tools/static/rule_code.sh . | cut -d' ' -f1); cp -p $TMPDIR/ss.bak $F
    c=$(bash research/tools/static/rule_code.sh . | cut -d' ' -f1)
    echo "stack: $a; size_step.sh +1 comment line: $b; restored: $c"
    [ "$a" != "$b" ] && [ "$a" = "$c" ] && echo "V4 PASS (a size_step.sh edit moves the rule code)" || { echo "V4 FAIL"; exit 1; } ) > $C/v4.txt 2>&1
  echo "$(date -u +%T) v4 rc=$? | $(tail -2 $C/v4.txt | tr '\n' ' ')" | tee -a $C/summary.txt
fi
if has lc; then
  cp $W/research/tools/dynbuf/req/route_body.sh $C/route_body.stack.sh; git -C /tmp/bot/repo show $(git -C $W rev-parse HEAD):research/tools/dynbuf/req/route_body.sh > $C/route_body.head.sh
  cp $W/research/tools/dynbuf/req/test_body_locale.sh $C/test_body_locale.sh
  r locale bash -c "cd /tmp/bot/tmp/l341b/lcscratch && $TS bash $C/test_body_locale.sh $C/route_body.stack.sh $O/landing.patch"
  r locale_NEG_headbody bash -c "cd /tmp/bot/tmp/l341b/lcscratch && $TS bash $C/test_body_locale.sh $C/route_body.head.sh $O/landing.patch"
  git -C /tmp/bot/tmp/l341b/lcscratch checkout -q -- . && git -C /tmp/bot/tmp/l341b/lcscratch clean -fdq; echo "recon reset: $(git -C /tmp/bot/tmp/l341b/lcscratch status --short | wc -l) dirty" >> $C/summary.txt
fi
if has unit; then
  TESTS_TREE=$W bash $B/run_unit2.sh $W $TAG > /dev/null 2>&1
  cp /tmp/bot/tmp/l341b/out/unit_$TAG.txt $C/unit_raw.txt
  r unit python3 $B/cmp_unit.py $W/research/data/signoff/v34p1/landing_a/unit_v341a.txt $C/unit_raw.txt
fi
echo "== done $(date -u +%FT%TZ)" | tee -a $C/summary.txt
