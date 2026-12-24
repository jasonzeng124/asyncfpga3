#!/usr/bin/env bash
# pin_s11.sh [S11T_DIR [NPV NPW]] -- s11ab: the codes (and the local commit) np_s11a.sh makes from research's pins 7c175acc381 +
# research/data/synth11/synth_arm.patch + S11T_DIR/{sdf_unescape_all,kwin_start}.patch (the request's S11T_APPLY order; default repo/npnr/data/s11t), the same
# steps as the request (git apply --index, v34_code.sh re-pinned, the fixed-identity commit), in a throwaway worktree.
# NPV NPW: the request's toolchain lines (v34_build.sh's v34_tc edited as the request edits it).
# Prints the PINS.txt line ("rule_code=X flow_code=Y") for npnr/data/s11ab/PINS.txt and the head the farm rows will carry
# (s11_head=), and the REV34 files the patches move (m13's in-process round falls back if any).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SD=$(readlink -f "${1:-$D/repo/npnr/data/s11t}"); W=$D/runs/s11ab/pin
NPV=${2:-m14}; NPW=${3:-}   # the request's toolchain lines (m14: its sha256/16, set at filing)
[ -n "$NPW" ] || { echo "give NPV NPW (e.g. m14 <sha256/16 of tc/m14's nextpnr>)"; exit 2; }
C=7c175acc38159ec798f165e134e1529e29ce4038; SYP=research/data/synth11/synth_arm.patch
[ -e "$W" ] && git -C "$D/repo" worktree remove --force "$W"
git -C "$D/repo" worktree add -q --detach "$W" "$C" || exit 1
cd "$W" || exit 1
. ~/.venvs/afpga/bin/activate
git apply --index "$SYP" || { echo "synth_arm.patch does not apply"; exit 1; }
PL="synth_arm:$(md5sum < "$SYP" | cut -c1-12)"; n=0
for p in sdf_unescape_all.patch kwin_start.patch; do   # np_s11a.sh S11T_APPLY, in its order
  [ -s "$SD/$p" ] || { echo "no $SD/$p"; continue; }
  git apply --index "$SD/$p" || { echo "$p does not apply"; exit 1; }; PL="$PL,${p%.patch}:$(md5sum < "$SD/$p" | cut -c1-12)"; n=$((n + 1))
done
# np_s11a.sh NPA: npnr/data/s11ab/{lane2_synth_json,runt_busy_flop}.patch after s11t (from S11_NPA_DIR, default scratch/s11ab)
if [ $n -gt 0 ]; then for f in lane2_synth_json.patch runt_busy_flop.patch; do LJ=${S11_NPA_DIR:-$D/scratch/s11ab}/$f
  git apply --index "$LJ" || { echo "$f does not apply"; exit 1; }; PL="$PL,${f%.patch}:$(md5sum < "$LJ" | cut -c1-12)"; done; fi
sed -i -e 's#local NT=$SHARED/npnr/tc/m13 B#local NT=$SHARED/npnr/tc/'"$NPV"' B#' -e 's#= 9bddef0ae9102339 \]#= '"$NPW"' ]#' \
       -e 's#npnr m13 is not 9bddef0ae9102339#npnr '"$NPV"' is not '"$NPW"'#' research/data/v34/v34_build.sh
git add research/data/v34/v34_build.sh
[ "$NPV" = m13 ] || PL="$PL,v34_tc:$NPV"
[ $n -gt 0 ] || PL="$PL,s11t-absent"
. research/data/v34/v34_code.sh
RC=$(research/tools/static/rule_code.sh . | sed -n 's/^rule_code=\([0-9a-f]*\) .*/\1/p')
FC=$(v34_flow_code | sed -n 's/^flow_code=\([0-9a-f]*\) .*/\1/p')
sed -i "s/^V34_RULE_CODE=[0-9a-f]*/V34_RULE_CODE=$RC/; s/^V34_FLOW_CODE=[0-9a-f]*/V34_FLOW_CODE=$FC/" research/data/v34/v34_code.sh
git add research/data/v34/v34_code.sh
GIT_AUTHOR_DATE=2026-12-25T00:00:00+0000 GIT_COMMITTER_DATE=2026-12-25T00:00:00+0000 git -c user.name=np_s11a \
  -c user.email=np_s11a -c commit.gpgsign=false commit -q --no-verify \
  -m "np_s11a arms tree: research $C + $PL; v34_code.sh re-pinned rule_code=$RC flow_code=$FC"
H=$(git rev-parse HEAD)
. research/data/v34/v34_code.sh; why=$(v34_check) && ck=ok || ck="FAILS: $why"
MOV=$(git diff --name-only "$C" HEAD -- research/tools/inplace/size_step.sh research/tools/inplace/size_io.py research/tools/corner_audit.py \
  research/tools/corner_sdf.py research/tools/ca_fast.py research/tools/auto/merge_rules.py cells/verify/tighten.py cells/verify/skew.py \
  cells/verify/_walkc.c cells/verify/arb_fork.py cells/gls/fid/xray_delay.py research/tools/station_row.py research/tools/signoff_size.py \
  research/tools/signoff_audit.py research/tools/signoff_joindip.py research/tools/signoff_netsplit.py research/tools/auto/auto_size.sh | tr '\n' ' ')
echo "rule_code=$RC flow_code=$FC"
echo "# s11_head=${H:0:12} patches=$PL v34_check: $ck; m13 REV34 files moved: ${MOV:-none}"
cd "$D" && git -C "$D/repo" worktree remove --force "$W"
