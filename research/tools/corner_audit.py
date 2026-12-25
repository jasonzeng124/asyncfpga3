#!/usr/bin/env python3
"""corner_audit.py ROUTE_DIR [options] -- every post-route constraint of one route at ONE delay corner (the full
stack's worst case by default), and a per-line sizes.vh proposal: each matched delay as short as ITS OWN constraints
allow at the given guards.  PROGRAM item 3 ("shrink the matched delays to what the sim proves"), per cell instead of a
global factor.

    python3 research/tools/corner_audit.py $S/k4/xorshift/seed1                 # worst case, residual guards
    python3 research/tools/corner_audit.py $S/k4/collatz_s50/seed2 --fast-min   # FAST_MIN everywhere

ROUTE_DIR is a bdc/fusion_bench.py route (seedN/), with pnr/{soak_xray.sdf, soak_routed.json, sizes.vh}
(pnr/soak_xray.sdf from cells/gls/fid/xray_delay.py, as the k4 full-stack scripts make it).  Writes into --out
(default <scratchpad>/cs/<kernel>__<seed>__<corner>/):

  soak.sdf          the corner SDF (research/tools/corner_sdf.py), with soak_routed.json linked beside it
  report.txt        every constraint the audits measure, with its margin at this corner and guard, worst first
  lines.tsv         per delay line: size, chain delay at the corner, the constraints it sits on, proposed size
  sizes.vh          the proposal (route's sizes.vh with changed lines only)
  verify.txt        the audits re-run on the corner SDF with every changed line's chain set to its PREDICTED delay

THE AUDITS ARE NOT RE-IMPLEMENTED.  Each run imports cells/verify/skew.py (which imports tighten.py) and
cells/verify/arb_fork.py in a fresh subprocess, patches, for that process only, tighten.req_guard (rule A/F/H/I/K/L
guard: max(a_frac * t_data, a_min) instead of max(0.2 * t_data, 200)) and skew/arb_fork GUARD_LO/GUARD_HI, and calls
their main()s -- the same `verify/<audit>.py <sdf>` invocation bdc/fusion_bench.py makes, on the corner SDF.  Rule D
is reported, never sized on: it is a screen (tighten.py and research/tools/audit_route.sh say so).  Rules B/C keep the
vendor's own BRAM numbers.

TWO DEPARTURES FROM tighten.py's RULE A, both on by default and both printed in report.txt:
  * a constant driver ($PACKER_GND_DRV/VCC) never starts a data path (--keep-const-launch restores it): on
    xorshift_s50 seed 1 the GND tie-off into ucmpi0's carry chain was the "latest data" by 3.4 ns;
  * A' -- where tighten can only pair a cell as a BUNDLED CHANNEL (request from the cell's join at t=0, data from
    the upstream link's latch at t=0, which drops the upstream link's DELAY lead), the same rule is re-measured from
    each upstream link's C node with skew.py's storage-crossing walk(), and A' is what gets sized
    (--rule-a-tighten sizes tighten's own row instead).  tighten's row is still reported, as rule "a".

WHICH LINE A CONSTRAINT DEPENDS ON is MEASURED, not inferred from names: for each delay line (a sizes.vh macro, all its
chains), one more run with that line's internal arcs (its LUT arcs and link-to-link hops) set to 0.  Every constraint
whose margin drops is one the line sits on the early side of (a request, a hold path, a close); dM = how much it
dropped.  A line on no constraint keeps its size.  Shortening by d ps then costs at most min(k*d, dM) on that
constraint, k = max(observed slope dM/D, 1; 0.97 for rule E) -- a shortest path can lose at most what the line gives
up, and never more than removing the whole line did.  Drops on one constraint from several lines are ADDED (an upper
bound).  The shrink is greedy, longest line first; a constraint already negative is first fixed by padding its own
knob (the rule's attributed line, else the line it depends on most).

PER-LINK COST (cells/hw/tighten_loop.sh: a shortened chain gets CHEAPER per link -- 418 -> 304 ps on uaddi0 -- so
"n links at today's cost" under-delivers, in the short direction).  A line of n links shortened to m is assumed to
deliver
        D(m) = min( D(n) - (n - m) * c_rm ,  lut_lo + (m - 1) * c_lo )
  c_rm   the line's own DEAREST link-to-link step at this corner (removing the slowest links first);
  c_lo   the CHEAPEST link-to-link step (LUT arc + routed hop) measured on ANY chain of this route at this corner,
         lut_lo the cheapest chain LUT arc: the rebuilt line is assumed as compact as the most compact link this
         route ever placed.
and a padded line D(n) + (m - n) * c_lo.  Lines keep >= --floor links (default 1: a line is never removed; 0 stays 0).
The harness's own lines (upipe, uspin) are measured but kept unless --all-lines.
SELECT PATHS ARE NEVER SHORTENED (default; --shrink-selects to allow): every mux's own delay (BD_SZ_UUT_UMUX*) and
every link on a channel bdc reads as a SELECT (bdc/emit.py select_channels(), from the route's input.mlir; DELAY and
SDELAY) keep at least their current size.  None of the rules here sees the race these lines guard -- a select that
arrives before its data token, after which the mux fires on the data request alone -- and two shortened select paths
failed the full stack on routes the proposal was not measured on (ipow umux3, collatz64 ulink_n14__1; JOURNAL
2026-11-09 / 11-11).  They may still be padded.

VERIFY: the corner SDF re-audited with each changed line's chain arcs scaled to D(m)/D(n) -- path switching included,
exactly as the audits see it.  A constraint that comes out below --slack bumps the line that cost it most, and the
loop repeats.  This is still ONE route: a proposal must be routed and put through the full stack before it is a size.
"""
import argparse, collections, contextlib, io, json, math, os, pathlib, re, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent
VERIFY = REPO / "cells" / "verify"
SCRATCH = pathlib.Path("/tmp/claude-0/-home-user-asyncfpga3/5430fd50-f33d-52a5-8a52-f19d5b6000df/scratchpad/cs")
RE_LINK = re.compile(r"^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$")
# CA_SIZERULE=1 (opt-in, 2026-11-17; research/data/sizerule/README.md): "sizerule1", one sizing rule for every kernel.
# Unset, every output of this tool is byte-identical to before.  Set, three things change and nothing else:
#   1. ONE band for the delay chains and the rest of the fabric (LUT + wire): --band defaults to 0.21 and no
#      --inst-rx override is applied, so a chain and the data path it matches sit at the same band position (the audit's
#      corner row: never mix corners).  The default corner put chains at 0.21 and the data's LUTs and wires at 0.288.
#      CARRY4 / F7F8 / FF stay at SLOW_MAX (--cell default): they were never measured (SIM-VS-BOARD row 2) and the draws
#      take them up to 1.0.  The residual guards (--guard-lo/hi, --a-frac/--a-min) are unchanged: they already are the
#      measured within-die scatter, not the band.
#   2. A shortened line is priced at its own MEAN link step as routed: D(m) = D(n) - (n - m) * c_own.  The default
#      prices removal at the line's dearest step and caps the rebuilt line at lut_lo + (m - 1) * c_lo, c_lo the single
#      cheapest hop anywhere on the route; on the farm's line accounts (fipowrh_la, fcsel3m_la, fc64eq_la) that gave
#      proposals ~1.6-2x what the line needs as routed.  How a re-placed chain's cost moves is a route-to-route spread,
#      which the per-cell max over routes (max_sizes.py) and the draws on fresh routes already cover; pricing it again
#      per route counted it twice.  CA_SIZERULE_MLO=1 adds the cap lut_lo + (m - 1) * c_mlo back, c_mlo the lowest MEAN
#      step of any chain of >= 3 links on the route (still milder than the default's single cheapest hop).  Padding
#      keeps the default price (c_lo: more links, never fewer).
#   3. Select paths are sized like any other line (implies --shrink-selects): PROGRAM 2026-11-15 withdrew the select
#      rule; rules E and M, which this tool sizes on, model the select races.
#   CA_SIZERULE_FLOOR=sizes.vh: no line is proposed below its value there (the largest size that failed a draw + 1).
SIZERULE = os.environ.get("CA_SIZERULE", "") == "1"
SIZERULE_FLOOR = os.environ.get("CA_SIZERULE_FLOOR", "")
SIZERULE_MLO = os.environ.get("CA_SIZERULE_MLO", "") == "1"
# CA_TRIM=1 (opt-in, 2026-11-20; research/data/trim/README.md): the proposal is for THIS route's bits, not for a new
# route.  A line whose elements g[1..N-1] are LUT2s with a side input can be re-entered at any g[k] by LUT INIT
# (research/tools/auto/trim_lines.py), so its length can move anywhere in 1..N (N = the elements placed) with no
# re-route.  Set: each such line's new delay is priced EXACTLY from this corner's arcs -- the line's input wire into
# the new entry pin, that pin's LUT arc and the chain after it (_trim_entries) -- instead of at a mean step; a pad
# can raise a trimmed line back up to N and no further; every other line keeps its size (a new size needs a route).
# The constraints, their margins and negative_sized.tsv do not depend on it (they are the route as built and trimmed).
# Unset, every output is byte-identical.
TRIM = os.environ.get("CA_TRIM", "") == "1"
# CA_JOINAWARE=1 (opt-in, 2026-11-17; research/data/sizerule/joinaware.md): an operator's data is checked where it is
# CAPTURED, not at its own request.  Unset, every output of this tool is byte-identical to before.  Set:
#   * for every cell with an A' row (a generated operator whose data comes only from its upstream links), the data's
#     forward cone is followed to every capture: a bd_latch data pin (event: that latch's enable; compared at the latch
#     output, data via D->Q against the enable via EN->Q -- the latch-OPEN contract every other rule measures from: A'
#     launches the next cell's data at the link's C node, rule E crosses a latch on its enable, rule I composes a stage
#     from the sender's enable), or a steer / mux select pin (event: the request pin on the same LUT, as rule E pairs
#     them).  Launch: each upstream link's C node, as A'; the capture side walked with C-elements waiting for their
#     LAST input (skew.py's AND seeding, always on here) and each link C node seeded from its request pin only (its latch
#     cannot open before its request; an acknowledge on c_next is a lap).  This is row "A'j" (sized, rule A); the cell's
#     A' row becomes rule "a" (reported, not sized).  A cell whose cone reaches anything else (a storage input that is
#     not a latch's data or a select, an input of a non-combinational cell with no timing arc -- an FF's D, the PS7, an
#     IO --, a capture with no event or one its own request does not lead to) keeps A' and gets an unsized "j" row
#     saying why.
#   * the join credit (formal FOR-RESEARCH B3: "the later request must cover every input's data"): when the operator's
#     request reaches exactly one storage node, a join J (so its acknowledge is J's), J's other inputs (siblings) are
#     credited with a lower bound on their arrival relative to the launch S: min over S's forward ancestors A (the
#     C nodes driving S's req_in) of s(A -> sibling) - l(A -> S) [S fired by its request], and over S's acknowledge
#     sources K (the C nodes driving S's c_next) of s(K -> sibling) - l(K -> S) [S released by its acknowledge, which
#     is J's, which the sibling's acknowledge also waits for]; the min of the two is a lower bound in every interleaving
#     (research/data/sizerule/joinaware.md).  J's firing is then max(own input, credited sibling) on the capture walk.
#   * guard: A''s, max(a_frac * data, a_min), unless the credit binds; then max(a_frac * (data + capture + 2 l(A -> S)),
#     a_min) -- both legs, as rule E's 0.97 / 1.03, since the capture leg then runs through another cell's request.
#   * a line that no measured constraint depends on, and whose cell has an A'j row, may go to --floor (it is measured
#     free, not unmeasured); every other line on no constraint is kept, as before.
JOINAWARE = os.environ.get("CA_JOINAWARE", "") == "1"
# CA_PAD_STALL_PS=N (opt-in, 2026-11-30; unset: the sizing below byte for byte as before): in step 3 (verify, pad what
# still fails) a constraint whose margin moved less than N ps since its line was last padded stops being padded on that
# line -- the pad is undone and pad_target() looks for another line (or calls it unfixable). Why: when the padded line
# sits on both sides of a race (rule E's request and condition through one fork-out line), every element added leaves
# the same deficit and the loop pads element by element to max_iter: fill's FIFO preview 1 -> 33 elements for a -24 ps
# deficit that never moved, sqrtsub s2 v14 72 elements (27.9 of its 34.3 ns), twoloops s2 66 (research/JOURNAL.md
# 2026-11-30). The ratchet then keeps the runaway. Padding that buys nothing is not a fix; the constraint stays short and
# is reported as before.
PAD_STALL = int(os.environ["CA_PAD_STALL_PS"]) if os.environ.get("CA_PAD_STALL_PS") else None
# CA_PAD_SLOPE=R (opt-in, 2026-12-12, research/data/tripfuse; unset or 0: byte-identical): a short constraint is padded on
# its attributed knob (else the line of largest slope, ties by total dependency) -- but where that line's OBSERVED slope
# on the constraint (dM / D: what one more ps of line buys) is below R x the best candidate's, pad the best candidate
# instead.  Why: rule E's slope is floored at its nominal 0.97, so a line that buys 13 ps per 270-ps element ties with one
# that buys 210, and the pad loop (credit() at the observed slope) then adds up to 200 elements to the weak one per round:
# tripfuse_a's sqrtsub s1 grew ucontrol_merge0_rlink 2 -> 205 for one E row at its exit steer (P 34.4 -> 115.8 ns), whose
# select's own link (ulink_n77_folink, 3 elements) bought 0.8 ps per ps.  verify() re-checks every pad either way.
PAD_SLOPE = float(os.environ.get("CA_PAD_SLOPE") or 0)
# CA_BENCHCAP=1 (opt-in, 2026-11-19, with CA_JOINAWARE=1; data: research/data/benchcap/): the kernel's LAST operator --
# the one whose data is out0's -- is checked against the bench's clocked capture, not against its own request.  Unset,
# every output of this tool is byte-identical to before.  Why: on every kernel that operator kept A' (row "j": "its data
# reaches 64 input(s) that are not a latch's data or a select"), because its data's only sinks are flip-flops of the
# PS-clocked bench (cells/hw/gen_bench.py: result_hold, sampled in S_WAIT_RES only once BOTH 2-flop synchronisers
# of out0_req, o_req_l_s and o_req_s, read 1; o_data_capture, the free-running mirror the host reads by hand, ms after
# an idle handshake).  On isprime / gcd (a bdc_muxnN mux: its select decode sel[k] = ctl_req & (s == k) is a LUT of its
# own, outside its join C-elements uj0..ujN-1) A' then took that decode as data and measured it two crossings deep:
# the select link's return to zero after the BENCH's acknowledge (o_ack_pl = bench_o_ack & o_req_pl, a LUT the timing
# graph crosses as if the clocked bench_o_ack were already 1) -- a lap, not this token, that grows with the mux's own
# delay, so no line could pad it (-5125 ps on isprime umux13, -3422 on gcd umux21).  Set, two things change, in A'j only:
#   * a cone sink that is the D or CE pin of a flip-flop clocked by a global clock (its CK net driven by a BUFG*) is a
#     CLOCKED capture.  Its event: the operator's request entering that clock domain -- the earliest arrival, on A'j's
#     own early walk from the launch, at any input pin of a flip-flop on the same clock that the operator's request
#     tail reaches without crossing storage (out0_req's synchronisers' first stages, and anything else it reaches:
#     the earliest one is the conservative choice) -- plus CA_BENCHCAP_PS (default 19000): the bench samples out0's data
#     at least two full clock periods after a synchroniser's first stage can first have seen the request (one period
#     per flop; a first stage that samples the rising request inside its window still hands it on one edge later), at
#     the fastest clock the board scripts set (FCLK0 100 MHz, CLK_CTRL 0x00100A00; build_bench.sh closes the bench at
#     83 MHz), less 1000 ps for the first stage's setup / hold window, the capture flop's setup and the clock tree's
#     skew: 2 * 10000 - 1000.  The data's arrival at the flop's pin (A'j's late walk) must beat that event, with A''s
#     guard on the data leg; the event's walk must pass through the operator's tail, as for every A'j capture.  A
#     request that reaches no flop on that clock leaves the sink odd (the operator keeps A', as before).
#   * a cone sink that is an input of one of the operator's OWN join C-elements (a storage node inside the operator
#     that reaches its request chain's head without crossing storage: bdc_muxnN's uj<k>, fed by its select decode) is
#     neither a capture nor odd: it is the request's own cause (sel[k] rises, then uj<k> fires, then the chain), not a
#     place where data must beat a request.  The race on that decode -- s settling before ctl_req -- is a select race,
#     between two pins of the decode LUT, which A' never measured either.  CA_BENCHCAP_OWNJOIN=0 keeps such a sink odd.
#   The row's text says how many sinks of each kind it saw.  Nothing else moves: other rules, other cells' rows, and an
#   operator whose cone reaches any other non-capture keep their old rows.
BENCHCAP = os.environ.get("CA_BENCHCAP", "") == "1"
BENCHCAP_PS = int(os.environ.get("CA_BENCHCAP_PS", "19000"))
BENCHCAP_OWNJOIN = os.environ.get("CA_BENCHCAP_OWNJOIN", "1") != "0"
RE_LINK_C = re.compile(r"\.ctl\.u\.u/O6$")     # a bd_link (Muller) controller's C node
# CA_FAST=1 (opt-in, 2026-11-18; research/tools/ca_fast.py): the same audits, the base run made in this process and
# every later run (each line's sensitivity, each verify) in a fork of it, with the functions they call memoized exactly
# (topology by content; walks, rows A' / A'j and the other weight-reading functions by content and by the pins whose
# arcs they read, so a run that changes a line's arcs recomputes only what read them).  The outputs are the same files,
# byte for byte (research/tools/auto/ca_fast_e2e.sh).  Unset, nothing changes.  Ignored with --cut / --drop-inst /
# --osc (those runs change the graph itself).
FAST = os.environ.get("CA_FAST", "") == "1"
# formal A114 F2: the corner sign-off (research/tools/signoff_audit.py install_twin) sets this; rule_a_joined then records,
# per A'j row, each (launch, capture) pair's margin and the derivation of its request walk (walk_derive), and
# research/tools/signoff_joindip.py runs A114's dip recursion over the two corners' records.  False: nothing recorded.
DIP_CAPTURE = False
_ORIG = {}                     # the functions worker() wraps, as first imported (CA_FAST: as ca_fast wrapped them)
BASE_ARB = []                  # CA_FAST: the base run's (arb_rc, arb_log); rule J reads no scaled arc
NOMINAL = {"E": None}          # rule E: the request leg is guarded at GUARD_LO; set from args
SIZED_RULES = set("AEFHIKLBCSW")  # D is a screen; J has no delay line; S: research/tools/station_row.py (rule C
# + one stage).  F' (tighten.py rule F': a FASTRISE line filled before its input falls, premise P3 of rule F's polarity
# walk; formal A124) is GATE_ONLY below: its rows gate the verdict but size no line, so a line that only an F' walk
# crosses stays "on no measured constraint: kept" as before
# W: tighten.py rule W, the mux acknowledge race (formal A121 Q2): sized like F (no knob; padded on the line it depends on
# most -- the select link's line or the mux's own, both on its later side), and below slack it gates like every sized row
# THE VERDICT (PROGRAM 2026-12-22 23:16 item 4: "CLEAN can mean a check did not run"; research/data/signoff/README.md).
# A route is CLEAN iff negative_sized.tsv has no row.  Beside the sized rows (SIZED_RULES below --slack) it gets these,
# each with fix "unfixable" (no delay line is padded for them; they gate):
#   X   an audit that did not run: tighten / skew / arb_fork exit code not 0 or 1 ("a gap, not a pass"; arb_fork
#       raising).  Exit 1 is decided by the rows: tighten exits 1 on D rows, on its own A rows and on F / L / K gaps;
#       skew on an E row whose guarded margin is in (-1, 1) ("VIOLATED +0"); arb_fork on a J row <= 0.
#   J   a rule J row below --slack (an arbiter's A0 fall), or an arbiter rule J could not resolve ("NOT RESOLVED").
#   Ch  rule C's hold bound (the clock-to-out line's best + delta, the shortest ack -> payload path on raw arcs: formal
#       A115 Q3 / A116; vs the RAM's hold), below --slack: a row, no longer prose.
#   U   a row below --slack whose rule is in none of SIZED_RULES, GATE_ONLY, SUPERSEDED (fail closed: a rule letter
#       this file does not know gates until it is placed).
#   G   a gap an audit reports ("not audited", "not checked", "cannot pair", "no path", "no common source", "NOT
#       RESOLVED", ...) that GAP triage (gap_triage()) does not find covered by another measured row.
# Superseded rows (SUPERSEDED: rule -> what measures it instead) and covered gaps are written to verdict.tsv with the
# reason, never dropped silently; a margin of -1 on a gating row means "not measured".
GATE_ONLY = {"J", "Ch", "F'"}
SUPERSEDED = {
    "D": "rule E (skew.py) measures the same select gates from the divergence point with guards; D is tighten's screen",
    "a": "the cell is re-measured by A' / A'm / A'j (rule A, sized)",
    "j": "the cell keeps its A' row (rule A, sized); this row only says why A'j did not apply",
}


# ============================================================== worker (one audit run, fresh process)

_LINK_BASE = {}     # instance -> the base of the delay line it is an element of (RE_LINK), None for any other


def verdict_rows(base, cons, kernel_con, slack, prefix):
    """-> (gate, vrows): gate = [(rule, margin, key, why)] the gating rows beyond the sized ones (negative_sized.tsv,
    fix "unfixable"); vrows = [(status, rule, margin, key, why)] for verdict.tsv: those rows (GATE), the superseded rows
    below slack (SUPERSEDED), every gap (GATE / COVERED) and each audit's exit code."""
    gate, vrows = [], []

    def g(rule, margin, key, why):
        gate.append((rule, margin, key, why))
        vrows.append(("GATE", rule, margin, key, why))
    for name, rc in (("tighten", base.get("tighten_rc")), ("skew", base.get("skew_rc")), ("arb_fork", base.get("arb_rc"))):
        rc = 0 if rc is None else rc
        if rc in (0, 1):
            vrows.append(("RC", "-", "-", "%s exit %s" % (name, rc), "decided by the rows" if rc else "ok"))
        else:
            last = [l.strip() for l in base.get({"tighten": "tighten_log", "skew": "skew_log",
                                                  "arb_fork": "arb_log"}[name], "").splitlines() if l.strip()]
            g("X", -1, "X %s exit %s" % (name, rc), "the audit did not run to the end (a gap, not a pass): %s"
              % (last[-1][:150] if last else "no output"))
    for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"]):
        if c["margin"] >= slack or c["rule"] in SIZED_RULES or not kernel_con(k):
            continue
        if c["rule"] in GATE_ONLY:
            g(c["rule"], c["margin"], k, "gated, not sized (no delay line is attributed to it)")
        elif c["rule"] in SUPERSEDED:
            vrows.append(("SUPERSEDED", c["rule"], c["margin"], k, SUPERSEDED[c["rule"]]))
        else:
            g("U", c["margin"], "U %s %s" % (c["rule"], k), "rule %s is not placed (sized, gated or superseded): "
              "fail closed" % c["rule"])
    for gp in base.get("gaps") or []:
        if prefix and gp["label"] not in ("skew", "sdf") and not gp["label"].startswith(prefix):
            continue                                   # a harness gap (upipe / uspin), as kernel_con for rows
        key = "G %s %s" % (gp["kind"], gp["label"])
        if gp["disp"] == "MEASURED":                   # a gap measured here (rule Ix): gates below slack like a row
            if gp["margin"] < slack:
                g("Ix", gp["margin"], "Ix %s" % gp["label"], gp["why"])
            else:
                vrows.append(("COVERED", "Ix", gp["margin"], key, gp["why"]))
        elif gp["disp"] == "GATE":
            g("G", -1, key, gp["why"])
        else:
            vrows.append(("COVERED", "G", "-", key, gp["why"]))
    # the sign-off twin (signoff_audit.install_twin) read arcs with no MIN-map entry at their MAX on the must-be-later
    # side, which is not a lower bound (npnr review2 #4): the rows are not the sign-off's, so the run gates
    if base.get("twin_miss"):
        g("X", -1, "X signoff twin: %d arc read(s) with no MIN value" % base["twin_miss"],
          "the twin read those arcs at their MAX on the must-be-later side: not a lower bound")
    return gate, vrows


def link_base(inst):
    b = _LINK_BASE.get(inst, 0)
    if b == 0:
        m = RE_LINK.match(inst)
        b = _LINK_BASE[inst] = m.group("base") if m else None
    return b


_LINK_SRCS = {}     # (sdf path, its pin count) -> {line base: [src pin, ...] in the parse's order}


def link_srcs(path, edges, pin_split):
    """The pins of each delay line that have arcs out, from one parse of `path` (the same pins every parse)."""
    k = (str(path), len(edges))
    r = _LINK_SRCS.get(k)
    if r is None:
        by = collections.defaultdict(list)
        for src in edges:
            b = link_base(pin_split(src)[0])
            if b is not None:
                by[b].append(src)
        r = _LINK_SRCS[k] = dict(by)
    return r


# scale_line_exact (2026-12-22, helper divack3; landed with no knob 2026-12-23 after audit T270 item 3, rows 3a-3i):
# a scaled line's arcs keep their rounding residual.  Why: the verify step prices a pad of m - n links at D(m) = D + (m - n) * c_lo and re-times the route with
# every arc of the line at int(round(w * D(m) / D)).  On a divider's ~100 ns line one link at c_lo is f - 1 ~ 0.0012, so
# every arc under ~410 ps rounds back to itself: the request moves by ~2 ps instead of ~130, CA_PAD_STALL_PS undoes the
# pad and the row is called unfixable (divack_ab task 23 if_loop_3 s3: A udivsi0 -120, "bought +2 ps"; ctl tasks 47 / 50
# digitdiv / digitsum s4 it 1: A udivui0 -111, "+9 ps"; reproduced on the patched il3 s1 route: f = 1.001156 -> req +2 ps,
# research/data/divack3/).  A shrink is under-priced the same way (a 1-link shrink re-times at ~half its loss).  Here the
# arcs are taken in chain order (element index, pin) and each class -- the line's own hops (O -> next element), the LUT
# arcs from a hop-fed pin, the LUT arcs from a side pin (a fast-fall gate) -- carries its rounding residual to the next
# arc of the same class, so any walk along the line moves by D * (f - 1) within a few ps.  f = 0 (the sensitivity runs)
# and f = 1 are left to the old loop (exact there).  A factor <= 1 still only lowers weights (the residual is in
# [-0.5, 0.5)), so ca_fast's decrease_only stays true; ca_fast.changed_pins marks every pin of a line scaled by f != 1.

def scale_line_exact(edges, srcs, b, f, pin_split, is_output):
    def order(src):
        inst, port = pin_split(src)
        return (int(RE_LINK.match(inst).group("i")), port)
    srcs = sorted(srcs, key=order)
    fed = {dst for src in srcs if is_output(src) for dst, _ in edges[src] if link_base(pin_split(dst)[0]) == b}
    res = collections.defaultdict(float)
    for src in srcs:
        cls = "hop" if is_output(src) else ("lut" if src in fed else "side")
        new = []
        for dst, w in edges[src]:
            if link_base(pin_split(dst)[0]) == b:
                x = w * f + res[cls]
                w = int(math.floor(x + 0.5))
                res[cls] = x - w
            new.append((dst, w))
        edges[src] = new


def worker(sdf, spec):
    """Run tighten.main, skew.main (verbose), arb_fork.main on `sdf`, with guards patched and chain arcs scaled per
    spec['scale'] {chain base: factor}.  -> JSON-able dict of constraints (+ chain geometry when spec['chains'])."""
    sys.path.insert(0, str(VERIFY))
    sys.argv = [sys.argv[0], str(sdf)] + [x for o in spec.get("osc", []) for x in ("--osc", o)]
    import skew                       # imports tighten with argv = [prog, sdf] (+ --osc for rigs with oscillators)
    import tighten as T
    import arb_fork
    if FAST:
        import ca_fast
        ca_fast.install(T, skew, sys.modules[__name__])
        if ca_fast.M.gen:             # a forked run: the pins whose outgoing arcs this run's scale changes
            ca_fast.M.changed = ca_fast.changed_pins(spec.get("scale") or {}, RE_LINK, T.pin_split)
            ca_fast.M.decrease_only = all(f <= 1 for f in (spec.get("scale") or {}).values())
            if spec.get("entry"):     # CA_TRIM: entries moved -- arcs cut and restored, not only shortened
                ent = set()
                for g, _, _, _ in ca_fast.install.raw.values():
                    for b, (k, e) in spec["entry"].items():
                        ent |= set().union(*_entry_pins(T, g, b, k, e))
                ca_fast.M.changed = frozenset(ca_fast.M.changed | ent)
                ca_fast.M.decrease_only = False
            ca_fast.M._stale = None
            ca_fast.stale_keys()      # before this run replaces any base entry
    for name in ("parse_sdf", "line_links", "cell_boundary", "audit_fastfall", "audit_fastrise", "false_arcs"):
        _ORIG.setdefault(name, getattr(T, name))
    # CA_TRIM's verify: spec['entry'] {chain base: [k, e]} re-times the route as if trim_lines.py had moved the line's
    # entry from g[e] to g[k]: exactly what false_arcs() makes of a trimmed route's INITs -- g[k]'s pin from g[k-1]
    # loses its LUT arc (the side input is the entry), g[e]'s gets its arc back (an AND / OR element again).  Every
    # rule then reads the line as it would on the trimmed route (chain_side_arcs: g[k] is no longer fed, so its side
    # arc is the rising entry), wires and the anchor the entry skips included.  Unset: false_arcs() as imported.
    entry = spec.get("entry") or {}
    orig_fa = _ORIG["false_arcs"]
    if entry:
        def fa(edges, sdf=None):
            dead, jp = orig_fa(edges, sdf)
            dead = set(dead)
            for b, (k, e) in entry.items():
                cut, back_on = _entry_pins(T, edges, b, k, e)
                for pins, inst, on in ((back_on, "%s.chain.g[%d].u" % (b, e), True),
                                       (cut, "%s.chain.g[%d].u" % (b, k), False)):
                    for p in pins:
                        for o, _ in edges.get(p, ()):
                            if T.pin_split(o)[0] == inst:
                                (dead.discard if on else dead.add)((p, o))
            return dead, jp
        T.false_arcs = fa
    else:
        T.false_arcs = orig_fa
    a_frac, a_min = spec["a_frac"], spec["a_min"]
    T.req_guard = lambda p, t: max(int(a_frac * t), a_min) + T.SLACK
    skew.GUARD_LO, skew.GUARD_HI = spec["glo"], spec["ghi"]
    arb_fork.GUARD_LO, arb_fork.GUARD_HI = spec["glo"], spec["ghi"]
    skew.VERBOSE = True
    scale = spec.get("scale") or {}
    orig_parse = _ORIG["parse_sdf"]

    def parse(path):
        edges, celltype, n_io, n_ic = orig_parse(path)
        srcs = link_srcs(path, edges, T.pin_split)   # made once per route (the base run): every fork inherits it
        for b, f in scale.items():                     # each src is rewritten on its own, so the order is free
            if f not in (0.0, 1.0):
                scale_line_exact(edges, srcs.get(b, ()), b, f, T.pin_split, T.is_output)
                continue
            for src in srcs.get(b, ()):
                new = []
                for dst, w in edges[src]:
                    if link_base(T.pin_split(dst)[0]) == b:   # LUT arc or link-to-link hop
                        w = int(round(w * f))
                    new.append((dst, w))
                edges[src] = new
        # --cut REGEX: case analysis -- drop every arc whose "src -> dst" matches (e.g. the arcs that cannot toggle in
        # the case being checked); the audits then time only what is left
        for rx in spec.get("cut", []):
            crx = re.compile(rx)
            for src in list(edges):
                edges[src] = [(dd, ww) for dd, ww in edges[src] if not crx.search(f"{src} -> {dd}")]
        # --drop-inst REGEX: remove whole instances (their CELL entries and every arc touching them), e.g. the delay
        # line that is not in play in a case, so the audits' per-cell line pairing cannot pick it
        for rx in spec.get("drop", []):
            crx = re.compile(rx)
            gone = {i for i in celltype if crx.search(i)}
            for i in gone: celltype.pop(i, None)
            for src in list(edges):
                if crx.search(T.pin_split(src)[0]):
                    edges.pop(src); continue
                edges[src] = [(dd, ww) for dd, ww in edges[src] if not crx.search(T.pin_split(dd)[0])]
        # --osc: a declared free-running oscillator's arcs are cut here too, so routed_graph() (rule A') sees the same
        # graph tighten.main does after its own --osc handling
        for pre in spec.get("osc", []):
            for src in list(edges):
                i = T.pin_split(src)[0]
                if i == pre or i.startswith(pre + "."):
                    edges[src] = []
        return edges, celltype, n_io, n_ic
    T.parse_sdf = parse
    # A zeroed line prices its own links at 0 ps: tighten's RECOMMENDATION (not its margin) divides by that.
    orig_ll = _ORIG["line_links"]

    def ll(n, *a, **k):
        try:
            return orig_ll(n, *a, **k)
        except ZeroDivisionError:
            return n, 1, "line zeroed by corner_audit"
    T.line_links = ll
    # Rule A's cell_boundary() lets the packer's constant drivers start a data path (tighten.py's own CONST_DRV
    # comment: a net that never transitions cannot start one; starts_reaching() and skew.py already drop them).
    # On xorshift_s50 seed 1 the GND tie-off into ucmpi0's carry chain was the "latest data" by 3.4 ns.
    ocb = _ORIG["cell_boundary"]
    T.cell_boundary = ocb
    if spec.get("drop_const", True):
        T.cell_boundary = lambda *a, **k: {s for s in ocb(*a, **k) if not T.is_const(s)}
    f_rows = []
    orig_ff = _ORIG["audit_fastfall"]

    def ff(*a, **k):
        r = orig_ff(*a, **k)
        f_rows.extend(r)
        return r
    T.audit_fastfall = ff
    fr_rows = []
    orig_fr = _ORIG["audit_fastrise"]

    def fr(*a, **k):
        r = orig_fr(*a, **k)
        fr_rows.extend(r)
        return r
    T.audit_fastrise = fr

    out = {}
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
        try:
            out["tighten_rc"] = T.main()
        except SystemExit as e:
            out["tighten_rc"] = e.code
    out["tighten_log"] = buf.getvalue()
    install_ackcut(T, skew, sdf, out["tighten_log"])          # rule E's and A''s data walks (ACK CUT, above)
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
        try:
            out["skew_rc"] = skew.main()
        except SystemExit as e:
            out["skew_rc"] = e.code
    out["skew_log"] = buf.getvalue()
    buf = io.StringIO()
    if FAST and ca_fast.M.gen and BASE_ARB:           # rule J reads the corner SDF itself, never a scaled arc
        out["arb_rc"] = BASE_ARB[0]
        buf.write(BASE_ARB[1])
    else:
        with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
            try:
                out["arb_rc"] = arb_fork.main([str(sdf)])
            except SystemExit as e:
                out["arb_rc"] = e.code
            except Exception as e:                          # no arbiter JSON etc.: a gap, reported
                print("arb_fork raised %s: %s" % (type(e).__name__, e))
                out["arb_rc"] = 2
    out["arb_log"] = buf.getvalue()
    out["constraints"] = parse_logs(out, f_rows, T, fr_rows)
    if spec.get("rule_a_link", True):
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            hrows = _hrows_from_log(out["tighten_log"])     # worst margin per H label (a repeated label: its min)
            arows = _hrows_from_log(out["tighten_log"], "A")       # rule A at a divider: ack_cut's A check
            ap = rule_a_from_link(T, skew, sdf, hrows, arows)
        for parent, d in ap.items():
            if d.pop("partial", False):                    # added for the peers tighten's A never reached; A stays
                out["constraints"]["A'm %s" % parent] = d
                continue
            out["constraints"]["A' %s" % parent] = d
            k = "A %s" % parent
            if k in out["constraints"]:
                out["constraints"][k]["rule"] = "a"        # reported; A' is what is sized on
        if JOINAWARE:                                      # A'j: the operator's data at its captures (see top)
            aprime = {k.split(" ", 1)[1]: c["margin"] for k, c in out["constraints"].items() if k.startswith("A' ")}
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                jr = rule_a_joined(T, skew, sdf, aprime)
            for parent, d in jr.items():
                sized = d.pop("sized")
                caps = d.pop("caps", [])
                dip = d.pop("dip", None)                   # formal A114 F2's dip record (research/tools/signoff_joindip.py)
                if dip is not None:
                    out.setdefault("aj_dip", {})[parent] = dip
                if sized:                                  # the verdict's gap triage (gap_triage)
                    out.setdefault("aj_caps", {})[parent] = caps
                out["constraints"]["A'j %s" % parent] = d
                if sized:
                    out["constraints"]["A' %s" % parent]["rule"] = "a"   # reported; A'j is what is sized on
    # rule S (research/tools/station_row.py): a load's result from the RAM clock edge to the latch that captures it, rule
    # C continued one stage; every run (sized: the sensitivity runs attribute its line); the gap triage reads s_status
    import station_row
    s_cons, out["s_status"] = station_row.rows(T, sdf, out["tighten_log"], spec.get("prefix") or "")
    out["constraints"].update(s_cons)
    if spec.get("chains"):
        out["chains"] = chain_geometry(T, sdf)
        out["gaps"] = gap_triage(T, sdf, out, spec.get("prefix") or "bridge_i.udut.")   # the base run: the verdict
    for k in ("tighten_log", "skew_log", "arb_log"):
        if not spec.get("keep_logs"):
            out.pop(k)
    return out


# ------------------------------------------------------------------ the verdict's gap triage (see GATE_ONLY above)
# Every gap line an audit prints, by kind: (section, regex, kind tag).  A gap line that matches none is kind "?" and
# gates (fail closed).  The disposition of each kind is decided in gap_triage(); research/data/signoff/README.md has the
# argument for each.
GAP_KINDS = [
    ("A", r"nothing outside \S+ reaches its request -- not audited", "A-noreq"),
    ("H", r"no path from this node back to its own data -- not audited", "H-nodata"),
    ("I", r"data enters from outside the design, or from no link stage that also requests -- not audited", "I-noup"),
    ("I", r"no upstream node both requests and feeds this latch -- not audited", "I-notime"),
    ("F", r"-- not audited", "F-unmeasured"),
    ("F'", r"-- not audited", "F'-unmeasured"),
    ("F'", r"no path back to its input \(exhaustive\)", "F'-nopath"),
    ("L", r"controller incomplete in the SDF -- not audited", "L-incomplete"),
    ("L", r"lt -> ld -> b path not routed -- not audited", "L-unrouted"),
    ("K", r"-- not audited", "K-unmeasured"),
    ("B", r"clock pin not driven\?", "B-noclock"),
    ("B", r"no common source between the clock and the payload", "B-nosource"),
    ("C", r"RAMs inside \S+ -- cannot tell", "C-ambiguous"),
    ("C", r"cannot pair with a RAM in its own instance", "C-cannotpair"),
    ("C", r"no path from the RAM clock to the acknowledge", "C-nopath"),
    ("D", r"-- not audited", "D-unmeasured"),
    ("W", r"-- not audited", "W-unmeasured"),
]
GAP_GATE_WHY = {
    "F-unmeasured": "a fast-fall line's flush (rule F, sized) was not measured",
    "F'-unmeasured": "a fast-rise line's fill (rule F', sized; premise P3 of rule F's walk, formal A124) was not measured",
    "L-incomplete": "rule L (sized) could not find the decoupled controller's nodes",
    "L-unrouted": "rule L (sized) found no routed lt -> ld -> b path",
    "K-unmeasured": "rule K (sized) was not measured here",
    "B-noclock": "rule B (RAM setup) found no driven clock: setup not measured",
    "B-nosource": "rule B (RAM setup): no common source of clock and payload, setup not measured",
    "C-ambiguous": "rule C (clock-to-out) cannot tell which RAM the line serves: not measured",
    "C-cannotpair": "rule C (clock-to-out) cannot pair the line with a RAM: not measured",
    "C-nopath": "rule C (clock-to-out): no path from the RAM clock to the acknowledge: not measured",
    "E-orphan": "rule E (skew.py): select gates sharing no launch with their own select within K crossings: not checked",
    "J-unresolved": "rule J (arb_fork.py) could not resolve the arbiter: A0's fall not checked",
    "W-unmeasured": "rule W (tighten.py, the mux acknowledge race, formal A121 Q2) could not time this mux: not measured",
    "?": "a gap line of a kind this triage does not know (fail closed)",
}


def _latch_starts(T, edges, back, stops, label, prefix):
    """The latches a controller (instance `label`) enables and the storage / source pins that reach their data pins,
    classified: own (the latches themselves), kernel (under `prefix`), outside (the bench / harness).  None when the
    walk hit starts_reaching's limit (incomplete: the caller gates)."""
    ctl = [s for s in stops if T.pin_split(s)[0] == label and T.latch_enables(edges, s)]
    if len(ctl) != 1:
        return None
    en_pins = {p for p, _ in T.latch_enables(edges, ctl[0])}
    insts = {T.pin_split(p)[0] for p in en_pins}
    starts = set()
    d_pins = T.latch_data_pins(back, insts, en_pins)
    for dp in d_pins:
        st = T.starts_reaching(back, dp, stops)
        if len(st) >= 20000:
            return None
        starts |= st
    kinds = collections.defaultdict(set)
    for s in starts:
        i = T.pin_split(s)[0]
        kinds["own" if i in insts else "kernel" if i.startswith(prefix) else "outside"].add(s)
    return insts, kinds, ctl[0], d_pins


def _reach_one_edge(timing, start, falls, target, skip=frozenset(), via=None):
    """earliest_disturbance()'s walk (a Dijkstra over the storage nodes, each firing the moment it is reached) along
    ONE transition of the FORWARD request: every node's table is the start's (Timing.early for a rising edge,
    Timing.early_fall for a falling one) instead of early_any from the second node on, and no node of `skip` is
    crossed (it may be the target).  -> the shortest arrival at `target`, or None.  `via` (a list): filled with the
    storage nodes of the walk that reached `target`, start first (_leg_pins makes them a pin chain).
    Why it is a lower bound for rule I's rise and fall legs (formal A116, Lean formal/lean/Formal/Signoff/Ix.lean
    `chain_bound`): a shortest walk is at most the length of ANY chain in its graph, so it bounds the real leg from
    below as soon as the real chain of events from `up`'s transition to `ctl`'s is in that graph -- each event WAITING
    for the one before it (the output cannot make the transition before that pin has, read off the cell's INIT), in
    the same polarity (so every arc is in that polarity's table: the arcs left out are the one-transition side taps,
    Timing's docstring), with no node in `skip`.  rule_i_cross does not assume the last part: it TESTS the walk it got
    (_waiting_pins, A116's check) and falls back to the walk through every node where the test fails.  As shipped
    (early_any after the first node, every node crossed) the walk let a RISING request through every FASTFALL tap after
    the first C-element, i.e. past a fused cell's whole matched delay, and through link controllers' inverting
    acknowledge inputs and latches into the neighbouring handshakes (the fofall Ix rows).  Ends when `target` is popped
    (its label is final then)."""
    import heapq
    tab_of = timing.early_fall if falls else timing.early
    best, heap, prev = {start: 0}, [(0, start)], {}
    while heap:
        t, s = heapq.heappop(heap)
        if t > best.get(s, t):
            continue
        if s == target:
            if via is not None:
                via[:] = [s]
                while via[-1] != start:
                    via.append(prev[via[-1]])
                via.reverse()
            return t
        for pin, d in tab_of(s).items():
            at = t + d
            if pin in timing.stops and pin != s and at < best.get(pin, math.inf) and (pin == target or pin not in skip):
                best[pin] = at
                prev[pin] = s
                heapq.heappush(heap, (at, pin))
    return None


def _leg_pins(timing, nodes, falls):
    """The pin chain of a one-edge walk through the storage nodes `nodes` (_reach_one_edge's `via`): between each two,
    a shortest path over the same polarity's arcs with walk()'s semantics (storage is reached, never crossed), i.e. one
    path that realises that node's table entry.  -> [pin, ...], or None if a step cannot be realised."""
    import heapq
    eds = timing.fall_edges if falls else timing.early_edges
    tab_of = timing.early_fall if falls else timing.early
    pins = [nodes[0]] if nodes else []
    for a, b in zip(nodes, nodes[1:]):
        best, pred, heap = {a: 0}, {}, [(0, a)]
        while heap:
            t, p = heapq.heappop(heap)
            if t > best.get(p, math.inf):
                continue
            if p == b:
                break
            if p in timing.stops and p != a:
                continue
            for dst, d in eds.get(p, ()):
                if t + d < best.get(dst, math.inf):
                    best[dst], pred[dst] = t + d, p
                    heapq.heappush(heap, (t + d, dst))
        if b not in pred or best[b] != tab_of(a).get(b):
            return None
        seg = [b]
        while seg[-1] != a:
            seg.append(pred[seg[-1]])
        pins += seg[-2::-1]
    return pins


def _waiting_pins(T, jpath):
    """formal A116's check that turns row Ix's chain premise into a test, read off the routed netlist.
    -> waits(in_pin, out_pin, rising): None when the step in_pin -> out_pin (one LUT, entered through in_pin) WAITS
    in that polarity, else why not; or None when there is no routed netlist (rule_i_cross then fails closed).
    A step waits when, with the pins held that are held for the life of a token (a constant driver's net; the reset
    net, read as the net on logical I3 -- rst -- of every bd_link controller, bd_c2n / bd_c2n_split in
    cells/rtl/bd_ce.v; the cell's own output fed back, at its present value), the LUT's output cannot make the
    transition (0 -> 1 rising, 1 -> 0 falling) while in_pin has not made it: every row of the INIT with in_pin at its
    old value gives the old output.  That is Lean's `Needs` (A116, formal/lean/Formal/Signoff/Ix.lean), evaluated on
    the routed INIT with nextpnr's X_ORIG_PORT_A<k> permutation (tighten.orig_ports; false_arcs' trap).  It accepts
    a C-element on any input, a LUT1, a link controller on req_in (never c_next: its wait is inverted), a station's
    done on joined, a steer half / bd_mux join / FASTFALL or gated delay element rising on its request or chain pin;
    it rejects every inverted pin (c_next, p_req's done, the arbiter's ~q) and every OR's rise.  On top of the INIT:
      * never through a select or the arbiter, whatever the INIT says (A116: "never on s; never through A0, q"):
        a bd_steer's / bd_mux's s pin (tighten.select_consumers), a bdc_muxnN decode's index pins
        (tighten.muxn_decode_sites), and any pin on the net of an arbiter's q or A0 (bd_arb.v: ustate's I2 / I4,
        ugrant's I2);
      * the falls A116 grants by a protocol fact, not by the INIT: a steer half / bd_mux join / bdc_muxnN decode on
        its request pin (s is held until the cell's acknowledge falls, after w's own fall), and a bd_delay chain
        element (RE_LINK) on either of the two pins its AND reads (it falls at the first of the element before it
        and the tap / gate, both on the chain; rule F checks the line drained).
    No other protocol fact is taken (A116's OR rise in a mux, the arbiter's R0): such a step fails, and the leg
    falls back."""
    jpath = pathlib.Path(jpath)
    if not jpath.exists():
        return None
    cells = _routed_cells(jpath)
    drv = {}
    for cn, c in cells.items():
        for p_, d_ in c.get("port_directions", {}).items():
            if d_ == "output":
                for b in c.get("connections", {}).get(p_, []):
                    if isinstance(b, int):
                        drv[b] = cn

    def one(c, port):
        b = c.get("connections", {}).get(port, []) if port else []
        return b[0] if len(b) == 1 else None

    def const(b):
        if b in ("0", "1"):
            return int(b)
        n = drv.get(b, "")
        if n == "$PACKER_GND_DRV" or n.startswith("$PACKER_GND_NET$LUT"):
            return 0
        if n == "$PACKER_VCC_DRV" or n.startswith("$PACKER_VCC_NET$LUT"):
            return 1
        return None
    rst = {one(c, T.orig_ports(c).get("I3")) for cn, c in cells.items() if RE_LINK_C.search(cn + "/O6")} - {None}
    side, fall_ok = {}, set()
    for kind, par, reqs, sels in T.select_consumers(jpath) or []:
        side.update((q, "%s %s's select pin s" % (kind, par)) for q in sels)
        fall_ok.update(reqs)
    mx = T.muxn_decode_sites(jpath)
    for par, dec, rq, idx in (mx[0] if mx else []):
        side.update((q, "bdc_muxn %s's index pin" % par) for q in idx)
        fall_ok.add(rq)
    side_nets = {}
    for cn, c in cells.items():
        m = re.search(r"\.(ustate|ugrant)(?:\$LUT[56])?$", cn)
        if m:
            for lg, what in (("I2", "q"),) + ((("I4", "A0"),) if m.group(1) == "ustate" else ()):
                b = one(c, T.orig_ports(c).get(lg))
                if isinstance(b, int):
                    side_nets[b] = "the net of arbiter %s's %s" % (cn.rsplit(".", 1)[0], what)
    memo = {}

    def table(inst, port):
        c = cells.get(inst)
        if c is None or c.get("type") != "SLICE_LUTX":
            return "not a LUT in the routed netlist"
        init = c.get("parameters", {}).get("INIT")
        if not init or set(init) - {"0", "1"}:
            return "no binary INIT"
        n = len(init).bit_length() - 1
        if 1 << n != len(init):
            return "INIT of %d bits" % len(init)
        if port == "O5" and n == 6:                    # an unsplit LUT6_2: O5 is the lower half over I0..I4
            init, n = init[32:], 5
        q = one(c, port)
        if q is None:
            return "output %s is not one net" % port
        bit = lambda a, s_=init: s_[len(s_) - 1 - a] == "1"
        ports = T.orig_ports(c)
        logical, fixed, state, dep = {}, {}, set(), set()
        for k in range(n):
            if any(bit(a) != bit(a ^ (1 << k)) for a in range(1 << n)):
                dep.add(k)
            ph = ports.get("I%d" % k)
            b = one(c, ph)
            if ph is None or b is None:
                if k in dep:
                    return "logical I%d, which the function reads, has no single physical pin" % k
                continue
            logical[ph] = k
            v = const(b)
            if v is not None:
                fixed[k] = v
            elif b in rst:
                fixed[k] = 0
            elif b == q:
                state.add(k)
        conj = all(bit(a) == all((a >> j) & 1 for j in dep) for a in range(1 << n))   # an AND of what it reads
        return n, bit, logical, fixed, state, dep, conj

    def waits(pin, out, rising):
        inst, ph = T.pin_split(pin)
        if T.pin_split(out)[0] != inst:
            return "the chain leaves %s for %s without its LUT arc" % (pin, out)
        if pin in side:
            return side[pin]
        c = cells.get(inst, {})
        b = one(c, ph)
        if b in side_nets:
            return side_nets[b]
        key = (inst, T.pin_split(out)[1])
        if key not in memo:
            memo[key] = table(*key)
        tb = memo[key]
        if isinstance(tb, str):
            return tb
        n, bit, logical, fixed, state, dep, conj = tb
        k = logical.get(ph)
        if k is None or k in fixed or k in state or k not in dep:
            return "the function does not read this pin as a request (%s)" % (
                "no permutation record" if k is None else "tied / reset" if k in fixed else "its own state"
                if k in state else "ignored")
        old = 0 if rising else 1
        if all(bit(a) == bool(old) for a in range(1 << n)
               if (a >> k) & 1 == old and all((a >> j) & 1 == v for j, v in fixed.items())
               and all((a >> j) & 1 == old for j in state)):
            return None
        if not rising and (pin in fall_ok or (T.RE_LINK.match(inst) and conj)):
            return None                                # A116's protocol facts for these falls (docstring)
        return "the output can %s while this pin has not (INIT %s)" % ("rise" if rising else "fall",
                                                                      c.get("parameters", {}).get("INIT"))
    return waits


def _waiting_fail(T, pins, falls, waits):
    """The first step of the pin chain `pins` that does not wait (_waiting_pins), as text; None when every one does."""
    for p, o in zip(pins, pins[1:]):
        if T.is_output(p):
            continue                                   # a routed wire into the next LUT's pin
        why = waits(p, o, not falls)
        if why:
            return "%s leg enters %s: %s" % ("fall" if falls else "rise", p, why)
    return None


def rule_i_cross(T, timing, edges, stops, ctl, d_pins, kernel_starts, lat_ctl, one_edge=True, waits=None, cuts=None):
    """Rule I where tighten's own walk cannot pair the stage (its request crosses a join / steer C-element on the way):
    the same arithmetic (tighten.py rule I: close = rise + ack + fall + the nearest bit's close; data = the upstream
    node -> its latch -> this latch's D, the farthest bit, its arc and loop wire; guard req_guard), with the three
    request-side legs taken through any storage node, each firing the moment it is reached, a LOWER bound on the close
    (the must-be-later side): the rise and fall legs (up -> ctl, the forward request) following one transition and
    crossing no other bd_link controller and no latch (_reach_one_edge: rule I's own early() / early_fall() tables at
    every node), accepted only when the chain that walk took waits at every step (formal A116's check, _waiting_pins
    over `waits`); where no such walk reaches ctl, where a step does not wait, or with no routed netlist (waits None),
    that leg is earliest_disturbance()'s walk through every node instead (fail closed, and the row's note says so);
    the acknowledge leg (ctl -> up, which ends on the inverting input of up's C-element and in general may cross one)
    by earliest_disturbance() (early_any from the second node on: every arc, a superset of either polarity's); and the
    data leg by the same longest walk rule I uses (no storage on it).  one_edge=False: the rise and fall legs by
    earliest_disturbance() (the walk before 2026-12-23, kept for gap_triage's load-station decision only).
    Not covered by any leg (A116, shipped and patched alike): time borrowing at up's latch (its D settling after up
    opened) and data derived from the request (a C-element's output reaching ctl's D).
    cuts {C node: (arcs, note)} (ackcut_decisions; formal A119 D12, `cut_q_label`): where ack_cut() cut at up (S, H,
    J, X, R and A at the divider all held), the data leg's walk from up leaves out the same arcs (the ack's branch into
    the divider's masked uhold half): up's latch output keeps the cut walk's label until up's next opening.
    -> (margin, guard, t_close, t_data, up, note) for the worst upstream stage, or None."""
    # the close is a must-be-LATER term: its enable arcs and latch LUT arc read through tighten.arc_later (the corner's
    # MIN under the sign-off; the identity under the band rule), as tighten's rule I and rule S read the same close
    # (npnr review2 #2: read at MAX it made the Ix row optimistic)
    enables = T.latch_enables(edges, ctl, later=True)
    t_close_rel = min(d + min((T.arc_later(p, q, a) for q, a in edges.get(p, ())), default=0) for p, d in enables)
    ups = {}
    for f in kernel_starts:
        c = lat_ctl.get(T.pin_split(f)[0])
        if c is not None and c != ctl:
            ups.setdefault(c, set()).add(f)
    dc = T.dc_link_of(ctl)
    # what a forward request between two link stages never crosses: another bd_link stage's controller, a latch.
    # Not a station's udone (gap_triage maps a capture latch to it): it sits on the station's forward request (A116).
    skip = {c for c in lat_ctl.values() if RE_LINK_C.search(c)} | {s for s in stops if T.pin_split(s)[0] in lat_ctl}

    def old(up, falls):
        return T.earliest_disturbance(timing, up, set(), lambda p: False, falls=falls)[1].get(ctl)
    _acc_rise = {}

    def fwd(up, falls, why):
        if not one_edge:
            return old(up, falls)
        nodes = []
        t = _reach_one_edge(timing, up, falls, ctl, skip, nodes)
        leg = "fall" if falls else "rise"
        if t is None:
            why.append("%s leg: no walk avoids the other link controllers and latches" % leg)
        elif waits is None:
            why.append("%s leg: no routed netlist to test its chain on" % leg)
        else:
            pins = _leg_pins(timing, nodes, falls)
            w = "%s leg: its chain could not be rebuilt pin by pin" % leg if pins is None else \
                _waiting_fail(T, pins, falls, waits)
            # auditor b1 strict variant (T273 B1-4): a fall chain bounds the fall only if each of its nodes rose in this
            # handshake; require every LUT output on it to lie on the rise chain this up's rise leg passed with
            if w is None and pins is not None:
                outs = {p for p in pins if re.search(r"/O[56]?$", p)} - {up, ctl}
                if not falls:
                    _acc_rise[up] = outs
                else:
                    extra = outs - _acc_rise.get(up, set())
                    if extra:
                        w = "fall leg: %d chain node(s) not on an accepted rise chain (e.g. %s)" % (len(extra), sorted(extra)[0])
            if w is None:
                return t
            why.append(w)
        return old(up, falls)
    worst = None
    for up, feeders in sorted(ups.items()):
        why = []
        t_rise = fwd(up, False, why)
        if t_rise is None:
            continue
        if dc is not None:
            t_close = t_rise + t_close_rel
        else:
            _, b2 = T.earliest_disturbance(timing, ctl, set(), lambda p: False, falls=False)
            t_fall = fwd(up, True, why)
            if b2.get(up) is None or t_fall is None:
                continue
            t_close = t_rise + b2[up] + t_fall + t_close_rel
        cut = (cuts or {}).get(up, (None, None))[0]
        if cut:                                   # formal A119 D12: the data leg takes the ack cut at up
            ecut = dict(edges)
            for a_ in {x for x, _ in cut}:
                ecut[a_] = [(d_, w_) for d_, w_ in edges[a_] if (a_, d_) not in cut]
            l_up = T.walk(ecut, up, stops, True)
        else:
            l_up = timing.late(up)
        arrivals = []
        for f in feeders:
            if f not in l_up:
                continue
            l_f = timing.late(f)
            arrivals += [l_up[f] + l_f[dp] + max((a for _, a in edges.get(dp, ())), default=0)
                         + T.loop_wire(edges, T.pin_split(dp)[0]) for dp in d_pins if dp in l_f]
        if not arrivals:
            continue
        t_data = max(arrivals)
        guard = T.req_guard(None, t_data)
        m = t_close - t_data - guard
        note = "rise and fall legs through every node (one_edge=False)" if not one_edge else \
            "FELL BACK to the walk through every node (fail closed): " + "; ".join(why) if why else \
            "rise and fall legs: one-edge walks whose chains wait at every step (formal A116's check)"
        if cut:
            note += "; data leg: the ack cut at %s (formal A119 D12)" % up
        if worst is None or m < worst[0]:
            worst = (m, guard, t_close, t_data, up, note)
    return worst


def _gap_ackdec(T, sdf, out, edges, back, stops):
    """ack_cut()'s decisions on this run's graph for row Ix's data leg (formal A119 D12): rule H and rule A rows from
    tighten's log (the worst per label), the routed cells beside the SDF.  {} with the cut off."""
    if not ACKCUT:
        return {}
    hrows = _hrows_from_log(out.get("tighten_log", ""))     # worst margin per H label, as install_ackcut reads them
    arows = _hrows_from_log(out.get("tighten_log", ""), "A")
    jp = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
    set_celltypes(T, sdf)
    return ackcut_decisions(T, edges, back, stops, hrows, _routed_cells(jp) if jp.exists() else None, arows)[0]


def gap_triage(T, sdf, out, prefix):
    """Every gap the base run's audits printed, as a row: {kind, rule, label, text, disp (COVERED / GATE), why}.
    COVERED only where another measured row (or the bench's clocked protocol) times what the gap left out."""
    edges, back, stops = T.routed_graph(pathlib.Path(sdf))
    cons = out["constraints"]
    caps = set().union(*out.get("aj_caps", {}).values()) if out.get("aj_caps") else set()
    e_parents = {c["text"].split()[1] for k, c in cons.items() if c["rule"] == "E" and len(c["text"].split()) > 1}
    rows = []
    X = {}
    a_rows = [k for k, c in cons.items() if c["rule"] == "A" and k.split(" ", 1)[0] in ("A", "A'", "A'm", "A'j")]
    lat_ctl = {}                                       # latch instance -> the controller node that enables it
    for c in stops:
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    # a load's capture latch `ucap` has no controller driving it directly: its enable comes through ucapen from its
    # station's done (tighten.py RE_BD_LATCH's comment; bdc/mem.py CAPTURE), so the station's udone node opens it
    udone = {T.pin_split(c)[0].rsplit(".udone", 1)[0]: c for c in stops if ".udone" in T.pin_split(c)[0]}
    for c in stops:
        i_ = T.pin_split(c)[0]
        if ".ucap." in i_ and i_ not in lat_ctl and i_.split(".ucap.", 1)[0] in udone:
            lat_ctl[i_] = udone[i_.split(".ucap.", 1)[0]]

    def add(kind, sec, label, text, disp, why):
        rows.append({"kind": kind, "rule": sec, "label": label, "text": text.strip(), "disp": disp, "why": why})
    sec = None
    for ln in out["tighten_log"].splitlines():
        m = re.match(r"^([A-Z]'?)\. ", ln)
        if m:
            sec = m.group(1)
            continue
        if sec is None or not ln.startswith("  "):
            continue
        kind = None
        for s_, rx, k_ in GAP_KINDS:
            if s_ == sec and re.search(rx, ln):
                kind = k_
                break
        if kind is None:
            if "not audited" in ln or "not checked" in ln:
                kind = "?"
            else:
                continue
        label = ln.split()[0].rstrip(":")
        if kind == "A-noreq":
            row = next((k for k in ("A'j " + label, "A' " + label, "A'm " + label)
                        if k in cons and cons[k]["rule"] == "A"), None)
            if row:
                add(kind, sec, label, ln, "COVERED", "by %s (rule A, sized): the cell is measured from its upstream "
                    "links' C nodes" % row.split()[0])
            else:
                add(kind, sec, label, ln, "GATE", "rule A not measured at this cell and no A' / A'm / A'j row")
        elif kind in ("H-nodata", "I-noup", "I-notime"):
            r = _latch_starts(T, edges, back, stops, label, prefix)
            if r is None:
                add(kind, sec, label, ln, "GATE", "its latches' data sources could not be enumerated")
                continue
            insts, ks, ctl, d_pins = r
            if kind != "H-nodata" and insts and insts <= caps:
                add(kind, sec, label, ln, "COVERED", "by A'j (rule A, sized): every latch it enables is a measured "
                    "capture of a sized A'j row (setup of the operator's data at this latch's enable)")
            elif not ks.get("kernel"):
                add(kind, sec, label, ln, "COVERED", "only %s reach its data: %s" % (
                    "/".join(sorted(ks)) or "nothing",
                    "nothing but its own latch LUTs drives the data: nothing on the kernel side can move it"
                    if not ks.get("outside") else
                    "the clocked bench changes a call's data only after the whole handshake, seen through its "
                    "2-flop synchronisers (>= 2 bench cycles; gen_bench.py)" if kind == "H-nodata" else
                    "the clocked bench registers a call's operands >= 1 bench cycle before S_ISSUE raises the request "
                    "(gen_bench.py)"))
            else:
                ix = None
                if kind != "H-nodata":
                    if "timing" not in X:
                        X["timing"] = T.Timing(edges, stops)
                    if "waits" not in X:
                        X["waits"] = _waiting_pins(T, pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem
                                                                                    + "_routed.json"))
                    if "ackdec" not in X:                # formal A119 D12: Ix's data leg takes ack_cut()'s cuts
                        X["ackdec"] = _gap_ackdec(T, sdf, out, edges, back, stops)
                    ix = rule_i_cross(T, X["timing"], edges, stops, ctl, d_pins, ks["kernel"], lat_ctl,
                                      waits=X["waits"], cuts=X["ackdec"])
                st_ = sorted(st for st in ks["kernel"] if ".ucap." in T.pin_split(st)[0]
                             or ".udone" in T.pin_split(st)[0])
                srow = (out.get("s_status") or {}).get(label)
                if kind != "H-nodata" and st_ and srow and srow[0] == "S":
                    add(kind, sec, label, ln, "COVERED", "by %s (rule S, sized): the station's data from its RAM clock "
                        "edge against this latch's close (research/tools/station_row.py)" % srow[1])
                    continue
                ix0 = ix
                if kind != "H-nodata" and st_:
                    # the load-station decision exactly as before the one-edge legs (rule_i_cross's one_edge): those
                    # legs are argued for forward requests between link controllers, not through a station, so they
                    # must not turn this gate into a measurement (rule S is the station-aware row)
                    ix0 = rule_i_cross(T, X["timing"], edges, stops, ctl, d_pins, ks["kernel"], lat_ctl, one_edge=False)
                if kind != "H-nodata" and st_ and (ix0 is None or ix0[0] < 0):
                    # data from a load station (its capture latch, or the RAM output its done selects): the crossing
                    # bound is not causal through the station (each node "fires when reached", but the station's
                    # response waits for its clock-to-out line, rule C), so it is not a measurement either way
                    add("I-capture", sec, label, ln, "GATE", "data from a load station (%s): not measured; %s; rule S "
                        "did not pair: %s" % (", ".join(st_[:2]),
                        "the crossing bound (rule_i_cross, not causal through the station) gives close >= %d ps vs "
                        "data <= %d ps from %s" % (ix0[2], ix0[3], ix0[4]) if ix0 is not None else
                        "no crossing bound either (rule_i_cross found no timed upstream stage)",
                        srow[1] if srow else "no rule S status for this controller"))
                    continue
                if ix is not None:
                    m_, g_, tc_, td_, up_, nt_ = ix
                    rows.append({"kind": kind, "rule": "Ix", "label": label, "text": ln.strip(), "margin": int(m_),
                                 "disp": "MEASURED",
                                 "why": "rule I across the request's storage crossings (rule_i_cross): from %s, close "
                                        ">= %d ps, data <= %d ps, guard %d, margin %d; %s" % (up_, tc_, td_, g_, m_,
                                                                                             nt_)})
                    continue
                # the data is a cell's own output (a bdc_amerge's index from its arbiter): covered where that cell
                # has a sized rule-A row, whose peers include those nodes (its request tail leaves after them)
                cells_ = {k for k in a_rows for st in ks["kernel"]
                          if T.pin_split(st)[0].startswith(k.split(" ", 1)[1] + ".")}
                own_ = None
                for k in sorted(cells_):
                    P = k.split(" ", 1)[1]
                    bnd = set(T.cell_boundary(edges, back, stops, P))
                    if all(T.pin_split(st)[0].startswith(P + ".") or st in bnd for st in ks["kernel"]):
                        own_ = k
                        break
                if kind != "H-nodata" and own_:
                    add(kind, sec, label, ln, "COVERED", "by %s (rule A, sized): every kernel node reaching its data "
                        "(%s) is inside that cell or on its boundary, so the data is the cell's output, measured against "
                        "its request tail; NOT measured: the wire from the cell's output to this latch's D against tail "
                        "-> this controller -> its enable" % (own_, ", ".join(sorted(ks["kernel"])[:3])))
                    continue
                add(kind, sec, label, ln, "GATE", "%d kernel storage node(s) reach its data (e.g. %s); %s" % (
                    len(ks["kernel"]), sorted(ks["kernel"])[0],
                    "no timed path from this node's fall to them (rule H)" if kind == "H-nodata" else
                    "not every latch is a measured A'j capture (missing: %s)" % ", ".join(sorted(insts - caps)[:2])))
        elif kind == "F'-nopath":
            add(kind, sec, label, ln, "COVERED", "no rule F walk can cross this line: an exhaustive search finds no "
                "path at all from its tail back to its input (formal A124, no_path_back_uncrossed; tighten.py rule F')")
        elif kind == "D-unmeasured":
            if label in e_parents:
                add(kind, sec, label, ln, "COVERED", "by rule E (sized): the select gate has an E row")
            else:
                add(kind, sec, label, ln, "GATE", "rule D (the screen) not measured and no E row at this gate")
        else:
            add(kind, sec, label, ln, "GATE", GAP_GATE_WHY.get(kind, GAP_GATE_WHY["?"]))
    for ln in out["skew_log"].splitlines():
        if "not checked" in ln:
            mo = re.search(r"(\d+) gate\(s\) share no launch", ln)
            add("E-orphan" if mo else "?", "E", "skew", ln, "GATE",
                GAP_GATE_WHY["E-orphan" if mo else "?"] + (" (%s gate(s); skew.py does not name them)" % mo.group(1)
                                                           if mo else ""))
        elif "no knob is attributable" in ln:
            add("E-noknob", "E", ln.split()[0].rstrip(":"), ln, "COVERED",
                "an attribution note, not a gap: the E row itself is measured and gates below slack (rule E, sized)")
    for ln in out["arb_log"].splitlines():
        if "NOT RESOLVED" in ln:
            add("J-unresolved", "J", ln.split()[0], ln, "GATE", GAP_GATE_WHY["J-unresolved"])
        elif "raised" in ln and ln.startswith("arb_fork raised"):
            pass                                    # arb_rc 2: an X row (the verdict)
    # what tighten's graph does not hold (npnr review2 #1; PROGRAM 4.3: a check that cannot evaluate gates): an arc line
    # parse_sdf could not read (the arc is absent from every walk) and a starts_reaching cone cut at its pin limit (a
    # partial start set); the rows resting on either are not exact, so each is a gating row, not a note
    bad = [(p, ln) for p, lst in sorted(getattr(T, "UNREAD", {}).items()) for ln in lst]
    if bad:
        add("G-sdf", "G", "sdf", "%d IOPATH / INTERCONNECT line(s) with no readable delay (%s)" % (
            len(bad), ", ".join(sorted({pathlib.Path(p).name for p, _ in bad}))), "GATE",
            "their arcs are absent from the graph every rule walks (e.g. %s)" % bad[0][1][:140])
    for pin in sorted(getattr(T, "CUT", ())):
        add("S-cut", "G", T.pin_split(pin)[0], "starts_reaching stopped at its pin limit from %s" % pin, "GATE",
            "the start points reaching this pin were cut at the walk's pin limit: the rows that read them are not exact")
    return rows


_OUTS = {}      # CA_FAST: (graph topology, cell) -> its output pins, made once per route and inherited by every fork


def _outs_under(T, edges, parent):
    """[every output pin of an instance under `parent`.] in the graph's order -- topology only (rulefast7: the A' / A'j
    sites scanned every pin of the route for it, once per site and per forked run)."""
    if not FAST:
        return [p for p in edges if T.is_output(p) and T.pin_split(p)[0].startswith(parent + ".")]
    import ca_fast
    k = (ca_fast.fp_graph(edges), parent)
    r = _OUTS.get(k)
    if r is None:
        r = _OUTS[k] = [p for p in edges if T.is_output(p) and T.pin_split(p)[0].startswith(parent + ".")]
    return r


# ACK CUT (helper divack, 2026-12-22; formal A103's general condition).  In the A' / A'm data walk from link L's C node,
# a path that leaves through L's own acknowledge into its sender's datapath and comes back to L's latch cannot move L's
# latch output while L is open if (H) rule H passes at L (the ack's fall) and (M) at every site where L's ack enters the
# combinational cone of L's D pins, the ack's RISE is masked.  (M) is taken as proven only for a site this rule KNOWS is
# masked by construction: bdc's divider uhold as ONE fractured LUT6_2 (bdc/compute.py div_datapath), O5 = joined | ack
# (the site), O6 = ack = the acknowledge bd_join returns to the senders -- so the senders see the rise only after it is
# at the site's own pin, and the joined fall it causes finds the O5 half held (il3_ackhold.py: clean with no race
# assumption).  The scan: every arc from one of L's own pins (reached from c without crossing storage) into a pin
# outside L that reaches L's D pins without crossing storage.  The cut applies only if EVERY such arc enters
# <unit>.uhold$LUT5, the source pin's only sinks outside L are that cell and <unit>.uhold$LUT6 (the O6 half: no other
# reader of the ack, so the senders read it through O6), and rule H at L has a row with margin >= 0.  Then those arcs
# (the ack's branch into the O5 half) are left out of the data walk from c only.  Any other site (today's LUT2 uhold,
# any other cell kind) keeps today's walk.
# Formal A119 (Q-DIV1d; helper divack4, 2026-12-23): the cut is sound under six route checks, S (the structure above),
# H (rule H at L), and J, X, R, A at the divider u, each at the run's corner with the sign-off's MIN / MAX sides
# (_ackcut_checks): J joined reaches L's D cone only through uhold$LUT5; X uhold's O5 cone reaches no capture but L's
# latch D pins; R the race d1 <= d6 + L + d0 (formal race_of_shared_pin); A rule A at u read through L's latch.  Every
# check fails closed: one that fails, cannot be evaluated or raises is no cut, and the reason is printed (stderr,
# "ACKCUT CUT|REFUSED at <C node>: ...", once per process; research/data/signoff/tests/ackcut_checks_test.py).
ACKCUT = True   # no knob (batch R1, 2026-12-23): divack3 measured the cut against the old walk (research/data/divack3/)
RE_UHOLD5 = re.compile(r"^(?P<u>.+)\.uhold\$LUT5$")


def _same_site(jcells, a, b):
    """Both halves placed in ONE LUT6_2 site (cells/verify/fracture.py's test): same SLICE and letter, 5 / 6 apart."""
    if not jcells:
        return False
    rx = re.compile(r"^(SLICE_X\d+Y\d+)/([A-D])([56])LUT$")
    ba = rx.match(jcells.get(a, {}).get("attributes", {}).get("NEXTPNR_BEL", ""))
    bb = rx.match(jcells.get(b, {}).get("attributes", {}).get("NEXTPNR_BEL", ""))
    return bool(ba and bb and ba.group(1, 2) == bb.group(1, 2) and {ba.group(3), bb.group(3)} == {"5", "6"})


def _same_pin(jcells, a, b, pa, pb):
    """The ack enters both halves on ONE physical A-pin (formal A105 Q6, uhold_pins.py): the walk graph's sink pins
    into the two halves are one pin name each and the same name, and in the routed JSON (the cells' own ports, after
    nextpnr's pin fixups) that port of both halves carries the same net.  Then the O5 / O6 fork is inside the slot's
    shared input pin, whatever the fixups did."""
    if not jcells or len(pa) != 1 or pa != pb or not pa[0].startswith("A"):
        return False
    ca = jcells.get(a, {}).get("connections", {}).get(pa[0])
    cb = jcells.get(b, {}).get("connections", {}).get(pb[0])
    return bool(ca) and ca == cb


def ack_cut(T, edges, back, stops, link, c, hrows, jcells=None, arows=None):
    """-> (frozenset of arcs to leave out of the data walk from c, note) or (None, why not).  Fails closed: a check
    that cannot be evaluated (or raises) is no cut, with the reason."""
    try:
        return _ack_cut(T, edges, back, stops, link, c, hrows, jcells, arows)
    except Exception as e:                       # a check that did not run is not a pass
        return None, "ack cut check raised %s: %s" % (type(e).__name__, e)


def _ack_cut(T, edges, back, stops, link, c, hrows, jcells, arows):
    if not ACKCUT:
        return None, "ack cut off"
    own = lambda p: T.pin_split(p)[0] == link or T.pin_split(p)[0].startswith(link + ".")
    enables = T.latch_enables(edges, c)
    if not enables:
        return None, "no latch on %s" % c
    en_pins = {p for p, _ in enables}
    insts = {T.pin_split(p)[0] for p in en_pins}
    dpins = set(T.latch_data_pins(back, insts, en_pins))
    if not dpins:
        return None, "no D pin"
    cone = set()                                   # pins reaching a D pin without crossing storage
    stack = list(dpins)
    while stack:
        x = stack.pop()
        for u in back.get(x, ()):
            if u not in cone:
                cone.add(u)
                if u not in stops:
                    stack.append(u)
    reach = {c}                                    # pins reached from c without crossing storage (L's own only)
    stack = [c]
    entries = []
    while stack:
        u = stack.pop()
        for d, _ in edges.get(u, ()):
            if own(d):
                if d not in reach and d not in stops:
                    reach.add(d)
                    stack.append(d)
            elif d in cone or d in dpins:
                entries.append((u, d))
    if not entries:
        return None, "no ack site (through storage only)"
    hm = [m for lab, m in hrows.items() if lab == link or lab.startswith(link + ".")]
    if not hm or min(hm) < 0:
        return None, "rule H at %s: %s" % (link, "no row" if not hm else "margin %d" % min(hm))
    cut, units = set(), {}
    for u, d in entries:
        mm = RE_UHOLD5.match(T.pin_split(d)[0])
        if not mm:
            return None, "site %s is not a proven-masked cell" % d
        unit = mm.group("u")
        sinks = {T.pin_split(x)[0] for x, _ in edges.get(u, ()) if not own(x)}
        if sinks != {unit + ".uhold$LUT5", unit + ".uhold$LUT6"}:
            return None, "the ack %s reaches %s, not only the two halves of %s.uhold" % (u, sorted(sinks)[:4], unit)
        if not _same_site(jcells, unit + ".uhold$LUT5", unit + ".uhold$LUT6"):
            return None, "%s.uhold's halves are not shown in one site (routed JSON)" % unit
        p5, p6 = ([T.pin_split(x)[1] for x, _ in edges.get(u, ()) if T.pin_split(x)[0] == unit + ".uhold$LUT" + h]
                  for h in "56")
        if not _same_pin(jcells, unit + ".uhold$LUT5", unit + ".uhold$LUT6", sorted(p5), sorted(p6)):
            return None, "%s.uhold: the ack enters its halves on %s / %s, not one shared A-pin" % (unit, p5, p6)
        units.setdefault(unit, set()).add((u, p5[0]))
        cut |= {(u, x) for x, _ in edges.get(u, ()) if T.pin_split(x)[0] == unit + ".uhold$LUT5"}
    notes = []
    for unit, acks in sorted(units.items()):          # formal A119 Q-DIV1d: J, X, R, A at u, each failing closed
        for u, pa in sorted(acks):
            ok, note = _ackcut_checks(T, edges, back, stops, c, unit, u, pa, cone, dpins, en_pins, arows)
            if not ok:
                return None, note
            notes.append(note)
    return frozenset(cut), "cut %d arc(s) into %s; %s" % (len(cut), sorted({T.pin_split(d)[0] for _, d in cut}),
                                                          "; ".join(notes))


_SITES = {}      # id(graph) -> (graph, rule A's request sites): T.request_sites, once per graph
_CTYPES = [{}]   # this run's SDF CELLTYPE per instance (set_celltypes): the X check's capture test
_CT_OF = {}


def set_celltypes(T, sdf):
    k = str(sdf)
    if k not in _CT_OF:
        _CT_OF[k] = T.parse_sdf(pathlib.Path(sdf))[1]
    _CTYPES[0] = _CT_OF[k]


def _unit_sites(T, edges, back, unit):
    e = _SITES.get(id(edges))
    if e is None or e[0] is not edges:
        e = _SITES[id(edges)] = (edges, T.request_sites(edges, back, T.find_chains(edges)))
    return [s for s in e[1] if s[0] == unit]


def ackcut_decisions(T, edges, back, stops, hrows, jcells, arows):
    """{C node: (cut or None, note)} for every link whose own pin drives an input of a <unit>.uhold$LUT5 (the only
    launches ack_cut() can cut), and the decisions as a tuple for a CA_FAST memo key: the checks read arcs directly
    (not through a memoized walk), so a site memo keyed without them could outlive a forked run's changed arcs."""
    h5 = {T.pin_split(p)[0] for p in back if RE_UHOLD5.match(T.pin_split(p)[0])}
    if not h5:
        return {}, ()
    cn = collections.defaultdict(list)
    for o in stops:
        m = RE_CNODE.match(o)
        if m:
            cn[m.group("l")].append(o)
    cand = set()
    for p, drv in back.items():
        if T.pin_split(p)[0] not in h5 or T.is_output(p):
            continue
        for x in drv:
            parts = T.pin_split(x)[0].split(".")
            for k in range(1, len(parts) + 1):
                for o in cn.get(".".join(parts[:k]), ()):
                    cand.add((".".join(parts[:k]), o))
    dec = {o: ack_cut(T, edges, back, stops, l, o, hrows or {}, jcells, arows) for l, o in sorted(cand)}
    for o, (cut, why) in sorted(dec.items()):         # every decision and its reason, once per process (stderr)
        if (o, why) not in _ACKCUT_SAID:
            _ACKCUT_SAID.add((o, why))
            print("ACKCUT %s at %s: %s" % ("CUT" if cut else "REFUSED", o, why), file=sys.stderr)
    return dec, tuple(sorted((o, bool(cut), why) for o, (cut, why) in dec.items()))


_ACKCUT_SAID = set()


def _ackcut_checks(T, edges, back, stops, c, unit, ack, pa, cone, dpins, en_pins, arows):
    """Formal A119 (Q-DIV1d)'s four route checks at the divider `unit` whose uhold the cut enters, for link L (C node
    c, latch D pins `dpins`, enables `en_pins`).  -> (True, the numbers) or (False, which check failed and why).
    MIN / MAX as the sign-off (research/tools/signoff_audit.py install_twin): `edges` carries the corner's MAX arcs, a
    must-be-later term reads the corner's MIN (T.arc_later, T.shortest_to); in a one-SDF run both are that SDF's arc,
    with skew's residual guards (GUARD_LO on a must-be-later sum, GUARD_HI on a must-be-earlier one; 1 / 1 in the
    sign-off).  Every number the decision reads is in the note, so a memo key that carries the decision carries it.
      J  joined reaches u's D cone only through uhold$LUT5: forward from the joined pin's driver without crossing
         storage, the first pin of the cone (pins reaching one of L's latch D pins without crossing storage) met on
         every path is uhold$LUT5's joined pin.
      X  O5's cone reaches the rows only through u's latch: forward from uhold$LUT5/O5 without crossing storage, every
         capture met (a pin with no arc out, or an arc into a storage node) is one of L's latch D pins.
      R  the race d1 <= d6 + L + d0 (formal race_of_shared_pin): d1 = uhold$LUT5's IOPATH ack pin -> O5 at MAX, d6 =
         uhold$LUT6's IOPATH same pin -> O6 at MIN, L = the shortest walk (MIN, through storage: every causal chain is
         one path) from uhold$LUT6/O6 to uhold$LUT5's joined pin, d0 = uhold$LUT5's IOPATH joined pin -> O5 at MIN.
         The wire into the shared pin is common to both legs and cancels.
      A  rule A at u read through L's latch: tighten's rule A row at u >= 0 and >= bound, bound = max wire (a D pin's
         driver in u, one of rule A's peers -> the D pin, MAX) + max latch D -> Q (MAX) - [shortest rule A tail -> c
         (MIN) + min enable arc c -> G (MIN) + min latch G -> Q (MIN)].  Rule A's data walk runs from the join through
         uhold$LUT5 and the tap chain (joined's rise into O5): the uncut walk's 100 ns path used to cover this at L."""
    sk = sys.modules.get("skew")
    glo, ghi = (getattr(sk, "GUARD_LO", 1.0), getattr(sk, "GUARD_HI", 1.0)) if sk else (1.0, 1.0)
    al = T.arc_later
    h5, h6 = unit + ".uhold$LUT5", unit + ".uhold$LUT6"
    o5, o6 = h5 + "/O5", h6 + "/O6"
    def arc(s_, d_, pick=max):                           # MAX reads take the largest of duplicate arcs, MIN the least
        ws = [w for x, w in edges.get(s_, ()) if x == d_]
        return pick(ws) if ws else None
    # J
    live = sorted(p for p, drv in back.items() if T.pin_split(p)[0] == h5 and not T.is_output(p)
                  and T.pin_split(p)[1] != pa and not all(T.is_const(x) for x in drv))
    if len(live) != 1:
        return False, "J at %s: uhold$LUT5 has %d live inputs besides the ack (%s), not one joined pin" % (
            unit, len(live), live[:4])
    jpin = live[0]
    jsrc = sorted(x for x in back[jpin] if not T.is_const(x))
    if len(jsrc) != 1:
        return False, "J at %s: the joined pin %s has drivers %s, not one" % (unit, jpin, jsrc[:4])
    seen, stack, bad = {jsrc[0]}, [jsrc[0]], set()
    while stack:
        x = stack.pop()
        for d, _ in edges.get(x, ()):
            if d in stops:                       # a storage crossing (e.g. the request line into L's C node)
                continue
            if d in cone or d in dpins:
                if d != jpin:
                    bad.add(d)
            elif d not in seen:
                seen.add(d)
                stack.append(d)
    if bad:
        return False, "J at %s: joined (%s) enters L's D cone at %s, not only at %s" % (
            unit, jsrc[0], sorted(bad)[:4], jpin)
    # X
    seen, stack, caps = {o5}, [o5], set()
    while stack:
        x = stack.pop()
        out = edges.get(x, ())
        # a capture: an input with an arc into storage, or one with no IOPATH in the SDF at all (an FF's D, a RAM pin, a
        # pin whose arc the SDF lacks: where it goes cannot be told).  An input whose arcs were all pruned as false
        # (tighten.false_arcs: the LUT's function ignores it) is a dead end, as in every walk; so is a LUT input with no
        # IOPATH (the SDF lists a LUT's arcs from the pins its function uses: a site-shared pin of the other half, a
        # constant LUT the packer placed there).  A pin with no IOPATH on any other cell type (or of an unknown type) is
        # a capture: an FF's D, a RAM pin, a CARRY4 DI without its arcs.
        if not T.is_output(x) and (any(d in stops for d, _ in out) or
                                   (not out and x not in T.SDF_IN_PINS
                                    and _CTYPES[0].get(T.pin_split(x)[0]) != "SLICE_LUTX")):
            caps.add(x)
        for d, _ in out:
            if d not in seen and d not in stops:
                seen.add(d)
                stack.append(d)
    if not caps:
        return False, "X at %s: O5's cone reaches no capture (not even L's latch)" % unit
    if caps - set(dpins):
        oth = sorted(caps - set(dpins))
        noarc = [x for x in oth if x not in T.SDF_IN_PINS and not edges.get(x)]
        if noarc:
            oth = noarc + [x for x in oth if x not in noarc]
        return False, "X at %s: O5's cone reaches %d capture(s) outside L's latch D pins (%d with no IOPATH in the SDF): %s" % (
            unit, len(oth), len(noarc), oth[:4])
    # R
    d1, d6r, d0r = arc(h5 + "/" + pa, o5), arc(h6 + "/" + pa, o6, min), arc(jpin, o5, min)
    if None in (d1, d6r, d0r):
        return False, "R at %s: an IOPATH is missing (ack -> O5 %s, ack -> O6 %s, joined -> O5 %s)" % (
            unit, d1, d6r, d0r)
    d6, d0 = al(h6 + "/" + pa, o6, d6r), al(jpin, o5, d0r)
    lw = T.shortest_to(edges, o6, jpin)
    if lw is None:
        return False, "R at %s: no walk from %s to the joined pin %s" % (unit, o6, jpin)
    mr = int(round(glo * (d6 + lw + d0) - ghi * d1))
    if mr < 0:
        return False, "R at %s: race d1 %d > d6 %d + L %d + d0 %d (margin %d)" % (unit, d1, d6, lw, d0, mr)
    # A
    am = [m for lab, m in (arows or {}).items() if lab == unit or lab.startswith(unit + ".")]
    if not am:
        return False, "A at %s: no rule A row" % unit
    sites = _unit_sites(T, edges, back, unit)
    if not sites:
        return False, "A at %s: no request site" % unit
    down, peer_of = {}, {}

    def is_peer(q):          # tighten.site_peers' test for one pin (its full list scans every output of the route)
        if q not in peer_of:
            peer_of[q] = False
            for parent, head, tail, links in sites:
                if tail not in down:
                    down[tail] = T.downstream_of(edges, stops, parent, tail)
                if (T.is_output(q) and q in edges and T.pin_split(q)[0].startswith(parent + ".")
                        and T.pin_split(q)[0] not in set(links) and q not in down[tail]
                        and head not in T.reaches(edges, q, stops)):
                    peer_of[q] = True
                    break
        return peer_of[q]
    wire, dmax = None, None
    lat = {T.pin_split(p)[0] for p in en_pins}          # L's latch instances: a driver among them is a feedback
    for p in dpins:
        inst = T.pin_split(p)[0]
        for q in back.get(p, ()):
            if T.is_const(q) or T.pin_split(q)[0] == inst or T.pin_split(q)[0] in lat:
                continue
            if not T.pin_split(q)[0].startswith(unit + ".") or not is_peer(q):
                return False, "A at %s: L's latch D pin %s is driven by %s, not by one of rule A's peers in %s" % (
                    unit, p, q, unit)
            w = arc(q, p)
            wire = w if wire is None else max(wire, w)
        for d, w in edges.get(p, ()):
            if T.pin_split(d)[0] == inst and T.is_output(d):
                dmax = w if dmax is None else max(dmax, w)
    dc = [T.shortest_to(edges, tail, c) for _, _, tail, _ in sites]
    den = [w for p, w in T.latch_enables(edges, c, later=True)]
    dg = [al(p, d, w) for p in en_pins for d, w in edges.get(p, ())
          if T.pin_split(d)[0] == T.pin_split(p)[0] and T.is_output(d)]
    if wire is None or dmax is None or None in dc or not den or not dg:
        return False, "A at %s: a term of the bound is missing (wire %s, D->Q %s, tail->C %s, C->G %s, G->Q %s)" % (
            unit, wire, dmax, dc, den[:1], dg[:1])
    bound = int(round(ghi * (wire + dmax) - glo * (min(dc) + min(den) + min(dg))))
    if min(am) < max(0, bound):
        return False, "A at %s: rule A margin %d < max(0, bound %d) (wire %d + D->Q %d - tail->C %d - C->G %d - G->Q %d)" % (
            unit, min(am), bound, wire, dmax, min(dc), min(den), min(dg))
    return True, ("%s: J ok (%s), X ok (%d captures), R margin %d (d1 %d d6 %d L %d d0 %d), A margin %d >= max(0, %d)"
                  % (unit, jpin, len(caps), mr, d1, d6, lw, d0, min(am), bound))


RE_CNODE = re.compile(r"^(?P<l>.+)\.ctl\.(?:u\.u|ub)/O6$")     # a link (or pipe stage) controller's C node


def _hrows_from_log(log, want="H"):
    """{rule H label: its worst guarded margin} from tighten's printed section H (as parse_logs reads it); want="A":
    section A's rows (rule A at a cell, the A check of ack_cut)."""
    sec, h = None, {}
    for ln in log.splitlines():
        m = re.match(r"^([A-Z])\. ", ln)
        if m:
            sec = m.group(1)
            continue
        if sec != want or not ln.startswith("  "):
            continue
        mm = re.search(r"margin\s+(-?\d+)", ln)
        if mm:
            lab = ln.split()[0].rstrip(":")
            h[lab] = min(h.get(lab, int(mm.group(1))), int(mm.group(1)))
    return h


_ACKCUT_KEY = [("ackcut", ACKCUT, ())]    # rule_a_joined's per-site memo: which links the cut may apply at this run
_ACKCUT_IN = [{}, None, {}]               # this run's (H rows, routed cells, A rows): rule_a_joined's decision key


def install_ackcut(T, skew, sdf, tlog):
    """The ACK CUT in EVERY data walk made from a link's C node: rule E's select walks (skew.main) and A' / A'm
    (rule_a_from_link) walk with skew.walk; rule A'j (rule_a_joined, CA_JOINAWARE=1) walks with walk_floor, which runs
    skew's compiled loop or its own and never calls skew.walk -- so BOTH are wrapped, with one cut graph per (graph,
    launch).  A LONGEST walk launched at link L's C node walks the graph without L's ack arcs into a masked-by-
    construction uhold half, exactly when ack_cut() allows it at L (rule H from this run's tighten log); earliest walks
    (requests) are never cut.  A cut skew.walk bypasses CA_FAST's memo; a cut walk_floor goes through it (its key is
    fp_graph of the walked graph, so the cut graph has its own entries) with `_resume` dropped (that resume point is
    the uncut graph's).  The walk_floor half is formal's finding and fix (A105 Q7, origin/claude/formal
    formal/tools-A/divack/aj_cut.diff: prime's UCMPI4 was still A'j-bound through n46's ack at 424 elements).
    Re-installed per worker call (fresh H rows, fresh cache), never stacked."""
    global walk_floor
    inner = getattr(skew.walk, "_ackcut_inner", skew.walk)
    wf_inner = getattr(walk_floor, "_ackcut_inner", walk_floor)
    if not ACKCUT:
        skew.walk, walk_floor = inner, wf_inner
        _ACKCUT_KEY[0] = ("ackcut", False, ())
        return
    hrows, arows = _hrows_from_log(tlog), _hrows_from_log(tlog, "A")
    _ACKCUT_KEY[0] = ("ackcut", True, tuple(sorted(l for l, m in hrows.items() if m >= 0)))
    jp = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
    jcells = _routed_cells(jp) if jp.exists() else None
    _ACKCUT_IN[:] = [hrows, jcells, arows]
    set_celltypes(T, sdf)
    cache = {}
    raw = getattr(inner, "__wrapped__", inner)

    def cut_graph(we, stops, launch, longest, who):
        """-> the walked graph without L's ack branch into the masked half, or None (walk the graph as given)."""
        m = RE_CNODE.match(launch) if (longest and isinstance(launch, str)) else None
        if not m:
            return None
        key = (id(we), launch)
        if key not in cache:
            bk = cache.get(("back", id(we)))
            if bk is None:
                bk = collections.defaultdict(list)
                for s_, lst in we.items():
                    for d_, _ in lst:
                        bk[d_].append(s_)
                cache[("back", id(we))] = bk
            cut, why = ack_cut(T, we, bk, stops, m.group("l"), launch, hrows, jcells, arows)
            ecut = None
            if cut:
                ecut = dict(we)
                for u in {x for x, _ in cut}:
                    ecut[u] = [(d, w) for d, w in we[u] if (u, d) not in cut]
            cache[key] = (ecut, we)                 # we kept alive: its id stays this graph's
            if os.environ.get("CA_DEBUG_FOREIGN"):
                with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                    print("ACKCUT-%s at %s: %s" % (who, launch, why), file=dbg)
        return cache[key][0]

    def walk(we, stops, binc, feed, launch, longest, *a, **k):
        ecut = cut_graph(we, stops, launch, longest, "walk")
        if ecut is not None:
            return raw(ecut, stops, binc, feed, launch, longest, *a, **k)
        return inner(we, stops, binc, feed, launch, longest, *a, **k)

    def wf(sk, we, stops, binc, feed, launch, longest, *a, **k):
        ecut = cut_graph(we, stops, launch, longest, "walk_floor")
        if ecut is not None:
            k.pop("_resume", None)
            return wf_inner(sk, ecut, stops, binc, feed, launch, longest, *a, **k)
        return wf_inner(sk, we, stops, binc, feed, launch, longest, *a, **k)
    walk._ackcut_inner = inner
    wf._ackcut_inner = wf_inner
    skew.walk, walk_floor = walk, wf


def rule_a_from_link(T, skew, sdf, hrows=None, arows=None):
    """Rule A at a cell tighten.py can only pair as a BUNDLED CHANNEL (request and data on different nets, every
    boundary net launched at t=0: its own docstring calls that strictly more pessimistic than a common start, "a
    reason to look, not proof").  The common start exists one storage crossing upstream: the C node of each upstream
    bd_link the cell is fed by.  From it the request runs through that link's DELAY and the cell's join to the chain
    tail; the data runs through the link's latch and the cell's logic to every peer.  Both walks are skew.py's own
    walk() (one table per storage crossing; earliest on the fast-fall-pruned arcs, latest on all arcs), so the link's
    DELAY lead and the join, which bundled pairing throws away, are counted -- the measurement rule E already makes
    at select gates.  Only for cells whose every non-constant boundary source is an upstream link (else: tighten's A).
    -> {parent: constraint}"""
    edges, back, stops = T.routed_graph(pathlib.Path(sdf))
    if getattr(skew, "AND_JOIN", False):        # BD_SKEW_AND_JOIN=1: the same C-element seeding as skew.main()
        skew.AND_NODES.clear(); skew.AND_NODES.update(o for o in stops if skew.RE_CTREE_C.search(o))
    X = {}
    ACKDEC = {}                                 # ack_cut()'s decisions per C node (ackcut_decisions, below)
    _jp = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
    jcells = _routed_cells(_jp) if (ACKCUT and _jp.exists()) else None
    if ACKCUT:
        set_celltypes(T, sdf)

    def build():                                # the timing graph; CA_FAST: only once a site is recomputed
        X["timing"] = T.Timing(edges, stops)
        X["binc"], X["srcs_of"], X["feed"] = _incoming(edges, stops)
        X["side"] = T.fastfall_side_arcs(edges)
        X["early_edges"] = _side_pruned(edges, X["side"])
    if not FAST:
        build()
    chains = T.find_chains(edges)
    walks = {}

    def walk(c, lng, term=None):                # skew.walk's tables from c (CA_FAST: the memo, which notes the read)
        if term is not None:                    # BD_PEERS_CELL: a data walk that never leaves the request line (below)
            if FAST:
                return skew.walk(edges if lng else X["early_edges"], stops, X["binc"], X["feed"], c, lng, term)[0]
            if (c, lng, term) not in walks:
                walks[(c, lng, term)] = skew.walk(edges if lng else X["early_edges"], stops, X["binc"], X["feed"], c,
                                                  lng, term)[0]
            return walks[(c, lng, term)]
        if FAST:
            return skew.walk(edges if lng else X["early_edges"], stops, X["binc"], X["feed"], c, lng)[0]
        if (c, lng) not in walks:
            walks[(c, lng)] = skew.walk(edges if lng else X["early_edges"], stops, X["binc"], X["feed"], c, lng)[0]
        return walks[(c, lng)]

    def at(levels, pin):
        for k, tab in enumerate(levels):
            if pin in tab:
                return tab[pin], k
        return None

    def site(parent, head, tail, links):        # one request site's A' row, or None
        if not X:
            build()
        timing = X["timing"]
        downstream = T.downstream_of(edges, stops, parent, tail)     # inside the cell (BD_PEERS_CELL; tighten.py)
        cand = _outs_under(T, edges, parent)    # rulefast7: the peers below are these; `upstream` is read only for them
        upstream = {p for p in cand if head in T.reaches(edges, p, stops)}
        own = set(links)
        # the cell's own request join (parent.ujoin.*) is the request path, not data: its inner C nodes reach the chain
        # head only through the join's top C node (a stop), so the 'upstream' test above misses them, and every request
        # or reset feeding the join then looked like a foreign data launch (2026-11-16: refused A' at collatz's uselect0
        # for the reset flop and the folded constant's request, which reach nothing but the join).  CA_JOIN_PEERS=1: old.
        join_pfx = parent + ".ujoin."
        peers = sorted({p for p in cand
                        if T.pin_split(p)[0] not in own and p not in downstream and p not in upstream
                        and (os.environ.get("CA_JOIN_PEERS") == "1" or not T.pin_split(p)[0].startswith(join_pfx))})
        if not peers:
            return None
        bnd = T.cell_boundary(edges, back, stops, parent)
        ups = T.upstream_bd_links(bnd)
        # a 1-bit link's latch is one whole LUT, '<link>.lat.odd.u' (no $LUT5/6 half), which tighten's
        # RE_UPSTREAM_BD_LINK does not match: a select link was then never an upstream link, and its latch output
        # counted as a foreign source (2026-11-16, at every bd_mux).  CA_ODD_LINKS=0: old behaviour.
        if os.environ.get("CA_ODD_LINKS") != "0":
            odd = {mm.group(1) for q in bnd for mm in [re.match(r"^(.*?)\.lat\.odd\.u$", T.pin_split(q)[0])] if mm}
            ups = tuple(sorted(set(ups) | odd))
        region = (parent,) + ups
        srcs = T.cell_boundary(edges, back, stops, region)
        partial = False
        if not ups or T.check(timing, srcs, peers, tail, T.req_guard, confine=region if ups else parent) is not None:
            # T.check pairs the request with ANY peer it shares a source with and says nothing about the peers no common
            # source reaches.  At a bd_mux those are the 32 data outputs the select drives (select latch -> data LUTs):
            # the request comes from the join, the select from the select link's latch, a storage crossing apart, so
            # tighten's A covers the x / y data and never the select's path -- the race the mux's own delay is kept for
            # (JOURNAL 2026-11-16, "rule M").  Those peers get the A' measurement below, from the upstream links' C nodes,
            # as an ADDED constraint (key "A'm"): tighten's A row stays as it is.  CA_MUX_PEERS=0: old behaviour.
            unc = []
            if ups and os.environ.get("CA_MUX_PEERS") != "0":
                conf = region
                # each table looked up once per site (rulefast7): the same distinct calls, first made in the same order
                lt_, et_ = {}, {}

                def late_(s):
                    if s not in lt_:
                        lt_[s] = timing.late(s, conf)
                    return lt_[s]

                def early_(s):
                    if s not in et_:
                        et_[s] = timing.early(s, conf)
                    return et_[s]
                unc = [p for p in peers if not any(p in late_(s) and tail in early_(s) for s in srcs)]
            if not unc:
                if os.environ.get("CA_DEBUG_FOREIGN"):
                    with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                        print("A' not tried at %s: %s" % (parent, "no upstream link" if not ups else "common source"), file=dbg)
                return None                            # common-source pairing: tighten's A is already exact
            peers, partial = unc, True
        def inside(p):
            i = T.pin_split(p)[0]
            return any(i == r or i.startswith(r + ".") for r in region)
        # a source outside the region that reaches a peer WITHOUT crossing one of the links' latches would launch
        # data this measurement does not see: then keep tighten's A
        # (an outside combinational source -- logic fused between the link and the cell -- is fine when everything
        # that drives it is itself one of the region's storage nodes, which the walk crosses)
        def foreign(s):
            if inside(s) or T.is_const(s) or not peers:
                return False
            lt = timing.late(s, region)     # rulefast7: one lookup per source, not one per peer
            if not any(p in lt for p in peers):
                return False
            return s in stops or any(not inside(x) for x in T.starts_reaching(back, s, stops))
        if any(foreign(s) for s in srcs):
            if os.environ.get("CA_DEBUG_FOREIGN"):          # which source blocks A' at this cell (diagnosis only)
                with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                    for s in sorted(s for s in srcs if foreign(s)):
                        print("A' refused at %s: foreign %s (stop %s; outside starts %s)" % (parent, s, s in stops,
                              sorted(x for x in T.starts_reaching(back, s, stops) if not inside(x))[:6]), file=dbg)
            return None
        # BD_PEERS_CELL: a peer the request reaches only through its consumer's acknowledge (the divider's enables,
        # tighten.downstream_of) is reached by this unconfined data walk that way too -- C node, join, the request line,
        # the consumer, z_ack, the peer: a lap through the request, later than the request by construction.  At such a
        # site the data walk may arrive at the request line but never leave it (skew.walk's `term`); every other site
        # walks exactly as before.
        lap = None
        if T.PEERS_CELL:
            full = T.reaches(edges, tail, stops)
            if any(p in full for p in peers):
                lap = (RE_LINK.match(links[0]).group("base") + ".") if links else (T.pin_split(tail)[0] + "/")
        worst = None
        for link in ups:
            for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6"):
                if c not in stops:
                    continue
                cut, why = ACKDEC.get(c) or ack_cut(T, edges, back, stops, link, c, hrows or {}, jcells, arows)
                if os.environ.get("CA_DEBUG_FOREIGN"):
                    with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                        print("ACKCUT %s at %s: %s" % (parent, c, why), file=dbg)
                if cut:                                  # the ack's branch into a masked-by-construction uhold, left out
                    ecut = dict(edges)
                    for u in {a for a, _ in cut}:
                        ecut[u] = [(d, w) for d, w in edges[u] if (u, d) not in cut]
                    wf, wt = walk(c, False), skew.walk(ecut, stops, X["binc"], X["feed"], c, True, lap)[0]
                else:
                    wf, wt = walk(c, False), walk(c, True, lap)
                r = at(wf, tail)
                # the data may cross one storage node more than the request (the link's latch, when the request
                # leaves the C node directly); a peer first reached deeper than that is a lap, not this token
                ds = [(at(wt[:r[1] + 2], p), p) for p in peers] if r else []
                ds = [(v, p) for v, p in ds if v is not None]
                if r is None or not ds:
                    continue
                (t_d, k_d), peer = max(ds)
                g = T.req_guard(None, t_d)
                m = r[0] - t_d - g
                if os.environ.get("CA_DEBUG_FOREIGN"):          # every launch's margin (diagnosis only)
                    with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                        print("A'%s %s launch %s: req %d data %d (%s) guard %d margin %d" % ("m" if partial else "",
                              parent, c, r[0], t_d, T.pin_split(peer)[0], g, m), file=dbg)
                if worst is None or m < worst[0]:
                    worst = (m, g, r[0], r[1], t_d, k_d, peer, c)
        if worst is None:
            return None
        m, g, t_r, k_r, t_d, k_d, peer, c = worst
        return {"rule": "A", "margin": int(m), "knob": parent, "partial": partial,
                "text": "%s%s %d links  from %s: req %d (%dx)  data %d (%dx, %s)  guard %d  margin %d"
                        % (parent, " [peers no common source reaches: %d]" % len(peers) if partial else "",
                           len(links), c, t_r, k_r, t_d, k_d, T.pin_split(peer)[0], g, m)}
    out = {}
    dec, dkey = ackcut_decisions(T, edges, back, stops, hrows, jcells, arows) if ACKCUT else ({}, ())
    ACKDEC.update(dec)
    for parent, head, tail, links in T.request_sites(edges, back, chains):
        r = _per_site("A'", (edges, stops, back, skew), site, parent, head, tail, links,
                      ("ackcut", ACKCUT, tuple(sorted(l for l, m in (hrows or {}).items() if m >= 0)), dkey))
        if r is not None:
            out[parent] = r
    return out


def _incoming(edges, stops):
    """(binc, srcs_of, feed): every pin's incoming arcs and sources, and the storage nodes' own feedback arcs -- as
    skew.main builds them.  CA_FAST: built once in the base run; a forked run copies binc with its changed pins'
    arcs re-read, and shares srcs_of and feed (no weight in them)."""
    if FAST:
        import ca_fast
        return ca_fast.incoming(edges, stops)
    binc, srcs_of = collections.defaultdict(list), collections.defaultdict(set)
    for s, lst in edges.items():
        for d, w in lst:
            binc[d].append((s, w))
            srcs_of[d].add(s)
    feed = {(o, ip) for o in stops for ip, _ in binc.get(o, ()) if o in srcs_of[ip]}
    return binc, srcs_of, feed


def _side_pruned(edges, side):
    """edges without the arcs in `side` (the fast-fall taps): the request walks' graph.  CA_FAST: a forked run copies
    the base run's and rebuilds its changed pins only."""
    if FAST:
        import ca_fast
        return ca_fast.side_pruned(edges, side)
    return {s: [(d, w) for d, w in lst if (s, d) not in side] for s, lst in edges.items()}


def _per_site(rule, graph, fn, parent, head, tail, links, *extra):
    """fn(parent, head, tail, links) -> a row (a fresh dict: the caller pops keys) or None.  CA_FAST: memoized per
    site, keyed by the graph's topology, the C-elements the walks wait on, the environment switches the rules read and
    `extra` (inputs from other rows), and reused while nothing it read changed."""
    if not FAST or os.environ.get("CA_DEBUG_FOREIGN"):
        r = fn(parent, head, tail, links)
    else:
        import ca_fast
        edges, stops, back, skew = graph
        key = ("site", rule, ca_fast.fp_graph(edges), ca_fast.fp_set(stops), ca_fast.fp_back(back),
               ca_fast.fp_small(skew.AND_NODES), skew.K,
               tuple(os.environ.get(v) for v in ("CA_JOIN_PEERS", "CA_ODD_LINKS", "CA_MUX_PEERS", "CA_DEBUG_FOREIGN",
                                                 "CA_BENCHCAP", "CA_BENCHCAP_PS", "CA_BENCHCAP_OWNJOIN",
                                                 "BD_PEERS_CELL")),
               parent, head, tail, tuple(links)) + extra
        r = ca_fast.call(key, fn, parent, head, tail, links)
    return dict(r) if r is not None else None


def walk_floor(skew, walked_edges, stops, binc, feed, launch, longest, and_nodes, floor=None, req_only=None,
               _resume=None):
    """skew.walk() (one arrival table per storage crossing; on the earliest walk a positive C-element in `and_nodes`
    is seeded with its LATEST input reached at the level, every other storage node with its earliest), plus one thing
    for CA_JOINAWARE: `floor` {AND node: t}, a lower bound on that node's firing relative to the launch from an input
    the launch does not reach at that level (rule_a_joined's sibling credit).  The seed is max(reached, floor); the
    predecessor stays the reached input.  `req_only` {link C node: its request pin}: on the earliest walk that node is
    seeded from its request pin alone -- C(req_in, ~c_next) cannot RISE (its latch cannot open) before its request
    arrives, so this is a lower bound on the opening, and it keeps an acknowledge arriving on c_next (a lap: the stage
    behind it emptying, another token) from standing in for the request.  -> (levels, preds), as skew.walk.
    The loop runs compiled when it can (skew's _walkc.c, cache slot 1: the same loop, with `floor` as skew.walk's
    {node: (t, src)} -- the seed max(reached, t), fhit unused -- and `req_only`). _resume: as skew.walk's (a forked
    run's levels known unchanged); the Python loop below ignores it and makes those levels again, the same ones."""
    floor = floor or {}
    req_only = req_only or {}
    C = getattr(skew, "_WALKC", None)
    if C is not None:
        r = C.walk(walked_edges, skew.stop_order(stops), binc, feed, skew._feed_srcs(feed), and_nodes, launch, longest,
                   None,
                   {o: (t, None) for o, t in floor.items()} if floor else None, {} if floor else None, _resume,
                   skew.K, len(walked_edges) + 1, req_only or None, 1)
        if r is not None:
            return r
    better = (lambda a, b: a > b) if longest else (lambda a, b: a < b)
    cap = len(walked_edges) + 1
    out, pred_out = [], []
    seeds, seed_pred = {launch: 0}, {launch: None}
    for lvl in range(skew.K + 1):
        tab, pred = dict(seeds), dict(seed_pred)
        seeded = set(seeds)
        frontier = list(seeds)
        passes = 0
        while frontier:
            passes += 1
            if passes > cap:
                raise skew.CombinationalCycle(sorted(frontier)[0])
            nxt = []
            for pn in frontier:
                tv = tab[pn]
                for d, w in walked_edges.get(pn, ()):
                    if (pn, d) in feed or d in seeded:
                        continue
                    if d not in tab or better(tv + w, tab[d]):
                        tab[d] = tv + w
                        pred[d] = (lvl, pn)
                        if d not in stops:
                            nxt.append(d)
            frontier = nxt
        out.append(tab)
        pred_out.append(pred)
        seeds, seed_pred = {}, {}
        for o in skew.stop_order(stops):           # name order, as skew.walk (skew.stop_order)
            if o == launch:
                continue
            if not longest and o in and_nodes:
                best_v = None
                for ip, arc in binc.get(o, ()):
                    if (o, ip) in feed or ip not in tab:
                        continue
                    v = tab[ip] + arc
                    if best_v is None or v > best_v[0]:
                        best_v = (v, ip)
                if best_v is not None:
                    seeds[o] = max(best_v[0], floor.get(o, best_v[0]))
                    seed_pred[o] = (lvl, best_v[1])
                continue
            for ip, arc in binc.get(o, ()):
                if (o, ip) in feed or ip not in tab or (not longest and o in req_only and ip != req_only[o]):
                    continue
                v = tab[ip] + arc
                if o not in seeds or better(v, seeds[o]):
                    seeds[o] = v
                    seed_pred[o] = (lvl, ip)
        if not seeds:
            break
    return out, pred_out


_REV = {}


def walk_derive(skew, walked_edges, stops, binc, feed, launch, and_nodes, levels, preds, floor=None, req_only=None,
                targets=()):
    """formal A114 F2: how a SHORTEST walk_floor walk made each arrival it holds, for the dip recursion over the two
    corners (research/tools/signoff_joindip.py).  `levels` / `preds` are that walk's own output, made with these same
    arguments (the sign-off twin hands both functions the same MIN-twinned graph).  Restricted to the backward cone of
    `targets` (pins, each at the first level that holds it, as rule_a_joined's at()).  -> {"n": nodes, "t": {target:
    index}}: nodes in topological order, each [level, pin, kind, arrival, [[input node index, the input's arrival
    through its arc], ...]]; kind "s" the launch (level 0), "m" a first arrival (a minimum over its in-edges: a pin
    inside a level, or a storage node other than an AND seeded from the level before), "j" a join (an AND node in
    `and_nodes` seeded with its LATEST input reached at the level before, and the sibling credit `floor` as one more
    input), "f" that credit (level -1, the AND node's pin; a leaf).  Raises ValueError when an arrival is not the
    minimum / maximum of its inputs as re-read here (the caller then records no derivation: the gate fails closed)."""
    floor = floor or {}
    req_only = req_only or {}
    rv = _REV.get(id(walked_edges))
    if rv is None or rv[0] is not walked_edges:
        rev = collections.defaultdict(list)
        for s_, lst in walked_edges.items():
            for d_, w_ in lst:
                rev[d_].append((s_, w_))
        _REV.clear()
        _REV[id(walked_edges)] = rv = (walked_edges, rev)
    rev = rv[1]

    def seeded(lvl, pin):
        if lvl == 0:
            return pin == launch
        pr = preds[lvl].get(pin)
        return pr is not None and pr[0] == lvl - 1

    def ins(lvl, pin):              # -> (kind, [((lvl', pin'), arrival through the arc)]) as walk_floor made the pin
        tab = levels[lvl]
        if lvl == 0 and pin == launch:
            return "s", []
        if seeded(lvl, pin):
            prev = levels[lvl - 1]
            if pin in and_nodes:
                r = [((lvl - 1, ip), prev[ip] + arc) for ip, arc in binc.get(pin, ())
                     if (pin, ip) not in feed and ip in prev]
                if pin in floor:
                    r.append(((-1, pin), floor[pin]))
                return "j", r
            return "m", [((lvl - 1, ip), prev[ip] + arc) for ip, arc in binc.get(pin, ())
                         if (pin, ip) not in feed and ip in prev and (pin not in req_only or ip == req_only[pin])]
        return "m", [((lvl, pn), tab[pn] + w) for pn, w in rev.get(pin, ())
                     if pn in tab and (pn, pin) not in feed and (pn not in stops or seeded(lvl, pn))]

    def first(pin):
        for k, tab in enumerate(levels):
            if pin in tab:
                return k
        return None

    nodes, index, tix = [], {}, {}
    for tg in targets:
        k = first(tg)
        if k is None:
            continue
        stack = [((k, tg), False)]
        while stack:                # iterative post-order DFS: a node is emitted after all its inputs
            key, done = stack.pop()
            if key in index:
                continue
            lvl, pin = key
            if lvl < 0:
                index[key] = len(nodes)
                nodes.append([-1, pin, "f", floor[pin], []])
                continue
            kind, r = ins(lvl, pin)
            if not done:
                stack.append((key, True))
                stack.extend((q, False) for q, _ in r if q not in index)
                continue
            a = levels[lvl][pin]
            if kind != "s":
                v = [x for _, x in r]
                if not v or (max(v) if kind == "j" else min(v)) != a:
                    raise ValueError("walk_derive: %s at level %d is %s, its inputs give %s (%s)" % (
                        pin, lvl, a, (max(v) if kind == "j" else min(v)) if v else None, kind))
            index[key] = len(nodes)
            nodes.append([lvl, pin, kind, a, [[index[q], x] for q, x in r]])
        tix[tg] = index[(k, tg)]
    return {"n": nodes, "t": tix}


def credit_paths_ok(deriv, S, and_nodes, stops, is_link_c, entry_pin, target):
    """formal A115 Q2: the sibling credit's path conditions on EVERY path from its launch L0 to the sibling input
    `target` in the credit walk's derivation (walk_derive: every in-edge, not only that corner's predecessors), so the
    decision holds at every die between the corners (the derivation's structure does not depend on the arcs).  The
    conditions are rule_a_joined's: from L0 the path crosses only C-tree joins (`and_nodes`) and at most one link C node
    (`is_link_c`), entered by `entry_pin(node)` (its request from a forward ancestor, its acknowledge from an
    acknowledge source); never a latch or another storage node, never S.  One pass in topological order carries, per
    node, "a bad crossing on some path", "the most link C nodes crossed on a path", "a link C node entered by another
    pin on some path".  -> (ok, reason)."""
    nodes = deriv["n"]
    if target not in deriv["t"]:
        return False, "no derivation of %s" % target
    bad, nlc, wrong = [False] * len(nodes), [0] * len(nodes), [False] * len(nodes)
    for i, (lvl, pin, kind, _a, ins) in enumerate(nodes):
        b = any(bad[j] for j, _x in ins)
        c = max([nlc[j] for j, _x in ins] or [0])
        w = any(wrong[j] for j, _x in ins)
        if kind in ("m", "j") and pin in stops and ins and all(nodes[j][0] == lvl - 1 for j, _x in ins):
            if pin == S:                              # a storage node crossed (seeded from the level before)
                b = True
            elif pin in and_nodes:
                pass
            elif is_link_c(pin):
                c += 1
                e = entry_pin(pin)
                if e is None or any(nodes[j][1] != e for j, _x in ins):
                    w = True
            else:
                b = True
        bad[i], nlc[i], wrong[i] = b, c, w
    k = deriv["t"][target]
    if bad[k]:
        return False, "a path crosses a latch, S or another storage node"
    if nlc[k] > 1:
        return False, "a path crosses %d link C nodes" % nlc[k]
    if wrong[k]:
        return False, "a link C node entered by the other pin on some path"
    return True, ""


def rule_a_joined(T, skew, sdf, aprime):
    """CA_JOINAWARE=1: rule A' moved from the operator's own request to its data's CAPTURES (the comment at the top of
    this file; the argument in research/data/sizerule/joinaware.md).  `aprime`: the cells with an A' row.
    -> {parent: constraint dict + "sized" (False: the cell keeps its A' row, this one is reported as rule "j")}"""
    sdf = pathlib.Path(sdf)
    edges, back, stops = T.routed_graph(sdf)
    celltype = T.parse_sdf(sdf)[1]                    # instance -> SDF CELLTYPE
    and_nodes = {o for o in stops if skew.RE_CTREE_C.search(o)}     # always AND here: the rule's premise
    binc, srcs_of, feed = _incoming(edges, stops)
    side = T.fastfall_side_arcs(edges)
    early_edges = _side_pruned(edges, side)
    chains = T.find_chains(edges)
    jpath = sdf.with_name(sdf.stem + "_routed.json")
    jcells = _routed_cells(jpath)
    en_of = collections.defaultdict(set)              # bd_latch instance -> its enable pins
    for c in stops:
        if not T.RE_BD_LATCH.search(T.pin_split(c)[0]):
            for dst, _ in T.latch_enables(edges, c):
                en_of[T.pin_split(dst)[0]].add(dst)
    sel_req = {}                                      # steer / mux select pin -> (request pins on its LUT, label)
    for kind, par, reqs, sels in T.select_consumers(jpath) or []:
        for q in sels:
            rq = [r for r in reqs if T.pin_split(r)[0] == T.pin_split(q)[0]]
            if rq:
                sel_req[q] = (rq, "%s %s" % (kind, par))
    clk_of = {}                                       # CA_BENCHCAP: flip-flop -> its clock bit, when a BUFG* drives it
    if BENCHCAP:
        gbits = {b for c in jcells.values() if c.get("type", "").startswith("BUFG")
                 for p, dr in c.get("port_directions", {}).items() if dr == "output" for b in c["connections"].get(p, [])}
        for n, c in jcells.items():
            ck = c.get("connections", {}).get("CK", []) if c.get("type") == "SLICE_FFX" else []
            if len(ck) == 1 and ck[0] in gbits:
                clk_of[n] = ck[0]
    cache = {}

    def wk(launch, lng, floor=None, ro=True):
        if FAST:                                      # the memo (walk_floor's), which notes the read for the site
            return walk_floor(skew, edges if lng else early_edges, stops, binc, feed, launch, lng, and_nodes,
                              floor, req_pin if ro else None)
        key = (launch, lng, tuple(sorted((floor or {}).items())), ro)
        if key not in cache:
            cache[key] = walk_floor(skew, edges if lng else early_edges, stops, binc, feed, launch, lng, and_nodes,
                                    floor, req_pin if ro else None)
        return cache[key]

    def at(levels, pin, maxl=None):
        for k, tab in enumerate(levels if maxl is None else levels[:maxl]):
            if pin in tab:
                return tab[pin], k
        return None

    def path(pred, lvl, pin):
        return [n for _, n in (skew.path_to(pred, lvl, pin) or [])]

    def short(n):                                     # instance, without the kernel's path
        i = T.pin_split(n)[0] if "/" in n else n.split()[-1]
        return i.split(".udut.", 1)[1] if ".udut." in i else i

    def stops_on(p):
        return " > ".join(short(n) for n in p if n in stops) or "-"

    dfail = []

    def derive(launch, walk, fl, ro, targets):        # formal A114 F2 (DIP_CAPTURE): the walk's derivation, or None
        try:                                          # (a failed re-read: the row's dip gate fails closed)
            return walk_derive(skew, early_edges, stops, binc, feed, launch, and_nodes, walk[0], walk[1], fl,
                               req_pin if ro else None, targets)
        except ValueError as ex_:
            dfail.append(str(ex_)[:200])
            return None

    def c_inputs(node):                               # a link C node (bd_c2n: I0 req_in, I1 c_next): physical pins
        inst = T.pin_split(node)[0]
        ports = T.orig_ports(jcells[inst]) if inst in jcells else {}
        return tuple("%s/%s" % (inst, ports[i]) if i in ports else None for i in ("I0", "I1"))

    req_pin = {c: c_inputs(c)[0] for c in stops if RE_LINK_C.search(c) and c_inputs(c)[0]}

    def hs_sources(pin):                              # the handshake nodes (storage, not a latch) driving `pin`
        return sorted(s for s in T.starts_reaching(back, pin, stops)
                      if s in stops and not T.RE_BD_LATCH.search(T.pin_split(s)[0]))

    def out_arc(pin, worst):                          # a latch pin's cell arc to its own output
        ws = [w for d, w in edges.get(pin, ()) if T.is_output(d) and T.pin_split(d)[0] == T.pin_split(pin)[0]]
        return (max(ws) if worst else min(ws)) if ws else 0

    def out_arc_later(pin):                           # the same, on a must-be-LATER term (tighten.arc_later)
        ws = [T.arc_later(pin, d, w) for d, w in edges.get(pin, ())
              if T.is_output(d) and T.pin_split(d)[0] == T.pin_split(pin)[0]]
        return min(ws) if ws else 0

    def site(parent, head, tail, links):              # one operator's A'j row (or its "j" row)
        own = set(links)
        inside = _outs_under(T, edges, parent)          # rulefast7: made once per route, not per site and fork
        downstream = T.downstream_of(edges, stops, parent, tail)     # inside the cell (BD_PEERS_CELL; tighten.py)
        upstream = {p for p in inside if head in T.reaches(edges, p, stops)}
        peers = sorted(p for p in inside if T.pin_split(p)[0] not in own and p not in downstream and p not in upstream
                       and not T.pin_split(p)[0].startswith(parent + ".ujoin."))
        if T.PEERS_CELL:
            # a peer the request reaches only through its consumer's acknowledge (rule_a_from_link): the walks below
            # are unconfined and would time its data through the request itself; this cell keeps its A' row
            full = T.reaches(edges, tail, stops)
            envd = sum(1 for p in peers if p in full)
            if envd:
                return {"rule": "j", "margin": aprime[parent], "knob": None, "sized": False,
                        "text": "%s joined: not applied, keeps A': its request reaches %d of its data outputs through its"
                                " consumer's acknowledge (BD_PEERS_CELL)" % (parent, envd)}
        # the data's forward cone, to every storage input it reaches; a select pin ends the cone at its gate
        caps, odd = {}, set()
        bench = {"clocked": 0, "ownjoin": 0}          # CA_BENCHCAP: the sinks it reclassified (reported in the row)
        entry = {}                                    # CA_BENCHCAP: clock bit -> the request's entry pins on that clock

        def entries(clk):                             # flop inputs on clock `clk` the operator's request tail reaches
            if clk not in entry:
                entry[clk] = sorted(q for q in T.reaches(edges, tail, stops) if not T.is_output(q)
                                    and clk_of.get(T.pin_split(q)[0]) == clk)
            return entry[clk]
        seen, work = set(peers), list(peers)
        while work:
            p = work.pop()
            for d, _ in edges.get(p, ()):
                if d in seen:
                    continue
                seen.add(d)
                if d in sel_req:
                    caps[d] = (sel_req[d][0], "select", sel_req[d][1])
                    continue
                if not T.is_output(d) and not edges.get(d):
                    # no arc on: a pin its LUT / carry / mux ignores (pruned or never timed: no path), or an input of
                    # a cell that is not combinational (an FF's D, the PS7, an IO): a sink this rule cannot time
                    inst = T.pin_split(d)[0]
                    if BENCHCAP and inst in clk_of and T.pin_split(d)[1] in ("D", "CE") and entries(clk_of[inst]):
                        caps[d] = (entries(clk_of[inst]), "clocked", inst)     # sampled by the bench's clock
                        bench["clocked"] += 1
                        continue
                    if celltype.get(inst) not in ("SLICE_LUTX", "CARRY4", "SELMUX2_1"):
                        odd.add(d)
                    continue
                if not T.is_output(d) and any(o in stops for o, _ in edges.get(d, ())):
                    inst = T.pin_split(d)[0]
                    if T.RE_BD_LATCH.search(inst) and en_of.get(inst) and d not in en_of[inst]:
                        caps[d] = (sorted(en_of[inst]), "latch", inst)
                    elif BENCHCAP and BENCHCAP_OWNJOIN and inst.startswith(parent + ".") and any(
                            o in stops and head in T.reaches(edges, o, stops) for o, _ in edges.get(d, ())):
                        bench["ownjoin"] += 1                     # the operator's own join: its request, not data
                    else:
                        odd.add(d)
                    continue
                if d not in stops:
                    work.append(d)
        bnd = T.cell_boundary(edges, back, stops, parent)
        ups = set(T.upstream_bd_links(bnd))
        if os.environ.get("CA_ODD_LINKS") != "0":
            ups |= {mm.group(1) for q in bnd for mm in [re.match(r"^(.*?)\.lat\.odd\.u$", T.pin_split(q)[0])] if mm}
        srcs = [c for link in sorted(ups) for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6") if c in stops]
        reach_tail = T.reaches(edges, tail, stops)
        rs = sorted(q for q in reach_tail if q in stops)
        J = rs[0] if len(rs) == 1 and rs[0] in and_nodes else None
        worst, notes = None, []
        meas = set()                                  # the verdict's gap triage: latches this row measured as captures
        dip = {"pairs": [], "S": {}, "refused": []} if DIP_CAPTURE else None   # A114 F2: per (launch, capture) pair
        del dfail[:]
        for S in srcs:
            lo, _ = wk(S, True)
            dat = {p: r for p in caps for r in [at(lo, p, 3)] if r}
            if not dat:
                continue
            # the join credit: J's inputs this launch does not reach, at their earliest arrival relative to S
            floor, ctext, l_cred = {}, "", 0
            cred_ips = []                             # A114 F2 (DIP_CAPTURE): [ip, arc, [[L0, cand, derivation]], ok]
            if J is not None:
                rq, ck = c_inputs(S)
                anc = hs_sources(rq) if rq else []
                ack = hs_sources(ck) if ck else []
                for ip, arc in binc.get(J, ()):
                    if (J, ip) in feed or ip in reach_tail or not anc or not ack:
                        continue
                    cands, ok, dvs = [], True, {}
                    for L0 in anc + ack:
                        e2, e2p = wk(L0, False, None, L0 in anc)    # an ack launch enters the sibling by its c_next
                        ri, rS = at(e2, ip), at(wk(L0, True)[0], S)
                        # a credit path is the sibling's own handshake, not a lap: from L0 it crosses at most one link
                        # C node (the sibling's source, entered by its request or its acknowledge) and otherwise only
                        # C-tree joins, never a latch, never S; and S is reached from L0 directly (no crossing)
                        pp = path(e2p, ri[1], ip) if ri else []
                        ps = [n for n in pp if n in stops and n != L0]
                        # ... and that link C node is entered by its request (I0) from a forward ancestor, by its
                        # acknowledge (I1) from an acknowledge source: the pairing of transitions the bound assumes
                        lc = [i for i, n in enumerate(pp) if RE_LINK_C.search(n) and n != L0]
                        if ri is None or rS is None or rS[1] != 0 or S in ps or \
                                any(n not in and_nodes and not RE_LINK_C.search(n) for n in ps) or \
                                len(lc) > 1 or (lc and (lc[0] == 0 or pp[lc[0] - 1] != c_inputs(pp[lc[0]])[
                                    0 if L0 in anc else 1])):
                            ok = False
                            break
                        if dip is not None:           # formal A115 Q2 (the sign-off): EVERY path of the credit walk
                            dvs[L0] = derive(L0, (e2, e2p), None, L0 in anc, [ip])
                            okp, whyp = credit_paths_ok(dvs[L0], S, and_nodes, stops, RE_LINK_C.search,
                                                        lambda c_, a_=(L0 in anc): c_inputs(c_)[0 if a_ else 1], ip) \
                                if dvs[L0] is not None else (False, "no derivation")
                            if not okp:
                                dip["refused"].append([S, ip, L0, whyp])
                                ok = False
                                break
                        cands.append((ri[0] - rS[0], L0, ri[1], " > ".join(short(n) for n in ps), rS[0]))
                    if dip is not None:
                        cred_ips.append([ip, T.arc_later(ip, J, arc), [[q[1], q[0], dvs[q[1]]] for q in cands]
                                         if ok else [], bool(ok and cands)])
                    if ok and cands:
                        c = min(cands)
                        arc_l = T.arc_later(ip, J, arc)       # a direct read on the credit (must be LATER), A113
                        if c[0] + arc_l > floor.get(J, -math.inf):
                            floor[J] = c[0] + arc_l
                            l_cred = c[4]
                            sib = sorted(short(q) for q in srcs_of.get(ip, ()))
                            ctext = "join %s: sibling from %s credited %+d ps (worst of %d launches: %s > %s)" % (
                                short(J), ",".join(sib[:2]), c[0], len(cands), short(c[1]), c[3])
            ea, eap = wk(S, False)
            ef, efp = wk(S, False, floor) if floor else (ea, eap)
            tg = set()                                # A114 F2: the capture events reached (both tables)
            for p, (t_d, k_d) in sorted(dat.items()):
                evs, kind, label = caps[p]
                a_d = out_arc(p, True) if kind == "latch" else 0     # data compared at the latch output (D -> Q)
                res = {}
                evd = {"cred": [], "own": []}         # A114 F2: [event, its arc] per table (the capture: their minimum)
                for tag, tabs, preds in (("cred", ef, efp), ("own", ea, eap)):
                    best = None
                    for e in evs:                                    # the enable (EN -> Q) / the gate's request
                        r = at(tabs, e)
                        if r is not None:
                            a_e = out_arc_later(e) if kind == "latch" else 0   # EN -> Q on the capture: MIN (A113)
                            if kind == "clocked":            # CA_BENCHCAP: the bench samples >= this after entry
                                a_e = BENCHCAP_PS
                            evd[tag].append([e, a_e])
                            if best is None or r[0] + a_e < best[0]:
                                best = (r[0] + a_e, r[1], e)
                    pe = path(preds, best[1], best[2]) if best else []
                    if best is None or tail not in pe:      # no capture event, or not one this cell's request leads to
                        res = None
                        break
                    res[tag] = (best, pe)
                if res is None:
                    odd.add(p)
                    continue
                if kind == "latch":
                    meas.add(label)
                # guard: without a binding credit this is A' moved to the capture, with A''s guard (the data leg); when
                # the credit binds the capture leg runs through another cell's request, so both legs are guarded (as
                # rule E's 0.97 / 1.03), and the credit's l(L0 -> S) leg twice (s fast, l slow)
                (t_e, k_e, e), pe = res["cred"]
                t_o = res["own"][0][0]
                g_o = T.req_guard(None, t_d + a_d)
                g = T.req_guard(None, t_d + a_d + t_e + 2 * l_cred) if t_e > t_o else g_o
                m = t_e - (t_d + a_d) - g
                m_own = t_o - (t_d + a_d) - g_o
                if dip is not None:                   # the data leg is a longest walk: no dip (A114 chord_longest)
                    dip["pairs"].append([S, p, int(m), int(m_own), t_d + a_d, t_e, t_o, evd["cred"], evd["own"]])
                    tg.update(e_ for e_, _ in evd["cred"] + evd["own"])
                if worst is None or m < worst[0]:
                    worst = [m, g, S, p, t_d + a_d, k_d, e, t_e, k_e, kind, label,
                             stops_on(path(wk(S, True)[1], k_d, p)), stops_on(pe), ctext, m_own]
            if dip is not None and tg:                # the request walks' derivations, with and without the credit
                # ro=True: ea / ef are wk(S, False[, floor]) walks, made with req_only (wk's default), so their
                # derivations re-read a link C node seeded at a level from its request pin alone, as walk_floor seeded
                # it (with ro=False its c_next stood in for the request: an earlier input than the walk used, and the
                # re-read failed closed on a correct walk -- sosize v4, lfsr_s1's round-2 route)
                own_d = derive(S, (ea, eap), None, True, sorted(tg))
                dip["S"][S] = {"floor": {k_: v for k_, v in floor.items()}, "ips": cred_ips,
                               "own": own_d, "cred": derive(S, (ef, efp), floor, True, sorted(tg)) if floor else own_d}
        def btext():                                  # CA_BENCHCAP: what it reclassified here (unset: nothing)
            if not (bench["clocked"] or bench["ownjoin"]):
                return ""
            return "  [bench: %d clocked capture(s), event = request's entry into the clock domain + %d ps; " \
                   "%d own-join input(s), not data]" % (bench["clocked"], BENCHCAP_PS, bench["ownjoin"])
        if odd or worst is None:
            why = ("its data reaches %d input(s) that are not a latch's data or a select (%s)"
                   % (len(odd), ", ".join(sorted(short(q) + "/" + q.rsplit("/", 1)[1] for q in odd)[:3]))
                   if odd else "no capture of its data from its upstream links (%d capture pin(s) in its cone, "
                   "none reached from %s within 2 crossings)" % (len(caps), ", ".join(short(x) for x in srcs) or "-"))
            return {"rule": "j", "margin": aprime[parent], "knob": None, "sized": False,
                    "text": "%s joined: not applied, keeps A': %s%s" % (parent, why, btext())}
        m, g, S, p, t_d, k_d, e, t_e, k_e, kind, label, dpath, cpath, ctext, m_own = worst
        if dip is not None:
            dip["fail"] = dfail[:5]
        return {"rule": "A", "margin": int(m), "sized": True, "caps": sorted(meas), "dip": dip,
                "knob": parent if (not ctext or m_own == m) else None,
                "text": "%s %d links joined: %d capture(s); worst %s %s  launch %s: data %d (%dx: %s) at %s  "
                        "capture %d (%dx: %s) at %s%s  guard %d  margin %d  (own-request bound %d)%s"
                        % (parent, len(links), len(caps), kind, short(label), short(S), t_d, k_d, dpath,
                           short(p) + "/" + p.rsplit("/", 1)[1], t_e, k_e, cpath,
                           short(e) + "/" + e.rsplit("/", 1)[1], ("  [" + ctext + "]") if ctext else "",
                           g, m, m_own, btext())}
    out = {}
    dkey = ackcut_decisions(T, edges, back, stops, *_ACKCUT_IN)[1] if _ACKCUT_KEY[0][1] else ()
    for parent, head, tail, links in T.request_sites(edges, back, chains):
        if parent not in aprime:
            continue
        r = _per_site("A'j", (edges, stops, back, skew), site, parent, head, tail, links, aprime[parent],
                      _ACKCUT_KEY[0] + (dkey,))
        if r is not None:
            out[parent] = r
    return out


_JCELLS = {}


def _routed_cells(jpath):
    """The routed JSON's cells (read-only here).  CA_FAST: read once per process."""
    if FAST and str(jpath) in _JCELLS:
        return _JCELLS[str(jpath)]
    import tighten as _T              # worker() has put VERIFY on sys.path; a bd_c2n_split pair reads as its bd_c2n
    cells = _T.canon_routed_cells(list(json.load(open(jpath))["modules"].values())[0]["cells"])
    if FAST:
        _JCELLS[str(jpath)] = cells
    return cells


def parse_logs(out, f_rows, T, fr_rows=()):
    """-> {key: {rule, margin, text, knob}} ; margin is the GUARDED margin each audit gates on.  f_rows / fr_rows: rule F's
    and rule F' rows (tighten.audit_fastfall / audit_fastrise, hooked in worker())."""
    cons = {}

    def put(key, d):
        k, i = key, 2
        while k in cons:
            k, i = "%s #%d" % (key, i), i + 1
        cons[k] = d
    sec = None
    lines = out["tighten_log"].splitlines()
    for i, ln in enumerate(lines):
        m = re.match(r"^([A-Z]'?)\. ", ln)
        if m:
            sec = m.group(1)
            continue
        if sec is None or sec in ("F", "F'") or not ln.startswith("  "):
            continue
        mm = re.search(r"margin\s+(-?\d+)", ln)
        if not mm:
            continue
        label = ln.split()[0].rstrip(":")
        d = {"rule": sec, "margin": int(mm.group(1)), "text": ln.strip(), "knob": None}
        if sec == "A":
            d["knob"] = label
        elif sec == "H":
            d["knob"] = T.ack_knob(None, label)
        elif sec == "I" and i + 1 < len(lines):
            mf = re.search(r"from (\S+), latest bit", lines[i + 1])
            if mf:
                k = T.stage_delay_knob(mf.group(1) + "/O6", label + "/O6")
                d["knob"] = k[0] if k else None
                d["text"] += "  [from %s]" % mf.group(1)
        put("%s %s" % (sec, label), d)
        if sec == "C":                      # the hold bound printed under it: a row (rule Ch, gated, not sized)
            for nx in lines[i + 1:i + 4]:
                if re.match(r"^  \S", nx) or not nx.strip():   # the next row, or the section's end
                    break
                # best + delta: the line's best plus the shortest path ack -> the RAM's payload (formal A115 Q3)
                mh = re.search(r"hold is bounded below by best \+ delta: (-?\d+) ps vs (-?\d+) ps needed.*\(delta "
                               r"(-?\d+) ps", nx)
                if mh:
                    put("Ch %s" % label, {"rule": "Ch", "margin": int(mh.group(1)) - int(mh.group(2)), "knob": None,
                                          "text": "%s RAM hold: bound %s ps vs %s ps needed (best + delta %s ps: the "
                                                  "clock-to-out line + the ack -> payload path on raw arcs, formal "
                                                  "A116; tighten.py rule C)" % (
                                                      label, mh.group(1), mh.group(2), mh.group(3))})
                    break
    for base, n, t_flush, t_reuse, guard, margin in f_rows:
        if margin is None:
            continue
        put("F %s" % base, {"rule": "F", "margin": int(margin), "knob": None,
                            "text": "%s %d links flushed %d reusable %d guard %d margin %d"
                                    % (base, n, t_flush, t_reuse, guard, margin)})
    for base, n, t_fill, t_reuse, guard, margin in fr_rows:
        if margin is None:
            continue
        put("F' %s" % base, {"rule": "F'", "margin": int(margin), "knob": None,
                             "text": "%s %d links filled %d reusable %d guard %d margin %d"
                                     % (base, n, t_fill, t_reuse, guard, margin)})
    # rule E, verbose blocks
    blk = None
    for ln in out["skew_log"].splitlines() + [""]:
        m = re.match(r"^  (VIOLATED|SLACK   |ok      ) (\S+) (\S+)$", ln)
        if m or (blk and not ln.strip()):
            if blk and "rp" in blk and "g" in blk:
                put("E %s" % blk["rp"], {"rule": "E", "margin": blk["g"], "raw": blk["raw"], "knob": blk.get("knob"),
                                         "text": "%s %s req %s %d ps (%d x) sel %s %d ps (%d x) launch %s tc %d "
                                                 "raw %+d guarded %+d" % (
                                                     blk["kind"], blk["parent"], blk["rp"], blk["tr"], blk["kr"],
                                                     blk["sp"], blk["ts"], blk["ks"], blk["launch"], blk["tc"],
                                                     blk["raw"], blk["g"])})
            blk = {"kind": m.group(2), "parent": m.group(3)} if m else None
            continue
        if blk is None:
            continue
        s = ln.strip()
        if s.startswith("launch "):
            blk["launch"] = s.split()[1]
        elif s.startswith("divergence point"):
            blk["tc"] = int(s.split()[2])
        elif s.startswith("req "):
            blk["rp"] = s.split()[1]
        elif s.startswith("sel "):
            blk["sp"] = s.split()[1]
        elif s.startswith("earliest"):
            blk["tr"], blk["kr"] = int(s.split()[1]), int(s.split()[3])
        elif s.startswith("latest"):
            blk["ts"], blk["ks"] = int(s.split()[1]), int(s.split()[3])
        elif s.startswith("margin "):
            mm = re.match(r"margin ([+-]\d+) ps raw, ([+-]\d+) ps guarded", s)
            blk["raw"], blk["g"] = int(mm.group(1)), int(mm.group(2))
        elif s.startswith("fix:"):
            blk["knob"] = re.search(r" on (\S+) \(", s).group(1)
    for ln in out["arb_log"].splitlines():
        m = re.match(r"^  (?:ok      |VIOLATED) (\S+) client (\d+):.*guarded ([+-]\d+)", ln)
        if m:
            put("J %s c%s" % (m.group(1), m.group(2)),
                {"rule": "J", "margin": int(m.group(3)), "knob": None, "text": ln.strip()})
    return cons


def chain_geometry(T, sdf):
    """Per chain base: links, rise-path delay D through the chain's own arcs, link-to-link steps, LUT arcs."""
    edges, _, _, _ = T.parse_sdf(pathlib.Path(sdf))
    chains = T.find_chains(edges)
    back = collections.defaultdict(list)
    for s, lst in edges.items():
        for d, w in lst:
            back[d].append((s, w))
    lut = collections.defaultdict(dict)      # inst -> {in pin: arc}
    for s, lst in edges.items():
        si = T.pin_split(s)[0]
        if RE_LINK.match(si) and not T.is_output(s):
            for d, w in lst:
                if T.pin_split(d)[0] == si and T.is_output(d):
                    lut[si][s] = min(lut[si].get(s, 10 ** 9), w)
    # a line trimmed after routing (research/tools/auto/trim_lines.py) starts at its entry stage, the one whose INIT
    # passes its side input: the stages before it are placed but out of the line
    entry = {}
    side_ok = collections.defaultdict(dict)      # CA_TRIM: base -> {i: g[i] is a LUT2 that can pass its side input}
    jpath = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
    if jpath.exists():
        for n, c in _routed_cells(jpath).items():
            m = RE_LINK.match(n)
            if m and c.get("parameters", {}).get("INIT") == "1100" and \
                    c.get("attributes", {}).get("X_ORIG_TYPE") == "LUT2":
                entry[m.group("base")] = max(entry.get(m.group("base"), 0), int(m.group("i")))
            if TRIM and m:
                side_ok[m.group("base")][int(m.group("i"))] = (
                    c.get("attributes", {}).get("X_ORIG_TYPE") == "LUT2"
                    and c.get("parameters", {}).get("INIT") in ("1000", "1110", "1100", "1010"))   # 1010: BD_SYMTRIM
    geo = {}
    for base, links in chains.items():
        full = links
        if TRIM:
            tr = _trim_entries(T, base, full, entry.get(base, 0), side_ok.get(base, {}), lut, back)
        links = links[entry.get(base, 0):]
        arr, prev, steps, ok = None, None, [], True
        for i, inst in enumerate(links):
            best, bstep = None, None
            for p, la in lut.get(inst, {}).items():
                for s, w in back.get(p, ()):
                    si = T.pin_split(s)[0]
                    if i == 0:
                        if RE_LINK.match(si) and RE_LINK.match(si).group("base") == base or T.is_const(s):
                            continue
                        v = la
                    else:
                        if si != prev:
                            continue
                        v = arr + w + la
                        bstep = w + la if bstep is None else min(bstep, w + la)
                    best = v if best is None else min(best, v)
            if best is None:
                ok = False
                break
            arr, prev = best, inst
            if i:
                steps.append(bstep)
        geo[base] = {"n": len(links), "D": arr if ok else None, "steps": steps if ok else [],
                     "luts": sorted(v for inst in links for v in lut.get(inst, {}).values())}
        if TRIM and ok and tr is not None and abs(tr["D"][tr["e"]] - arr) <= 1:   # the same D at the current entry
            geo[base]["trim"] = tr
    return geo


def _entry_pins(T, edges, base, k, e):
    """CA_TRIM verify: (g[k]'s input pins driven by g[k-1], g[e]'s driven by g[e-1]) -- the chain inputs whose LUT
    arcs moving the line's entry from g[e] to g[k] cuts and restores; an empty set for index 0 or k == e."""
    def fed(i):
        if i < 1 or k == e:
            return set()
        prev, cur = "%s.chain.g[%d].u" % (base, i - 1), "%s.chain.g[%d].u" % (base, i)
        return {d for s, lst in edges.items() if T.pin_split(s)[0] == prev for d, _ in lst if T.pin_split(d)[0] == cur}
    return fed(k), fed(e)


def _trim_entries(T, base, full, e, side_ok, lut, back):
    """CA_TRIM: the line `base` (all elements `full`, entered at g[e]) re-entered at every g[k] by LUT INIT
    (research/tools/auto/trim_lines.py): {N, e, a[k], D[k]} with a[k] the arrival at g[k]'s entry pin from R, the driver
    of the line's side net (g[k >= 1]: the routed wire into its side pin; g[0]: through whatever sits between R and
    g[0]'s input, the cell's request OR `uor` on generated operators), and D[k] that pin's LUT arc plus the chain after
    g[k] (chain_geometry's convention, which leaves the input out).  A trim to entry k changes the request by
    a[k] + D[k] - (a[e] + D[e]).  Both terms matter: the side net reaches each element by its own branch, and an entry at
    g[k >= 1] skips the anchor too (xorshift s1 it 9, ucmpi1 at band 0.31: R -> uor -> g[0] 1114 ps, R -> g[4]'s side
    pin 813 ps; pricing the chain alone missed 721 ps of a 1819 ps trim).  None if some element cannot be an entry (a
    LUT1 line), the side pins have more than one driver, or an arc is missing."""
    N = len(full)
    if N < 2 or any(not side_ok.get(k) for k in range(1, N)):
        return None

    def own(s):
        m = RE_LINK.match(T.pin_split(s)[0])
        return bool(m and m.group("base") == base)
    hop = [None] * N                                   # hop[j]: g[j-1] -> g[j] wire + g[j]'s LUT arc from that pin
    for j in range(1, N):
        for p, la in lut.get(full[j], {}).items():
            for s, w in back.get(p, ()):
                if T.pin_split(s)[0] == full[j - 1]:
                    hop[j] = w + la if hop[j] is None else min(hop[j], w + la)
        if hop[j] is None:
            return None
    side = {}                                          # k >= 1: (R, wire, LUT arc) of g[k]'s pin fed from outside
    for k in range(1, N):
        cand = [(s, w, la) for p, la in lut.get(full[k], {}).items() for s, w in back.get(p, ())
                if not own(s) and not T.is_const(s)]
        if len({s for s, _, _ in cand}) != 1:
            return None
        side[k] = min(cand, key=lambda x: x[1] + x[2])
    R = side[1][0]
    if any(side[k][0] != R for k in side):
        return None
    a, D = [None] * N, [None] * N
    for k in range(1, N):
        a[k], D[k] = side[k][1], side[k][2]
    best = None                                        # g[0]: R -> its input pin, directly or through one cell
    for p, la in lut.get(full[0], {}).items():
        for s, w in back.get(p, ()):
            if own(s) or T.is_const(s):
                continue
            if s == R:
                v = w
            else:
                v = None
                for q, lq in back.get(s, ()):          # s's own cell arcs: input q -> s
                    if T.pin_split(q)[0] != T.pin_split(s)[0]:
                        continue
                    for r, wr in back.get(q, ()):
                        if r == R:
                            v = wr + lq + w if v is None else min(v, wr + lq + w)
            if v is not None and (best is None or v + la < best[0] + best[1]):
                best = (v, la)
    if best is None:
        return None
    a[0], D[0] = best
    suffix = 0
    for k in range(N - 1, -1, -1):                     # D[k] = entry arc + the chain after g[k]
        D[k] += suffix
        suffix += hop[k] if k else 0
    return {"N": N, "e": e, "a": a, "D": D}


# ============================================================== driver

POOL = []       # CA_FAST: [ca_fast.Pool], once the base run has been made in this process


def run_worker(sdf, spec, log=None):
    if POOL:
        out = POOL[0].run(lambda s: worker(sdf, s), [spec])[0]
    elif FAST and spec.get("chains") and not (spec.get("cut") or spec.get("drop") or spec.get("osc")):
        # CA_FAST: the base run, in this process: every later run is a fork of it (ca_fast.Pool)
        import ca_fast
        out = json.loads(json.dumps(worker(sdf, spec)))
        BASE_ARB[:] = [out["arb_rc"], out["arb_log"]]
        ca_fast.changed_pins({}, RE_LINK, sys.modules["tighten"].pin_split, prime=True)
        POOL.append(ca_fast.Pool())
    else:
        r = subprocess.run([sys.executable, __file__, "--_worker", str(sdf), json.dumps(spec)],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if r.returncode != 0:
            sys.exit("corner_audit: worker failed:\n" + r.stderr[-3000:])
        out = json.loads(r.stdout)
    if log:
        for k, name in (("tighten_log", "tighten.log"), ("skew_log", "skew.log"), ("arb_log", "arb_fork.log")):
            if k in out:
                (log / name).write_text(out[k])
    return out


def knob_of_base(base, last_stage):
    # a memory's lines sit inside its port module (<inst>_uport.umemK.usetup / .uco, <inst>_uport.uhold) but emit.py names
    # their parameters after the mem_controller (DELAY_<INST>_UMEMK_USETUP ...): without this the rule never sized them
    # ("WARNING chain(s) ... map to ..._UPORT_UMEM0_UCO, which sizes.vh does not set"), and gather's bd_mem lines stayed
    # at the automatic start's 3 / 4 elements and returned x (suitew, 2026-11-18)
    m = re.match(r"^(.*)_uport\.(.*)$", base)
    if m:
        base = m.group(1) + "." + m.group(2)
    m = re.match(r"^(.*)\.udly_s$", base)          # BDC_SPEC_INC's short line: sizes key <INST>_SHORT
    if m:
        return m.group(1) + "_short"
    m = re.match(r"^(.*)\.udly$", base)
    if m:
        return m.group(1)
    m = re.match(r"^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$", base)
    if m:
        return m.group(1) + ".uack"
    m = re.match(r"^(.*)\.many\.stage\[(\d+)\]\.u\.rdly$", base)
    if m:
        return m.group(1) if int(m.group(2)) == last_stage.get(m.group(1), -1) else m.group(1) + ".sdelay"
    m = re.match(r"^(.*?)(?:\.one\.u)?\.rdly$", base)
    if m:
        return m.group(1)
    return base


MPFX = "BD_SZ_UUT_"     # macro prefix of the kernel's lines; --prefix sets it


def macro(path):
    return "BD_SZ_" + re.sub(r"[^A-Za-z0-9]", "_", path).upper()


def read_sizes(path):
    sizes, order = {}, []
    for ln in open(path):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", ln)
        if m:
            sizes[m.group(1)] = int(m.group(2))
            order.append(m.group(1))
    return sizes, order


def select_path_macros(route_dir, macros):
    """sizes.vh macros guarding a select path: every BD_SZ_UUT_UMUX<n>, and the DELAY/SDELAY of every link on a channel
    bdc reads as a select (emit.select_channels on the route's input.mlir, which bdc/fusion_bench.py copies next to the
    seedN/ dirs).  No input.mlir -> the mux delays only, with a warning."""
    out = {m for m in macros if re.fullmatch(MPFX + r"UMUX\d+", m)}
    mlir = pathlib.Path(route_dir).resolve().parent / "input.mlir"
    if not mlir.exists():
        print("corner_audit: no %s; protecting the mux delays only" % mlir, file=sys.stderr)
        return out
    sys.path.insert(0, str(REPO / "bdc"))
    import emit
    from hs import parse
    f = [f for f in parse.parse_module(mlir.read_text(), filename=str(mlir)) if not f.is_declaration][0]
    e = emit.Emitter(f)
    for v in e.selects:
        if v in e.linked:
            base = MPFX + "ULINK_" + emit.vname(v).upper()
            out |= {m for m in macros if m in (base, base + "_SDELAY")}
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--out", type=pathlib.Path)
    ap.add_argument("--guard-lo", type=float, default=0.97)
    ap.add_argument("--guard-hi", type=float, default=1.03)
    ap.add_argument("--a-frac", type=float, default=0.03)
    ap.add_argument("--a-min", type=int, default=50)
    ap.add_argument("--band", type=float, default=None, help="LUT / wire band (default 0.288; 0.21 with CA_SIZERULE=1)")
    ap.add_argument("--cell", default="CARRY4=1,SELMUX2_1=1,SLICE_FFX=1")
    ap.add_argument("--inst-rx", action="append", default=None)
    ap.add_argument("--fast-min", action="store_true", help="band 0, no cell or instance overrides")
    ap.add_argument("--uniform", type=float, default=None,
                    help="every arc at this band, no cell or instance overrides (0.288 = the calibrated nominal)")
    ap.add_argument("--floor", type=int, default=1)
    ap.add_argument("--slack", type=int, default=0, help="every sized constraint must keep >= this many ps")
    ap.add_argument("--all-lines", action="store_true", help="also resize the harness's lines (upipe, uspin)")
    ap.add_argument("--shrink-selects", action="store_true",
                    help="allow shortening mux delays and select-channel links (unsafe: see the docstring)")
    ap.add_argument("--no-size", action="store_true", help="report only")
    ap.add_argument("--cut", action="append", default=[],
                    help="case analysis: drop every SDF arc whose 'src -> dst' matches this regex (repeatable)")
    ap.add_argument("--drop-inst", action="append", default=[],
                    help="case analysis: remove every instance whose name matches this regex, with its arcs (repeatable)")
    ap.add_argument("--osc", action="append", default=[],
                    help="passed to tighten.py: an instance prefix that is a ring oscillator (gcd_hw's rig: dhk, invhk)")
    ap.add_argument("--prefix", default="uut.",
                    help="the kernel's instance path in the top (soak: uut.; the kernel bench top: bridge_i.udut.)")
    ap.add_argument("--max-iter", type=int, default=30)
    ap.add_argument("--rule-a-tighten", action="store_true",
                    help="size on tighten.py's rule A even where it pairs as a bundled channel (no A' re-measure)")
    ap.add_argument("--keep-const-launch", action="store_true",
                    help="rule A exactly as tighten.py: constant drivers may launch the data path")
    a = ap.parse_args()
    global MPFX
    MPFX = macro(a.prefix)
    if a.band is None:
        a.band = 0.21 if SIZERULE else 0.288
    if a.inst_rx is None:
        a.inst_rx = [] if SIZERULE else [r"\.chain\.g\[\d+\]\.u$:0.21"]
    if SIZERULE:
        a.shrink_selects = True
    if a.fast_min:
        a.band, a.cell, a.inst_rx = 0.0, "", []
    if a.uniform is not None:
        a.band, a.cell, a.inst_rx = a.uniform, "", []
    rd = a.route_dir.resolve()
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    for f in ("soak_xray.sdf", "soak_routed.json", "sizes.vh"):
        if not (pnr / f).exists():
            sys.exit("corner_audit: no %s in %s" % (f, pnr))
    corner = "fastmin" if a.fast_min else "b%g_c%s_i%s" % (a.band, "1" if a.cell else "0",
                                                            "+".join(s.rpartition(":")[2] for s in a.inst_rx) or "0")
    out = a.out or SCRATCH / ("%s__%s__%s" % (rd.parent.name, rd.name, corner))
    out.mkdir(parents=True, exist_ok=True)
    sys.path.insert(0, str(HERE))
    import corner_sdf
    cargs = [str(pnr / "soak_xray.sdf"), str(pnr / "soak_routed.json"), str(out / "soak.sdf"), "--band", str(a.band)]
    if a.cell:
        cargs += ["--cell", a.cell]
    for s in a.inst_rx:
        cargs += ["--inst-rx", s]
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        corner_sdf.main(cargs)
    csdf_log = buf.getvalue()
    link = out / "soak_routed.json"
    if link.is_symlink() or link.exists():
        link.unlink()
    link.symlink_to(pnr / "soak_routed.json")
    if (pnr / "toolchain.txt").exists():
        (out / "toolchain.txt").write_text((pnr / "toolchain.txt").read_text())
    sdf = out / "soak.sdf"
    spec = {"a_frac": a.a_frac, "a_min": a.a_min, "glo": a.guard_lo, "ghi": a.guard_hi,
            "drop_const": not a.keep_const_launch, "rule_a_link": not a.rule_a_tighten, "osc": a.osc, "cut": a.cut, "drop": a.drop_inst, "prefix": a.prefix}
    nominal = lambda rule: a.guard_lo if rule == "E" else 1.0

    base = run_worker(sdf, {**spec, "chains": True, "keep_logs": True}, log=out)
    cons, geo = base["constraints"], base["chains"]

    # ---- delay lines: sizes.vh macros -> chains
    sizes, order = read_sizes(pnr / "sizes.vh")
    cells = list(json.load(open(pnr / "soak_routed.json"))["modules"].values())[0]["cells"]
    last_stage = {}
    for n in cells:
        m = re.match(r"^(.*?)\.many\.stage\[(\d+)\]\.u\.", n)
        if m:
            last_stage[m.group(1)] = max(last_stage.get(m.group(1), -1), int(m.group(2)))
    lines = collections.defaultdict(list)       # macro -> [chain base]
    knob_path = {}
    for b in geo:
        k = knob_of_base(b, last_stage)
        lines[macro(k)].append(b)
        knob_path[macro(k)] = k
    warn = []
    for mac, bases in sorted(lines.items()):
        if mac not in sizes:
            warn.append("chain(s) %s map to %s, which sizes.vh does not set (kept, measured)" % (bases, mac))
            continue
        ns = {geo[b]["n"] for b in bases}
        if ns != {sizes[mac]}:
            warn.append("%s = %d in sizes.vh but its chain(s) have %s links" % (mac, sizes[mac], sorted(ns)))
    for mac, v in sizes.items():
        if v > 0 and mac not in lines:
            warn.append("%s = %d in sizes.vh but no chain of it is in the netlist" % (mac, v))

    # ---- per-link costs at this corner
    all_steps = [s for g in geo.values() for s in g["steps"]]
    all_luts = [v for g in geo.values() for v in g["luts"]]
    c_lo = min(all_steps) if all_steps else None
    lut_lo = min(all_luts) if all_luts else 0
    means = {b: sum(g["steps"]) / len(g["steps"]) for b, g in geo.items() if g["steps"]}
    c_mlo = min((v for b, v in means.items() if len(geo[b]["steps"]) >= 2), default=c_lo)   # CA_SIZERULE only

    def d_of(mac):
        return max((geo[b]["D"] or 0) for b in lines[mac])

    def d_new(b, m):
        g = geo[b]
        n, D = g["n"], g["D"] or 0
        if m == n:
            return D
        if TRIM and g.get("trim") and 1 <= m:     # entered at g[N - m]: its arrival from R + D, less the current entry's arrival
            tr = g["trim"]
            k = max(0, tr["N"] - m)
            return tr["a"][k] + tr["D"][k] - tr["a"][tr["e"]]    # may be < 0: the entry skips the anchor too
        if m > n:
            return D + (m - n) * c_lo
        if m == 0:
            return 0
        if SIZERULE:
            c_own = means.get(b, D / n if n else D)
            if SIZERULE_MLO:
                return max(0, min(D - (n - m) * c_own, lut_lo + (m - 1) * c_mlo))
            return max(0, D - (n - m) * c_own)
        c_rm = max(g["steps"]) if g["steps"] else D
        return max(0, min(D - (n - m) * c_rm, lut_lo + (m - 1) * c_lo))

    def delta(mac, m):          # ps the line gives up (shrink, > 0) or adds (pad, < 0), worst chain of the macro
        ds = [(geo[b]["D"] or 0) - d_new(b, m) for b in lines[mac]]
        return max(ds) if m <= sizes[mac] else min(ds)

    # ---- sensitivity: one run per line with its chains zeroed
    sized_lines = [mac for mac in lines if mac in sizes and sizes[mac] > 0
                   and (a.all_lines or mac.startswith(MPFX))
                   and (not TRIM or all(geo[b].get("trim") for b in lines[mac]))]   # CA_TRIM: only lines bits can move
    trim_cap = {mac: min(geo[b]["trim"]["N"] for b in lines[mac]) for mac in sized_lines} if TRIM else {}
    measured_lines = [mac for mac in lines if mac in sizes and sizes[mac] > 0]
    protected = set() if a.shrink_selects else select_path_macros(a.route_dir, list(sizes))
    sens = {}                   # mac -> {key: dM}
    sens_macs = [] if a.no_size else sorted(measured_lines)   # --no-size: report only, no per-line sensitivity runs
    # CA_JOBS=N runs the per-line sensitivity workers N at a time (each is a deterministic subprocess, so the results are
    # the same as one at a time; unset = 1, the old sequential order).  The cluster node sets it for the sizing loop.
    ca_jobs = max(1, int(os.environ.get("CA_JOBS", "1") or 1))
    if POOL:                    # CA_FAST: forks of the base run, ca_jobs at a time
        sens_runs = dict(zip(sens_macs, POOL[0].run(
            lambda sp: worker(sdf, sp), [{**spec, "scale": {b: 0.0 for b in lines[mac]}} for mac in sens_macs],
            jobs=ca_jobs)))
    elif ca_jobs > 1 and len(sens_macs) > 1:
        from concurrent.futures import ThreadPoolExecutor
        with ThreadPoolExecutor(max_workers=ca_jobs) as ex:
            sens_runs = dict(zip(sens_macs, ex.map(
                lambda mac: run_worker(sdf, {**spec, "scale": {b: 0.0 for b in lines[mac]}}), sens_macs)))
    else:
        sens_runs = None
    for mac in sens_macs:
        r = sens_runs[mac] if sens_runs is not None else run_worker(sdf, {**spec, "scale": {b: 0.0 for b in lines[mac]}})
        s = {}
        for k, c in cons.items():
            c2 = r["constraints"].get(k)
            if c2 is None:
                s[k] = math.inf          # vanished when the line was removed: depends on it, uncapped
            elif c["margin"] - c2["margin"] > 2:
                s[k] = c["margin"] - c2["margin"]
        sens[mac] = s

    def slope(mac, k):
        D = d_of(mac)
        obs = sens[mac][k] / D if D and sens[mac][k] != math.inf else 0
        return max(nominal(cons[k]["rule"]), obs)

    def drop(mac, k, m):        # worst-case margin lost on k when mac goes to m links (negative = gain, pad)
        dd = delta(mac, m)
        if dd <= 0:             # padding: credit nothing to other constraints
            return 0
        if TRIM:                # an entry past the anchor can take off more than the zeroed chain did
            return slope(mac, k) * dd
        return min(slope(mac, k) * dd, sens[mac][k])

    def kernel_con(k):        # a constraint inside the harness (upipe, uspin) is reported, not sized, unless --all-lines
        return a.all_lines or k.split()[1].startswith(a.prefix)
    sized = [k for k, c in cons.items() if c["rule"] in SIZED_RULES and kernel_con(k)]
    prop = dict(sizes)
    why = {}
    if not a.no_size:
        def total_drop(k, p):
            return sum(drop(mac, k, p[mac]) for mac in sized_lines if k in sens.get(mac, {}) and p[mac] != sizes[mac])

        stalled_on = collections.defaultdict(set)   # CA_PAD_STALL_PS: constraint -> lines padding it bought nothing on
        last_pad = {}                                # CA_PAD_STALL_PS: constraint -> (line, its size before, margin then)

        slope_pick = {}                              # CA_PAD_SLOPE: constraint -> the line it would have padded

        def obs_slope(mac, k):
            D, s_ = d_of(mac), sens[mac][k]
            return math.inf if s_ == math.inf else (s_ / D if D else 0)

        def pad_target(k, p=None):
            c = cons[k]
            cand = [mac for mac in sized_lines if k in sens[mac]
                    and not (TRIM and p is not None and p[mac] >= trim_cap[mac])   # CA_TRIM: a line at N cannot grow
                    and mac not in stalled_on.get(k, ())]
            want = c.get("knob")
            pick = None
            if want:
                hit = [mac for mac in cand if knob_path[mac] == want or knob_path[mac].endswith("." + want)]
                if hit:
                    pick = hit[0]
            if pick is None:
                pick = max(cand, key=lambda mac: (slope(mac, k), sens[mac][k]), default=None)
            if PAD_SLOPE and pick is not None:
                best = max(cand, key=lambda mac: (obs_slope(mac, k), sens[mac][k]))
                if obs_slope(pick, k) < PAD_SLOPE * obs_slope(best, k):
                    slope_pick[k] = pick
                    return best
            return pick

        def credit(k, mac, n_from, m):   # conservative gain on k from padding mac n_from -> m
            if sens[mac].get(k, 0) == math.inf:
                gk = nominal(cons[k]["rule"])
            else:
                gk = min(nominal(cons[k]["rule"]), sens[mac][k] / d_of(mac)) if d_of(mac) else 0
            if TRIM:                     # the exact delay the line gains, its least-gaining chain
                return gk * min(d_new(b, m) - d_new(b, n_from) for b in lines[mac])
            return gk * (m - n_from) * c_lo
        padded = {}
        raised_from = {}

        def fix_negative(p, cur):
            """Pad until every constraint in `cur` {key: margin} is >= slack.  A pad is credited to EVERY constraint
            the line was measured on (at the smaller of the rule's slope and the observed one); verify checks it."""
            gain = collections.Counter()
            changed = False
            for k in sorted(cur, key=lambda k: cur[k]):
                need = a.slack - (cur[k] + gain[k])
                if need <= 0:
                    continue
                mac = pad_target(k, p)
                if mac is None:
                    why.setdefault("_unfixable", []).append(k)
                    continue
                n0 = p[mac]
                m = n0
                while credit(k, mac, n0, m) < need and m < (trim_cap[mac] if TRIM else n0 + 200):
                    m += 1
                if m > n0:
                    if PAD_STALL is not None:
                        last_pad[k] = (mac, n0, cur[k])
                    p[mac] = m
                    padded[mac] = True
                    raised_from.setdefault(mac, n0)
                    for k2 in sens[mac]:
                        gain[k2] += credit(k2, mac, n0, m)
                    why[mac] = (why[mac] + "; " if why.get(mac, "").startswith(("PAD", "verify")) else "") + \
                        "PAD %d->%d for %s (%+d ps)" % (n0, m, k, -need) + \
                        (" [CA_PAD_SLOPE: not %s]" % slope_pick[k] if k in slope_pick else "")
                    changed = True
            return changed, gain

        def verify(p):
            scale, ent = {}, {}
            for mac in sized_lines:
                if p[mac] != sizes[mac]:
                    for b in lines[mac]:
                        if TRIM:            # the trim itself, not a chain scaled to a predicted delay
                            tr = geo[b]["trim"]
                            ent[b] = [max(0, tr["N"] - p[mac]), tr["e"]]
                            continue
                        D = geo[b]["D"] or 0
                        scale[b] = (d_new(b, p[mac]) / D) if D else 1.0
            ver = run_worker(sdf, {**spec, "scale": scale, "keep_logs": True, **({"entry": ent} if ent else {})})
            bad = {k: v["margin"] for k, v in ver["constraints"].items()
                   if v["rule"] in SIZED_RULES and kernel_con(k) and v["margin"] < a.slack}
            return bad, ver

        # 1. constraints already short at this corner: pad
        _, gained = fix_negative(prop, {k: cons[k]["margin"] for k in sized if cons[k]["margin"] < a.slack})
        # 2. greedy shrink, longest line first
        budget = {k: cons[k]["margin"] - a.slack + gained[k] for k in sized}
        for mac in sorted(sized_lines, key=lambda m: -d_of(m)):
            if padded.get(mac):
                continue
            on = [k for k in sens[mac] if k in budget]
            if mac in protected:
                why[mac] = "select path: never shortened (see docstring)"
                continue
            if not on:
                kj = "A'j " + knob_path[mac]
                if JOINAWARE and kj in cons and cons[kj]["rule"] == "A" and prop[mac] > a.floor:
                    # measured free, not unmeasured: its own capture row (A'j) does not move when the line is removed,
                    # i.e. a sibling's request is the capture's last input (the join credit), and nothing else
                    # measured depends on it either
                    prop[mac] = a.floor
                    why[mac] = "A'j: on no measured constraint (another input is the capture's last): floor %d" % a.floor
                    continue
                why[mac] = "on no measured constraint: kept"
                continue
            n = prop[mac]
            best = n
            for m in range(n - 1, a.floor - 1, -1):
                if all(drop(mac, k, m) <= budget[k] for k in on):
                    best = m
                else:
                    break
            for k in on:
                budget[k] -= drop(mac, k, best)
            prop[mac] = best
            bind = min(on, key=lambda k: budget[k])
            why[mac] = ("floor %d" % a.floor if best == a.floor else "bound by %s (%d ps left)" % (bind, budget[bind]))
        if SIZERULE and SIZERULE_FLOOR:      # never below the largest size that failed a draw (+1), per line
            for mac, v in read_sizes(pathlib.Path(SIZERULE_FLOOR))[0].items():
                if mac in prop and prop[mac] < min(v, sizes[mac]) and not padded.get(mac):
                    budget_note = "draw floor %d (was %d)" % (min(v, sizes[mac]), prop[mac])
                    prop[mac] = min(v, sizes[mac])
                    why[mac] = (why.get(mac, "") + "; " if why.get(mac) else "") + budget_note
        # 3. verify on the corner SDF with predicted chain delays, bump what fails
        nver = 0
        for it in range(a.max_iter):
            bad, ver = verify(prop)
            nver += 1
            if not bad:
                break
            changed = False
            if PAD_STALL is not None:
                for k, mg in bad.items():
                    if k in last_pad and mg < last_pad[k][2] + PAD_STALL:
                        mac, n_before, mg_before = last_pad.pop(k)
                        stalled_on[k].add(mac)
                        why[mac] = (why.get(mac, "") + "; ") + "STALL: %d->%d bought %+d ps on %s, undone" % (
                            n_before, prop[mac], mg - mg_before, k)
                        prop[mac] = n_before
                        changed = True
            pad_need = {}
            for k, mg in bad.items():
                kk = k if k in cons else None
                shr = [mac for mac in sized_lines if prop[mac] < sizes[mac] and kk and kk in sens[mac]]
                if shr:
                    mac = max(shr, key=lambda m: drop(m, kk, prop[m]))
                    raised_from.setdefault(mac, prop[mac])
                    prop[mac] += 1
                    why[mac] = (why.get(mac, "") + "; ") + "verify: +1 for %s" % k
                    changed = True
                elif kk:
                    pad_need[kk] = mg
                else:
                    why.setdefault("_new", []).append(k)
            if pad_need:
                changed |= fix_negative(prop, pad_need)[0]
            if not changed:
                break
        # 4. trim what padding / verify raised: the smallest value that still verifies (bisection, monotone assumed)
        if not bad:
            for mac in sorted(raised_from, key=lambda m: -(prop[m] - raised_from[m])):
                lo, hi = raised_from[mac], prop[mac]       # lo failed (or was short), hi verifies
                while hi - lo > 1:
                    mid = (lo + hi) // 2
                    trial = dict(prop)
                    trial[mac] = mid
                    b2, v2 = verify(trial)
                    nver += 1
                    if b2:
                        lo = mid
                    else:
                        hi, ver = mid, v2
                if hi != prop[mac]:
                    why[mac] += "; trimmed %d->%d by verify" % (prop[mac], hi)
                    prop[mac] = hi
            bad, ver = verify(prop)
            nver += 1
        hist = list(range(nver))
        (out / "verify.txt").write_text(
            ("verify: corner SDF, every changed line's entry moved as trim_lines.py would (CA_TRIM)\n" if TRIM else
             "verify: corner SDF, every changed line's chain arcs scaled to its predicted delay\n")
            + "iterations %d, sized constraints below slack %d after the last\n\n" % (len(hist), len(bad))
            + "\n".join("%-8s %-70s %+6d" % (v["rule"], k[:70], v["margin"])
                        for k, v in sorted(ver["constraints"].items(), key=lambda kv: kv[1]["margin"]))
            + "\n\n" + ver["tighten_log"] + "\n" + ver["skew_log"])
        vcons = ver["constraints"]
    else:
        vcons, bad = {}, {}

    # negative_sized.tsv (a new file; every other output is unchanged): each sized kernel constraint below --slack on this
    # route AS BUILT, and whether the proposal could pad a line for it.  research/tools/auto/auto_size.sh's convergence
    # test: a route is clean under the rule when this file has no rows.
    unf = set(why.get("_unfixable", [])) if not a.no_size else set()
    # THE VERDICT (GATE_ONLY above): the sized rows as before, then every other gating row, fix "unfixable"
    gate, vrows = verdict_rows(base, cons, kernel_con, a.slack, a.prefix if not a.all_lines else "")
    with open(out / "negative_sized.tsv", "w") as f:
        f.write("rule\tmargin\tkey\tfix\n")
        for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"]):
            if c["rule"] in SIZED_RULES and kernel_con(k) and c["margin"] < a.slack:
                f.write("%s\t%d\t%s\t%s\n" % (c["rule"], c["margin"], k, "unfixable" if k in unf else "line"))
        for r_, m_, k_, _ in gate:
            f.write("%s\t%d\t%s\tunfixable\n" % (r_, m_, k_))
    nsized = sum(1 for k, c in cons.items() if c["rule"] in SIZED_RULES and kernel_con(k) and c["margin"] < a.slack)
    verdict = "CLEAN" if not nsized and not gate else "NOT CLEAN"
    vc = collections.Counter(r[0] for r in vrows)
    with open(out / "verdict.tsv", "w") as f:
        f.write("# verdict %s: %d sized row(s) below slack, %d other gating row(s) (%s); %d superseded, %d covered\n"
                % (verdict, nsized, len(gate), ", ".join("%s %d" % kv for kv in
                                                         sorted(collections.Counter(g[0] for g in gate).items())) or "-",
                   vc["SUPERSEDED"], vc["COVERED"]))
        f.write("status\trule\tmargin\tkey\twhy\n")
        for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"]):
            if c["rule"] in SIZED_RULES and kernel_con(k) and c["margin"] < a.slack:
                f.write("GATE\t%s\t%d\t%s\tsized rule below slack\n" % (c["rule"], c["margin"], k))
        for st, r_, m_, k_, w_ in vrows:
            f.write("%s\t%s\t%s\t%s\t%s\n" % (st, r_, m_, k_, w_))
    # CA_ALLCONS=1 (opt-in, 2026-11-20; research/tools/ssta_draws.sh): also every sized kernel constraint, short or not,
    # with its margin at this corner and guard (all_constraints.tsv) -- the margin of each race under one draw of the
    # delay model (research/tools/draw_sdf.py), collected over many draws.  Unset: no file, every output unchanged.
    if os.environ.get("CA_ALLCONS", "") == "1":
        with open(out / "all_constraints.tsv", "w") as f:
            f.write("rule\tmargin\tkey\n")
            for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"]):
                if c["rule"] in SIZED_RULES and kernel_con(k):
                    f.write("%s\t%d\t%s\n" % (c["rule"], c["margin"], k))

    # ---- outputs
    rep = []
    rep.append("corner_audit %s" % rd)
    rep.append("  corner: %s" % csdf_log.strip().replace("\n", "\n          "))
    tc = (pnr / "toolchain.txt").read_text().splitlines()[0] if (pnr / "toolchain.txt").exists() else "UNSTAMPED"
    rep.append("  nextpnr: %s" % tc)
    rep.append("  guards: rule E/J %.3f*req vs %.3f*sel; rule A/F/H/I/K/L guard max(%.3f*t_data, %d ps); slack %d"
               % (a.guard_lo, a.guard_hi, a.a_frac, a.a_min, a.slack))
    rep.append("  rule A data launches from constant drivers: %s" % ("kept (tighten.py as is)" if a.keep_const_launch
                                                                   else "DROPPED (a constant never transitions)"))
    if os.environ.get("BD_PEERS_CELL") == "0":         # the default (on) prints nothing: its reports are unchanged
        rep.append("  rule A peers: BD_PEERS_CELL=0, the OLD test: a request's downstream followed outside its cell "
                   "(hid test_divui's divider behind its consumer's acknowledge)")
    rep.append("  audits exit: tighten %s, skew %s, arb_fork %s" % (base["tighten_rc"], base["skew_rc"], base["arb_rc"]))
    rep.append("  verdict: %s -- %d sized row(s) below slack, %d other gating row(s)%s; %d superseded / %d covered "
               "(verdict.tsv)" % (verdict, nsized, len(gate), (" (" + ", ".join(
                   "%s %d" % kv for kv in sorted(collections.Counter(g[0] for g in gate).items())) + ")") if gate else "",
                                  vc["SUPERSEDED"], vc["COVERED"]))
    rep.append("  per-link cost at this corner: c_lo %s ps (cheapest link-to-link step on the route), lut_lo %d ps; "
               "chain mean steps %s-%s ps" % (c_lo, lut_lo, int(min(means.values())) if means else "-",
                                               int(max(means.values())) if means else "-"))
    if SIZERULE:
        rep.append("  sizing rule: CA_SIZERULE=1 (sizerule1): chains and LUT/wire at one band %g, CARRY4/F7F8/FF at --cell; "
                   "shortened lines priced at own mean step%s; selects sized by E/M; floor file %s"
                   % (a.band, (", capped by lowest chain mean c_mlo %s ps" % (int(c_mlo) if c_mlo else "-")) if SIZERULE_MLO
                      else "", SIZERULE_FLOOR or "none"))
    if TRIM:                                           # unset: no line
        rep.append("  trim: CA_TRIM=1: a proposal for this route's bits (LUT INIT entries, no re-route): %d of %d sized "
                   "line(s) can move, each priced exactly at its new entry (input wire + entry arc + chain), at most to "
                   "its placed length; the other lines keep their size"
                   % (len(sized_lines), len([mac for mac in lines if mac in sizes and sizes[mac] > 0
                                             and (a.all_lines or mac.startswith(MPFX))])))
    if os.environ.get("BD_SKEW_STEER_SELF") == "1":   # rule E's --steer-self (cells/verify/skew.py (5)); unset: no line
        rep.append("  rule E: BD_SKEW_STEER_SELF=1: a latch launch at a select gate whose request C-element carries the "
                   "select's own channel request is bounded by that request (research/data/sizerule/steerE.md)")
    if os.environ.get("BD_SKEW_MUXN") == "1":         # rule E's --muxn (cells/verify/skew.py); unset: no line
        rep.append("  rule E: BD_SKEW_MUXN=1: every bdc_muxnN's select decode sel[k] = ctl_req & (s == k) is a select "
                   "gate too (its ctl_req pin against each index pin; tighten.py muxn_decode_sites(); "
                   "research/data/muxsel/)")
    if JOINAWARE:
        nj = sum(1 for k, c in cons.items() if k.startswith("A'j ") and c["rule"] == "A")
        rep.append("  join-aware: CA_JOINAWARE=1: %d operator(s) sized at their data's captures (A'j: latch data vs its "
                   "enable, select vs its gate's request; C-elements wait for their last input; join credit), their "
                   "A' rows reported as 'a'; %d kept on A' (rows 'j' say why)"
                   % (nj, sum(1 for k, c in cons.items() if k.startswith("A'j ") and c["rule"] == "j")))
    if BENCHCAP:                                       # unset: no line
        rep.append("  bench capture: CA_BENCHCAP=1: in A'j, a D / CE pin of a flip-flop on a BUFG clock is captured by "
                   "that clock >= %d ps after the operator's request first reaches a flop on it (gen_bench.py's 2-flop "
                   "synchronisers at <= 100 MHz, less 1 ns); an input of the operator's own join is not data%s"
                   % (BENCHCAP_PS, "" if BENCHCAP_OWNJOIN else " -- OFF (CA_BENCHCAP_OWNJOIN=0)"))
    for w in warn:
        rep.append("  WARNING " + w)
    neg = sorted((c["margin"], k) for k, c in cons.items() if c["margin"] < 0)
    rep.append("")
    rep.append("NEGATIVE at this corner (%d; rule D is a screen, listed but not gated):" % len(neg))
    for mg, k in neg:
        rep.append("  %-5s %+6d  %s" % (cons[k]["rule"], mg, cons[k]["text"]))
    rep.append("")
    rep.append("every constraint, worst first (margin = guarded margin each audit gates on), and the lines it depends on")
    for k, c in sorted(cons.items(), key=lambda kv: kv[1]["margin"]):
        deps = ", ".join("%s(-%s)" % (mac.replace("BD_SZ_", ""), "all" if sens[mac][k] == math.inf else sens[mac][k])
                         for mac in sorted(sens) if k in sens[mac])
        rep.append("  %-2s %+6d  %s%s" % (c["rule"], c["margin"], c["text"],
                                         ("\n             depends on: " + deps) if deps else ""))
    gaps = base.get("gaps") or []
    if gaps:
        rep.append("")
        rep.append("gaps the audits report, triaged (%d: %d gate, %d covered by a measured row; verdict.tsv):"
                   % (len(gaps), sum(g["disp"] == "GATE" or (g["disp"] == "MEASURED" and g["margin"] < a.slack)
                                     for g in gaps),
                      sum(g["disp"] == "COVERED" or (g["disp"] == "MEASURED" and g["margin"] >= a.slack) for g in gaps)))
        rep += ["  %-8s %-12s %s\n            %s" % (g["disp"], g["kind"], g["text"], g["why"]) for g in gaps]
    (out / "report.txt").write_text("\n".join(rep) + "\n")

    tsv = ["macro\tsize\tproposed\tD_ps\tD_new_ps\tc_rm_ps\tconstraints\twhy"]
    for mac in sorted(lines, key=lambda m: -d_of(m) if m in sizes else 0):
        if mac not in sizes:
            continue
        bs = lines[mac]
        c_rm = max((max(geo[b]["steps"]) for b in bs if geo[b]["steps"]), default=0)
        tsv.append("%s\t%d\t%d\t%d\t%d\t%d\t%d\t%s" % (
            mac, sizes[mac], prop[mac], d_of(mac), max(d_new(b, prop[mac]) for b in bs) if sizes[mac] else 0,
            c_rm, len(sens.get(mac, {})),
            why.get(mac, ("trim: kept (no entry can be set by bits: a LUT1 line or a missing arc)"
                          if TRIM and mac.startswith(MPFX) and not a.all_lines else "harness line: measured, kept")
                    if mac not in sized_lines and sizes[mac] else "")))
    (out / "lines.tsv").write_text("\n".join(tsv) + "\n")
    hdr = ("// corner_audit.py %s: per-line proposal at corner %s, guards lo %.3f hi %.3f, rule-A guard max(%.3f*t, %d), "
           "slack %d, floor %d; c_lo %s ps. ONE route: re-route and run the full stack before using it.\n"
           % (rd, corner, a.guard_lo, a.guard_hi, a.a_frac, a.a_min, a.slack, a.floor, c_lo))
    if SIZERULE:
        hdr += "// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo %s ps, floor file %s\n" % (
            int(c_mlo) if c_mlo else "-", SIZERULE_FLOOR or "none")
    with open(out / "sizes.vh", "w") as f:
        f.write(hdr)
        for mac in order:
            f.write("`define %s %d%s\n" % (mac, prop[mac], "" if prop[mac] == sizes[mac]
                                            else "   // was %d" % sizes[mac]))

    # ---- stdout summary
    print("\n".join(rep[:rep.index("")]))
    print("negative at this corner: %d" % len(neg))
    for mg, k in neg:
        print("  %-2s %+6d  %s" % (cons[k]["rule"], mg, cons[k]["text"][:150]))
        deps = [mac for mac in sens if k in sens[mac]]
        if deps:
            print("            depends on: %s" % ", ".join(sorted(d.replace("BD_SZ_", "") for d in deps)))
    if not a.no_size:
        ch = [(mac, sizes[mac], prop[mac]) for mac in order if prop[mac] != sizes[mac]]
        tot0 = sum(sizes[m] for m in sized_lines)
        tot1 = sum(prop[m] for m in sized_lines)
        print("proposal: %d line(s) changed, kernel links %d -> %d; verify: %d sized constraint(s) below slack"
              % (len(ch), tot0, tot1, len(bad)))
        for mac, n0, n1 in ch:
            print("  %-40s %3d -> %3d   %s" % (mac, n0, n1, why.get(mac, "")))
        if bad:
            for k, mg in sorted(bad.items(), key=lambda kv: kv[1]):
                print("  STILL SHORT %+6d %s" % (mg, k))
    print("wrote %s/{report.txt, lines.tsv, sizes.vh, verify.txt, soak.sdf}" % out)


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--_worker":
        sdf, spec = sys.argv[2], json.loads(sys.argv[3])
        res = worker(sdf, spec)
        sys.stdout = sys.__stdout__
        print(json.dumps(res))
    else:
        main()
