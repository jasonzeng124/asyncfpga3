#!/bin/bash
# mk.sh NAME PYEXPR-ish: a mutant tree = symlinks to wt_dv4f except research/tools/corner_audit.py (sed-mutated)
n=$1; old=$2; new=$3
T=/tmp/bot/tmp/dv4/mut/$n; rm -rf $T; mkdir -p $T/research/tools $T/cells
ln -s /tmp/bot/tmp/wt_dv4n/cells/verify $T/cells/verify
for f in /tmp/bot/tmp/wt_dv4n/research/tools/*; do [ "$(basename $f)" = corner_audit.py ] || ln -s $f $T/research/tools/; done
python3 - "$old" "$new" /tmp/bot/tmp/wt_dv4n/research/tools/corner_audit.py $T/research/tools/corner_audit.py <<'PY'
import sys
old, new, src, dst = sys.argv[1:5]
s = open(src).read()
assert s.count(old) == 1, ("not unique", old)
open(dst, "w").write(s.replace(old, new, 1))
PY
