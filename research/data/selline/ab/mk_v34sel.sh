#!/bin/bash
# mk_v34sel.sh ROWS [PATCH] -- the selline A/B arm's folder research/data/v34sel/ (NOT filed; helper selline 2026-12-23).
# Run in a CLEAN checkout of the v34 refresh's filing commit (research/data/v34 landed and pinned: v34_check rc 0), WITHOUT
# the selline patch.  ROWS = comma list of research/data/v34/tasks_v34.txt line numbers (the control's rows: the arm runs
# the same (kernel, seed, form) lines).  PATCH default: the selline_v2.patch beside this script's ../patches.
# It writes research/data/v34sel/ = research/data/v34 with every research/data/v34 path moved to research/data/v34sel, and
#   selline.patch          the patch (arm.sh applies it in each task's own checkout)
#   arm.sh                 the request body (base check, patch, local commit, exec v34sel/v34_build.sh)
#   fingerprints_v33.txt   research/data/v33/fingerprints.txt with each emit line's netlist md5 as the ARM emits it
#   tasks_v34.txt          the ROWS lines with the ARM's netlist md5 (v32_emit in a patched scratch worktree); a row whose
#                          netlist does not change is refused (not an A/B row)
#   v34_code.sh            the codes left at v34's values: pin them with pin_arm.sh (below) after committing this folder
# Then: git add research/data/v34sel && git commit; bash research/data/v34sel/pin_arm.sh; commit v34_code.sh;
#       python3 research/data/v34sel/mk_requests_v34.py --rows ROWS --name selab1 (writes requests_NOT_FILED/).
set -uo pipefail
ROWS=$1
H=$(cd "$(dirname "$0")" && pwd)
PATCH=$(readlink -f "${2:-$H/../patches/selline_v2.patch}")
R=$(git rev-parse --show-toplevel) && cd "$R" || exit 1
SRC=research/data/v34; DST=research/data/v34sel
die() { echo "mk_v34sel.sh: $*" >&2; [ -d "$DST" ] && echo "mk_v34sel.sh: $DST is partial (untracked): delete it, do not commit it" >&2; exit 1; }
[ -f "$PATCH" ] || die "no patch $PATCH"
[ -z "$(git status --porcelain --untracked-files=no)" ] || die "the tree is dirty"
grep -q 'uleg' cells/rtl/bd_mux.v && die "the selline patch is already in this checkout: run at the CONTROL's code"
[ -d $SRC ] || die "no $SRC: land the v34 refresh first"
why=$(. $SRC/v34_code.sh; v34_check) || die "not the v34 refresh's pinned code: $why"
git apply --check "$PATCH" || die "the patch does not apply at $(git rev-parse --short=11 HEAD)"
rm -rf $DST && mkdir -p $DST && cp -r $SRC/. $DST/ || die "copy"
rm -rf $DST/requests_NOT_FILED $DST/checks $DST/tests $DST/mk_tasks_v34.sh $DST/mk_wave2.sh $DST/collect_v34.py $DST/mk_kernel_table_v34rerun.patch
for f in $(grep -rlE 'research/data/v34\b' $DST); do sed -i -E 's#research/data/v34\b#research/data/v34sel#g' "$f"; done
sed -i 's#research/data/v33/fingerprints.txt#research/data/v34sel/fingerprints_v33.txt#g' $DST/v34_code.sh
sed -i -E 's#^V34_FLOW_PATHS="#V34_FLOW_PATHS="research/data/v34sel/arm.sh research/data/v34sel/selline.patch #' $DST/v34_code.sh
sed -i -E 's/^RQ=\$\{RQ:-v34\}/RQ=${RQ:-v34sel}/; s/ v34=1/ v34=1 selab=1/g' $DST/v34_build.sh
sed -i 's#exec bash research/data/v34sel/v34_build.sh#exec bash research/data/v34sel/arm.sh#' $DST/mk_requests_v34.py
grep -q 'exec bash research/data/v34sel/arm.sh' $DST/mk_requests_v34.py || die "mk_requests_v34.py: body line not found"
# the arm's requests: --wave 2 --rows takes any line of v34sel's tasks (every arm row is one A/B pair), and the header says
# what the request is
sed -i -e 's/if r not in lines or lines\[r\]\["wave"\] != "2":/if r not in lines:/' \
  -e 's/flow v34.s refresh (research\/data\/v34sel\/README.md), wave {W}{PART}:/the selline A\/B ARM (research\/data\/v34sel\/README.md; control: the v34 refresh, same lines):/' \
  -e 's/^# Body research\/data\/v34sel\/v34_build.sh: refuses/# Body research\/data\/v34sel\/arm.sh (base checkout = v34_check rc 0; selline.patch committed in the task checkout), then v34_build.sh: refuses/' \
  -e 's/^# READ: research\/data\/v34sel\/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it./# READ: research\/data\/v34sel\/compare_sel.py --rows research\/data\/v34sel\/tasks_v34.txt against the v34 refresh'"'"'s results of the same lines./' \
  $DST/mk_requests_v34.py
for p in 'if r not in lines:$' 'the selline A/B ARM' 'research/data/v34sel/arm.sh (base checkout' 'compare_sel.py --rows'; do
  grep -q -- "$p" $DST/mk_requests_v34.py || die "mk_requests_v34.py: arm edit '$p' did not apply"; done
grep -q 'research/data/v34sel/fingerprints_v33.txt' $DST/v34_code.sh || die "v34_code.sh: v33 fingerprint path not moved"
grep -q 'selab=1' $DST/v34_build.sh || die "v34_build.sh: result token not tagged"
cp "$PATCH" $DST/selline.patch && cp "$H/arm.sh" "$H/pin_arm.sh" "$H/compare_sel.py" $DST/ || die "copy arm files"
# the arm's emission, in a scratch worktree of HEAD with the patch applied
W=$(mktemp -d "${TMPDIR:-/tmp}/selw.XXXXXX")
git worktree add -q --detach "$W/wt" HEAD || die "worktree"
cleanup() { git worktree remove --force "$W/wt" 2>/dev/null; rm -rf "$W"; git worktree prune; }
trap cleanup EXIT
( cd "$W/wt" && git apply "$PATCH" ) || die "patch in the scratch worktree"
emit_arm() { ( cd "$W/wt" && . research/data/v32/v32_code.sh && v32_emit "$1" ); }
{ echo "# research/data/v34sel/fingerprints_v33.txt -- research/data/v33/fingerprints.txt with every emit line's md5 as the selline ARM"
  echo "# emits it (mk_v34sel.sh at $(git rev-parse --short=11 HEAD) + selline.patch $(md5sum < "$PATCH" | cut -c1-8)); every other line as v33 has it."
  while IFS= read -r l; do
    IFS=$'\t' read -r kind p want why <<< "$l"
    if [ "$kind" = emit ]; then got=$(emit_arm "$p"); [ "$got" != FAIL ] || die "the arm does not emit $p"
      printf 'emit\t%s\t%s\t%s\n' "$p" "$got" "selline arm (v33: $want; $why)"
    else echo "$l"; fi
  done < research/data/v33/fingerprints.txt; } > $DST/fingerprints_v33.txt || exit 1
{ echo "# research/data/v34sel/tasks_v34.txt -- the selline A/B arm's rows: research/data/v34/tasks_v34.txt's lines $ROWS (same n,"
  echo "# kernel, seed, form, wave), expect = the netlist the ARM emits (control's in the last column of v34's line, here dropped)."
  for n in $(echo "$ROWS" | tr ',' ' '); do
    read -r N0 K S F Wv EXP < <(grep -v '^#' $SRC/tasks_v34.txt | awk -v n="$n" '$1 == n')
    [ "${N0:-}" = "$n" ] || die "no line $n in $SRC/tasks_v34.txt"
    case $F in x2) FX=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir;;
               *) FX=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir;; esac
    A=$(emit_arm "$FX"); [ "$A" != FAIL ] || die "the arm does not emit $K $F"
    [ "$A" != "$EXP" ] || die "row $n ($K $F): the arm emits the control's netlist $EXP (not an A/B row)"
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$n" "$K" "$S" "$F" "$Wv" "$A"
  done; } > $DST/tasks_v34.txt || exit 1
echo "mk_v34sel.sh: $DST written ($(grep -vc '^#' $DST/tasks_v34.txt) rows); next: commit it, bash $DST/pin_arm.sh, commit v34_code.sh"
