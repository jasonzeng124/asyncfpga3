#!/bin/bash
# pin.sh -- fill pin38.sh's @@ placeholders from the staged tree of wts (run after the last code change)
set -euo pipefail
cd /tmp/bot/tmp/genbar/wts
git add -A research/tools; T=$(git write-tree)
ND=$(git rev-parse $T:research/tools/dyn38)
F=$(sed -n 's/^PIN38_FILES="\(.*\)"$/\1/p' research/tools/dyn38c/pin38.sh)
NG=$(for f in $F; do git rev-parse -q --verify "$T:$f" || echo "missing:$f"; done | sha1sum | cut -c1-16)
echo "tree $T dyn38 $ND gen $NG"
python3 /tmp/bot/tmp/genbar/sw/ed.py research/tools/dyn38c/pin38.sh <<PY
REP = [('@@OLD_DYN38@@ -> @@NEW_DYN38@@,', 'b2786ad715 -> ${ND:0:10},'), ('@@OLD_GEN@@ -> @@NEW_GEN@@ (', 'ec32884a1133f3f5 -> $NG ('),
       ('PIN38_DYN38=@@NEW_DYN38@@', 'PIN38_DYN38=$ND'), ('PIN38_GEN=@@NEW_GEN@@     ', 'PIN38_GEN=$NG')]
PY
git add -A research/tools; T2=$(git write-tree)
echo "final tree $T2 dyn38 $(git rev-parse $T2:research/tools/dyn38) (must equal $ND)"
