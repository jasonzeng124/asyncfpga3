import Formal.Signoff.Ix

/-!
# A122 (research, 2026-12-23 23:13Z, memtree2p's Q4): port B's acknowledge line uco_b (bd_mem2p) -- the hold and the
# clock-high width it must cover

Plain-language statements (everything else is proof). Times are integers (ps). Walk bounds: `Formal.Signoff.Ix`'s
`Chain` (each real event waits for the one before it through an arc whose weight is at most the real step) and
`chain_bound` (a relaxed shortest-walk labelling is at most any such chain's real time).

bd_mem2p's port B: req_b -> usetup_b (FASTFALL) -> strobe_b -> ubuf (LUT1) -> ram_clk_b -> CLKBWRCLK, and ram_clk_b ->
uco_b (FASTFALL) -> ack_b. bdc/mem.py emit_port_2p masks port B's payload with the store's request:
b_addr = {s_req[1]} & s_addr, b_wdata likewise, b_we = s_req[1] & s_we; b_ack is ack_b (one RAM) or a C-tree over every
RAM's ack_b; the station's done rises on b_ack, and s_req[1] (= req_b, the mask) falls when done rises.

1. `portb_hold` (Ch for port B, A115 Q3's form): every change of a port-B payload pin after the write edge ends a
   waiting chain that starts at ack_b's rise (the mask falls only after done, done only after b_ack, b_ack only after
   this RAM's ack_b). With delta the shortest walk from ack_b to any port-B payload pin, ack_b rising at least
   d_uco after ram_clk_b's rise, and the clock reaching CLKBWRCLK at most D_clk after it: the payload holds for at
   least best + delta after the edge at the pin, best = d_uco - D_clk. So best + delta >= T_HOLD is the condition.
2. `portb_high_width`: the clock's fall at ubuf's output ends a waiting chain from its own rise (uco_b, ack_b, done,
   the mask's fall = req_b's fall, usetup_b's fast fall, strobe_b, ubuf). Its high width is at least the shortest
   such closed walk; with one delay per arc for both edges (the pin-delay model), the width at CLKBWRCLK is the width
   at ubuf's output.
-/

namespace Formal.Signoff.PortB

open Formal.Signoff.Ix

/-- **Ch for port B.** The clock net ram_clk_b rises at Tc; CLKBWRCLK sees it at Tpin <= Tc + Dclk; ack_b rises at
Ta >= Tc + duco (the uco_b line's rise walk at the corner's MIN); a payload pin changes at Tp, the end of a waiting
chain from ack_b's rise (L: a relaxed labelling, 0 at ack_b, delta at the pin). Then Tp - Tpin >= (duco - Dclk) +
delta. -/
theorem portb_hold {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) (L : α → WithTop ℤ)
    (hL : Relaxed arc ok L) (ack pin : α) (delta : ℤ) (hack : L ack = 0) (hpin : L pin = (delta : WithTop ℤ))
    (Tc Tpin Ta Tp duco Dclk : ℤ) (c : List (α × ℤ)) (hc : Chain arc ok (ack, Ta) c)
    (hlast : lastOf (ack, Ta) c = (pin, Tp)) (hclk : Tpin ≤ Tc + Dclk) (huco : Tc + duco ≤ Ta) :
    (duco - Dclk) + delta ≤ Tp - Tpin := by
  have h := chain_bound arc ok L hL (ack, Ta) c hc
  rw [hlast] at h
  simp only [hack, hpin, zero_add] at h
  have h' : delta ≤ Tp - Ta := by exact_mod_cast h
  omega

/-- **Port B's clock-high width.** ram_clk_b rises at Tr and next falls at Tf, the end of a waiting chain from its
own rise (L: relaxed, 0 at the clock net's rise node `up`, W at its fall node `dn`). Then Tf - Tr >= W. -/
theorem portb_high_width {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) (L : α → WithTop ℤ)
    (hL : Relaxed arc ok L) (up dn : α) (W : ℤ) (hup : L up = 0) (hdn : L dn = (W : WithTop ℤ))
    (Tr Tf : ℤ) (c : List (α × ℤ)) (hc : Chain arc ok (up, Tr) c) (hlast : lastOf (up, Tr) c = (dn, Tf)) :
    W ≤ Tf - Tr := by
  have h := chain_bound arc ok L hL (up, Tr) c hc
  rw [hlast] at h
  simp only [hup, hdn, zero_add] at h
  exact_mod_cast h

end Formal.Signoff.PortB
