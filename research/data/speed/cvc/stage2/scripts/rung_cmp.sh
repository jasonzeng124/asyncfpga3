#!/usr/bin/env bash
# rung_cmp.sh HWDIR KERNEL VECFILE EXPFILE OUT META TBATCH_NS -- one GLS judge as edge_task.sh runs it on a rung
# (margin_gate.sh meas, +META_SEED=META unless 0, GATE_TBATCH; GATE_MEMEXP / GATE_RUNTS passed through from the
# environment) under vvp, then the same work dir under CVC (cvc_gate.sh), then compare.sh. HWDIR: a COPY of the rung's
# bits dir (build_ps.sh writes its gls_cache there). Prints the vvp verdict and IDENTICAL / DIFFERENT.
set -uo pipefail
S=$(cd "$(dirname "$0")" && pwd); R=${R:-/tmp/bot/repo}
HW=$1; K=$2; V=$(readlink -f "$3"); E=$(readlink -f "$4"); mkdir -p "$5"; O=$(cd "$5" && pwd); M=$6; TB=$7
pa=""; [ "$M" = 0 ] || pa="+META_SEED=$M"
GATE_PLUSARGS=$pa GATE_TBATCH=$TB /usr/bin/time -v -o "$O/margin_gate.time" "$R/research/tools/margin/margin_gate.sh" "$HW" "$K" "$V" "$E" "$O/w" meas \
  < /dev/null 2>&1 | tail -1 > "$O/verdict_vvp.txt"
GATE_PLUSARGS=$pa GATE_TBATCH=$TB "$S/cvc_gate.sh" "$O/w/env" "$V" "$E" "$O/cvc" > "$O/verdict_cvc.txt" 2>&1
rm -f "$O/cvc/cvcsim"
echo "vvp: $(cat "$O/verdict_vvp.txt")"
"$S/compare.sh" "$E" "$O/w/env/fid" "$O/w/env/run.log" "$O/cvc/run.log" | tail -1
