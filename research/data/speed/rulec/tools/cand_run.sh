#!/bin/bash
# cand_run.sh TREE CORPUS_ROUND(.tar.xz or dir) OUT [EXTRA corner_audit args...] -- a candidate round: corner_audit.py of
# TREE on the corpus round's inputs, both bands, the flow env and argv (as in knobs.txt; CA_JOBS from the caller), plus EXTRA args (negative
# controls), then merge_rules.py -- into OUT laid out as rulec_cmp.py expects. TMPDIR from the caller. PHS=N sets
# PYTHONHASHSEED (default 1, the flow's): another seed changes only Python's set iteration order (the ORDER HAZARD).
set -uo pipefail
T=$(cd "$1" && pwd); R=$2; O=$3; shift 3
mkdir -p "$O"; O=$(cd "$O" && pwd)
if [[ $R == *.tar.xz ]]; then x=$(mktemp -d); tar -C "$x" -xJf "$R"; R=$(echo "$x"/*); fi
mkdir -p "$O/in/seed1/pnr"; cp "$R"/in/seed1/pnr/* "$O/in/seed1/pnr/"
for B in $(sed -n 's/^bands //p' "$R/knobs.txt"); do
  rm -rf "$O/rule_$B"
  env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=${PHS:-1} CA_FAST=1 BD_RAM_GUARD_PS=400 \
    BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
    CA_PAD_STALL_PS=10 CA_JOBS=${CA_JOBS:-1} \
    /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/time_$B.txt" \
    python3 "$T/research/tools/corner_audit.py" "$O/in/seed1" --prefix bridge_i.udut. --band "$B" \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$O/rule_$B" "$@" > "$O/stdout_$B.txt" 2>&1 < /dev/null
done
python3 "$T/research/tools/auto/merge_rules.py" "$O/rule" "$O"/rule_0.20 "$O"/rule_0.31
[ -n "${x:-}" ] && rm -rf "$x"; exit 0
