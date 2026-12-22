# FORMAL ASK (from helper dctl, 2026-12-22 22:20 UTC): bd_link_dctl as the capture stage of a one-token loop ring

Context: research/PROGRAM.md "Owner, 2026-12-22 21:55 UTC" (the decoupled latch controller trial). Helper dctl puts
September's decoupled controller bd_link_dctl (cells/rtl/bd_link.v, frozen; commit 431917a69a; LUT INITs from
cells/verify/inits.py) on ONE stage of varshift's x4 loop: stage 0 of ulink_n_trueResult_24 (a two-stage link), the
capture of the fused loop body uxori15 through the steer ucond_br16. Stage 1 stays bd_link_ctl (Muller). Helper files
(repo paths after the research agent commits them): research/data/dctl/README.md (sections 1-2),
research/data/dctl/si/dctl_ring_si.py, research/data/dctl/si/si_runs.txt, research/data/dctl/bdc_dctl.patch.

## 1. The state space (please check or refute)
Equations (bd_link_dctl, LDN=0 so s = 1, BROAD=1; set/reset form, each one LUT6 with its own feedback):
    b   set  req_in . ld . ~ack_out          reset  ack_out . ~ld          (b is the capture node and req_out)
    a   set  req_in . b . ld                 reset  ~req_in . ~ld          (a is ack_in, through DACK, FASTFALL)
    ld  set  lt . ~a                         reset  a
    lt  =    ~b . ~a . ~ack_out              (the latch enable; the latch is TRANSPARENT while lt = 1)
The ring (one token; inside the loop the loop mux umux1 and the steer are wires):
    n57 (Muller C = C(req_in, ~c_next)) -> region (combinational; its request is a matched line from n57's C)
      -> B0 = bd_link_dctl (req_in = the line's end, ack_out = B1's C) -> B1 (Muller) -> n57's req_in.
    Acks: B0.a -> the region -> n57.c_next; B1.C -> B0.ack_out; n57.C -> B1.c_next. The region's data = f(n57.Q).
Claims, from dctl_ring_si.py (explicit-state, every interleaving, latch Q's as their own gates, ghost token numbers
mod 3 and mod 4):
  (a) Under three assumptions -- `bundle` (every latch's Q and the region's data settle before any control gate moves,
      EXCEPT B0's own D -> Q), `env` (decoupled_si.py's: B0's lt settles before any gate outside B0 moves) and
      `capture` (section 2) -- the ring has no hazard on any control gate, no latch closes on a wrong token, no
      deadlock, and B0 can always capture again. 136 states (M=3), 181 (M=4).
  (b) Each assumption is needed: without `capture` B0 captures a stale token; without `env` hazards, data errors and
      deadlocks; with BROAD=0 (lt = ~b.~a) B0 reopens while B1 is still transparent and B1 closes on the next token.
  (c) Ring rule: ONE bd_link_dctl stage in place of the two-stage link deadlocks (BROAD=1), because b needs ~ack_out:
      it cannot capture while its consumer (n57) holds the ring's only token, which n57 releases only after B0 has
      captured. So for ring-depth counting this cell is NOT a whole-token stage; the ring keeps three stages.
  Questions: Is (a) right with these equations (in particular: is `env` sufficient when B0's neighbours are a Muller
  link and a combinational region rather than decoupled_si's free four-phase source/sink)? Is the `bundle` assumption
  stated narrowly enough (what exactly must B1's and n57's latches satisfy)? Is (c) right in general -- does any
  ring with one token and k half-token Muller stages plus m bd_link_dctl stages need k + m >= 3?

## 2. The capture condition (please check the inequality and say if a term is missing)
B0's latch bit i is a LUT6_2 half: q[i] = lt ? d[i] : q[i], q[i] fed back to its own I2 (or I4). For every bit i and
every delay corner c, with the audit's guard g:
    t_close,i = t(B0.req_in rises) + arc(ub) + wire(b -> ult) + arc(ult, falling) + wire(lt -> bit i's enable pin)
    t_hold,i  = t(d[i] last changes)  + arc(d -> q in the LUT6_2) + wire(q[i] -> its own feedback pin)
    CAPTURE:   t_close,i - t_hold,i >= g
t(B0.req_in) = the line's end + the steer's join and AND gate; d[i] = the region's output wired through the steer.
The bundling rule (A) the sizer already enforces gives t(req_in) - t(d[i]) >= g_A at the region's boundary; CAPTURE adds
the latch's own D -> Q -> feedback round against b -> lt -> enable. tighten.py rule K measures CAPTURE launching both
halves from the sender's outputs at the same time (conservative by rule A's lead). Questions: (i) is "Q back at the
feedback pin before the enable reaches the LUT" the right closing condition for this LUT-latch (or must the enable's
fall also clear the LUT's own internal hazard, i.e. a minimum enable-fall-to-data-change hold)? (ii) which corner
pairing is sound: same-corner (line and datapath scale together) or split (request at its minimum, data at its
maximum, as race_kappa does)? (iii) does anything else in the cell need a timing condition in this ring that
`bundle` hides -- e.g. rule L (ld must not rise before Q has followed D through the reopened window) when the region's
data arrives late in the open window?
Helper dctl's plan: check CAPTURE by corner_audit's rule K on every route, by routed GLS at FAST_MIN and SLOW_MAX with
expected values from the C, and by a failing control (the body line cut to 16 elements, where the Muller design still
passes at meas but CAPTURE cannot hold) that must fail.
