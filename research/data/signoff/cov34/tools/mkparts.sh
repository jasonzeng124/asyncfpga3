#!/usr/bin/env bash
# mkparts.sh -- cov34's part patches (cumulative, landing order A C1 B C2 D1 D2 T) from split_parts.py's stages, in a scratch
# git repo (not the shared checkout); then a fresh scratch repo applies them in order on the head files and must end equal to
# the final tree, and each part's --check alone on head is reported.  Out: /tmp/bot/tmp/cov34/parts/
set -euo pipefail
F=/tmp/bot/tmp/wt_cov34; H=/tmp/bot/tmp/wt_cov34h; S=/tmp/bot/tmp/cov34/split; O=/tmp/bot/tmp/cov34/parts
python3 /tmp/bot/tmp/cov34/scripts/split_parts.py $F $H $S > /dev/null
rm -rf $O; mkdir -p $O; R=$O/repo; mkdir -p $R; cd $R; git init -q; git config user.email cov34@local; git config user.name cov34
CA=research/tools/corner_audit.py; RF=research/tools/race_find.py; SR=research/tools/station_row.py; TG=cells/verify/tighten.py
TS=research/data/signoff/tests/cov34_test.py
mkdir -p research/tools cells/verify research/data/signoff/tests
cp $H/$CA $CA; cp $H/$RF $RF; cp $H/$SR $SR; cp $H/$TG $TG; git add -A; git commit -qm head
st() { git add -A; git commit -qm "$1"; git diff HEAD~1 HEAD > $O/part_$1.patch; }
cp $F/$RF $RF; st A
cp $S/corner_audit.py.C1 $CA; st C1
cp $S/corner_audit.py.B $CA; cp $F/$SR $SR; st B
cp $S/corner_audit.py.C2 $CA; st C2
cp $S/tighten.py.D1 $TG; st D1
cp $S/tighten.py.D2 $TG; st D2
cp $F/$TS $TS; st T
git diff HEAD~7 HEAD > $O/cov34_rule.patch
# check: every final file equals the worktree's
for f in $CA $RF $SR $TG $TS; do cmp -s $f $F/$f || { echo "MISMATCH $f"; exit 1; }; done
# order check in a fresh repo; and each part alone on head
Q=$O/chk; mkdir -p $Q; cd $Q; git init -q; mkdir -p research/tools cells/verify research/data/signoff/tests
cp $H/$CA $CA; cp $H/$RF $RF; cp $H/$SR $SR; cp $H/$TG $TG
for p in A C1 B C2 D1 D2 T; do echo "part $p alone on head: $(git apply --check $O/part_$p.patch 2>&1 >/dev/null | head -1 | grep . || echo applies)"; done
for p in A C1 B C2 D1 D2 T; do git apply $O/part_$p.patch; done
for f in $CA $RF $SR $TG $TS; do cmp -s $f $F/$f || { echo "ORDER MISMATCH $f"; exit 1; }; done
echo "in order A C1 B C2 D1 D2 T on head: equals the final tree"
cd $O; md5sum *.patch
