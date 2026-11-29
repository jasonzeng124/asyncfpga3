import Formal.Rewrite.Board.AutoQuadrecBQ13
open Formal.Net.AutoQuadrecBQ13
-- T188: native-compiled evaluation of formal's transcription kC (same definitions as the #eval run, compiled by lean -c)
def main (args : List String) : IO Unit := do
  match args with
  | [xs, ns] =>
    let x := xs.toNat!; let n := ns.toNat!
    match kC (n + 10) x n with
    | some r => IO.println s!"{x} {n} {r}"
    | none => IO.println s!"{x} {n} none"
  | _ => IO.println "usage: qnative X N"
