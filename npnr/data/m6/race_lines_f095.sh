#!/usr/bin/env bash
# race_lines_f095.sh DIR R -- the race check of research's size_step.sh at f095e385ee (research/tools/inplace/
# size_step.sh:39-54, copied verbatim below by sed -n 39,54p) on a round dir DIR (routed.json, arcs.tsv, sizes.vh,
# ca/rule/{sizes.vh,negative_sized.tsv}); R = a tree holding research/tools/{race_find,race_mc,race_kappa}.py and
# research/tools/auto/race_pad.py.  Env as the flow: AUTO_RACE_Z, AUTO_RACE_KAPPA, AUTO_RACE_KEEP, CA_JOBS.
set -uo pipefail
DIR=$(cd "$1" && pwd); R=$2; T=$R/research/tools/auto; CA=$DIR/ca; ST=$(dirname "$DIR")
  # a race step that fails is a gating row (race_pad.py --failed; PROGRAM 2026-12-22 23:16 item 4), never a pass
  FL=""
  python3 "$R/research/tools/race_find.py" "$DIR/routed.json" "$DIR/arcs.tsv" "$DIR/specs" 20000 > "$DIR/race.txt" 2>&1 \
    || FL="--failed race_find"
  KP=""
  if [ -n "${AUTO_RACE_KAPPA:-}" ]; then
    if python3 "$R/research/tools/race_kappa.py" "$DIR/arcs.tsv" "$DIR/specs" "$AUTO_RACE_KAPPA" > "$DIR/racek.txt" 2>&1
    then KP="--kappa $DIR/racek.txt $AUTO_RACE_KAPPA"; else FL="$FL --failed race_kappa"; fi
  fi
  python3 "$T/race_pad.py" "$DIR/race.txt" "$AUTO_RACE_Z" "$DIR/sizes.vh" "$CA/rule/sizes.vh" "$CA/rule/negative_sized.tsv" \
    $KP $FL > "$DIR/race_pad.txt" 2>&1 || echo "R!	-1	R! race_pad.py failed	unfixable" >> "$CA/rule/negative_sized.tsv"
  if [ "${AUTO_RACE_KEEP:-0}" = 1 ]; then
    { cat "$ST/race_lines.txt" 2>/dev/null
      grep -oE ' link [A-Za-z0-9_]+:' "$DIR/race.txt" | awk '{sub(":", "", $2); print "BD_SZ_BRIDGE_I_UDUT_" toupper($2)}' || true
    } | sort -u > "$ST/race_lines.new"; mv "$ST/race_lines.new" "$ST/race_lines.txt"
  fi
