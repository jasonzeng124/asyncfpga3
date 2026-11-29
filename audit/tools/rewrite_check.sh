#!/usr/bin/env bash
# Build every Formal/Rewrite module at formal head in the audit's from-source Mathlib project and sweep #print axioms
# over every theorem / lemma (namespace = the file's first namespace line). Run after band_check.sh (same project dir).
cd $HOME/audit-mathlib/proj-src && export PATH=$HOME/.elan/bin:$PATH
F=$(git -C /tmp/bot/repo rev-parse origin/claude/formal); echo "F=$F"
rm -rf Formal Formal.lean && git -C /tmp/bot/repo archive $F formal/lean/Formal formal/lean/Formal.lean | tar -x --strip-components=2
MODS="$(find Formal/Rewrite -name '*.lean' | sed 's#/#.#g; s#\.lean$##' | sort | tr '\n' ' ')"; echo "modules $(echo $MODS | wc -w)"
nice -n 5 lake build $MODS 2>&1 | grep -v '^warning' | tail -1
{ for f in $(find Formal/Rewrite -name '*.lean' | sort); do echo "import $(echo $f | sed 's#/#.#g; s#\.lean$##')"; done
  for f in $(find Formal/Rewrite -name '*.lean' | sort); do ns=$(grep -m1 '^namespace' $f | awk '{print $2}'); [ -n "$ns" ] && grep -hE '^(private )?(theorem|lemma) ' $f | sed 's/^private //' | awk -v ns=$ns '{print "#print axioms " ns "." $2}'; done; } > AuditT/AxRewriteAll.lean
echo "theorems $(grep -c '#print' AuditT/AxRewriteAll.lean)"
lake env lean AuditT/AxRewriteAll.lean 2>&1 | grep 'depends on axioms\|error\|does not depend' | sed 's/.*depends on axioms: //; s/.*does not depend on any axioms/none/' | sort | uniq -c
echo "forbidden keywords: $(grep -rln 'sorry\|admit\|native_decide\|implemented_by\|unsafe\|csimp' Formal/Rewrite/ | wc -l) file(s)"
cp AuditT/AxRewriteAll.lean /tmp/bot/repo/audit/t220/; date -u
