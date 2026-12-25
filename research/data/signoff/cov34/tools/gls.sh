#!/usr/bin/env bash
# gls.sh NAME K HWDIR CORNER [VAR=VAL ...] -- one routed GLS (research/tools/margin/margin_gate.sh of the flow commit
# 31767cc1c38, worktree wt_cov34g) of a cov34 rebuild at CORNER (max = SLOW_MAX, min = FAST_MIN), GATE_ANNOTATE=1,
# GATE_RUNTS=1 (report only); EXP from the C (gls/exp/K.exp, = the farm's exp.txt); memory kernels add GATE_MEMEXP.
# Extra VAR=VAL go into the environment (e.g. PS_MON_GEN=...). Out: gls/run/NAME_CORNER/ and one line in gls/gls.log.
set -uo pipefail
NM=$1; K=$2; HW=$3; C=$4; shift 4
GW=/tmp/bot/tmp/wt_cov34g; E=/tmp/bot/tmp/cov34/gls/exp
V=$GW/kernels/$K/vec.hex; [ -f "$V" ] || V=$GW/research/data/suite/vec/$K.hex
W=/tmp/bot/tmp/cov34/gls/run/${NM}_$C
[ "${GLS_KEEP_W:-0}" = 1 ] || { rm -rf "$W"; mkdir -p "$W"; }
X=(); [ -s "$E/$K.memexp" ] && X+=(GATE_MEMEXP=$E/$K.memexp)
t0=$(date +%s)
L=$(cd "$GW" && env TC=$SHARED/npnr/tc/m13 TMPDIR=/tmp/bot/tmp/cov34_t COLUMNS=1000 GATE_ANNOTATE=1 GATE_RUNTS=1 "${X[@]}" "$@" \
     taskset -c 21-23 research/tools/margin/margin_gate.sh "$HW" "$K" "$V" "$E/$K.exp" "$W" "$C" 2>&1 | tail -1)
echo "$(date -u +%FT%TZ) gls $NM $C $(( $(date +%s) - t0 ))s ${*:-} :: $L" | tee -a /tmp/bot/tmp/cov34/gls/gls.log
