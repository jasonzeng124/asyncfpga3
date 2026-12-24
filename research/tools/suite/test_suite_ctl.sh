#!/usr/bin/env bash
# test_suite_ctl.sh -- suite_one.sh's verdict (PROGRAM 4.3, owner 2026-12-22 23:16 item 4) on stubs: no route is built
# or simulated. A copy of the tree made of symlinks, with research/tools/eventgraph/bench_gate.sh, research/tools/ctl/
# route_ctl.sh and research/tools/verdict/signoff_verdict.sh replaced by stubs; suite_one.sh (this tree's) runs with
# SUITE_SKIP_AUTO=1 on a fake loop result (CLEAN it=1, EQUIVALENT, ffmux-clean; a routed JSON with one delay-chain cell,
# a prjxray SDF with one LUT arc 45:100:124 and one wire 10:20:30); compile, oracle, corner_tri.py and band_inst_list.py
# are the real ones (collatz: bdc, kernel_oracle.sh).
# The static check at both corners decides, the two sign-off vertices are a diagnostic that blocks when it FAILs:
#   h  sign-off CLEAN at both corners, both vertices PASS -> status=PASS, draws=2/2, so_slow= / so_fast= in the line;
#      bench_gate.sh called twice, both COL env, GLS_SDF_FIELD=band on the SLOW corner SDF (the LUT arc 100:100:124):
#      v1 rest band 1 / chains 0, v2 rest 0 / chains 1; never a draw:K
#   i  so_slow NOT-CLEAN                -> status=NOT-CLEAN, route_ctl.sh not called
#   j  so_fast NO-CHECK                 -> status=NOT-CLEAN
#   k  signoff_verdict.sh prints nothing -> status=NOT-CLEAN, so_slow=NO-CHECK(signoff_verdict.sh_printed_no_line)
#   l  sign-off CLEAN, v2 FAILs         -> status=FAIL, draws=1/2, route_ctl.sh not called
#   m  latency from the two vertex runs (BENCHRES latmin 10 and 20 host cycles: median 15 x 12 ns = lat_call_sum_ns=180)
# and the controls (research/tools/ctl/route_ctl.sh), on a PASS only:
#   a  controls ok                      -> status=PASS, "ctl_fail=ok ctl_flip=ok", route_ctl.sh called once, at v1's point
#                                          (COL env, GLS_SDF_BAND=1, v1's chain list, the SLOW corner SDF), the controls'
#                                          runs in the sim stamp
#   b  ctl_fail BAD                     -> status=CONTROL-FAILED, the BAD field in the line
#   c  ctl_flip BAD                     -> status=CONTROL-FAILED
#   d  route_ctl prints nothing         -> status=CONTROL-FAILED, ctl_fail=BAD(tool:...)
#   g  loop NOT CLEAN, all else PASS    -> status=NOT-CLEAN, route_ctl.sh not called
# Prints PASS / FAIL per case; exit 1 on any FAIL. SUITE_ONE=FILE: test another suite_one.sh (HEAD's must FAIL).
# NEG: a copy of this tree's suite_one.sh whose verdict ignores the sign-off line (made here) must FAIL i, j and k.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
SO=${SUITE_ONE:-$R/research/tools/suite/suite_one.sh}
T=$(mktemp -d "${TMPDIR:-/tmp}/tsc.XXXXXX"); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/research/tools"
for f in "$R"/* "$R"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$T/$b"; done
for f in "$R"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$T/research/$b"; done
for f in "$R"/research/tools/*; do b=$(basename "$f"); case $b in eventgraph|corner|ctl|suite|verdict) mkdir -p "$T/research/tools/$b"
  for g in "$f"/*; do ln -s "$g" "$T/research/tools/$b/$(basename "$g")"; done;; *) ln -s "$f" "$T/research/tools/$b";; esac; done
mkdir -p "$T/research/tools/ctl" "$T/research/tools/verdict"
rm -f "$T"/research/tools/eventgraph/bench_gate.sh "$T"/research/tools/ctl/route_ctl.sh "$T"/research/tools/suite/suite_one.sh \
  "$T"/research/tools/verdict/signoff_verdict.sh
cp "$SO" "$T/research/tools/suite/suite_one.sh"
# the gate stub: PASS unless STUB_FAILV names the vertex (v1: GLS_SDF_BAND=1, v2: 0); logs its call; a BENCHRES line
cat > "$T/research/tools/eventgraph/bench_gate.sh" <<'EOF'
#!/bin/bash
W=$3; C=$6; mkdir -p "$W"
v=v?; [ "${GLS_SDF_BAND:-}" = 1 ] && v=v1; [ "${GLS_SDF_BAND:-}" = 0 ] && v=v2
cb=$(grep -v '^#' "${GLS_SDF_BAND_INST#@}" 2>/dev/null | awk '{print $2}' | sort -u | paste -sd,)
echo "$C $v field=${GLS_SDF_FIELD:-} band=${GLS_SDF_BAND:-} chains=$cb lut=$(grep -m1 IOPATH "$W/xray.sdf" 2>/dev/null | grep -o '([0-9:]*)' | head -1)" >> "$STUB_GATES"
mkdir -p "$W/env"; lat=10; [ "$v" = v2 ] && lat=20
echo "BENCHRES batch=0 n=17 completed=17 latmin=$lat latmax=$lat" > "$W/env/run.log"
echo "sim=stub@gate shadow=-" > "$W/env.simstamp.txt"
if [ "$v" = "${STUB_FAILV:-x}" ]; then echo "FAIL 3/17 cycles 50 VERDICT: EQUIVALENT "; else echo "PASS 17/17 cycles 100 VERDICT: EQUIVALENT "; fi
EOF
cat > "$T/research/tools/ctl/route_ctl.sh" <<'EOF'
#!/bin/bash
mkdir -p "$3"; echo "$* band=${GLS_SDF_BAND:-} inst=${GLS_SDF_BAND_INST:-}" >> "$STUB_CALLS"; echo "stub ctl.txt" > "$3/ctl.txt"
printf 'ctl_fail\tsim=stub@ctl shadow=-\nctl_flip\tsim=stub@ctl shadow=-\n' > "$3/ctl_stamps.tsv"
[ "${STUB_CTL-x}" = "" ] || echo "${STUB_CTL:-ctl_fail=ok ctl_flip=ok}"
EOF
cat > "$T/research/tools/verdict/signoff_verdict.sh" <<'EOF'
#!/bin/bash
echo "$*" >> "$STUB_SOCALLS"; mkdir -p "$3"
[ "${STUB_SO-x}" = "" ] || echo "${STUB_SO:-so_slow=CLEAN(a0/12,b0,c0) so_fast=CLEAN(a0/7,b0,c0)}"
EOF
chmod +x "$T"/research/tools/eventgraph/bench_gate.sh "$T"/research/tools/ctl/route_ctl.sh "$T"/research/tools/suite/suite_one.sh \
  "$T"/research/tools/verdict/signoff_verdict.sh
run() {   # run [ENV=V ...]: one suite_one.sh collatz 1 on a fresh fake loop; prints the result line
  local RU=$T/runs N=su_collatz_1
  rm -rf "$RU"; mkdir -p "$RU/auto/$N" "$RU/hw/${N}_1" "$RU/r/${N}_1"
  echo "${STUB_AR:-CLEAN it=1}" > "$RU/auto/$N/result.txt"
  echo "${N}_1 abcdef12 P=12345 bits EQUIVALENT ffmux-clean" > "$RU/auto/$N/it_1.txt"
  echo '{"modules": {"top": {"cells": {"bridge_i.udut.uadd.chain.g[0].u": {"type": "SLICE_LUTX", "attributes": {"NEXTPNR_BEL": "SLICE_X1Y1/A6LUT"}}}}}}' \
    > "$RU/hw/${N}_1/collatz_bench_gen_routed.json"
  printf '(DELAYFILE\n  (CELL (CELLTYPE "SLICE_LUTX") (INSTANCE SLICE_X1Y1/A6LUT)\n    (DELAY (ABSOLUTE\n        (IOPATH A1 O6 (45:100:124) (45:100:124))\n    ))\n  )\n  (CELL (CELLTYPE "top") (INSTANCE )\n    (DELAY (ABSOLUTE\n        (INTERCONNECT a/O b/A1 (10:20:30) (10:20:30))\n    ))\n  )\n)\n' \
    > "$RU/r/${N}_1/xray.sdf"
  : > "$T/calls.txt"; : > "$T/gates.txt"; : > "$T/socalls.txt"
  env RUNS=$RU SUITE_SKIP_AUTO=1 STUB_CALLS=$T/calls.txt STUB_GATES=$T/gates.txt STUB_SOCALLS=$T/socalls.txt "$@" \
    bash "$T/research/tools/suite/suite_one.sh" collatz 1 2 1 2>/dev/null | tail -1
}
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
cases() {
L=$(run); C=$(cat "$T/calls.txt"); G=$(cat "$T/gates.txt")
chk "h: sign-off CLEAN + vertices PASS -> PASS, draws=2/2, so_ fields" \
  '[[ $L == *" status=PASS draws=2/2 "* && $L == *" so_slow=CLEAN(a0/12,b0,c0) so_fast=CLEAN(a0/7,b0,c0) "* ]]' "$L"
chk "h: the gate ran twice, at the two SLOW vertices, never at a draw" \
  '[ "$G" = "$(printf "env v1 field=band band=1 chains=0 lut=(100:100:124)\nenv v2 field=band band=0 chains=1 lut=(100:100:124)")" ] || [ "$G" = "$(printf "env v2 field=band band=0 chains=1 lut=(100:100:124)\nenv v1 field=band band=1 chains=0 lut=(100:100:124)")" ]' "gates: $G"
chk "h: the sign-off ran once, on the route's JSON and SDF" '[ "$(grep -c . "$T/socalls.txt")" = 1 ] && grep -q "collatz_bench_gen_routed.json .*/xray.sdf " "$T/socalls.txt"' "$(cat "$T/socalls.txt")"
chk "a: controls ok -> PASS with ctl_fail=ok ctl_flip=ok" '[[ $L == *" status=PASS "* && $L == *" ctl_fail=ok ctl_flip=ok "* ]]' "$L"
chk "a: route_ctl.sh called once, at v1's point, with the route's four-corner xray.sdf for the static check at all1" \
  '[ "$(grep -c . <<< "$C")" = 1 ] && [[ $C == *" env "*"/slow.sdf "*"/xray.sdf band=1 inst=@"*"/v1/chains.band" ]]' "calls: $C"
chk "a: the controls' runs in the stamp" '[[ $L == *"sim=stub@ctl:2;stub@gate:2 "* || $L == *"sim=stub@gate:2;stub@ctl:2 "* ]]' "$L"
L=$(run STUB_SO="so_slow=NOT-CLEAN(a5/-337,b4,c0) so_fast=CLEAN(a0/7,b0,c0)"); C=$(cat "$T/calls.txt")
chk "i: so_slow NOT-CLEAN -> NOT-CLEAN, no control" '[[ $L == *" status=NOT-CLEAN "* && $L == *"so_slow=NOT-CLEAN(a5/-337,b4,c0)"* ]] && [ -z "$C" ]' "$L / calls: $C"
L=$(run STUB_SO="so_slow=CLEAN(a0/12,b0,c0) so_fast=NO-CHECK(signoff_audit_exit_1:no_FAST_MAX)")
chk "j: so_fast NO-CHECK -> NOT-CLEAN" '[[ $L == *" status=NOT-CLEAN "* && $L == *"so_fast=NO-CHECK("* ]]' "$L"
L=$(run STUB_SO="")
chk "k: no sign-off line -> NOT-CLEAN, NO-CHECK" '[[ $L == *" status=NOT-CLEAN "* && $L == *"so_slow=NO-CHECK(signoff_verdict.sh_printed_no_line)"* ]]' "$L"
L=$(run STUB_FAILV=v2); C=$(cat "$T/calls.txt")
chk "l: v2 FAILs -> FAIL, draws=1/2, no control" '[[ $L == *" status=FAIL draws=1/2 "* ]] && [ -z "$C" ]' "$L / calls: $C"
L=$(run)
chk "m: latency from the two vertex runs (lat_call_sum_ns=180)" '[[ $L == *" lat_call_med_ns=180 lat_call_sum_ns=180 nvec=1"* ]]' "$L"
L=$(run STUB_CTL="ctl_fail=BAD(PASS_at_all1:PASS_17/17) ctl_flip=ok")
chk "b: ctl_fail BAD -> CONTROL-FAILED" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_fail=BAD(PASS_at_all1:PASS_17/17)"* ]]' "$L"
L=$(run STUB_CTL="ctl_fail=ok ctl_flip=BAD(flip_at_call_3_failed_at_batch_1_with_1_passing)")
chk "c: ctl_flip BAD -> CONTROL-FAILED" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_flip=BAD(flip_at_call_3"* ]]' "$L"
L=$(run STUB_CTL="")
chk "d: no control line -> CONTROL-FAILED, BAD(tool:..)" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_fail=BAD(tool:"* ]]' "$L"
L=$(STUB_AR="NOT CLEAN after 1 iteration(s)" run); C=$(cat "$T/calls.txt")
chk "g: NOT CLEAN -> NOT-CLEAN, no control run" '[[ $L == *" status=NOT-CLEAN "* ]] && [ -z "$C" ]' "$L / calls: $C"
}
cases
if [ -z "${SUITE_ONE:-}" ]; then   # NEG: the sign-off line ignored
  echo "NEG (suite_one.sh whose verdict ignores so_slow / so_fast):"
  mb=$bad; bad=0
  sed 's/^case \$SO in "so_slow=CLEAN("\*") so_fast=CLEAN("\*")") ;; \*) st=NOT-CLEAN;; esac$/: # NEG: the sign-off ignored/' "$SO" \
    > "$T/research/tools/suite/suite_one.sh"
  grep -q '^: # NEG: the sign-off ignored' "$T/research/tools/suite/suite_one.sh" || { echo "FAIL NEG: the patch did not apply"; exit 1; }
  out=$(cases); echo "$out" | sed 's/^/  /'
  nf=$(echo "$out" | grep -cE '^FAIL (i|j|k):')
  if [ "$nf" = 3 ]; then echo "NEG PASS: i, j, k fail"; else echo "NEG FAIL: $nf of i, j, k failed"; mb=1; fi
  bad=$mb
fi
exit $bad
