#!/bin/bash
# Board items 45 (guarded routes; the unguarded partners are item 44's lines), 46 (latch-fed race pair), 47 (quadrec v10 vs v13).
set -u
cd $HOME/dev2/proj/asyncfpga3/.claude/worktrees/board || exit 70
. ~/.venvs/afpga/bin/activate; . ~/dev2/lib/fpgatoolchain/openxc7/export.sh
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 JOBS=6
O=$HOME/dev2/proj/asyncfpga3/.claude/runs
cells/verify/toolchain.sh | tail -1
run() { # run NAME RUNS OUT SPEC [kernels...]
  local n=$1 r=$2 o=$3 s=$4; shift 4
  BQ_RUNS=$O/$r BQ_OUT=$O/$o nice -n 10 research/tools/suite/board_suite.sh "$s" "$@" > $O/board_$n.log 2>&1; local ec=$?
  echo "$n: exit $ec -- $(tail -1 $O/board_$n.log)"
}
run guard          bq_guard_routes bq_guard          research/data/suite/board/guard_g10
run race_unpadded  bq_race_routes  bq_race_unpadded  research/data/suite/board/race_pair/unpadded
run race_padded    bq_race_routes  bq_race_padded    research/data/suite/board/race_pair/padded
run qr_v10         bq_qr           bq_qr_v10         research/data/keepdepth/board/v10
run qr_v13         bq_qr           bq_qr_v13         research/data/keepdepth/board/v13local
python3 research/tools/suite/board_lat_cmp.py $O/bq_qr_v10/quadrec/board.log $O/bq_qr_v13/quadrec/board.log 0.75 > $O/qr_latcmp.txt 2>&1
echo "board_lat_cmp exit $? -- $(tail -2 $O/qr_latcmp.txt | tr '\n' ' ')"
