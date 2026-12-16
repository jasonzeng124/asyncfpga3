#!/usr/bin/env bash
# negctl_check.sh LOG BQ_OUT N -- the verdict of a board negative control: N routes built to be WRONG (e.g. the
# cross-block token removed, research/data/suite/board/xbneg/negj) run with board_suite.sh, its output in LOG and its
# per-route folders in BQ_OUT. The control is SHOWN only when every route ran every batch to its end (no hang, no
# refused rebuild) and still failed on a value: a wrong returned word or a wrong array read back. A hang or a refusal
# shows nothing about order (the board_suite line of a hang reads like a wrong array, hence the BENCHSUMMARY check).
# One line on stdout; exit 0 = SHOWN, 1 = NOT SHOWN.
set -uo pipefail
LOG=$1; OUT=$2; N=$3
last=$(grep '^board_suite: ' "$LOG" | tail -1)
val=$(grep -cE '^[A-Za-z0-9_]+_s[0-9]+: FAIL [0-9]+/[0-9]+ \| [0-9]+: (odata [0-9a-f]+, the C says|array [0-9]+ after the call differs)' "$LOG")
nohang=$(cat "$OUT"/*/board.log 2>/dev/null | grep '^BENCHSUMMARY' | grep -c ' hang=0 ')
if [ "$last" = "board_suite: 0 of $N kernels PASS" ] && [ "$val" = "$N" ] && [ "$nohang" = "$N" ]; then
  echo "NEGCTL SHOWN: $N of $N routes ran to the end and returned a wrong word or array"; exit 0
fi
echo "NEGCTL NOT SHOWN: '$last'; $val of $N failed on a value; $nohang of $N ran with no hang"; exit 1
