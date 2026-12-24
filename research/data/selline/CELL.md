# CELL: the four-phase argument for one matched delay per mux input (helper selline, 2026-12-23)

Cells: cells/rtl/bd_mux.v (2 inputs) and bdc/emit.py emit_muxn (bdc_muxn{N}_{W}). Patch: keep/patches/.

## 1. The cell

    bd_mux:     j0 = C(x_req, ctl_req.~s)      j1 = C(y_req, ctl_req.s)          (uj0 / uj1, LUT6, unchanged)
    bdc_muxn:   j_k = C(in_k_req, ctl_req.(s == k))                              (decode LUT + bd_c2 uj<k>, unchanged)
    leg k:      a_k = j_k (LUT1 anchor uleg<k>.uor);  r_k = delta_k(a_k) (uleg<k>.udly)          NEW
    z_req     = OR_k r_k                                                         (uzor)            NEW place
    in_k_ack  = C(j_k, z_ack);  ctl_ack = z_ack;  z_data = in_s_data             (unchanged)

Before: z_req = delta(OR_k j_k), one line, sized for the slowest input's path and paid by every input.

## 2. Which two signals race, per input k (launch and capture)

A token through input k is consumed when j_k fires; j_k fires on the LAST of in_k_req and ctl_req (decoded with s).

- **Launch.** The C node of the bd_link feeding input k rises: it closes that link's latch (in_k_data is valid at
  the latch output from then on) and, after the link's own request line, raises in_k_req. The select's link does
  the same for s and ctl_req. Those two C nodes are the common starts (rule A' / A'm measures from them).
- **Request path (early side):** link C -> link line -> in_k_req (or ctl_req) -> j_k -> anchor a_k -> delta_k ->
  uzor -> z_req -> the consumer's C node.
- **Data path (late side):** link latch -> in_k_data -> bd_datamux (with s = k) -> z_data -> the consumer's latch;
  and the select's latch -> s -> bd_datamux -> z_data (s moves the data mux whichever input fires: every leg covers it).
- **Capture.** The consumer's latch closes when its C node rises on z_req: z_data must be settled there first,
  with the guardband (skew.py GUARD_LO / GUARD_HI) on the data side.

So delta_k must cover in_k's data path and the select's path, measured from input k's link and the select's link.
It need not cover input j's data (j != k): from ctl_req-rise to ctl_ack-fall (= z_ack-fall) s is held at k by the
control channel's contract, so in_j_data is a masked input of the data mux LUTs. This is NOT a new assumption: the
one-line cell relied on it already, since an input that holds no token may move while another input's token is out.

What the tools measure per leg (patch): request_sites() finds one site per leg (anchor uleg<k>.uor, knob
<cell>.uleg<k>, macro BD_SZ_..._<CELL>_ULEG<k>); its peers are the MUX's outputs (site_cell: the data mux, its own
input's acknowledge, a bdc_muxn's decode as before), never another leg's anchor or line and never another input's
acknowledge (tighten.other_leg_outs: in_m_ack = C(j_m, z_ack) moves only with input m's token, held at 0 while leg k's
token is out; left in, rule A' refused every leg on the consumer's acknowledge path -- selline v1's bug, found on the
first routed rows, see REPORT.md); A' / A'm / A'j launch only from
links whose request reaches THIS leg's join without crossing storage (leg_launch_filter: input k's link and the
select's link). A launch from another input's link reaches leg k only a lap later (another token) and its data is
masked; without the filter it would size the cheap leg from the expensive input's datapath through a lap, the very
coupling the change removes.

## 3. The fall (FASTFALL) and the drain

- z_req's fall carries no obligation (as before): every input's data is held until its acknowledge falls, which
  follows z_ack's fall, which follows z_req's.
- With FASTFALL the active leg's output falls one LUT after its anchor (bd_delay taps from a_k; bdc's
  bd_delay_gated taps from j_k), and an INACTIVE leg's output is 0 outright: its taps AND its input a_k, which is 0
  until input k's next token. So while leg j fires, leg k cannot contribute anything to uzor, drained or not.
- A leg must drain before ITS OWN next rise. Leg k rises again only after: z_req falls, z_ack falls, in_k_ack /
  ctl_ack fall, a new select token naming k AND a new token on input k, then j_k. Rule F (tighten.py audit_fastfall)
  makes one row per line with side taps: t_flush (the fall rippled through all of leg k's elements, from its tap
  source) + guard < t_reuse = t_exit + shortest_to(tail_k -> tap source_k). shortest_to is a static shortest path,
  so it lower-bounds every return to leg k's input, including returns with other tokens (through other legs) in
  between. **So rule F covers a line that is not the one that fired**: such a line has been draining since its own
  last fall, at least one whole handshake earlier, and its row bounds exactly that drain against its own next rise.
  (Symmetric legs -- memory kernels, BDC_LINK_FASTFALL off -- drain fully before z_req falls: no obligation.)

## 4. Glitch freedom of the OR when s changes between tokens

- At most one r_k is high at any time: r_j can rise only after j_j fires, which needs the next select token, which
  needs ctl_ack (= z_ack) to have fallen, which needs z_req to have fallen, i.e. r_k to have fallen (uzor is an OR of
  one-hot inputs). Every uzor input change happens with the others at 0: a single-input change, no static hazard.
- s may change only while ctl_req is low (bundled control); the join LUTs see ctl_req = 0 then and their decode
  literal is 0 for every s, so a moving s is a masked LUT input (unchanged from the one-line cell). If ctl_req rose
  before s settled, the wrong join could fire: rule E (skew.py, select vs request at uj0 / uj1, and at a bdc_muxn's
  decode with BD_SKEW_MUXN) checks that, on the same LUTs and pins as before.
- With per-input lines a mis-decoded token would now ALSO pick the wrong line length -- but it is already a wrong
  token (the wrong input acknowledged), which rule E exists to exclude; the lines add no new failure.

## 5. What the sizer must check per line

| row | per leg k | change |
|---|---|---|
| A (tighten) | request j_k -> tail_k vs the mux's outputs from common / bundled sources, cell = the mux | cell = mux, not leg |
| A' / A'm (corner_audit) | from input k's link and the select's link C nodes: request at tail_k vs data at z_data | launches filtered per leg |
| A'j (CA_JOINAWARE) | the same launches, data to captures | launches filtered per leg |
| F (rule F) | drain of leg k vs its own return | one row per leg (automatic) |
| select paths | every leg macro BD_SZ_..._UMUX<n>_ULEG<k> never shortened by corner_audit | regex extended |
| E (skew) | ctl_req vs s at the joins / decode | unchanged (joins unchanged) |
| cycle-scoped trim | both legs of a mux on the critical cycle may be trimmed | cycle_macros maps X -> X_ULEG<k> |

The rule code changes (tighten.py, skew.py, corner_audit.py, cycle_macros.py are rule / memo-key files): the A/B arm
runs at the patched rule code; the control is the v34 refresh at HEAD's rule code. Differences in rows on muxes are
the change; any other row difference on the same route would be a bug (check: rows of non-mux cells identical at a
fixed route, section 7 of REPORT.md).

## 6. Cost

- bd_mux: 2 joins + 2 anchors + DELAY0 + DELAY1 + 1 OR + 2 acks + W/2 data (lutcost.py mux8 at 4/4: 19 LUTs, was 13).
  Against the one-line cell: +2 LUTs and DELAY0 + DELAY1 - DELAY elements. bdc_muxn N: + N anchors + an N-input OR
  (1 LUT to N = 6) - the old LUT1 and |j LUT: about +N LUTs, plus sum_k DELAY_k - DELAY elements.
- A symmetric mux (both legs bound by the select path, the common case) pays about one extra line: area up by the
  line's length + 2 LUTs per 2-way mux. The suite has 1126 mux lines today, 2359 legs after (census).
- Time: uzor puts one LUT + one route hop (~0.3-0.5 ns at meas) on the request AFTER the line, both edges, which the
  rule does not credit (it measures at the leg's tail): a symmetric mux on the critical cycle is ~0.6-1 ns slower per
  trip. An asymmetric mux saves (DELAY_expensive - DELAY_cheap) elements per edge on every trip through the cheap leg.
- Not taken: a shared tail, z_req = delta_c(delta0'(j0) + delta1'(j1)) with delta_c = the shorter leg, which saves the
  duplicated length; it needs a three-knob line the per-site sizer cannot size (a shared segment bounded by the min).

## 7. What formal must re-prove (keep/FORMAL_ASK.md)

The cell's per-input bundling (each leg's request trails its own input's data and the select through the data mux,
with no obligation from other inputs' data under the held select), the OR's one-hot / single-input-change property,
and the per-leg drain (rule F) as the condition for the next rise of that leg -- for 2 and N inputs.

## 8. Round 2 (v34.1b): a leg's request walks never pass another leg (patch v4)
A request walk of leg k's token (the must-be-later side) may use only paths through leg k: while that token is out every
other join j_m holds 0 (sec. 4: its decode literal is 0 under the held select, and input m's token cannot be consumed),
so nothing of this token passes another leg. v3 cut other legs only from the LAUNCHES (leg_launch_filter) and the peers
(other_leg_outs); rule A'j's request walk from the select's link (a launch both legs keep) still ran on the whole graph
and so reached the bench / consumer captures through the SHORTEST leg; A'j then found leg k's capture events reached around
leg k's own tail and kept A' at every leg that is not the shortest. Conservative (A' is the stricter row), but it held the
long leg of collatz umux2 at 6 elements (A' +340 ps) where the one-line control's line is 1 (A'j +16650). v4:
tighten.leg_request_graph(edges, parent) = edges without the arcs into another leg's anchor, used for every early walk and
derivation of a leg site in rule_a_joined (and its sibling credits). A' / A'm need no cut: their request arrival is read at
leg k's own tail, which no other leg reaches. Formal: this is the same one-hot premise as Q2 / Q4 (FORMAL_ASK.md Q5).
(sec. 8 written 2026-12-23T23:51:27Z)
