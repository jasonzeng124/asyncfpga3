import Formal.Signoff.Starts
import Formal.Signoff.Ix
import Formal.Signoff.Walks
import Formal.Signoff.Credit
import Formal.Signoff.Corner
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  for target in [`Formal.Signoff.Corner, `Formal.Signoff.Walks, `Formal.Signoff.Credit, `Formal.Signoff.Ix, `Formal.Signoff.Starts] do
    let mut n := 0
    let mut nall := 0
    for (c, _) in env.constants.map₁.toList do
      let some idx := env.getModuleIdxFor? c | continue
      unless env.header.moduleNames[idx.toNat]! == target do continue
      nall := nall + 1
      if c.isInternal then continue
      n := n + 1
    logInfo s!"{target}: non-internal {n}, all {nall}"
