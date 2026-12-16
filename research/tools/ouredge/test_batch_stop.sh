#!/bin/bash
# test_batch_stop.sh [EDGE_TASK.sh] -- edge_task.sh's batch(): the rungs of one META 0 batch run at once; once a rung
# fails, the rungs BELOW it are stopped (their verdicts cannot move EDGE / FIRST_FAIL) and the rungs ABOVE it are
# waited for (2026-12-14: fold64 s1's d6 simulated 1 h 50 to TEND after d5 had failed; the farm task timed out).
# batch(), pass(), killtree() and log() are cut out of the script and run against a stub judge (sleep, then a verdict):
#   case 1: r0 PASS at 3 s, r1 FAIL at 1 s, r2 stalls (300 s), r3 PASS at 1 s -> back in < 30 s, r0's verdict PASS
#           (waited for), r2 STOPPED, first failure in order r1
#   case 2: r0 FAIL at 4 s (slower), r1 FAIL at 1 s, r2 stalls -> r0 waited for and the first failure in order is r0
#   case 3: no failure: r0..r2 PASS at 1-3 s -> all three PASS (nothing stopped)
#   control: the old step (judge all, then wait) on case 1's stub must NOT return within 30 s -- the stall is real
# PASS on the fixed script; FAIL on edge_task.sh before it (no batch()).
S=${1:-$(dirname "$0")/edge_task.sh}; W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
{ sed -n '/^log() {/p' "$S"; sed -n '/^pass() {/p;/^killtree() {/p' "$S"; sed -n '/^batch() {/,/^}/p' "$S"; } > "$W/fn.sh"
grep -q '^batch() {' "$W/fn.sh" || { echo "FAIL: no batch() in $S"; exit 1; }
cat > "$W/stub.sh" <<'STUB'
judge() {   # stub: STUB_<rung>="SECONDS VERDICT..."
  local r=$1 v; v=$(eval echo "\$STUB_$r"); mkdir -p "$O/g/${r}_m$2"
  sleep "${v%% *}"; echo "${v#* }" > "$O/g/${r}_m$2/verdict.txt"
}
STUB
first_fail() { local r; for r in "$@"; do head -1 "$W/O/g/${r}_m0/verdict.txt" 2>/dev/null | grep -q '^PASS ' || { echo "$r"; return; }; done; echo none; }
run() {   # run MODE RUNG... (STUB_* exported by the caller) -> seconds taken
  rm -rf "$W/O"; mkdir -p "$W/O"; local t0=$SECONDS
  ( O=$W/O OE_BATCH_POLL=1; source "$W/stub.sh"; source "$W/fn.sh"
    if [ "$1" = new ]; then shift; batch 1000 "$@"; else shift; for r in "$@"; do judge "$r" 0 1000 & done; wait; fi
  ) >/dev/null 2>&1
  echo $((SECONDS - t0))
}
v() { head -1 "$W/O/g/${1}_m0/verdict.txt" 2>/dev/null; }
ok=1
export STUB_r0="3 PASS 1/1" STUB_r1="1 FAIL 0/1" STUB_r2="300 PASS 1/1" STUB_r3="1 PASS 1/1"
t=$(timeout 60 bash -c "$(declare -f run); W=$W; run new r0 r1 r2 r3"); f=$(first_fail r0 r1 r2 r3)
if [ -n "$t" ] && [ "$t" -lt 30 ] && [ "$(v r0)" = "PASS 1/1" ] && [[ "$(v r2)" == STOPPED* ]] && [ "$f" = r1 ]; then
  echo "case 1 ok: ${t}s, r0 $(v r0), r2 '$(v r2)', first failure $f"
else echo "case 1 FAIL: t='$t' r0='$(v r0)' r2='$(v r2)' first failure $f"; ok=0; fi
export STUB_r0="4 FAIL 0/1" STUB_r1="1 FAIL 0/1" STUB_r2="300 PASS 1/1"
t=$(timeout 60 bash -c "$(declare -f run); W=$W; run new r0 r1 r2"); f=$(first_fail r0 r1 r2)
if [ -n "$t" ] && [ "$t" -lt 30 ] && [ "$(v r0)" = "FAIL 0/1" ] && [ "$f" = r0 ]; then
  echo "case 2 ok: ${t}s, r0 waited for ($(v r0)), first failure $f"
else echo "case 2 FAIL: t='$t' r0='$(v r0)' first failure $f"; ok=0; fi
export STUB_r0="3 PASS 1/1" STUB_r1="1 PASS 1/1" STUB_r2="2 PASS 1/1"
t=$(timeout 60 bash -c "$(declare -f run); W=$W; run new r0 r1 r2"); f=$(first_fail r0 r1 r2)
if [ -n "$t" ] && [ "$(v r0)$(v r1)$(v r2)" = "PASS 1/1PASS 1/1PASS 1/1" ] && [ "$f" = none ]; then
  echo "case 3 ok: ${t}s, all PASS, nothing stopped"
else echo "case 3 FAIL: t='$t' r0='$(v r0)' r1='$(v r1)' r2='$(v r2)'"; ok=0; fi
export STUB_r0="3 PASS 1/1" STUB_r1="1 FAIL 0/1" STUB_r2="300 PASS 1/1" STUB_r3="1 PASS 1/1"
t=$(timeout 30 bash -c "$(declare -f run); W=$W; run old r0 r1 r2 r3")
if [ -z "$t" ]; then echo "control ok: the old step had not returned after 30 s (the stalled rung held it)"
else echo "control FAIL: the old step returned in ${t}s -- the stub does not stall"; ok=0; fi
pkill -P $$ 2>/dev/null
[ $ok = 1 ] && echo PASS || { echo FAIL; exit 1; }
