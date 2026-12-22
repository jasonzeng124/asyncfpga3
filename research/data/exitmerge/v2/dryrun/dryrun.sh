#!/bin/bash
# dryrun.sh BASE DR TASK... -- (exitwide helper 2026-12-22) dry run of em2_ab.sh's setup, as research/data/exitmerge's em_ab
# dry run: a clone of the repo at BASE (the filing head), with research/data/exitmerge/v2 (this dir's parent, as delivered)
# and research/tools/suite/suite_x4.sh replaced by dryrun/suite_x4_stub.sh committed locally (the stub must be in HEAD:
# the em arm builds in a worktree of HEAD); then em2_ab.sh for each TASK, each in a clean checkout (build/ and untracked
# files removed), printing the stub's line and task.txt. Needs $SHARED (npnr_a18 for toolchain.sh). Nothing is filed.
BASE=$1; DR=$2; shift 2
V2=$(cd "$(dirname "$0")/.." && pwd); SRC=$(git -C "$V2" rev-parse --show-toplevel)
rm -rf "$DR"; mkdir -p "$DR"; git clone -q --shared --no-checkout "$SRC" "$DR/repo" && cd "$DR/repo" && git checkout -q --detach "$BASE" || exit 1
rm -rf research/data/exitmerge/v2; cp -r "$V2" research/data/exitmerge/v2; rm -rf research/data/exitmerge/v2/dryrun/out
cp research/data/exitmerge/v2/dryrun/suite_x4_stub.sh research/tools/suite/suite_x4.sh
git add -A research/data/exitmerge/v2 research/tools/suite/suite_x4.sh && git -c user.name=dryrun -c user.email=dryrun@localhost commit -q -m "em2_ab dry run (local only)" || exit 1
echo "# dry run of em2_ab.sh's setup ($(date -u '+%Y-%m-%d %H:%MZ')): clone at $BASE + research/data/exitmerge/v2 + research/tools/suite/suite_x4.sh replaced by a stub (dryrun/suite_x4_stub.sh), committed locally as $(git rev-parse --short HEAD)"
for T in "$@"; do
  git checkout -q -- . && git clean -fdxq -e research/data/exitmerge/v2 && rm -rf build
  O=$DR/out/$T; R=$DR/runs/$T; mkdir -p "$O" "$R"
  L=$(grep -v '^#' research/data/exitmerge/v2/tasks.txt | sed -n "${T}p")
  TASK=$T OUT=$O RUNS=$R bash research/data/exitmerge/v2/em2_ab.sh > "$O/stdout.txt" 2>&1
  echo "task $T ($L): $(cat "$O/result.txt" 2>/dev/null | tr '\n' ' ')"
  echo "task $T task.txt: $(head -1 "$O/task.txt" 2>/dev/null)"
done
