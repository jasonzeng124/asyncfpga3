#!/usr/bin/env bash
# run_m9lane.sh: make runs/m9/res1a (research c100d8aad5 + build/frontend from runs/m5b/resR1), run the tm s2 lane with tc/m9c in-process, compare with M5d's tm_pQ.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
R=$D/runs/m9/res1a; L=$D/runs/m9/lane.log
{ echo "start $(date -u +%FT%TZ)"
  [ -d "$R" ] || git -C "$D/repo" worktree add --detach "$R" c100d8aad5
  [ -d "$R/build/frontend" ] || { mkdir -p "$R/build"; cp -a "$D/runs/m5b/resR1/build/frontend" "$R/build/"; }
  git -C "$R" rev-parse --short=10 HEAD
  scratch/m9lane/lane_m9.sh "$R/research/data/suite/board/tree/test_memory_10_s2.spec" tm_m9c "$D/tc/m9c" "$R" NEXTPNR_SIZER_INPROC=1; echo "lane rc=$?"
  echo "== tm_m9c"; cat runs/m9/tm_m9c/info.txt; echo "== tm_pQ"; tail -6 runs/m5d/tm_pQ/info.txt
  echo "== fell back / ok lines"; grep -E "in-process rounds|IN-PROCESS ROUND FAILED|fell back" runs/m9/tm_m9c/pnr.log | head -10
  echo "== rounds"; cat runs/m9/tm_m9c/rounds.txt | head -30
  echo "== cmp_round vs tm_pQ"; python3 scratch/m5b/cmp_round.py runs/m5d/tm_pQ/lane/sizer/bq_test_memory_10_2 runs/m9/tm_m9c/lane/sizer/bq_test_memory_10_2 2>&1 | tail -25
  echo "end $(date -u +%FT%TZ)"; } > "$L" 2>&1
touch "$D/runs/m9/lane.done"
