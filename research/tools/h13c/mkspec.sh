#!/bin/bash
# mkspec.sh REQ TASK BUILD FORM -- a board_rebuild.sh spec for one flow-v34 farm route (results/REQ/TASK on
# origin/claude/cluster), written into the worktree's bfspec/ (repo-relative paths, as board_rebuild.sh needs).
# Follows mk_board_specs.py --inplace: iteration I from auto/result.txt's "CLEAN it=I", SEED from seed_I.txt,
# SIZES = start_I.vh, TRIMS = trim_I.txt when non-empty, ENV = v34_build.sh's XENV, INPLACE=1, SDF from the result line,
# FASM from the result line (the trimmed fasm md5 the farm judged), BUILD = the farm task's checkout, MLIR = the form's fixture;
# ENV += the CLEAN line's "; search ENV" (as mk_board_specs.py).
set -euo pipefail
Q=$1; T=$2; B=$3; F=$4
WT=${WT:-/tmp/bot/tmp/wt_h13e}; SD=${SPECDIR:-bfspec}; O=${SPECOUT:-$WT/$SD}; mkdir -p "$O"
G=origin/claude/cluster:results/$Q/$T
RL=$(git -C "$WT" show "$G/result.txt" | head -1)
kv() { echo "$RL" | grep -o " $1=[^ ]*" | head -1 | cut -d= -f2-; }
K=$(echo "$RL" | grep -o 'kernel=[^ ]*' | cut -d= -f2); S=$(kv seed); IT=$(kv it); SDF=$(kv sdf); FASM=$(kv fasm)
[ "$(kv form)" = "$F" ] || { echo "form mismatch: $(kv form) vs $F"; exit 1; }
CL=$(git -C "$WT" show "$G/auto/result.txt" | grep '^CLEAN it=' | tail -1)
[ "$(echo "$CL" | sed -n 's/^CLEAN it=\([0-9]*\).*/\1/p')" = "$IT" ] || { echo "it mismatch"; exit 1; }
SEED=$(git -C "$WT" show "$G/auto/seed_$IT.txt" | awk '{print $1; exit}')
N=${K}_s${S}_$F
git -C "$WT" show "$G/auto/start_$IT.vh" > "$O/${N}_start.vh"
TR=-; if git -C "$WT" show "$G/auto/trim_$IT.txt" > "$O/${N}_trims.txt" 2>/dev/null && [ -n "$(tr -d ' \n' < "$O/${N}_trims.txt")" ]; then TR=$SD/${N}_trims.txt; else rm -f "$O/${N}_trims.txt"; fi
case $F in x2) M=-;; *) M=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir;; esac
RW=$(git -C "$WT" show "$G/suite_result.txt" | tail -1 | grep -o ' rw=[^ ]*' | cut -d= -f2)
case $RW in none*) ;; *) echo "rw=$RW: not handled"; exit 1;; esac
XENV=$(sed -n 's/^XENV="\(.*\)"$/\1/p' "$WT/research/data/v34/v34_build.sh" | sed 's/\$CACHE/research\/data\/autorw\/cache_v11.tsv/')
# the search phase's structure when that phase shipped the route: "(last it J; search ENV)" (mk_board_specs.py; missed at
# first: varshift it 1, BDC_FORK_OUT_LINK=..., rebuilt to another sdf 18:30Z)
SENV=$(echo "$CL" | sed -n 's/.*; search \([^)]*\)).*/\1/p')
[ -n "$SENV" ] && XENV="$XENV $SENV"
printf '# %s s%s %s: flow v34 farm route results/%s/%s (it %s), rebuilt for helper h13c (logic floor)\nK=%s\nSEED=%s\nSIZES='$SD'/%s_start.vh\nTRIMS=%s\nMLIR=%s\nENV=%s\nINPLACE=1\nSDF=%s\nFASM=%s\nBUILD=%s\n' \
  "$K" "$S" "$F" "$Q" "$T" "$IT" "$K" "$SEED" "$N" "$TR" "$M" "$XENV" "$SDF" "$FASM" "$B" > "$O/$N.spec"
echo "$N.spec seed $SEED it $IT sdf $SDF fasm $FASM trims $TR build $B"
