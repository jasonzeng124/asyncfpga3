#!/usr/bin/env bash
# Auditor's own axiom audit (T272 helper f; reused T273 f2). Usage: axiom_audit_signoff.sh <lean project dir> <Module> [<Module>...]
# Imports the named modules, runs Lean.collectAxioms on EVERY constant whose defining module is one of them
# (auxiliary constants included), prints each constant's axiom set, flags any axiom outside
# {propext, Classical.choice, Quot.sound} (sorryAx, Lean.ofReduceBool, Lean.trustCompiler, user axioms ...).
set -euo pipefail
P=${1:?project}; shift; cd "$P"
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin:$PATH
OUT=$(mktemp --suffix=.lean)
MODS=""
for m in "$@"; do echo "import $m"; MODS="$MODS \`$m,"; done > $OUT
cat >> $OUT <<L
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let targets : Array Name := #[${MODS%,}]
  let ok := #[\`\`propext, \`\`Classical.choice, \`\`Quot.sound]
  let mut n : Nat := 0
  let mut bad : Nat := 0
  let mut lines : Array String := #[]
  for (c, ci) in env.constants.toList do
    let some idx := env.getModuleIdxFor? c | continue
    let mn := env.header.moduleNames[idx.toNat]!
    unless targets.contains mn do continue
    n := n + 1
    let axs ← liftCoreM (Lean.collectAxioms c)
    let kind := match ci with
      | .thmInfo _ => "thm" | .defnInfo _ => "def" | .axiomInfo _ => "AXIOM" | .opaqueInfo _ => "opaque"
      | .inductInfo _ => "ind" | .ctorInfo _ => "ctor" | .recInfo _ => "rec" | .quotInfo _ => "quot"
    let isBad := axs.any (fun a => !ok.contains a)
    if isBad then bad := bad + 1
    lines := lines.push s!"{if isBad then "BAD " else "ok  "}{mn} {kind} {c} axioms={axs.toList}"
  for l in lines.qsort (· < ·) do logInfo l
  logInfo s!"AUDIT modules={targets.toList} constants={n} bad={bad}"
L
lake env lean $OUT 2>&1
rm -f $OUT
