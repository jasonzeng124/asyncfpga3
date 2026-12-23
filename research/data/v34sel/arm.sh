#!/bin/bash
# arm.sh -- one task of the selline A/B ARM (research/data/v34sel/README.md; NOT filed): the v34 refresh's own task
# (research/data/v34sel/v34_build.sh = research/data/v34/v34_build.sh, paths moved) on the task's checkout with
# research/data/v34sel/selline.patch (selline_v3) applied and committed LOCALLY -- in the task's own checkout only, never
# pushed: lane2.sh builds the route in a worktree at HEAD, and the rule / flow codes are read from committed blobs.
# Refuses (status=FLOW-FAILED, at once) unless the checkout BEFORE the patch is the v34 refresh's pinned code at the
# CONTROL's rule code: CTL_RULE_CODE (set by the request) = research/data/v34/v34_code.sh's V34_RULE_CODE, and
# v34_check rc 0 there (rule code, flow code, emission, fixtures): the arm's base is the control's code, by check.
set -uo pipefail
fail() { echo "status=FLOW-FAILED (arm: $*) row=NA rule_code=NA flow_code=NA v34=1 selab=1" > "$OUT/result.txt"; exit 0; }
mkdir -p "$OUT"
[ -n "${CTL_RULE_CODE:-}" ] || fail "CTL_RULE_CODE unset: the request must name the control rows' rule code"
grep -q 'uleg' cells/rtl/bd_mux.v && fail "cells/rtl/bd_mux.v already has legs: the base is not the control's code"
PIN=$(sed -n 's/^V34_RULE_CODE=\([0-9a-f]*\).*/\1/p' research/data/v34/v34_code.sh)
[ "$PIN" = "$CTL_RULE_CODE" ] || fail "research/data/v34/v34_code.sh pins $PIN, the control rows are $CTL_RULE_CODE"
why=$(. research/data/v34/v34_code.sh; v34_check) || fail "base is not the v34 refresh's code: $why"
BASE=$(git rev-parse --short=11 HEAD)
git apply --index research/data/v34sel/selline.patch || fail "selline.patch does not apply at $BASE"
git -c user.name=selab -c user.email=selab@localhost commit -qm "selline arm (task-local, never pushed)" || fail "local commit"
echo "arm: base $BASE (v34 rule code $PIN = CTL_RULE_CODE, v34_check rc 0) + selline.patch $(md5sum < research/data/v34sel/selline.patch | cut -c1-8) -> local $(git rev-parse --short=11 HEAD)" > "$OUT/arm.txt"
exec bash research/data/v34sel/v34_build.sh
