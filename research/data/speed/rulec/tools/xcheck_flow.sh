#!/bin/bash
# xcheck_flow.sh PACK SRCDIR OUT -- does the corpus reference reproduce the ORIGINAL flow run of that round? SRCDIR/ref/
# rule_0.20 and rule_0.31 hold the in-place sizer's own corner_audit outputs (the rule helper's 12-21 copies); they are
# laid out as a candidate (merged with merge_rules.py of the reference tree) and compared with rulec_cmp.py (OUTCOME
# decides; EXACT differs at least in paths, which have another layout).
set -uo pipefail
P=$1; S=$2; O=$3; T=/tmp/bot/tmp/rulepar/old; RT=/tmp/bot/tmp/rulepar/rulec/tools
rm -rf "$O"; mkdir -p "$O"
for b in 0.20 0.31; do cp -r "$S/ref/rule_$b" "$O/"; done
python3 "$T/research/tools/auto/merge_rules.py" "$O/rule" "$O/rule_0.20" "$O/rule_0.31" > /dev/null
root=$(sed -n '1s/^corner_audit \(\S*\)\/seed1$/\1/p' "$S/ref/rule_0.20/report.txt")
python3 -I "$RT/rulec_cmp.py" "$P" "$O" --cand-root "$root" -v | grep -vE "^    (ref|cand)|^  \S+ line " | head -${XN:-40}
