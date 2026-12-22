#!/bin/bash
# run_case.sh CASE_DIR -- one resume case on the stub harness. Env:
#   VAR patched|orig (edge38.sh variant), VT verdict table (python v(p, m, gen)), JS "J1 J2 ..." (DYN38_J per start; the
#   last entry repeats), KILLS "k1 k2 ..." (start i is SIGKILLed, whole process group, at its event k_i; starts after the
#   list run to the end), MODE wrapper|inplace (wrapper: each start gets a fresh OUT holding only the previous OUT/sweep,
#   as the farm wrappers restore it; inplace: one OUT), STAS "pn sn sm ma mb;..." per start (default STA0), GENS per start
#   (verdict generation: a different route), SEED_ROWS / SEED_STA (exported as DYN38_SEED_*), RESUME1 (DYN38_RESUME of
#   start 1, default 1), KPAT_i (an ERE: start i is killed at its first event label matching it), PRE_i (a shell command run on the carried OUT/sweep before start i, cwd = that sweep dir)
set -uo pipefail
mkdir -p "$1"; C=$(cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd)
VAR=${VAR:-patched}; MODE=${MODE:-wrapper}; read -ra JA <<< "${JS:-4}"; read -ra KA <<< "${KILLS:-}"
IFS=";" read -ra SA <<< "${STAS:-${STA0:-7000.0 6990.0 9000.0 5500.1 5517.3}}"; read -ra GA <<< "${GENS:-0}"
TREE=$C/tree; [ -d "$TREE" ] || "$H/mktree.sh" "$TREE" "$VAR" || exit 3
pick() { local -n a=$1; local i=$2; (( i < ${#a[@]} )) && echo "${a[$i]}" || echo "${a[-1]}"; }
i=0; prev=
while :; do
  J=$(pick JA $i); STA=$(pick SA $i); GEN=$(pick GA $i); K=${KA[$i]:-0}
  B=$C/b$i; "$H/mkbuild.sh" "$B" "$STA" > /dev/null
  if [ "$MODE" = wrapper ]; then O=$C/out$i; rm -rf "$O"; mkdir -p "$O"; [ -n "$prev" ] && [ -d "$prev/sweep" ] && cp -a "$prev/sweep" "$O/sweep"
  else O=$C/out; mkdir -p "$O"; fi
  pv=PRE_$i; [ -n "${!pv:-}" ] && [ -d "$O/sweep" ] && ( cd "$O/sweep" && eval "${!pv}" )
  HK=$C/hk$i; rm -rf "$HK"; mkdir -p "$HK"; echo 0 > "$HK/count"
  RS=1; [ $i = 0 ] && RS=${RESUME1:-1}
  kp=KPAT_$i
  env PATH="$H/bin:$PATH" HK_DIR="$HK" HK_KILLAT="$K" HK_KILLPAT="${!kp:-}" HK_VT="$VT" HK_GEN="$GEN" HK_HOOK="$H/hook.sh" DYN38_J="$J" \
      $( [ "$RS" = 1 ] && echo DYN38_RESUME=1 ) ${SEED_ROWS:+DYN38_SEED_ROWS=$SEED_ROWS} ${SEED_STA:+"DYN38_SEED_STA=$SEED_STA"} \
      setsid -w bash "$TREE/research/tools/dyn38/edge38.sh" "$B" "$O" > "$C/log$i" 2>&1
  echo $? > "$HK/rc"
  prev=$O
  [ -s "$HK/killed" ] || break
  i=$((i + 1)); [ $i -gt 12 ] && break
done
echo "$i" > "$C/last"
