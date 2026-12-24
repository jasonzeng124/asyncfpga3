#!/bin/bash
# test_judge_retry.sh [EDGE_TASK.sh] -- edge_task.sh's judge() re-judges a rung whose verdict is EMPTY (a judge failure:
# 2026-12-14, a prjxray-db lock timeout in xray left two local rungs with no verdict, read as fails).  judge() and log()
# are cut out of the script and run against a stub margin_gate.sh:
#   case 1: the stub prints nothing on its first call, a PASS line on its second -> the verdict must be the PASS line
#   case 2 (control): the stub never prints -> the verdict stays empty after 3 tries (the rung fails, as before)
# PASS on the fixed script; FAIL on edge_task.sh before the fix (case 1 is left empty).
S=${1:-$(dirname "$0")/edge_task.sh}; W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
mkdir -p "$W/R/research/tools/margin" "$W/O/h/r1"; echo md5 > "$W/O/h/r1/md5.txt"
cat > "$W/R/research/tools/margin/margin_gate.sh" <<'STUB'
#!/bin/bash
n=$(cat "$STUBN" 2>/dev/null || echo 0); n=$((n + 1)); echo $n > "$STUBN"
mkdir -p "$5"; echo "xray: stub call $n" > "$5/xray.log"
[ "$STUB_MODE" = never ] && exit 0
[ $n -ge 2 ] && echo "PASS 3/3 cycles 100 VERDICT: EQUIVALENT"
exit 0
STUB
chmod +x "$W/R/research/tools/margin/margin_gate.sh"
{ sed -n '/^log() {/p' "$S"; sed -n '/^judge() {/,/^}/p' "$S"; } > "$W/fn.sh"
grep -q '^judge() {' "$W/fn.sh" || { echo "FAIL: no judge() in $S"; exit 1; }
run() {   # run MODE -> prints the verdict
  rm -rf "$W/O/g" "$W/O/log.txt"; export STUBN=$W/n_$1 STUB_MODE=$1; rm -f "$STUBN"
  ( R=$W/R O=$W/O K=k V=v ME= OCOR=meas OE_JUDGE_RETRY_SLEEP=0; source "$W/fn.sh"; judge r1 0 1000 ) >/dev/null 2>&1
  cat "$W/O/g/r1_m0/verdict.txt" 2>/dev/null
}
ok=1
v=$(run once); c=$(cat "$W/n_once")
[ "$v" = "PASS 3/3 cycles 100 VERDICT: EQUIVALENT" ] && echo "case 1 ok: empty first verdict re-judged ($c calls) -> $v" \
  || { echo "case 1 FAIL: verdict '$v' after $c call(s)"; ok=0; }
v=$(run never); c=$(cat "$W/n_never")
[ -z "$v" ] && [ "$c" = 3 ] && echo "case 2 ok: never a verdict -> still empty after $c calls" \
  || { echo "case 2 FAIL: verdict '$v' after $c call(s)"; ok=0; }
[ $ok = 1 ] && echo PASS || { echo FAIL; exit 1; }
