#!/bin/bash
# kills3.sh TAG TABLE J MODE VAR [N_MULTI [STEP]] (kills.sh + every STEP-th kill point) -- the reference (patched, no DYN38_RESUME, J), then one case per kill point k = 1..N
# (N = the event count of an unkilled first start with DYN38_RESUME=1, the kill target; K0 = first kill point (default 1); one SIGKILL at event k, then a resumed start to the end), plus N_MULTI cases with 2-3
# successive kills at random events (seeded by the case number). Env passed through: STAS GENS SEED_ROWS SEED_STA JS2 (J of
# the starts after the first, for "J changed between starts"), PRE_1. Lines -> RES/TAG.tsv (compare.py's columns).
set -uo pipefail
TAG=$1; VT=$2; J=$3; MODE=$4; VAR=$5; NM=${6:-0}; STEP=${7:-1}
H=$(cd "$(dirname "$0")" && pwd); RUN=/tmp/bot/t267/patch/runs/$TAG; RES=${RES:-/tmp/bot/repo/audit/t267/patch/results}
mkdir -p "$RUN" "$RES"; rm -rf "$RUN"/*
JF=${JS2:-$J}
VAR=patched RESUME1=0 JS="$JF" VT=$VT KILLS= STAS="${STAS_REF:-${STAS:-}}" GENS="${GENS_REF:-${GENS:-0}}" "$H/run_case.sh" "$RUN/ref" > /dev/null 2>&1
VAR=$VAR RESUME1=1 JS="$J $JF" VT=$VT KILLS= "$H/run_case.sh" "$RUN/full" > /dev/null 2>&1
N=$(cat "$RUN/full/hk0/count"); K0=${K0:-1}
one() {   # one case: $1 = name, $2.. = kill list
  local n=$1; shift
  VAR=$VAR MODE=$MODE VT=$VT JS="$J $JF" KILLS="$*" "$H/run_case.sh" "$RUN/$n" > /dev/null 2>&1
  echo -e "$("$H/compare.py" "$RUN/$n" "$RUN/ref")\tkills=$*\tkilled=$(cat "$RUN/$n"/hk*/killed 2>/dev/null | sed 's/KILLED at event //' | tr '\n' '|')"
}
export -f one; export H RUN VAR MODE VT J JF
{ for k in $(seq "$K0" "$STEP" "$N"); do echo "k$k $k"; done
  for c in $(seq 1 "$NM"); do RANDOM=$c; nk=$(( 2 + RANDOM % 2 )); ks=; for x in $(seq 1 $nk); do ks="$ks $(( 1 + RANDOM % N ))"; done; echo "m$c$ks"; done
} | xargs -P "${P:-3}" -L1 bash -c 'one "$@"' _ > "$RES/$TAG.tsv"
echo "$TAG: ref events $N; cases $(wc -l < "$RES/$TAG.tsv"); EQUAL $(grep -c $'\tEQUAL\t' "$RES/$TAG.tsv"); DIFFERS $(grep -c $'\tDIFFERS\t' "$RES/$TAG.tsv")"
