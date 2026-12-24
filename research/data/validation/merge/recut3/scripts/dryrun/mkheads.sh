#!/bin/bash
# mkheads.sh REPO COMMIT PATCH CLONE -- the three dry-run heads in a private clone (never in REPO): H0 = COMMIT + the stubs
# (suite_x4.sh and suite_one.sh = stub_step.sh, the real suite_one.sh kept as suite_one.sh.orig for its vectors' case block;
# v32_check redefined to pass, so a body re-cut for v33 reaches its set blocks), HJ = H0 + PATCH without the fofall /
# divack3 guard hunks, HJG = H0 + PATCH. Prints H0= HJ= HJG= (sourceable).
set -e; R=$1; B=$2; P=$3; C=$4; D=$(cd "$(dirname "$0")" && pwd)
rm -rf "$C"; git clone -q --shared --no-checkout "$R" "$C"; cd "$C"; git checkout -q --detach "$B"
cp research/tools/suite/suite_one.sh research/tools/suite/suite_one.sh.orig
cp "$D/stub_step.sh" research/tools/suite/suite_x4.sh; cp "$D/stub_step.sh" research/tools/suite/suite_one.sh
chmod +x research/tools/suite/suite_x4.sh research/tools/suite/suite_one.sh
printf '\n# DRY-RUN ONLY (joinrecut3, private clone): v32_check passes, so a body re-cut for v33 reaches its set blocks\nv32_check() { return 0; }\n' >> research/data/v32/v32_code.sh
ci() { git add -A; git -c user.name=jr3 -c user.email=jr3@localhost commit -qm "$1"; git rev-parse HEAD; }
H0=$(ci "DRY-RUN H0: stubs (suite_x4.sh, suite_one.sh), v32_check passes")
git apply --exclude=research/data/fofall/fofall_ab.sh --exclude=research/data/divack3/divack3_ab.sh "$P" 2>/dev/null
HJ=$(ci "DRY-RUN HJ: H0 + the join without the fofall / divack3 guard hunks")
git checkout -q "$H0"; git apply "$P" 2>/dev/null
HJG=$(ci "DRY-RUN HJG: H0 + the join")
echo "H0=$H0 HJ=$HJ HJG=$HJG"
