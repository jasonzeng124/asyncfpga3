#!/bin/bash
# test_pair_v34.sh -- pair_v34.py on synthetic result lines (helper memtree2p, 2026-12-23): a clean adopting set, then one
# defect per case that must change the verdict (each NEG sized to flip exactly one test). Prints "ok N / N" or the failures.
P=$(cd "$(dirname "$0")" && pwd)/pair_v34.py
T=$(mktemp -d "${TMPDIR:-/tmp}/tpv.XXXXXX"); trap 'rm -rf "$T"' EXIT
C=aaaaaaaaaaaa; n=0; f=0
row() { mkdir -p "$1"; echo "$2" > "$1/result.txt"; }
mk() {   # mk DIR ratio_tm18_s4 arm_status arm_coll arm_slow ctl_code_s3 [extra]
  rm -rf "$T/$1"; local d=$T/$1 i=0 k s kw
  for k in test_memory_18 test_memory_10; do for s in 1 2 3 4; do i=$((i + 1))
    kw=1000000; ka=850000; [ $k = test_memory_18 ] && [ $s = 4 ] && ka=$(python3 -c "print(int(1000000 * $2))")
    # the v34 body's line (refresh tokens, then " || suite: " and suite_one's line, whose status= / so_slow= must NOT be read)
    row "$d/ctl/$i" "status=PASS kernel=$k seed=$s form=x2 set=f row=$i clean=CLEAN so_slow=CLEAN(a0/0,b0,c0,g0,dip0) so_fast=CLEAN(a0/0,b0,c0,g0,dip0) kwin_smax_ps=2000000 rule_code=$([ $s = 3 ] && echo "$6" || echo $C) code_dirty=0 v34=1 || suite: $k $s status=PASS bits=EQUIVALENT kwin=$kw"
    row "$d/arm/$i" "status=$3 kernel=$k seed=$s form=x2 set=f row=$i so_slow=$5 so_fast=CLEAN(a0/0,b0,c0,g0,dip0) kwin_smax_ps=1800000 rule_code=bbbbbbbbbbbb v34=1 arm=t2p collision_files=$4 arm_rule_code=bbbbbbbbbbbb ctl_rule_code=$C v34_task=$i || suite: $k $s status=PASS bits=EQUIVALENT so_slow=CLEAN(a0/0,b0,c0,g0,dip0) kwin=$ka"
  done; done; }
chk() {   # chk NAME WANT-REGEX [args]
  local name=$1 want=$2; shift 2; n=$((n + 1))
  out=$(python3 "$P" --arm "$T/$name/arm" --ctl "$T/$name/ctl" --ctl-rule-code $C "$@" 2>&1); rc=$?
  if echo "$out" | grep -qE "$want"; then echo "ok   $name"; else f=$((f + 1)); echo "FAIL $name (want /$want/, rc $rc):"; echo "$out" | tail -4; fi; }
CL='CLEAN(a0/0,b0,c0,g0,dip0)'
mk good 0.90 PASS 0 "$CL" $C;                 chk good 'test 1 HOLDS; test 2 HOLDS'
mk slow 1.40 PASS 0 "$CL" $C;                 chk slow "test_memory_18: n=4 geomean 0.96[0-9] .*FLAG: 1 pair"
mk slow2 2.20 PASS 0 "$CL" $C;                chk slow2 'test 2 FAILS'
mk lost 0.90 NOT-CLEAN 0 "$CL" $C;              chk lost 'test 1 FAILS'
mk coll 0.90 PASS 1 "$CL" $C;                 chk coll 'test 1 FAILS'
mk soslow 0.90 PASS 0 'NOT-CLEAN(a1/-5,b1,c0,g1,dip0)' $C; chk soslow 'test 1 FAILS'
mk code 0.90 PASS 0 "$CL" cccccccccccc;       chk code 'refused: ctl .*rule_code=cccccccccccc.*test 2 UNDECIDED|UNDECIDED'
mk dup 0.90 PASS 0 "$CL" $C; row "$T/dup/ctl/99" "status=PASS kernel=test_memory_18 seed=1 form=x2 so_slow=CLEAN(g0) so_fast=CLEAN(g0) rule_code=$C || suite: test_memory_18 1 status=PASS bits=EQUIVALENT kwin=900000"
# an older-format row (suite_one's own line, "K S key=value") pairs too
mk old 0.90 PASS 0 "$CL" $C; for rf in "$T"/old/arm/*/result.txt "$T"/old/ctl/*/result.txt; do
  python3 -c "import sys; h, _, s = open(sys.argv[1]).readline().strip().partition(' || suite: '); t = s.split(); kv = [x for x in h.split() if not x.startswith(('kernel=', 'seed='))]; open(sys.argv[1], 'w').write(' '.join(t[:2] + kv + t[2:]) + chr(10))" "$rf"; done
chk old 'test 1 HOLDS; test 2 HOLDS'
chk dup 'REFUSED: two ctl rows'
chk dup 'test 1 HOLDS; test 2 HOLDS' --rerun "$T/dup/ctl/99"
echo "ok $((n - f)) / $n"
