#!/bin/bash
# pin_codes.sh -- sets V34_RULE_CODE and V34_FLOW_CODE in research/data/v34sel/v34_code.sh from THIS checkout (rule_code.sh .;
# v34_flow_code), the only place either is held.  Run it at the stack the refresh is filed at, with every flow file
# committed (flow_dirty=0, code_dirty=0: it refuses otherwise), then commit v34_code.sh (it is in neither path list, so
# pinning moves neither code) and run checks/v34check_neg.sh.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
. research/data/v34sel/v34_code.sh
RC=$(research/tools/static/rule_code.sh .); FC=$(v34_flow_code)
case "$RC" in *" code_dirty=0") ;; *) echo "pin_codes.sh: $RC: commit the rule files first"; exit 1;; esac
case "$FC" in *" flow_dirty=0") ;; *) echo "pin_codes.sh: $FC: commit the flow files first"; exit 1;; esac
r=$(echo "$RC" | sed -n 's/^rule_code=\([0-9a-f]*\).*/\1/p'); f=$(echo "$FC" | sed -n 's/^flow_code=\([0-9a-f]*\).*/\1/p')
sed -i -E "s/^V34_RULE_CODE=[0-9a-f]+ /V34_RULE_CODE=$r /; s/^V34_FLOW_CODE=[0-9a-f]+ /V34_FLOW_CODE=$f /" research/data/v34sel/v34_code.sh
grep -E '^V34_(RULE|FLOW)_CODE=' research/data/v34sel/v34_code.sh
