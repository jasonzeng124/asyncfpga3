#!/usr/bin/env python3
"""Mutation tests (T273 helper f2; method of T272 helper f's mutate.py). For each mutant: take the auditor's copy of
DivIx.lean (proj, Mathlib header swapped, body byte-identical), apply ONE textual change inside ONE named declaration,
elaborate it standalone with `lake env lean`, report KILLED (Lean rejects) / SURVIVED. Usage: mutate_divix.py <proj> <outdir>"""
import os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
P, OUT = sys.argv[1], sys.argv[2]
os.makedirs(OUT, exist_ok=True)
LEAN = os.path.expanduser("~/.elan/toolchains/leanprover--lean4---v4.35.0/bin")
M = [  # (id, declaration, old, new, count (0 = all), kind)
 ("M1", "uhold_o5_masked", "0xEEEEEEEE", "0xEEEEEEEC", 1, "INIT bit 1 (joined=1, ack=0)"),
 ("M2", "uhold_o5_masked", "0xEEEEEEEE", "0xEEEEEECE", 1, "INIT bit 5 (joined=1, tied I2=1)"),
 ("M3", "uhold_o5_low_join", "0xEEEEEEEE", "0xEEEEEEEA", 1, "INIT bit 2 (joined=0, ack=1)"),
 ("M4", "uhold_o5_masked", "m.testBit 0 = true", "m.testBit 1 = true", 1, "pin map: joined on I1"),
 ("M5", "uhold_o6_is_ack", "= m.testBit 1", "= m.testBit 0", 1, "pin map: ack on I0 (O6)"),
 ("M6", "uhold_o6_is_ack", "0xCCCCCCCC", "0xCCCCCCCD", 1, "INIT O6 bit 0"),
 ("M7", "o5_holds", "(hrace : Ta + d1 ≤ Tjf + d0)", "(hrace : Ta + d1 ≤ Tjf + d0 + 1)", 1, "delay bound (race) +1"),
 ("M8", "o5_holds", "t < Taf + d1 → o5 t = true", "t < Taf + d1 + 1 → o5 t = true", 1, "window end +1"),
 ("M9", "o5_holds", "∀ t, Tj + d0 ≤ t →", "∀ t, Tj + d0 - 1 ≤ t →", 1, "window start -1"),
 ("M10", "o5_holds", "|| ack (t - d1)))", "|| ack (t + d1)))", 1, "pin delay sign on the ack"),
 ("M11", "race_of_shared_pin", "(hskew : d1 ≤ d6 + L + d0)", "(hskew : d1 ≤ d6 + L + d0 + 1)", 1, "skew bound +1"),
 ("M12", "race_of_shared_pin", "(hloop : Ta + d6 + L ≤ Tjf)", "(hloop : Ta + d6 + L ≤ Tjf + 1)", 1, "loop bound +1"),
 ("M13", "lut2_race_dips", "600 ≤ s", "500 ≤ s", 1, "ack at the pin at 500 (no gap)"),
 ("M14", "lut2_race_dips", "(joined (560 - 50) ||", "(joined (560 - 70) ||", 1, "d0 = 70"),
 ("M15", "lut2_race_dips", "s < 500", "s < 520", 1, "joined falls at 520"),
 ("M16", "settle_walk", "live n p → D p.1 + p.2 ≤ D n)", "live n p → D p.1 + p.2 ≤ D n + 1)", 1, "live relaxation off by 1"),
 ("M17", "settle_walk", "Const (x p.1) (D n - p.2) E)", "Const (x p.1) (D n - p.2 + 1) E)", 1, "dead-arc window off by 1"),
 ("M18", "settle_walk", "p ∈ ins n → 0 ≤ p.2)", "p ∈ ins n → -1 ≤ p.2)", 1, "allow delay -1"),
 ("M19", "settle_walk", "p.1.val < n.val)", "p.1.val ≤ n.val)", 1, "topological order not strict"),
 ("M20", "settle_walk", "src n → Const (x n) (D n) E)", "src n → Const (x n) (D n + 1) E)", 1, "source settles 1 later"),
 ("M21", "uhold_arc_dead", "(hrace : Ta + d1 ≤ Tjf + d0)", "(hrace : Ta + d1 ≤ Tjf + d0 + 1)", 1, "race +1"),
 ("M22", "r0_rise_granted", "0xACACACAC", "0xACACACAE", 1, "INIT R0 bit 1 (r1, q=0)"),
 ("M23", "r0_rise_granted", "¬ (m.testBit 0 = true ∧ m.testBit 2 = true)", "¬ (m.testBit 0 = true ∧ m.testBit 2 = false)", 1, "wrong competitor term"),
 ("M24", "r0_fall_held", "(∀ m < 2 ^ 5, m.testBit 2 = false →", "(∀ m < 2 ^ 5, m.testBit 3 = false →", 1, "pin map: q on I3 (rst)"),
 ("M25", "r0_fall_held", "0xACACACAC", "0xACACACA8", 1, "INIT R0 bit 2 (r2, q=0)"),
 ("M26", "r0_rise_alone", "0xACACACAC", "0xAAAAAAAA", 0, "INIT R0 = r1"),
 ("M27", "q_held_A0", "0xFFF0FFB2", "0xFFF1FFB2", 1, "INIT q bit 16 (A0=1, q=0)"),
 ("M28", "q_held_A0", "m.testBit 3 = false → m.testBit 4 = true", "m.testBit 4 = false → m.testBit 3 = true", 1, "pin map: rst <-> A0"),
 ("M29", "q_held_A0", "0xFFF0FFB2", "0x7FF0FFB2", 0, "INIT q bit 31 (A0=1, rst=1)"),
 ("M30", "mux_joins_exclusive", "0x0000AE08", "0x0000AE18", 1, "INIT uj0 bit 4 (s=1, state 0)"),
 ("M31", "mux_joins_exclusive", "m.testBit 2 = false) ∧", "m.testBit 1 = false) ∧", 1, "pin map: s on I1"),
 ("M32", "mux_joins_exclusive", "0x0000AE08", "0x0000AF08", 1, "INIT uj0 bit 8 (state 1, no inputs)"),
 ("M33", "mux_or_selected", "0xE", "0xF", 0, "INIT uor = 1"),
 ("M34", "mux_or_selected", "0xE", "0x6", 0, "INIT uor = XOR"),
 ("M35", "orArc", "| 0, 1 => some 300", "| 0, 1 => some 301", 1, "arc u->a 301"),
 ("M36", "orArc", "| 2, 3 => some 50", "| 2, 3 => some 300", 1, "arc x->b 300"),
 ("M37", "or_argmin_misses", "(fun v => v ≠ 2)", "(fun v => v ≠ 3)", 1, "skip b instead of x"),
 ("M38", "stays_comb_side", "(hx : ∀ s, T0 - d i ≤ s →", "(hx : ∀ s, T0 - d i + 1 ≤ s →", 1, "pin window start +1"),
 ("M39", "stays_comb_side", "t < T + d i → P (fun j", "t < T + d i - 1 → P (fun j", 1, "side condition window -1"),
 ("M40", "const_comb", "Const (x j) (A - d j) (E - d j)", "Const (x j) (A - d j + 1) (E - d j)", 1, "input window +1"),
]
DECL = re.compile(r"^(?:/--|/-!|theorem|def|noncomputable def|lemma|instance)\s", re.M)
src0 = open(os.path.join(P, "Formal/Signoff/DivIx.lean")).read()
def run(mt):
    mid, decl, old, new, cnt, kind = mt
    m = re.search(r"^(?:theorem|def) %s\b" % re.escape(decl), src0, re.M)
    assert m, (mid, decl)
    nxt = DECL.search(src0, m.end())
    end = nxt.start() if nxt else len(src0)
    body = src0[m.start():end]
    n = body.count(old)
    assert n >= 1, (mid, "old text not in decl", old)
    body2 = body.replace(old, new) if cnt == 0 else body.replace(old, new, cnt)
    f = os.path.join(OUT, "%s_%s.lean" % (mid, decl))
    open(f, "w").write(src0[:m.start()] + body2 + src0[end:])
    core = str(52 + int(mid[1:]) % 3)
    r = subprocess.run(["taskset", "-c", core, "lake", "env", "lean", f], cwd=P, capture_output=True, text=True,
                       env=dict(os.environ, PATH=LEAN + ":" + os.environ["PATH"], LEAN_NUM_THREADS="1"), timeout=1800)
    errs = [l for l in (r.stdout + r.stderr).splitlines() if re.search(r"(^|: )error", l)]
    killed = r.returncode != 0 or bool(errs)
    first = errs[0].split(os.sep)[-1][:150] if errs else ""
    return "%-4s %-20s %-8s %-38s %r -> %r (x%d) | %s" % (mid, decl, "KILLED" if killed else "SURVIVED", kind, old, new,
                                                          n if cnt == 0 else cnt, first)
with ThreadPoolExecutor(3) as ex:
    res = list(ex.map(run, M))
for l in res:
    print(l)
open(os.path.join(OUT, "RESULTS.txt"), "w").write("\n".join(res) + "\n")
