#!/usr/bin/env bash
# Build every Formal/Band module at formal head in the audit's from-source Mathlib project and sweep #print axioms.
cd $HOME/audit-mathlib/proj-src && export PATH=$HOME/.elan/bin:$PATH
git -C /tmp/bot/repo fetch -q origin; F=$(git -C /tmp/bot/repo rev-parse origin/claude/formal); echo "F=$F"
rm -rf Formal Formal.lean && git -C /tmp/bot/repo archive $F formal/lean/Formal formal/lean/Formal.lean | tar -x --strip-components=2
MODS="$(find Formal/Band -name '*.lean' | sed 's#/#.#g; s#\.lean$##' | sort | tr '\n' ' ')"; echo "modules $(echo $MODS | wc -w)"
nice -n 5 lake build $MODS > /tmp/bot/lake_band_last.log 2>&1; grep -E "^error|✖|exit code|Killed|signal" /tmp/bot/lake_band_last.log | head -8; tail -1 /tmp/bot/lake_band_last.log
{ for f in $(find Formal/Band -name '*.lean' | sort); do echo "import $(echo $f | sed 's#/#.#g; s#\.lean$##')"; done
  for f in $(find Formal/Band -name '*.lean' | sort); do ns=$(grep -m1 '^namespace' $f | awk '{print $2}'); [ -n "$ns" ] && grep -h '^theorem' $f | awk -v ns=$ns '{print "#print axioms " ns "." $2}'; done; } > AuditT/AxBandAll.lean
echo "theorems $(grep -c '#print' AuditT/AxBandAll.lean)"
lake env lean AuditT/AxBandAll.lean 2>&1 | grep 'depends on axioms\|error\|does not depend' | sed 's/.*depends on axioms: //; s/.*does not depend on any axioms/none/' | sort | uniq -c
echo "forbidden keywords: $(grep -rln 'sorry\|admit\|native_decide\|implemented_by\|unsafe\|csimp' Formal/Band/ | wc -l) file(s)"
cp AuditT/AxBandAll.lean /tmp/bot/repo/audit/t194/; date -u
