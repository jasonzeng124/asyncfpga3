#!/usr/bin/env bash
# mutants.sh SRC.py OUTDIR -- the negative controls: copies of fe_ifconv.py, each with one defect, every defect one
# the question names (select nesting / polarity, the reload condition). Each must give MISMATCH on the differential.
#   swap      every select's operands swapped (true side <-> false side)
#   swapshj   only the shared-join (non-merge) selects swapped: the nesting question (Q3)
#   tripol    a triangle whose arm is the FALSE successor gets the true-side polarity (sides [arm, B])
#   ldstore   B's loads count as reusable even with a store after them in B (the reload condition, Q2)
#   negstore  research's FE_IFCONV_NEG=1 (stores in arms accepted and moved to B), as a copy with NEG forced on
set -eu
S=$1; O=$2; mkdir -p "$O"
mk() { cp "$S" "$O/$1.py"; python3 - "$O/$1.py" "$2" "$3" <<'PY'
import sys
p, a, b = sys.argv[1:4]
s = open(p).read()
assert s.count(a) == 1, (p, a, s.count(a))
open(p, "w").write(s.replace(a, b))
PY
}
mk swap '            tv, fv = inc[sides[0]], inc[sides[1]]' '            fv, tv = inc[sides[0]], inc[sides[1]]'
mk swapshj '                sel.append("%s%s = select i1 %s, %s %s, %s %s" % (mm.group(1), sn, c, mm.group(3), tv, mm.group(3), fv))' \
           '                sel.append("%s%s = select i1 %s, %s %s, %s %s" % (mm.group(1), sn, c, mm.group(3), fv, mm.group(3), tv))'
mk tripol '            J, arms, sides = X, [Y], [lb, Y]' '            J, arms, sides = X, [Y], [Y, lb]'
mk ldstore '                             for x in bl[i + 1:]):' '                             for x in []):'
mk negstore 'NEG = os.environ.get("FE_IFCONV_NEG") == "1"' 'NEG = True'
ls "$O"
