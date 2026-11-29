import Formal.Rewrite.AutoCollatzPreeq2
import Formal.Rewrite.Board.AutoQuadrecBQ13
import Formal.Rewrite.Board.AutoXorshiftBQ
import Formal.Rewrite.ChanInv
import Formal.Rewrite.ClassMap
import Formal.Rewrite.Collatz
import Formal.Rewrite.Collatz64
import Formal.Rewrite.Collatz64OrigHw
import Formal.Rewrite.Collatz64OrigHwSeg
import Formal.Rewrite.Collatz64Preeq2Hw
import Formal.Rewrite.Collatz64Preeq2HwSeg
import Formal.Rewrite.CollatzPreeq2Hw
import Formal.Rewrite.CollatzPreeq2HwSeg
import Formal.Rewrite.ConstPass
import Formal.Rewrite.ConstPassInst.Controls
import Formal.Rewrite.ConstPassInst.Lfsrfind
import Formal.Rewrite.CountloopHw
import Formal.Rewrite.CountloopRewrite
import Formal.Rewrite.Diverge
import Formal.Rewrite.Eq2
import Formal.Rewrite.ExitCond.AutoBrhashEC
import Formal.Rewrite.ExitCond.AutoCountloopEC
import Formal.Rewrite.ExitCond.AutoCountloopECD
import Formal.Rewrite.ExitCond.AutoFold64EC
import Formal.Rewrite.ExitCond.AutoHornerEC
import Formal.Rewrite.ExitCond.AutoHornerECD
import Formal.Rewrite.ExitCond.AutoIsprimeEC
import Formal.Rewrite.ExitCond.AutoIsprimeECD
import Formal.Rewrite.ExitCond.AutoLfsrfindEC
import Formal.Rewrite.ExitCond.AutoNest3EC
import Formal.Rewrite.ExitCond.AutoNestedEC
import Formal.Rewrite.ExitCond.AutoQuadrecEC
import Formal.Rewrite.ExitCond.AutoTwoloopsEC
import Formal.Rewrite.ExitCond.AutoVarshiftEC
import Formal.Rewrite.ExitCond.AutoXorshiftEC
import Formal.Rewrite.ExitCond.AutoXorshiftECD
import Formal.Rewrite.IncCmp2
import Formal.Rewrite.IncCmp2Lib
import Formal.Rewrite.IncCmpArith
import Formal.Rewrite.IncCmpGraph
import Formal.Rewrite.IncCmpLib
import Formal.Rewrite.MemOrder
import Formal.Rewrite.Oblivious
import Formal.Rewrite.Plain.CountloopOrig
import Formal.Rewrite.Plain.CountloopPlain
import Formal.Rewrite.Plain.CountloopPlainGen
import Formal.Rewrite.Plain.CountloopPlainRdHw
import Formal.Rewrite.Plain.CountloopPlainTie
import Formal.Rewrite.Plain.CountloopSame
import Formal.Rewrite.Plain.CountloopTotal
import Formal.Rewrite.Plain.HornerPlainGen
import Formal.Rewrite.Plain.HornerPlainRdHw
import Formal.Rewrite.Plain.HornerPlainTie
import Formal.Rewrite.Plain.PassInst
import Formal.Rewrite.Plain.QuadrecPlainGen
import Formal.Rewrite.Plain.QuadrecPlainRdHw
import Formal.Rewrite.Plain.QuadrecPlainTie
import Formal.Rewrite.Plain.VarshiftPlainGen
import Formal.Rewrite.Plain.VarshiftPlainRdHw
import Formal.Rewrite.Plain.VarshiftPlainTie
import Formal.Rewrite.Plain.XorshiftPlainGen
import Formal.Rewrite.Plain.XorshiftPlainRdHw
import Formal.Rewrite.Plain.XorshiftPlainTie
import Formal.Rewrite.PlainArith
import Formal.Rewrite.PlainPass
import Formal.Rewrite.PlainRoute.AutoBrhashRD
import Formal.Rewrite.PlainRoute.AutoCountloopRD
import Formal.Rewrite.PlainRoute.AutoNestedRD
import Formal.Rewrite.PlainRoute.AutoXorshiftRD
import Formal.Rewrite.PlainRoutePass
import Formal.Rewrite.PlainRoutePassInst.Brhash
import Formal.Rewrite.PlainRoutePassInst.Controls
import Formal.Rewrite.PlainRoutePassInst.Nested
import Formal.Rewrite.PlainRouteTV.AutoBrhashTV
import Formal.Rewrite.PlainRouteTV.AutoCountloopTV
import Formal.Rewrite.PlainRouteTV.AutoHornerTV
import Formal.Rewrite.PlainRouteTV.AutoNestedTV
import Formal.Rewrite.PlainRouteTV.AutoQuadrecTV
import Formal.Rewrite.PlainRouteTV.AutoSum3TV
import Formal.Rewrite.PlainRouteTV.AutoTwoloopsTV
import Formal.Rewrite.PlainRouteTV.AutoVarshiftTV
import Formal.Rewrite.PlainRouteTV.AutoXorshiftTV
import Formal.Rewrite.Rename
import Formal.Rewrite.Ring.Countloop
import Formal.Rewrite.Ring.CountloopHw
import Formal.Rewrite.Ring.CountloopRdHw
import Formal.Rewrite.Ring.CountloopTie
import Formal.Rewrite.Ring.Horner
import Formal.Rewrite.Ring.HornerHw
import Formal.Rewrite.Ring.HornerRdHw
import Formal.Rewrite.Ring.HornerTie
import Formal.Rewrite.Ring.Quadrec
import Formal.Rewrite.Ring.QuadrecHw
import Formal.Rewrite.Ring.QuadrecRdHw
import Formal.Rewrite.Ring.QuadrecTie
import Formal.Rewrite.Ring.Varshift
import Formal.Rewrite.Ring.VarshiftHw
import Formal.Rewrite.Ring.VarshiftRdHw
import Formal.Rewrite.Ring.VarshiftTie
import Formal.Rewrite.Ring.Xorshift
import Formal.Rewrite.Ring.XorshiftHw
import Formal.Rewrite.Ring.XorshiftRdHw
import Formal.Rewrite.Ring.XorshiftTie
import Formal.Rewrite.RingFuse.AutoCollatzRF
import Formal.Rewrite.RingFuse.AutoCountloopRF
import Formal.Rewrite.RingFuse.AutoIpowRF
import Formal.Rewrite.RingFuse.AutoIsprimeRF
import Formal.Rewrite.RingFuse.AutoSqrtsubRF
import Formal.Rewrite.RingFuse.AutoXorshiftRF
import Formal.Rewrite.RingMap
import Formal.Rewrite.ShiftMask.AutoVarshiftSM
import Formal.Rewrite.Sibling.AutoBranchloopSF
import Formal.Rewrite.Sibling.AutoCollatzSF
import Formal.Rewrite.Sibling.AutoCountloopSF
import Formal.Rewrite.Sibling.AutoFactorialSF
import Formal.Rewrite.Sibling.AutoHornerSF
import Formal.Rewrite.Sibling.AutoIpowSF
import Formal.Rewrite.Sibling.AutoIsprimeSF
import Formal.Rewrite.Sibling.AutoNestedSF
import Formal.Rewrite.Sibling.AutoTwoloopsSF
import Formal.Rewrite.Sibling.AutoVarshiftSF
import Formal.Rewrite.Sibling.AutoXorshiftSF
import Formal.Rewrite.SplitComp
import Formal.Rewrite.Steps.Absorb
import Formal.Rewrite.Steps.Basic
import Formal.Rewrite.Steps.Collatz64Eq2Pass
import Formal.Rewrite.Steps.CollatzEq2Pass
import Formal.Rewrite.Steps.Cong
import Formal.Rewrite.Steps.ConstData
import Formal.Rewrite.Steps.Dedupe
import Formal.Rewrite.Steps.Eq2Controls
import Formal.Rewrite.Steps.ForkComm
import Formal.Rewrite.Steps.ForkComm2
import Formal.Rewrite.Steps.ForkJoin
import Formal.Rewrite.Steps.ForkSplit
import Formal.Rewrite.Steps.JoinExt
import Formal.Rewrite.Steps.JoinExtSim
import Formal.Rewrite.Steps.Script
import Formal.Rewrite.Steps.ScriptRF
import Formal.Rewrite.Steps.ScriptSound
import Formal.Rewrite.Steps.Width
import Formal.Rewrite.Steps.Wire
import Formal.Rewrite.StoreGraph
import Formal.Rewrite.StoreGraph.Inst.FillMemController1
import Formal.Rewrite.StoreGraph.Inst.IfConvertMemController2
import Formal.Rewrite.StoreGraph.Inst.ImageResizeMemController1
import Formal.Rewrite.StoreGraph.Inst.LoopPathMemController3
import Formal.Rewrite.StoreGraph.Inst.MulExampleMemController1
import Formal.Rewrite.StoreGraph.Inst.NestedLoopMemController3
import Formal.Rewrite.StoreGraph.Inst.ShareTest2MemController1
import Formal.Rewrite.StoreGraph.Inst.SingleLoopMemController3
import Formal.Rewrite.StoreGraph.Inst.TestFlattenArrayMemController2
import Formal.Rewrite.StoreGraph.Inst.TestMemory1MemController1
import Formal.Rewrite.StoreGraph.Inst.TestMemory2MemController1
import Formal.Rewrite.StoreGraph.Inst.TestStdintMemController1
import Formal.Rewrite.StoreGraph.Inst.VectorRescaleMemController1
import Formal.Rewrite.StoreToken
import Formal.Rewrite.Swap
import Formal.Rewrite.XorshiftPredec
import Formal.Rewrite.XorshiftPredecHw
import Formal.Rewrite.XorshiftPredecHwSeg

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods := env.header.moduleNames
  let mut counts : Std.HashMap String Nat := {}
  let mut nthm : Nat := 0
  let mut bad : Array String := #[]
  for (n, ci) in env.constants.toList do
    match env.getModuleIdxFor? n with
    | none => pure ()
    | some idx =>
      let m := mods[idx.toNat]!
      if (`Formal.Rewrite).isPrefixOf m then
        if let .thmInfo _ := ci then
          nthm := nthm + 1
          let axs ← Lean.collectAxioms n
          let key := toString (axs.qsort (fun a b => a.toString < b.toString)).toList
          counts := counts.insert key ((counts.getD key (0 : Nat)) + (1 : Nat))
          if axs.any (fun a => a != ``propext && a != ``Classical.choice && a != ``Quot.sound) then
            bad := bad.push s!"{n}: {axs}"
  logInfo m!"theorems in Formal.Rewrite.* modules: {nthm}"
  for (k, v) in counts.toList do
    logInfo m!"{v} {k}"
  logInfo m!"non-standard: {bad.size} {bad.toList.take 20}"
