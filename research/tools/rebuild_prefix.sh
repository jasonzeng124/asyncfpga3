#!/bin/bash
# rebuild_prefix.sh SPEC BQ_RUNS LANE -- research/tools/suite/board_rebuild.sh on SPEC in a tree whose build inputs are
# those of cf306a4941, the commit before bdc/mem.py's memory-port fix (4051a2b05b, 2026-12-03 18:31 UTC: the host split
# and every station's claim one LUT6_2 each). The fix changes every memory kernel's netlist, so their routes of flows
# up to v17 (research/data/suite/board/*) no longer rebuild at the head: "sdf X, not Y: NOT the route judged".
# Between cf306a4941 and 4051a2b05b's child the build inputs (bdc/, cells/rtl, cells/hw, research/tools/fifteen,
# board_rebuild.sh, auto/trim_lines.py) differ in bdc/mem.py only. From flow v16's commits (426e793b19 ...) to cf306a4941
# they also differ only in bdc/mem.py: BDC_MEM_HOSTSPLIT (093b23059a), opt-in and unset in every spec.
# The tree: a worktree of this checkout's HEAD, with bdc/mem.py = research/data/prefix_build/bdc_mem.py.cf306a4941
# (checked against cf306a4941's blob id), committed LOCALLY because lane2.sh builds from its tree's HEAD commit. That
# commit is never pushed. board_rebuild.sh's own SDF and trimmed-fasm md5 checks still decide, so a wrong tree cannot
# pass. A route of flow v18 on was built after the fix: use board_rebuild.sh itself.
set -uo pipefail
SPEC=$(readlink -f "$1"); BQ=$2; LANE=$3
R=$(cd "$(dirname "$0")/../.." && pwd); M=$R/research/data/prefix_build/bdc_mem.py.cf306a4941
mkdir -p "$BQ"; BQ=$(cd "$BQ" && pwd); T=$BQ/prefix_tree
[ "$(git hash-object "$M")" = 01bd255a786bda4aec797ba3c2db4a85bf0f378b ] || { echo "rebuild_prefix: $M is not cf306a4941's bdc/mem.py"; exit 1; }
if [ ! -e "$T/.git" ]; then
  git -C "$R" worktree prune   # a rerun after its RUNS was deleted: lane2.sh's 'add' fails on a stale entry
  git -C "$R" worktree add -q --detach "$T" HEAD || { echo "rebuild_prefix: worktree add failed"; exit 1; }
  cp "$M" "$T/bdc/mem.py"
  git -C "$T" -c user.name=rebuild_prefix -c user.email=rebuild_prefix@localhost commit -q --allow-empty \
    -m "build inputs of cf306a4941 (bdc/mem.py before 4051a2b05b); local only" bdc/mem.py || { echo "rebuild_prefix: commit failed"; exit 1; }
  mkdir -p "$T/build"; cp -r "$R/build/frontend" "$T/build/"
fi
cd "$T" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$BQ BQ_LANE=$LANE research/tools/suite/board_rebuild.sh "$SPEC"
