#!/usr/bin/env bash
# test_suite_ctl.sh -- suite_one.sh's use of research/tools/ctl/route_ctl.sh (PROGRAM 4.3, owner 2026-12-22 23:16 item 4) on
# stubs: no route is built or simulated. A copy of the tree made of symlinks, with bench_gate.sh / bench_gate_m50.sh and
# route_ctl.sh replaced by stubs; suite_one.sh (this tree's) runs with SUITE_SKIP_AUTO=1 on a fake loop result (CLEAN it=1,
# EQUIVALENT, ffmux-clean); compile and oracle are the real ones (collatz: bdc, kernel_oracle.sh).
#   a  draws PASS, controls ok       -> status=PASS, "ctl_fail=ok ctl_flip=ok" in the line, route_ctl.sh called once, at
#                                       the FIRST draw's point (draw:10101 for seed 1), the controls' runs in the sim stamp
#   b  draws PASS, ctl_fail BAD      -> status=CONTROL-FAILED, the BAD field in the line
#   c  draws PASS, ctl_flip BAD      -> status=CONTROL-FAILED
#   d  draws PASS, route_ctl prints nothing -> status=CONTROL-FAILED, ctl_fail=BAD(tool:...)
#   e  a draw FAILS                  -> status=FAIL, ctl_fail=- ctl_flip=-, route_ctl.sh NOT called
#   f  DRAW_MODEL=m50                -> route_ctl.sh called at m50:10101
#   g  loop NOT CLEAN, draws PASS    -> status=NOT-CLEAN, route_ctl.sh not called
# Prints PASS / FAIL per case; exit 1 on any FAIL. SUITE_ONE=FILE: test another suite_one.sh (e.g. HEAD's: must FAIL).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
SO=${SUITE_ONE:-$R/research/tools/suite/suite_one.sh}
T=$(mktemp -d "${TMPDIR:-/tmp}/tsc.XXXXXX"); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/research/tools"
for f in "$R"/* "$R"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$T/$b"; done
for f in "$R"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$T/research/$b"; done
for f in "$R"/research/tools/*; do b=$(basename "$f"); case $b in eventgraph|corner|ctl|suite) mkdir -p "$T/research/tools/$b"
  for g in "$f"/*; do ln -s "$g" "$T/research/tools/$b/$(basename "$g")"; done;; *) ln -s "$f" "$T/research/tools/$b";; esac; done
mkdir -p "$T/research/tools/ctl"
rm -f "$T"/research/tools/eventgraph/bench_gate.sh "$T"/research/tools/corner/bench_gate_m50.sh "$T"/research/tools/ctl/route_ctl.sh "$T"/research/tools/suite/suite_one.sh
cp "$SO" "$T/research/tools/suite/suite_one.sh"
# the gate stub: verdict STUB_V for every draw (STUB_V1 for the first one if set); writes draw_K.txt and the stamp
cat > "$T/research/tools/eventgraph/bench_gate.sh" <<'EOF'
#!/bin/bash
W=$3; K=${6#draw:}; mkdir -p "$W"; echo "draw $K chains 0.25 rest 0.25 carry/f7f8/ff 0.5 region 0.02 wire 0.126 seed $K" > "$W/draw_$K.txt"
echo "sim=stub@gate shadow=-" > "$W/draw_$K.simstamp.txt"
v=${STUB_V:-PASS 17/17 cycles 100 VERDICT: EQUIVALENT }; [ "$K" = "${STUB_FAILK:-x}" ] && v="FAIL 3/17 cycles 50 VERDICT: EQUIVALENT "
echo "$v"
EOF
cat > "$T/research/tools/corner/bench_gate_m50.sh" <<'EOF'
#!/bin/bash
W=$3; K=$6; mkdir -p "$W/env"; echo "draw $K chains 0.25 rest 0.25 carry/f7f8/ff 0.5 region 0.02 wire 0.126 seed $K model m50 x" > "$W/draw_$K.txt"
echo "sim=stub@m50 shadow=-" > "$W/env.simstamp.txt"; echo "${STUB_V:-PASS 17/17 cycles 100 VERDICT: EQUIVALENT }"
EOF
cat > "$T/research/tools/ctl/route_ctl.sh" <<'EOF'
#!/bin/bash
mkdir -p "$3"; echo "$*" >> "$STUB_CALLS"; echo "stub ctl.txt" > "$3/ctl.txt"
printf 'ctl_fail\tsim=stub@ctl shadow=-\nctl_flip\tsim=stub@ctl shadow=-\n' > "$3/ctl_stamps.tsv"
[ "${STUB_CTL-x}" = "" ] || echo "${STUB_CTL:-ctl_fail=ok ctl_flip=ok}"
EOF
chmod +x "$T"/research/tools/eventgraph/bench_gate.sh "$T"/research/tools/corner/bench_gate_m50.sh "$T"/research/tools/ctl/route_ctl.sh "$T"/research/tools/suite/suite_one.sh
run() {   # run [ENV=V ...]: one suite_one.sh collatz 1 on a fresh fake loop; prints the result line
  local RU=$T/runs N=su_collatz_1
  rm -rf "$RU"; mkdir -p "$RU/auto/$N" "$RU/hw/${N}_1" "$RU/r/${N}_1"
  echo "${STUB_AR:-CLEAN it=1}" > "$RU/auto/$N/result.txt"
  echo "${N}_1 abcdef12 P=12345 bits EQUIVALENT ffmux-clean" > "$RU/auto/$N/it_1.txt"
  echo '{"modules": {}}' > "$RU/hw/${N}_1/collatz_bench_gen_routed.json"
  : > "$T/calls.txt"
  env RUNS=$RU SUITE_SKIP_AUTO=1 STUB_CALLS=$T/calls.txt "$@" bash "$T/research/tools/suite/suite_one.sh" collatz 1 2 1 2>/dev/null | tail -1
}
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
L=$(run); C=$(cat "$T/calls.txt")
chk "a: status=PASS with ctl_fail=ok ctl_flip=ok" '[[ $L == *" status=PASS "* && $L == *" ctl_fail=ok ctl_flip=ok "* ]]' "$L"
chk "a: route_ctl.sh called once, at draw:10101" '[ "$(grep -c . <<< "$C")" = 1 ] && [[ $C == *" draw:10101 "* ]]' "calls: $C"
chk "a: the controls' runs in the stamp" '[[ $L == *"sim=stub@gate:2;stub@ctl:2 "* ]]' "$L"
L=$(run STUB_CTL="ctl_fail=BAD(PASS_at_all1:PASS_17/17) ctl_flip=ok")
chk "b: ctl_fail BAD -> CONTROL-FAILED" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_fail=BAD(PASS_at_all1:PASS_17/17)"* ]]' "$L"
L=$(run STUB_CTL="ctl_fail=ok ctl_flip=BAD(flip_at_call_3_failed_at_batch_1_with_1_passing)")
chk "c: ctl_flip BAD -> CONTROL-FAILED" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_flip=BAD(flip_at_call_3"* ]]' "$L"
L=$(run STUB_CTL="")
chk "d: no control line -> CONTROL-FAILED, BAD(tool:..)" '[[ $L == *" status=CONTROL-FAILED "* && $L == *"ctl_fail=BAD(tool:"* ]]' "$L"
L=$(run STUB_FAILK=10102); C=$(cat "$T/calls.txt")
chk "e: a draw FAILs -> FAIL, no control run" '[[ $L == *" status=FAIL "* && $L == *" ctl_fail=- ctl_flip=- "* ]] && [ -z "$C" ]' "$L / calls: $C"
L=$(run DRAW_MODEL=m50); C=$(cat "$T/calls.txt")
chk "f: DRAW_MODEL=m50 -> controls at m50:10101" '[[ $L == *" status=PASS "* ]] && [[ $C == *" m50:10101 "* ]]' "$L / calls: $C"
L=$(STUB_AR="NOT CLEAN after 1 iteration(s)" run); C=$(cat "$T/calls.txt")
chk "g: NOT CLEAN -> NOT-CLEAN, no control run" '[[ $L == *" status=NOT-CLEAN "* ]] && [ -z "$C" ]' "$L / calls: $C"
exit $bad
