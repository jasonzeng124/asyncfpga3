#!/usr/bin/env bash
# test_suite_x4_always.sh -- suite_x4.sh's form choice on stubs (suite_one.sh / oshare.py replaced), no route built.
# Unset X4_ALWAYS: the choice must be what it was before the knob (OLD=path to that suite_x4.sh, default: git HEAD~ of it
# is not assumed -- pass OLD to compare; without OLD only the knob's cases run).  X4_ALWAYS=1: x4 tried with no oshare
# gate, shipped only if it PASSES and is faster.  Prints PASS / FAIL per case; exit 1 on any FAIL.
set -uo pipefail
NEW=$(cd "$(dirname "$0")" && pwd)/suite_x4.sh; OLD=${OLD:-}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p $T/research/tools/suite $T/research/tools/unroll $T/cloud/fixtures/frontend_u4/kk/comp $T/build/frontend/kk/comp
echo x4fix > $T/cloud/fixtures/frontend_u4/kk/comp/handshake_transformed.mlir
echo x2fix > $T/build/frontend/kk/comp/handshake_transformed.mlir
cat > $T/research/tools/suite/suite_one.sh <<'EOF'
#!/bin/bash
K=$1; S=$2; d=$RUNS/suite/${K}_$S${SUITE_TAG:+_$SUITE_TAG}; mkdir -p $d $RUNS/auto/su_${K}_$S
if [ -n "${SUITE_TAG:-}" ]; then echo "$K $S status=$ST4 it=1 rule=${R4:-clean} rw=none(x) sdf=s4 lat_call_sum_ns=$L4 fx=$(cat $(dirname $0)/../../../build/frontend/$K/comp/handshake_transformed.mlir)" > $d/result.txt
else echo "$K $S status=PASS it=1 rule=${R2:-clean} rw=none(x) sdf=s2 lat_call_sum_ns=$L2" > $d/result.txt; [ "${NOCYC:-0}" = 1 ] || echo cyc > $RUNS/auto/su_${K}_$S/cyc_1.txt; fi
EOF
echo 'import os; print("oshare=%s P=1 total=1 O=1 D=1 unknown=0" % os.environ["OS"])' > $T/research/tools/unroll/oshare.py
chmod +x $T/research/tools/suite/suite_one.sh; cp "$NEW" $T/research/tools/suite/new.sh
[ -n "$OLD" ] && cp "$OLD" $T/research/tools/suite/old.sh
run() { local scr=$1; shift; rm -rf $T/runs; env RUNS=$T/runs "$@" bash $T/research/tools/suite/$scr kk 1 4 4 | sed 's/^kk 1 //'; }
bad=0
chk() { if echo "$2" | grep -q -- "$3"; then echo "PASS $1"; else echo "FAIL $1: want /$3/ in: $2"; bad=1; fi; }
if [ -n "$OLD" ]; then
  for c in "OS=0.3 L2=100 L4=80 ST4=PASS" "OS=0.7 L2=100 L4=80 ST4=PASS" "OS=0.7 L2=100 L4=120 ST4=PASS" "OS=0.3 L2=100 L4=80 ST4=PASS NOCYC=1"; do
    o=$(run old.sh $c); n=$(run new.sh $c); [ "$o" = "$n" ] && echo "PASS unset same as OLD [$c]" || { echo "FAIL unset [$c]: <$o> vs <$n>"; bad=1; }
  done
fi
chk "unset, oshare 0.3: x2"                      "$(run new.sh OS=0.3 L2=100 L4=80 ST4=PASS)" 'form=x2 oshare=0.3$'
chk "unset, oshare 0.7, x4 slower: x4 (as ever)" "$(run new.sh OS=0.7 L2=100 L4=120 ST4=PASS)" 'lat_call_sum_ns=120 .*form=x4'
chk "always, oshare 0.3, x4 faster: x4"          "$(run new.sh X4_ALWAYS=1 OS=0.3 L2=100 L4=80 ST4=PASS)" 'fx=x4fix form=x4 oshare=0.3 x2_lat_call_sum_ns=100'
chk "always, x4 slower: x2"                      "$(run new.sh X4_ALWAYS=1 OS=0.7 L2=100 L4=120 ST4=PASS)" 'lat_call_sum_ns=100 form=x2 .*x4=slower x4_lat_call_sum_ns=120'
chk "always, x4 FAIL: x2"                        "$(run new.sh X4_ALWAYS=1 OS=0.3 L2=100 L4=80 ST4=FAIL)" 'form=x2 oshare=0.3 x4=FAIL'
chk "always, no cyc: x4 still tried"             "$(run new.sh X4_ALWAYS=1 OS=0.3 L2=100 L4=80 ST4=PASS NOCYC=1)" 'form=x4 oshare=NA'
chk "always, x4 faster but not rule-clean, x2 clean: x2" "$(run new.sh X4_ALWAYS=1 OS=0.3 L2=100 L4=80 ST4=PASS R4=E)" 'lat_call_sum_ns=100 form=x2 .*x4=not-clean(rule=E) x4_lat_call_sum_ns=80'
chk "always, x4 faster, neither clean: x4"       "$(run new.sh X4_ALWAYS=1 OS=0.3 L2=100 L4=80 ST4=PASS R4=E R2=E)" 'form=x4 oshare=0.3 x2_lat_call_sum_ns=100'
chk "fixture restored"                           "$(cat $T/build/frontend/kk/comp/handshake_transformed.mlir)" '^x2fix$'
exit $bad
