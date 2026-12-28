#!/bin/bash
# em_land.sh FIXTURE TAG -- emission of one input by three bdc trees: A = research HEAD (ce1dacd0f9), P = HEAD +
# research/data/storeonly/storeonly.patch (so_ab's arm emit.py: bdc is unchanged between so_ab's ac009be209 and HEAD but
# for frontend files), L = HEAD + storeonly_landing.patch. bdc/auto.py once (A's; auto.py is the same file in all three),
# then emit.py under flow v30's bdc ENV (memtree em3.sh / storeonly em_so.sh / v32_emit) with BDC_AUTO=1, in two forms:
# f = --no-top (suite_one.sh's compile/kernel.v, v32_emit), h = --no-top --host-mem (em_so.sh, the bench's form).
# kernel.v less line 1 (the generator's path). Prints:
# TAG fA fP fL hA hP hL so:<L's store-only lines> status
# status: SAME (A = P = L, both forms) | CHANGED (A != L, and L = P, both forms) | LP-DIFF (L != P: the assert refused or
# something else differs) | FAIL-<trees> (a tree refused the input; same set = REFUSED-ALL)
FX=$1; T=$2; TR=${EM_TREES:-/tmp/bot/tmp/solanding/trees}; O=${EM_OUT:-/tmp/bot/tmp/solanding/em}/$T
rm -rf $O; mkdir -p $O
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
python3 $TR/A/bdc/auto.py "$FX" $O/auto.mlir > $O/auto.log 2>&1 || { echo "$T - - - - - - so:- AUTO-FAIL"; exit 0; }
declare -A M
for t in A P L; do for f in f h; do
  fl=""; [ $f = h ] && fl="--host-mem"
  if BDC_AUTO=1 python3 $TR/$t/bdc/emit.py $O/auto.mlir --no-top $fl -o $O/${t}_$f.v > $O/${t}_$f.log 2>&1; then
    M[${t}_$f]=$(tail -n +2 $O/${t}_$f.v | md5sum | cut -c1-8)
  else M[${t}_$f]=FAIL; fi
done; done
so=$(grep -h 'emit: store-only controller' $O/L_h.log 2>/dev/null | sed 's/^emit: store-only controller: //' | tr -d " '" | paste -sd';'); so=${so:--}
fails=""; for t in A P L; do [ "${M[${t}_f]}" = FAIL -o "${M[${t}_h]}" = FAIL ] && fails="$fails$t"; done
if [ -n "$fails" ]; then st=$([ "$fails" = APL ] && echo REFUSED-ALL || echo "FAIL-$fails")
elif [ "${M[A_f]}" = "${M[L_f]}" ] && [ "${M[A_h]}" = "${M[L_h]}" ] && [ "${M[A_f]}" = "${M[P_f]}" ] && [ "${M[A_h]}" = "${M[P_h]}" ]; then st=SAME
elif [ "${M[L_f]}" = "${M[P_f]}" ] && [ "${M[L_h]}" = "${M[P_h]}" ]; then st=CHANGED
else st=LP-DIFF; fi
echo "$T ${M[A_f]} ${M[P_f]} ${M[L_f]} ${M[A_h]} ${M[P_h]} ${M[L_h]} so:$so $st"
[ "$st" = SAME -o "$st" = REFUSED-ALL ] && rm -f $O/*.v
exit 0
