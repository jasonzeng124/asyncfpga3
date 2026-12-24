#!/usr/bin/env bash
# test_suite_x4.sh -- suite_x4.sh's form choice on stubs (suite_one.sh / oshare.py replaced), no route built.  Since flow
# v29 x4 is tried after every passing x2 route (no oshare gate) and ships only if it PASSES, is faster, and is rule-clean
# where the x2 route is; since flow v30 the p8 form (predicated loops at K = 8, cloud/fixtures/frontend_p8) is tried the
# same way, after x4, against the route shipping so far.  OLD=path to an older suite_x4.sh (e.g. `git show
# 9d09aba6de:research/tools/suite/suite_x4.sh`, pre-v29, run under X4_ALWAYS=1, the knob v29 adopted; or flow v29's
# 38ac83ca9f:research/tools/suite/suite_x4.sh): every case of kernel kk (x4 form only) must then give what OLD gave.
# Kernels: kk has an x4 form, kp a p8 form, kb both (no suite kernel has both today), kn neither.  Prints PASS / FAIL
# per case; exit 1 on any FAIL.
set -uo pipefail
NEW=$(cd "$(dirname "$0")" && pwd)/suite_x4.sh; OLD=${OLD:-}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p $T/research/tools/suite $T/research/tools/unroll
for k in kk kp kb kn; do mkdir -p $T/build/frontend/$k/comp; echo x2fix > $T/build/frontend/$k/comp/handshake_transformed.mlir; done
for k in kk kb; do mkdir -p $T/cloud/fixtures/frontend_u4/$k/comp; echo x4fix > $T/cloud/fixtures/frontend_u4/$k/comp/handshake_transformed.mlir; done
for k in kp kb; do mkdir -p $T/cloud/fixtures/frontend_p8/$k/comp; echo p8fix > $T/cloud/fixtures/frontend_p8/$k/comp/handshake_transformed.mlir; done
# the stub: x2 run PASS (lat L2, rule R2); the u4 run ST4 / L4 / R4, the p8 run ST8 / L8 / R8; fx= the fixture it ran on
cat > $T/research/tools/suite/suite_one.sh <<'EOF'
#!/bin/bash
K=$1; S=$2; d=$RUNS/suite/${K}_$S${SUITE_TAG:+_$SUITE_TAG}; mkdir -p $d $RUNS/auto/su_${K}_$S
[ "${SUITE_TAG:-}${ST2:-}" = DIE ] && exit 0; [ "${SUITE_TAG:-}" = u4 ] && [ "${ST4:-}" = DIE ] && exit 0; [ "${SUITE_TAG:-}" = p8 ] && [ "${ST8:-}" = DIE ] && exit 0
fx=$(cat $(dirname $0)/../../../build/frontend/$K/comp/handshake_transformed.mlir)
case ${SUITE_TAG:-} in
  u4) echo "$K $S status=$ST4 it=1 rule=${R4:-clean} rw=none(x) sdf=s4 lat_call_sum_ns=$L4 fx=$fx" > $d/result.txt;;
  p8) echo "$K $S status=$ST8 it=1 rule=${R8:-clean} rw=none(x) sdf=s8 lat_call_sum_ns=$L8 fx=$fx" > $d/result.txt;;
  "") echo "$K $S status=${ST2:-PASS} it=1 rule=${R2:-clean} rw=${RW2:-none(x)} sdf=s2 lat_call_sum_ns=$L2" > $d/result.txt
      [ "${NOCYC:-0}" = 1 ] || echo cyc > $RUNS/auto/su_${K}_$S/cyc_1.txt;;
  *) echo "$K $S status=BAD-TAG" > $d/result.txt;;
esac
EOF
echo 'import os; print("oshare=%s P=1 total=1 O=1 D=1 unknown=0" % os.environ.get("OS", "0.3"))' > $T/research/tools/unroll/oshare.py
chmod +x $T/research/tools/suite/suite_one.sh; cp "$NEW" $T/research/tools/suite/new.sh
[ -n "$OLD" ] && cp "$OLD" $T/research/tools/suite/old.sh
run() { local scr=$1 k=${KK:-kk}; shift; rm -rf $T/runs; env RUNS=$T/runs "$@" bash $T/research/tools/suite/$scr $k 1 4 4 | sed "s/^$k 1 //"; }
# a reused RUNS holding an earlier task's PASS line for the same kernel, seed and form (STALE)
run_stale() { local scr=$1 k=${KK:-kk}; shift; rm -rf $T/runs; mkdir -p $T/runs/suite/${k}_1 $T/runs/suite/${k}_1_p8 $T/runs/suite/${k}_1_u4
  for d in ${k}_1 ${k}_1_p8 ${k}_1_u4; do echo "$k 1 status=PASS it=1 rule=clean rw=none(x) sdf=stale lat_call_sum_ns=50 fx=stale" > $T/runs/suite/$d/result.txt; done
  env RUNS=$T/runs "$@" bash $T/research/tools/suite/$scr $k 1 4 4 | sed "s/^$k 1 //"; }
bad=0
chk() { if echo "$2" | grep -q -- "$3"; then echo "PASS $1"; else echo "FAIL $1: want /$3/ in: $2"; bad=1; fi; }
if [ -n "$OLD" ]; then
  for c in "OS=0.3 L2=100 L4=80 ST4=PASS" "OS=0.7 L2=100 L4=120 ST4=PASS" "OS=0.3 L2=100 L4=80 ST4=FAIL" "OS=0.3 L2=100 L4=80 ST4=PASS NOCYC=1" "OS=0.3 L2=100 L4=80 ST4=PASS R4=E" "OS=0.3 L2=100 L4=80 ST4=PASS R4=E R2=E" "OS=0.3 L2=100 L4=80 ST4=PASS ST2=FAIL" "OS=0.3 L2=100 L4=80 ST4=PASS RW2=PASS(memo@x)"; do
    o=$(run old.sh X4_ALWAYS=1 $c); n=$(run new.sh $c); [ "$o" = "$n" ] && echo "PASS same as OLD [$c]" || { echo "FAIL vs OLD [$c]: <$o> vs <$n>"; bad=1; }
  done
fi
# x4 only (kk): flow v29's cases
chk "oshare 0.3, x4 faster: x4"                        "$(run new.sh OS=0.3 L2=100 L4=80 ST4=PASS)" 'fx=x4fix form=x4 oshare=0.3 x2_lat_call_sum_ns=100'
chk "oshare 0.7, x4 slower: x2 (pre-v29: x4)"          "$(run new.sh OS=0.7 L2=100 L4=120 ST4=PASS)" 'lat_call_sum_ns=100 form=x2 .*x4=slower x4_lat_call_sum_ns=120'
chk "x4 FAIL: x2"                                      "$(run new.sh OS=0.3 L2=100 L4=80 ST4=FAIL)" 'form=x2 oshare=0.3 x4=FAIL'
chk "no cyc: x4 still tried"                           "$(run new.sh OS=0.3 L2=100 L4=80 ST4=PASS NOCYC=1)" 'form=x4 oshare=NA'
chk "x4 faster but not rule-clean, x2 clean: x2"       "$(run new.sh OS=0.3 L2=100 L4=80 ST4=PASS R4=E)" 'lat_call_sum_ns=100 form=x2 .*x4=not-clean(rule=E) x4_lat_call_sum_ns=80'
chk "x4 faster, neither clean: x4"                     "$(run new.sh OS=0.3 L2=100 L4=80 ST4=PASS R4=E R2=E)" 'form=x4 oshare=0.3 x2_lat_call_sum_ns=100'
chk "x2 FAIL: x4 not tried"                            "$(run new.sh L2=100 L4=80 ST4=PASS ST2=FAIL)" 'status=FAIL .*form=x2 oshare=- x4=not-tried(x2 status FAIL)$'
chk "fixture restored (kk)"                            "$(cat $T/build/frontend/kk/comp/handshake_transformed.mlir)" '^x2fix$'
# p8 only (kp): flow v30
chk "p8 faster: p8, on the p8 fixture"                 "$(KK=kp run new.sh L2=100 L8=80 ST8=PASS)" 'fx=p8fix form=p8 oshare=0.3 x2_lat_call_sum_ns=100 x2_sdf=s2$'
chk "p8 slower: x2"                                    "$(KK=kp run new.sh L2=100 L8=120 ST8=PASS)" 'lat_call_sum_ns=100 form=x2 oshare=0.3 p8=slower p8_lat_call_sum_ns=120 p8_sdf=s8$'
chk "p8 equal: x2 (strictly faster only)"              "$(KK=kp run new.sh L2=100 L8=100 ST8=PASS)" 'form=x2 oshare=0.3 p8=slower'
chk "p8 BUILD-FAILED: x2"                              "$(KK=kp run new.sh L2=100 L8=80 ST8=BUILD-FAILED)" 'lat_call_sum_ns=100 form=x2 oshare=0.3 p8=BUILD-FAILED$'
chk "p8 faster, not clean, x2 clean: x2"               "$(KK=kp run new.sh L2=100 L8=80 ST8=PASS R8=E)" 'form=x2 oshare=0.3 p8=not-clean(rule=E) p8_lat_call_sum_ns=80'
chk "x2 rw not none: p8 not tried"                     "$(KK=kp run new.sh L2=100 L8=80 ST8=PASS 'RW2=PASS(memo@x)')" 'form=x2 oshare=- p8=not-tried(rw=PASS(memo@x))$'
chk "fixture restored (kp)"                            "$(cat $T/build/frontend/kp/comp/handshake_transformed.mlir)" '^x2fix$'
# both forms (kb)
chk "both, p8 fastest: p8, x4 noted slower"            "$(KK=kb run new.sh L2=100 L4=90 ST4=PASS L8=80 ST8=PASS)" 'fx=p8fix form=p8 oshare=0.3 x2_lat_call_sum_ns=100 x2_sdf=s2 x4=slower x4_lat_call_sum_ns=90 x4_sdf=s4$'
chk "both, x4 fastest: x4, p8 noted slower"            "$(KK=kb run new.sh L2=100 L4=80 ST4=PASS L8=90 ST8=PASS)" 'fx=x4fix form=x4 oshare=0.3 x2_lat_call_sum_ns=100 x2_sdf=s2 p8=slower p8_lat_call_sum_ns=90 p8_sdf=s8$'
chk "both, p8 beats x2 but not x4: x4"                 "$(KK=kb run new.sh L2=100 L4=70 ST4=PASS L8=90 ST8=PASS)" 'form=x4 .* p8=slower p8_lat_call_sum_ns=90'
chk "both, x4 FAIL, p8 faster: p8"                     "$(KK=kb run new.sh L2=100 L4=70 ST4=FAIL L8=90 ST8=PASS)" 'fx=p8fix form=p8 oshare=0.3 x2_lat_call_sum_ns=100 x2_sdf=s2 x4=FAIL$'
chk "both slower: x2, both noted"                      "$(KK=kb run new.sh L2=100 L4=110 ST4=PASS L8=120 ST8=PASS)" 'lat_call_sum_ns=100 form=x2 oshare=0.3 x4=slower x4_lat_call_sum_ns=110 x4_sdf=s4 p8=slower p8_lat_call_sum_ns=120 p8_sdf=s8$'
chk "x2 FAIL: neither tried"                           "$(KK=kb run new.sh L2=100 ST2=FAIL)" 'form=x2 oshare=- x4=not-tried(x2 status FAIL) p8=not-tried(x2 status FAIL)$'
chk "fixture restored (kb)"                            "$(cat $T/build/frontend/kb/comp/handshake_transformed.mlir)" '^x2fix$'
# neither (kn)
chk "no other form: x2"                                "$(KK=kn run new.sh L2=100)" 'lat_call_sum_ns=100 form=x2 oshare=-$'
# stale result lines (audit T266 Q3): a form whose run dies must not ship an earlier task's line
chk "p8 run dies, stale p8 PASS line: x2"              "$(KK=kp run_stale new.sh L2=100 ST8=DIE)" 'lat_call_sum_ns=100 form=x2 oshare=0.3 p8=$'
chk "x4 run dies, stale x4 PASS line: x2"              "$(run_stale new.sh L2=100 ST4=DIE)" 'lat_call_sum_ns=100 form=x2 oshare=0.3 x4=$'
chk "x2 run dies, stale x2 PASS line: no PASS"         "$(KK=kn run_stale new.sh ST2=DIE)" '^ *form=x2 oshare=-$'
# refusals
chk "SUITE_TAG set: refused"                           "$(run new.sh SUITE_TAG=u4 L2=100)" 'status=BAD-ENV (suite_x4.sh sets SUITE_TAG itself)'
chk "X4_ALWAYS=0: refused"                             "$(run new.sh X4_ALWAYS=0 L2=100)" 'status=BAD-ENV (X4_ALWAYS=0'
exit $bad
