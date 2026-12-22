#!/usr/bin/env bash
# mutants.sh FIRST LAST T OUTDIR [JOBS] -- the differential (run.sh) with fe_exitmerge.py made wrong on purpose. Every
# mutant must give mismatches; one that does not would mean the differential cannot see that defect.
#   exit  : FE_EXITMERGE_NEG=exit (research's: X / the selects take the OTHER exit's branch / value)
#   nexti : FE_EXITMERGE_NEG=nexti (research's: at the E1 exit, the induction phi %i read as the update %in)
#   pol   : the merged branch's exit constant inverted (go = select f, c, true for binary_search's polarity)
#   cpswap: (v2, A110; run with INJECT=1) the first two same-typed one-entry phis of T read each other's value
#   andp  : NOT a must-fail control: the select replaced by LLVM's poison-propagating and / or (exact on defined bits,
#           UB in LLVM when %c is poison on the E1 trip); whether -O2 then miscompiles is an observation
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
F=$1; L=$2; T=$3; OD=$(mkdir -p "$4" && cd "$4" && pwd); J=${5:-8}; SRC=${EXITMERGE_SRC:-/tmp/rs/bdc/fe_exitmerge.py}  # OD absolute: one.sh runs in its work dir
mkdir -p "$OD/py"
sed 's/exitc = "false" if cont_on_true else "true"/exitc = "true" if cont_on_true else "false"/' "$SRC" > "$OD/py/pol.py"
python3 - "$SRC" "$OD/py/andp.py" <<'PY'
import sys
s = open(sys.argv[1]).read()
old = '''        nh = hins[:-1] + tbody + ["  %s = select i1 %s, i1 %s, i1 %s" % (go, f, V[0], V[1]),'''
new = '''        nf = go + ".nf"
        if V[1] == "false":   sel = ["  %s = and i1 %s, %s" % (go, f, V[0])]
        elif V[0] == "true":  sel = ["  %s = or i1 %s, %s" % (go, f, V[1])]
        elif V[0] == "false": sel = ["  %s = xor i1 %s, true" % (nf, f), "  %s = and i1 %s, %s" % (go, nf, V[1])]
        else:                 sel = ["  %s = xor i1 %s, true" % (nf, f), "  %s = or i1 %s, %s" % (go, nf, V[0])]
        nh = hins[:-1] + tbody + sel + ['''
assert old in s
open(sys.argv[2], "w").write(s.replace(old, new))
PY
python3 - "$SRC" "$OD/py/cpswap.py" <<'PY'
import sys
s = open(sys.argv[1]).read()
old = "            rc = {k: res(k) for k in copies}\n"
new = old + """            _ks = [defname(l) for l in tphis]
            for _a, _b in zip(_ks, _ks[1:]):
                if phi_type(allins[_a]) == phi_type(allins[_b]):
                    rc[_a], rc[_b] = rc[_b], rc[_a]
                    break
"""
if old in s:                                  # v2 only (v1 has no copies)
    open(sys.argv[2], "w").write(s.replace(old, new))
PY
cmp -s "$SRC" "$OD/py/pol.py" && { echo "pol mutant not made"; exit 2; }
for m in ${MUTS:-exit nexti pol andp}; do
  case $m in
    exit|nexti) FE_EXITMERGE_NEG=$m EXITMERGE=$SRC WORK=/tmp/em/wm_$m "$HERE/run.sh" "$F" "$L" "$T" "$OD/mut_${m}_s$F-${L}_T$T.out" "$J" ;;
    *) EXITMERGE=$OD/py/$m.py WORK=/tmp/em/wm_$m "$HERE/run.sh" "$F" "$L" "$T" "$OD/mut_${m}_s$F-${L}_T$T.out" "$J" ;;
  esac
done
