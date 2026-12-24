#!/bin/bash
# rule_code.sh [--detail FILE] [REPO] -- the identity of the static rule's CODE in a checkout: what decides a route's
# CLEAN / NOT-CLEAN when research/tools/static/rejudge_static.sh re-judges it (signoff_size.py at both sign-off corners on
# corner_audit.py under signoff_audit.py's twin, the gates,
# rule S, the C-element return gate, the race check, merge_rules.py, the prjxray SDF).  One line on stdout:
#   rule_code=<12 hex> code_head=<10 hex> code_dirty=0|1
# rule_code = sha1 over "<path> <git blob id>" of every file under RULE_PATHS (tracked files of a directory, and untracked
# ones git does not ignore; a listed file whether tracked or not), plus "rule()+race_check() <md5>" of the text of
# research/tools/auto/auto_size.sh's rule() and race_check() (as rck_key keys a rule run on `declare -f rule`): the blob ids
# are those of the WORKING files (git hash-object), so a patch applied and not committed changes the id too.  code_dirty=1
# when any of those files differs from HEAD.  Two checkouts with the same rule_code judge a route the same way; the
# static table (kernel_table.py --rejudge-code) refuses re-judge rows made under another one.
# --detail FILE: every "<path> <blob>" line and the function md5, for the record.
set -uo pipefail
# sort -u orders the file list: under en_US.UTF-8 the order (and so the code) differs from C's (npnr 12-23 17:21: a
# desktop checkout of 5b6a08845e gave 75f79d396f02 against the farm's and this node's 8775aff33888, both C.UTF-8)
export LC_ALL=C
DET=""; [ "${1:-}" = --detail ] && { DET=$2; shift 2; }
R=${1:-$(cd "$(dirname "$0")/../../.." && pwd)}
cd "$R" || { echo "rule_code=NONE code_head=NONE code_dirty=1 (no repo $R)"; exit 1; }
RULE_PATHS="cells/verify cells/gls/fid research/tools/corner_audit.py research/tools/corner_sdf.py research/tools/ca_fast.py
 research/tools/station_row.py research/tools/ce_return.py research/tools/ceret_gate.py research/tools/race_find.py
 research/tools/race_mc.py research/tools/race_kappa.py research/tools/auto/merge_rules.py research/tools/auto/race_pad.py
 research/tools/inplace/size_io.py research/tools/inplace/size_step.sh bdc/emit.py bdc/fusion_bench.py research/tools/static/rejudge_static.sh research/tools/static/rejudge_rule.sh
 research/tools/signoff_size.py research/tools/signoff_audit.py research/tools/signoff_netsplit.py research/tools/signoff_joindip.py"
L=$( for p in $RULE_PATHS; do
       if [ -d "$p" ]; then { git ls-files -- "$p"; git ls-files --others --exclude-standard -- "$p"; } | grep -v '__pycache__\|\.pyc$'
       elif [ -f "$p" ]; then echo "$p"
       else echo "$p MISSING"; fi
     done | sort -u | while read -r f x; do
       if [ -n "${x:-}" ]; then echo "$f MISSING"; else echo "$f $(git hash-object "$f")"; fi
     done )
# research/tools/inplace/size_step.sh (v34.1b, audit T273 V-4): the in-place sizer's round runs the rule as this script,
# not as auto_size.sh's rule(); every tool it calls is listed above.  The suite verdict (signoff_verdict.sh, suite_one.sh,
# bench_gate.sh and the GLS / generator they run) is NOT identified by this code.
# RULE_CORNERS= (v34: the sign-off's corners, set outside rule() and read by it) is part of the rule (land34 F4, 12-23)
FN=$(sed -n '/^RULE_CORNERS=/p; /^rule() {/,/^}/p; /^race_check() {/,/^}/p' research/tools/auto/auto_size.sh | md5sum | cut -c1-16)
ID=$( { echo "$L"; echo "rule()+race_check() $FN"; } | sha1sum | cut -c1-12)
DIRTY=0; git diff --quiet HEAD -- $RULE_PATHS research/tools/auto/auto_size.sh 2>/dev/null || DIRTY=1
[ -n "$(git ls-files --others --exclude-standard -- $RULE_PATHS 2>/dev/null)" ] && DIRTY=1
[ -n "$DET" ] && { echo "$L"; echo "rule()+race_check() $FN"; echo "head $(git rev-parse HEAD)"; } > "$DET"
echo "rule_code=$ID code_head=$(git rev-parse --short=10 HEAD 2>/dev/null || echo NONE) code_dirty=$DIRTY"
