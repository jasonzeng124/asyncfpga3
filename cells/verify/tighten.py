#!/usr/bin/env python3
"""Post-route matched-delay sizing and bundling audit, from the routed SDF.

Every DELAY, DSETUP and DCO in rtl/ is a placeholder.  The number that belongs
there is not derivable from the source, from a synthesis estimate, or from
abc9's timing model -- it is a property of where the router happened to put
things, and on this part routing is about three quarters of a hop and moves
around a nanosecond between builds.  So sizing is a pass over a ROUTED design,
it runs unconditionally after place-and-route, and it TIGHTENS.  A line that
comes out needing to grow is not a sizing result, it is a bundling violation,
and this tool says so in those words.

    ./flow.sh                    # writes build/pnr/soak.sdf
    python3 verify/tighten.py

-- the four rules -----------------------------------------------------------

A.  THE REQUEST IS THE LAST THING A CELL EMITS.  For a cell with a matched
    delay on its outgoing request, that request must arrive later than every
    other output the same cell produces from the same source, by the review's
    guardband max(0.2*t_data, 200 ps).  This is the general form of
    "z_req = delta(...)": the delay exists so the request cannot announce a
    value that has not finished being computed.

B.  THE RAM BOUNDARY IS A REAL SETUP CHECK.  It is the one edge-sampled
    boundary in the library -- everywhere else the consumer is a transparent
    latch that closes a full phase later, which is why the hold window ends at
    ack-fall.  Here the guardband is not a percentage, it is the vendor's own
    number out of prjxray's BRAM_L.sdf: 566 ps on address, 737 on write data,
    532 on write enable.

C.  CLOCK-TO-OUT.  The acknowledge tapped off the RAM clock must be at least
    t_co = 2454 ps behind it, or the read data is announced before it exists.

D.  THE SELECT MUST BE STABLE BEFORE THE REQUEST THAT SAMPLES IT.  bd_steer
    (req0 = req.~s, req1 = req.s) and bd_mux's joins (C(x_req, ctl_req.~s))
    read their select bit combinationally, gated by whichever request lands
    on the same LUT -- and a bd_link's req_out is free to LEAD its own
    data_out by one latch arc per stage (bd_link.v), which bdc/emit.py's
    SELECT_PAD exists to cover.  This rule measures what SELECT_PAD actually
    bought on THIS route: earliest possible arrival at the request pin
    against latest possible arrival at the select pin, at the consumer's own
    physical, placed-and-permuted A-pins.  The two almost never share a
    start point -- bd_steer's request is a join one storage hop downstream
    of the select's own link, and an unlinked select shares no C-element
    with its request at all -- so this is check_bundled's pairing, not
    check()'s, for the same reason a generated compute unit's a_req/a_data
    is.  The guardband is rule A's req_guard.  Consumers are found
    structurally (see select_consumers), not by matching this design's
    instance names.

F.  A FAST FALL IS A FLUSH.  A FASTFALL line's tail falls on its own side
    tap, before the fall has rippled through; its next rise is matched only
    if every stage has fallen by the time the handshake can bring the input
    back up.  Every stage's latest fall against the tail's earliest fall
    plus the shortest routed path from the tail's FALL back to the input's
    next RISE, each hop carrying the transition it really carries (a
    one-sided delay-line tap carries one: shortest_to_pol).  No other rule
    sees this: A, D and E all time the rise from a drained line.

F'. A FAST RISE IS A FILL.  Rule F's way back crosses a FASTRISE (Muller
    ack-hold) line on its fall through every element; that is true only if
    the line was full before its input fell.  The same check as F with the
    polarities swapped, on every FASTRISE line (formal A124).

-- how a setup check is actually done ---------------------------------------

Late signal on the SHORTEST path, early signal on the LONGEST.  A request that
happens to have one fast route is what breaks the bundle, not its average, and
data that has one slow route is what it breaks against.  Both are measured
from a COMMON START POINT where the cell admits one: a matched delay covers
combinational logic inside one cell's own datapath, and a path that does not
share a start point with the request is the upstream sender's obligation, not
this delay's.

Every hand-written cell in rtl/ does admit one -- its request and its datapath
fan out from the same net inside the cell.  A GENERATED compute unit does not:
its request arrives on a_req and its operands on a_data.  Those are two halves
of one bundled channel, launched together by the upstream cell's own rule A, so
they are paired without a shared start -- earliest request against latest data,
which is strictly more pessimistic than a common start would be.  See
check_bundled.  Which pairing produced a number is always printed.

-- what the numbers are made of ---------------------------------------------

Interconnect delays are REAL: nextpnr writes the delay of the route it
actually picked.  Cell arcs are nextpnr's own model, a flat 124 ps per LUT,
not the per-pin prjxray arcs sim/bd_prims_sim.v uses (56-152 ps depending on
pin and edge).  Routing dominates so heavily on this fabric that the
difference rarely moves a chain by a link, but the arcs are the weaker half of
every number below and must not be quoted as silicon.

-- the loop model -----------------------------------------------------------

Every C-element and every latch here is a LUT feedback loop, so the netlist is
not a DAG and a naive longest path does not terminate.  A pin on a cycle is a
STATE NODE, and the analysis starts and stops at state nodes -- exactly the
four-phase model, where every handshake node is storage and a phase is one hop
between two of them.  Traversal never passes through a state node, so every
path considered here is acyclic by construction.
"""

import heapq
import json
import math, re, statistics, sys, pathlib
from collections import defaultdict

ROOT = pathlib.Path(__file__).resolve().parent.parent

# argv: [sdf]  [--emit <path>]  [--list-audited]  [--osc <instance-prefix> ...]
_raw = sys.argv[1:]
# --osc's value is a bare instance prefix, not a "--" flag, so it has to be
# pulled out by position before the generic _args/_flags split below would
# otherwise swallow it as if it were the SDF path.
_osc_at = [i for i, a in enumerate(_raw) if a == "--osc"]
OSC = [_raw[i + 1] for i in _osc_at if i + 1 < len(_raw)]
_osc_skip = set(_osc_at) | {i + 1 for i in _osc_at if i + 1 < len(_raw)}
_args  = [a for i, a in enumerate(_raw)
          if not a.startswith("--") and i not in _osc_skip]
_flags = [a for a in _raw if a.startswith("--")]
# --list-audited prints, one per line, "<BD_SZ macro> <instance> <peak ps>" for
# every cell rule A actually audits and that carries a delay today, worst peak
# first -- and nothing else, so it can be read by a script.  verify/teeth.sh
# uses it to pick which delay to delete: it used to hardcode soak_top's
# `umerge`, which meant that pointed at any OTHER design it zeroed a macro no
# source file read, changed nothing, and then reported that the gate had no
# teeth.  The victim has to come from the design under test.
LIST = "--list-audited" in _flags
# --osc <prefix> declares one instance (or its whole subtree, anything whose
# path is the prefix or starts with "<prefix>.") a free-running ring
# oscillator -- an instrument that supplies a clock, like hw/gcd_hw.v's `dhk`,
# not a handshake.  The storage ABORT below exists because a combinational
# cycle with no latch or C-element in it is a real defect everywhere else; an
# oscillator is the one deliberate exception, already routed with nextpnr's
# --ignore-loops for the same reason.  This flag may ONLY be used to name a
# ring that is genuinely free-running end to end -- never to silence a real
# bundling bug by declaring the cycle it lives on an "oscillator", and never
# as a blanket switch: it is scoped per instance and reported per instance, so
# a prefix that excludes nothing says so instead of disappearing quietly.
# --select-pads <path> writes rule D's per-link requirement as JSON, in the
# shape bdc/emit.py's BDC_SELECT_PADS reads: {"ulink_n1__1": 24, ...}, valued in
# bd_delay links priced at THIS route's measured cost.  Additional padding, to
# be added to what the link already carries -- rule D measures the shortfall it
# can see, and it cannot see how long the chain already is.
PADS = None
if "--select-pads" in sys.argv:
    PADS = pathlib.Path(sys.argv[sys.argv.index("--select-pads") + 1])
    _args = [a for a in _args if a != str(PADS)]
EMIT = None
if "--emit" in sys.argv:
    EMIT = pathlib.Path(sys.argv[sys.argv.index("--emit") + 1])
    _args = [a for a in _args if a != str(EMIT)]
# --slack <ps> widens every guardband by that much, for the SEARCH only.  A
# margin is a property of one route, and the same netlist re-routed under
# another seed moves a rule H margin at a stage boundary by 150-200 ps either
# way (bdc/fusion_bench.py's fresh-seed reroutes: -23, -19, +171 on one DACK).
# A length verify/resize.sh keeps because it passed with 0..274 ps to spare on
# the routes it saw is therefore short on a fresh one about as often as not.
# With the slack folded in, a length is kept only if it would still pass had
# every guardband been that much larger; the audit that gates a build
# (check.sh, the fresh-seed reroutes) runs without it and measures the
# physical margin.  Only resize.sh passes it.
SLACK = 0
if "--slack" in sys.argv:
    SLACK = int(sys.argv[sys.argv.index("--slack") + 1])
    _args = [a for a in _args if a != str(SLACK)]
# Default is what flow.sh writes; an explicit path lets the gate be pointed at
# a deliberately under-delayed build to confirm it still has teeth.
SDF = pathlib.Path(_args[0]) if _args else ROOT / "build/pnr/soak.sdf"


def macro(path):
    """An instance path as a Verilog macro name: umem.usetup -> BD_SZ_UMEM_USETUP."""
    return "BD_SZ_" + re.sub(r"[^A-Za-z0-9]", "_", path).upper()


# Filled by rule A: (peak ps, instance path, links) for each cell it audits.
AUDITED = []

# prjxray BRAM_L.sdf, max corner -- the same constants sim/bd_prims_sim.v
# enforces, so the simulation gate and this gate cannot drift apart.
T_SU = {"ADDRARDADDR": 566, "DIADI": 737, "WEA": 532}
# Port B as a WRITE port (2026-11-30, rtl/optin/bd_mem2p.v): prjxray BRAM_L.sdf gives port B the same windows
# (SETUP ADDRBU / DIBDIU / WEBU (posedge CLKBWRCLKU) 0.566 / 0.737 / 0.532 ns), and its setup line is usetup_b.
T_SU_B = {"ADDRBWRADDR": 566, "DIBDI": 737, "WEBWE": 532}
T_CO = 2454
# The HOLD arcs from the same file, e.g.
#   (HOLD ADDRAU (posedge CLKARDCLKU) (-0.566::0.360))
# Rule C reports the bound these are checked against; sim/bd_prims_sim.v has
# the same three numbers, and tb/tb_bdc_mem.v measures the real value.
T_HOLD = {"ADDRARDADDR": 360, "DIADI": 667, "WEA": 197}
# BD_RAM_GUARD_PS=N (opt-in, default 0: unset, every output is what it was;
# research/data/suite/ifloop.md): rule B's setup window is the vendor's PLUS N
# ps.  Rule B had no guard at all beyond T_SU (+ SLACK), unlike rule A's
# residual guard, and the race it checks is two independent long wires: the
# port's request reaches the RAM's clock through the DSETUP line and a slice ->
# BRAM-column wire, and its payload (the one-hot mux LUT's WE / ADDR / DI)
# through another.  Under the draws' within-die scatter (bench_gate.sh: per pip
# 0.126, per region 0.02) that difference has sd ~105-115 ps on if_loop_1 seed
# 1's route 7 (race_mc.py), where rule B said +79 / +101 ps and draws 10101 /
# 10104 wrote X into every word the host filled (WEA 17 / 61 ps short).
RAM_GUARD = int(__import__("os").environ.get("BD_RAM_GUARD_PS", "0") or 0)


def arc_later(s, d, w):
    """An arc read DIRECTLY (not through a walk) onto a must-be-LATER term: the close terms of rules I / K / L (the
    enable arcs latch_enables folds, the latch's own LUT arc), skew.py's --steer-self floor, corner_audit.py's A'j join
    credit and capture arc, rule F's side tap.  The identity here (one SDF: every output as before); the corner
    sign-off (research/tools/signoff_audit.py install_twin) replaces it with the arc at the corner's MIN, as its walks
    take every must-be-later leg (formal A113 Q-S1)."""
    return w


def c_pair(base, s, tail, clk, d, timing):
    """Rule C saw start s with the ack at `tail` trailing the RAM clock `clk` by d ps (ack from the shortest table,
    clock from the longest).  A no-op here; the corner sign-off (signoff_audit.py install_twin) records it for (b): the
    X-relative margin where a node X dominates both pins (formal A114 F1), else a credit for the path the two legs
    share where it is a bridge of both cones (formal A113 Q-S2 (b))."""
    return None

# What one bd_delay link costs, in ps.  MEASURED OFF THIS ROUTE, not assumed.
#
# The old value here was 56, taken from sim/bd_prims_sim.v's `BD_T_RISE -- and
# that macro is `(56 + BD_ROUTE_PS)` with BD_ROUTE_PS defaulting to ZERO.  It is
# the LUT's rise arc in a world with no wires, and nothing on this part costs
# that.  On the gcd route the same SDF this tool is already parsing says a chain
# link is 124 ps of LUT plus 150 ps of interconnect = 274 ps, and hw/ro_top.v
# measured five ring oscillators on silicon at ~396 ps per link over an 18x span
# of ring length.  Pricing a recommendation at 56 ps overstates it by about 7x,
# and acting on that number costs congestion: swept on the board, a global pad
# of 64 and 96 elements BOTH worked worse than 32, because 24 padded channels of
# LUT1 chain crowd the selects that were not the problem.
#
# What licenses reading it out of the SDF rather than measuring it again used to
# be hw/README.md's five-ring study: measured = 0.975 x predicted across an 18x
# span, ~8.5% per-route scatter with no trend in length, and every ring FASTER
# than predicted -- the safe direction for a matched delay.  hw/ro_many_top.v put
# 128 rings on the die (32 at each of 7/15/31/63 links) and two of those three
# claims did not survive the larger sample:
#
#   * NOT every ring is faster.  76 of 128 ran SLOWER than the SDF predicted --
#     the side a matched delay cannot absorb.  "Every ring was faster" was a
#     property of having five samples, not of the fabric.
#   * There IS a length effect, and it lands on exactly the short chains this
#     constant is about: per-length median residual 7:+18.3%, 15:+2.5%,
#     31:-0.3%, 63:+0.8% (7 vs 63, Mann-Whitney p = 5.6e-05).  It is an OFFSET,
#     not a slope -- one fixed +988 ps per loop removes it (p -> 0.39) -- so the
#     per-link cost itself is roughly right and the error is a per-loop constant.
#   * The scatter is much wider than 8.5%: |resid| p90 25.2%, max 34.6%.  8.5%
#     covers the 52nd percentile of the population.  It is a median, not a band.
#     The scatter does not cluster by slot (p = 0.73) or by die region (p = 0.66)
#     -- it is per-route, which is what "nextpnr placed this one badly" looks
#     like, and it is therefore already net of common-mode process/voltage/
#     temperature error, since all 128 were measured on one die in one session
#     (widest per-ring spread across windows: 0.052%).
#
# What that does and does not change here.  This constant only prices rule D's
# RECOMMENDATIONS, and only when a design has no bd_delay chain of its own to
# measure -- which has never happened on a real kernel, so the number below has
# never actually been used.  Rule A's enforced guardband is unrelated: it is
# req_guard, max(0.2 * t_data, 200 ps), and it was never derived from any ring.
# The finding that matters for rule A is that the SDF this tool reads is good to
# about 25% at p90 per route and errs SHORT as often as long, not "good to ten
# percent and errs long".  Whether that transfers one-for-one to a matched delay
# is not settled here: a matched delay is a DIFFERENCE of two SDF paths, and this
# rig measured absolute loop delay.  Do not quote the ring numbers as a bound on
# rule A's margin without measuring the differential directly.
T_DELAY_RISE_FALLBACK = 274

RE_CHAIN_LINK = re.compile(r"(.+)\.chain\.g\\?\[(\d+)\\?\]\.u$")
# The bare link instance inside a placed path, e.g.
#   urig.udut.ulink_n1__1.lat.pair[12].u$LUT6/O6  ->  ulink_n1__1
RE_SEL_LINK = re.compile(r"(?:^|\.)(ulink_[A-Za-z0-9_]+)\.")

# The same question asked STRUCTURALLY instead of by name.  RE_SEL_LINK only
# recognises emit.py's own naming convention (ulink_<ssa>), so a hand-written
# rig -- verify/soak_top.v's `upipe` -- was reported as "no DELAY knob is
# attributable" when it has exactly the same knob, spelled the same way, under
# a different instance name.  What actually identifies the knob is the path the
# launch node sits on: a bd_link's C node is <inst>.ctl.u..., and a bd_pipe's
# is <inst>.one.u... (N==1) or <inst>.many.stage[i].u.ctl.u...
# Everything before that first hop is the instance carrying DELAY.
#
# This is a strictly better test than the name: it CHECKS that the launch is
# inside a link or pipe control rather than assuming it from a prefix.  The
# name form stays first so compiler-generated designs key exactly as before.
RE_SEL_LINK_STRUCT = re.compile(r"^(.*?)\.(?:ctl|one|many)\.")


def measure_delay_element(text):
    """ps per bd_delay link on THIS route: the chain LUT plus the hop to the next.

    Medians, not means: a handful of chain hops route long (the tail runs past
    2.7 ns on the gcd build) and a mean would quietly price every recommendation
    off those outliers.  Returns None when the design has no bd_delay chain to
    measure, which is a real case -- soak has them, a pure control design may
    not -- and the caller must then say it is falling back rather than pretend.
    """
    wire = []
    for m in RE_IC.finditer(text):
        src, dst, val = m.group(1), m.group(2), int(m.group(3))
        sb, db = src.rsplit("/", 1)[0], dst.rsplit("/", 1)[0]
        ms, md = RE_CHAIN_LINK.match(sb), RE_CHAIN_LINK.match(db)
        if ms and md and ms.group(1) == md.group(1):
            wire.append(val)
    lut = []
    for _ct, inst, body in RE_CELL_BLOCK.findall(text):
        if RE_CHAIN_LINK.match(inst):
            lut += [int(a) for a in RE_IOPATH_ARC.findall(body)]
    if not wire or not lut:
        return None
    return int(statistics.median(lut) + statistics.median(wire))


_T_ELEM = {}


def sdf_delay_element(sdf):
    """measure_delay_element of the SDF file sdf, read and scanned once per process for each version of the file.

    corner_audit's processes run the walk and tighten many times on one SDF, and its forks inherit what the parent
    has measured; the scan of a 14 MB SDF costs about 0.3 s.  The key holds the file's size and mtime, so a file
    that is rewritten is measured again."""
    p = pathlib.Path(sdf)
    st = p.stat()
    k = (str(p), st.st_size, st.st_mtime_ns)
    if k not in _T_ELEM:
        _T_ELEM[k] = measure_delay_element(p.read_text())
    return _T_ELEM[k]

RE_INSTANCE = re.compile(r"\(INSTANCE\s+(\S*)\s*\)")
RE_CELLTYPE = re.compile(r'\(CELLTYPE\s+"([^"]*)"\)')
RE_IOPATH   = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):")
RE_IC       = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):")
RE_IOPATH_ARC = re.compile(r"\(IOPATH\s+\S+\s+\S+\s+\((\d+):")
RE_CELL_BLOCK = re.compile(
    r'\(CELL\s*\(CELLTYPE "([^"]*)"\)\s*\(INSTANCE\s+(\S*)\s*\)(.*?)\n\s*\)\n', re.S)
RE_INTERCON = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):")
RE_LINK     = re.compile(r"^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$")


def unescape(s):
    return re.sub(r"\\(.)", r"\1", s)


def pin_split(pin):
    inst, _, port = pin.rpartition("/")
    return inst, port


def chain_side_arcs(edges):
    """Every arc into a chain stage past the first that does not come from
    the stage before it: the input-side tap of a FASTFALL or FASTRISE
    bd_delay, which carries one transition only.  -> {(src, dst): base}"""
    # A stage with NO live arc from the stage before it is a line's entry after a trim
    # (research/tools/auto/trim_lines.py: its INIT passes the side input, so false_arcs() cut the chain input):
    # its side arc carries both transitions, like a first stage's input, and is not a side tap.  Untrimmed, every
    # stage past the first has that arc, and nothing changes.
    # "Live" means the pin the previous stage drives still has its arc to the stage's own output: false_arcs()
    # removes a dead pin's LUT arc, but the routed wire INTO the pin stays in the graph.
    fed = set()
    for src, links in edges.items():
        src_inst = pin_split(src)[0]
        for dst, _ in links:
            match = RE_LINK.match(pin_split(dst)[0])
            if match and not is_output(dst) and int(match.group("i")) >= 1 and src_inst == (
                    f"{match.group('base')}.chain.g[{int(match.group('i')) - 1}].u") and any(
                    is_output(o) and pin_split(o)[0] == pin_split(dst)[0] for o, _ in edges.get(dst, ())):
                fed.add(pin_split(dst)[0])
    side = {}
    for src, links in edges.items():
        src_inst = pin_split(src)[0]
        for dst, _ in links:
            match = RE_LINK.match(pin_split(dst)[0])
            if not match or int(match.group("i")) < 1:
                continue
            if is_output(dst):
                continue
            if pin_split(dst)[0] not in fed:
                continue
            previous = (f"{match.group('base')}.chain.g["
                        f"{int(match.group('i')) - 1}].u")
            if src_inst != previous:
                side[(src, dst)] = match.group("base")
    return side


def is_fastrise_line(base, insts):
    """A Muller link's ack-hold line (`<link>.uack`) is FASTRISE.  In the
    bd_link_dc family (`define BD_LINK_DC, recognised by its `<link>.ctl.ub`)
    the same name is a FASTFALL line (rtl/bd_link.v), so the name alone is
    not enough."""
    if not base.endswith(".uack"):
        return False
    return base[:-len(".uack")] + ".ctl.ub" not in insts


def _insts(edges):
    return {pin_split(p)[0] for p in edges}


def fastfall_side_arcs(edges):
    """Arcs into fast-fall side pins only carry the falling transition.

    A rising request must arrive through the preceding chain stage, so these
    arcs are excluded from shortest-path request arrivals.  The Muller ack-hold
    lines (`.uack`, FASTRISE) are the mirror image and are not in this set.
    """
    insts = _insts(edges)
    return {arc for arc, base in chain_side_arcs(edges).items()
            if not is_fastrise_line(base, insts)}


def fastrise_side_arcs(edges):
    """The FASTRISE taps: they carry the rise, so a falling walk omits them."""
    insts = _insts(edges)
    return {arc for arc, base in chain_side_arcs(edges).items()
            if is_fastrise_line(base, insts)}


# Pin direction, taken from the SDF rather than guessed from the pin's name.
# parse_sdf fills these: every IOPATH names an input on the left and an output
# on the right, which is authoritative for whatever cell types the SDF happens
# to contain.
SDF_OUT_PINS = set()
SDF_IN_PINS = set()
# What the graph does NOT hold (npnr review2 #1; PROGRAM 4.3: a check that cannot evaluate gates): the IOPATH /
# INTERCONNECT lines parse_sdf could not read, per SDF path (their arcs are absent from every walk), and the pins whose
# starts_reaching cone stopped at its pin limit (the start set it returned is partial).  corner_audit.gap_triage makes
# each a gating row.
UNREAD = {}
CUT = set()


def is_output(pin):
    """Is this pin a cell OUTPUT?

    The name-based test this used to be -- port starts with "O" -- is right for
    every cell the library had when it was written (LUTs drive O5/O6, CARRY4
    drives O0..O3) and silently wrong for the first one that does not.  A
    DSP48E1 drives P0..P47, PCOUT and CARRYOUT: not one of them starts with O,
    so every DSP output read as an input, and a walk that has no output to
    leave by stops at the multiply instead of crossing it.  That is how
    verify/tighten.py came to report kernels/ipow's multiplier data peak as
    3705 ps when the DSP's own A->P arc in the same SDF is 5400 ps, and to
    recommend shortening the matched delay to cover it.

    So ask the SDF.  The name test survives only as a fallback for pins that
    appear in no IOPATH at all.
    """
    if pin in SDF_OUT_PINS:
        return True
    if pin in SDF_IN_PINS:
        return False
    return pin_split(pin)[1].startswith("O")


# --------------------------------------------------------------------- parse

# A link C-element built as bd_c2n_split (cells/rtl/bd_ce.v): one fractured LUT6_2, which nextpnr splits into
# <C>$LUT6 (O6 = q, read by every reader) and <C>$LUT5 (O5 = h, the hold loop, read only by the site's own pin, which
# is the same physical pin for both halves).  Every reader of a route below reads the pair as the bd_c2n it replaces:
# ONE instance <C> whose O6 feeds its own input, the loop's delay being h's net.  The O5 half's own arcs (its IOPATHs,
# and the copies of every input net into its pins: the O6 half's pins, at the same delays) are left out.  So the rule
# graph keeps bd_c2n's shape, names and storage census; only the loop's delay is the split's.  h leaves its half up
# to ~30 ps after q leaves the O6 half (the O5 output's IOPATHs are the slower: 150 / 152 against 124 ps on
# xc7z010), so the folded loop arc is h's net PLUS the largest (O5 - O6) IOPATH difference over the pair's shared
# pins, when positive: the loop is never read shorter than it is.  A bd_c2n route has no such names and reads exactly
# as before.
RE_SPLIT_C = re.compile(r"^(?P<c>.*\.ctl\.u\.u)\$LUT(?P<h>[56])$")


def split_c(inst):
    """-> (the instance the rules call it, '5' / '6' for a bd_c2n_split half, else None)."""
    m = RE_SPLIT_C.match(inst)
    return (m.group("c"), m.group("h")) if m else (inst, None)


def split_c_pin(pin):
    """A pin as the rules name it: <C>$LUT6/p -> <C>/p, <C>$LUT5/O5 (h) -> <C>/O6; None for an input pin of the O5
    half (dropped).  Any other pin is returned as it is."""
    inst, port = pin_split(pin)
    base, h = split_c(inst)
    if h is None:
        return pin
    if h == "6":
        return f"{base}/{port}"
    return f"{base}/O6" if port == "O5" else None


def canon_routed_cells(cells):
    """A routed JSON's cells with every bd_c2n_split pair read as the bd_c2n it replaces (split_c_pin above): the O6
    half under the pair's name, its pin that reads h connected to q's net, the O5 half left out.  Any other cell is the
    same object."""
    if not any("$LUT" in n and RE_SPLIT_C.match(n) for n in cells):
        return cells
    out = {}
    for n, c in cells.items():
        base, h = split_c(n)
        if h == "5":
            continue
        if h == "6":
            twin = cells.get(base + "$LUT5", {})
            hb = twin.get("connections", {}).get("O5")
            qb = c.get("connections", {}).get("O6")
            if hb and qb:
                c = dict(c, connections={p: (qb if b == hb else b) for p, b in c.get("connections", {}).items()})
        out[base] = c
    return out


def parse_sdf(path):
    edges = defaultdict(list)
    celltype, inst = {}, None
    ct = None
    n_io = n_ic = 0
    half = None                     # '5' / '6' inside a bd_c2n_split half's CELL block, else None
    io = defaultdict(dict)          # bd_c2n_split: (base, half) -> {input pin: IOPATH delay}
    held = []                       # (base, pin, delay): h's arcs, folded onto <base>/O6 below
    bad = []
    for line in path.read_text().splitlines():
        m = RE_CELLTYPE.search(line)
        if m:
            ct = m.group(1)
            continue
        m = RE_INSTANCE.search(line)
        if m:
            inst, half = split_c(unescape(m.group(1)))
            if half != "5":
                celltype[inst] = ct
            continue
        m = RE_IOPATH.search(line)
        if m and inst is not None:
            a, z, d = unescape(m.group(1)), unescape(m.group(2)), int(m.group(3))
            if half:
                io[(inst, half)][a] = max(d, io[(inst, half)].get(a, 0))
                if half == "5":
                    continue
            edges[f"{inst}/{a}"].append((f"{inst}/{z}", d))
            SDF_IN_PINS.add(f"{inst}/{a}")
            SDF_OUT_PINS.add(f"{inst}/{z}")
            n_io += 1
            continue
        m = RE_INTERCON.search(line)
        if m:
            src, dst, d = unescape(m.group(1)), unescape(m.group(2)), int(m.group(3))
            if "$LUT" in src or "$LUT" in dst:
                h5 = split_c(pin_split(src)[0])[1] == "5"
                src, dst = split_c_pin(src), split_c_pin(dst)
                if src is None or dst is None:
                    continue
                if h5:
                    held.append((pin_split(src)[0], dst, d))
                    continue
            edges[src].append((dst, d))
            n_ic += 1
            continue
        if "(IOPATH" in line or "(INTERCONNECT" in line:     # an arc line no regex above reads: no arc (UNREAD)
            bad.append(line.strip())
    UNREAD[str(path)] = bad
    for base, dst, d in held:
        lag = max([io[(base, "5")][a] - io[(base, "6")][a] for a in io[(base, "5")] if a in io[(base, "6")]] + [0])
        edges[f"{base}/O6"].append((dst, d + lag))
        n_ic += 1
    return edges, celltype, n_io, n_ic


# ------------------------------------------------------------ the loop model
#
# STORAGE AND CYCLES ARE DIFFERENT THINGS, and this pass used to treat them as
# one.  They coincide in verify/soak_top.v and they come apart in every design
# that actually handshakes, which is why the conflation survived so long.
#
#   Storage is a LUT whose output feeds its own input.  On this fabric that is
#   the only way a LUT holds anything -- every C-element, every latch, the
#   arbiter's state node.  It is structural, local, and decidable by looking at
#   one instance.
#
#   A cycle in the netlist graph is the HANDSHAKE.  A four-phase channel is a
#   ring by construction: the request goes forward and the acknowledge comes
#   back.  Rings are the protocol, not memory.
#
# Defining a start point as "any pin on a cycle" over-approximates storage by
# exactly the set of combinational gates that happen to sit on a handshake
# ring.  soak_top.v deliberately never closes one -- it cross-wires acks into
# data bits so no cell duplicates another -- so there the two definitions agree
# and nothing was ever wrong.  In a real pipeline the ring passes through every
# cell, so the over-approximation swallows the matched delay itself: measured
# on the first generated kernel, 51 delay-chain links, 7 request ORs and 5
# acknowledge gates were all being called state.  A chain whose own links are
# start points has its tail in its own start set, and the request then measures
# as arriving at itself in 0 ps -- which is precisely the failure
# bdc/compute.py's emit_proto_top docstring records hitting from the other
# direction.
#
# Cutting at storage rather than at cycles yields a DAG, and that is an
# invariant of the library rather than a hope: every handshake ring must
# contain a rendezvous, because a ring of purely combinational gates IS a
# combinational loop -- the same property bdc/slack.py checks on the handshake
# graph, stated at the netlist level.  So it is asserted below rather than
# assumed, and a leftover cycle is reported by name.

def storage_nodes(edges):
    """Output pins that feed an input of their OWN instance: the real storage.

    This is the census of latches and C-elements, and unlike a cycle census it
    cannot be inflated by the protocol wrapped around them.
    """
    out = set()
    for src, lst in edges.items():
        if not is_output(src):
            continue
        inst = pin_split(src)[0]
        for dst, _ in lst:
            if pin_split(dst)[0] == inst and not is_output(dst):
                out.add(src)
                break
    return out


def state_nodes(edges):
    """Pins that lie on a cycle (iterative Tarjan)."""
    index, low, on_stack, stack = {}, {}, set(), []
    result, counter = set(), [0]

    nodes = set(edges)
    for lst in edges.values():
        nodes.update(d for d, _ in lst)

    for root in nodes:
        if root in index:
            continue
        index[root] = low[root] = counter[0]; counter[0] += 1
        stack.append(root); on_stack.add(root)
        work = [(root, iter(edges.get(root, ())))]
        while work:
            node, it = work[-1]
            advanced = False
            for dst, _ in it:
                if dst not in index:
                    index[dst] = low[dst] = counter[0]; counter[0] += 1
                    stack.append(dst); on_stack.add(dst)
                    work.append((dst, iter(edges.get(dst, ()))))
                    advanced = True
                    break
                if dst in on_stack:
                    low[node] = min(low[node], index[dst])
            if advanced:
                continue
            work.pop()
            if work:
                low[work[-1][0]] = min(low[work[-1][0]], low[node])
            if low[node] == index[node]:
                comp = []
                while True:
                    w = stack.pop(); on_stack.discard(w); comp.append(w)
                    if w == node:
                        break
                if len(comp) > 1:
                    result.update(comp)
                elif any(d == node for d, _ in edges.get(node, ())):
                    result.add(node)
    return result


# -------------------------------------------------------- longest / shortest

_WALK_UNSET = object()
# walk()'s loop compiled (cells/verify/_walkc.c twalk: the same loop over the same rows in the same order, so the same
# table in the same order), set by skew.py when it has built and loaded _walkc; None: the loop below runs.
_WALKC = None


def walk(edges, start, stops, longest, confine=None):
    """Extremal path length from `start` to everything reachable without
    passing through a stop pin.  longest=True for the data side of a setup
    check, False for the signal that has to be late.

    `confine` restricts the traversal to one cell's subtree, or to a tuple of
    instance prefixes, and it is not an optimisation -- it is the definition.
    A matched delay covers combinational
    logic INSIDE ONE CELL.  Let the walk wander out through the rest of the
    design and back in, and t_data becomes an accumulated arrival from half the
    netlist; 0.2*t_data becomes a guardband on somebody else's path; and every
    line in the design reports as a violation.
    """
    # Speed, not semantics (2026-12-05, npnr's rule6t): `inside` is decided once per pin per walk (ins), and a pin
    # is expanded again only if its arrival changed since it was last expanded (done): expanding it at the same
    # value relaxes nothing, so the tables, their order and the pass count are those of the plain loop.
    if _WALKC is not None:
        r = _WALKC.twalk(edges, start, stops, longest, confine)
        if r is not None:
            return r
    prefixes = None if confine is None else ((confine,) if isinstance(confine, str) else confine)
    ins = {}

    def inside(pin):
        r = ins.get(pin)
        if r is None:
            i = pin_split(pin)[0]
            r = ins[pin] = any(i == prefix or i.startswith(prefix + ".")
                               for prefix in prefixes)
        return r

    best = {start: 0}
    done = {}
    frontier, guard = [start], 0
    while frontier:
        guard += 1
        if guard > 100000:
            raise RuntimeError("traversal did not settle -- a combinational "
                               "loop with no state node in it")
        nxt = []
        for pin in frontier:
            t = best[pin]
            if done.get(pin, _WALK_UNSET) == t:
                continue
            done[pin] = t
            for dst, d in edges.get(pin, ()):
                if prefixes is not None and not inside(dst):
                    continue
                v = t + d
                od = best.get(dst, _WALK_UNSET)
                if od is _WALK_UNSET or (v > od if longest else v < od):
                    best[dst] = v
                    if dst not in stops:
                        nxt.append(dst)
        frontier = nxt
    return best


def shortest_to(edges, start, target, limit=200000):
    """Shortest path from `start` to `target` over the WHOLE graph, through
    state nodes and round cycles: a lower bound on how soon anything that
    starts at `start` can cause `target` to move, since every causal chain is
    one path in this graph.  None if `target` is unreachable."""
    best, heap, n = {start: 0}, [(0, start)], 0
    while heap:
        t, pin = heapq.heappop(heap)
        if pin == target:
            return t
        if t > best.get(pin, t):
            continue
        n += 1
        if n > limit:
            return None
        for dst, d in edges.get(pin, ()):
            if dst not in best or t + d < best[dst]:
                best[dst] = t + d
                heapq.heappush(heap, (t + d, dst))
    return None


# ------------------------------------------------ rule F's back walk, by polarity
# shortest_to() does not say which transition it follows.  Rule F's back walk does: it starts at a FALL of the line's
# tail and ends at the next RISE of the line's input, and on the way every one-sided delay-line tap carries one
# transition only (Timing's docstring).  Crossing a Muller link's FASTRISE `.uack` line on its FALL by its rise-only
# side tap credits one hop for a fall that really ripples through every element (helper v341c part 3, if_loop_3 x2 s1:
# ~1.1 ps bought per padded element of ~505 ps).  The argument and what it rests on: research/data/signoff/polf/
# ARGUMENT.md (helper polf, 2026-12-24).
_UNATE = {}


def arc_unateness(sdf=None):
    """{(input pin, output pin): +1 | -1}: the LUT arcs on which the cell's function is UNATE in that input -- +1 when a
    rise of the input can only raise the output (or leave it), -1 when it can only lower it.  Read off the routed
    netlist's INIT the way false_arcs() reads dead pins, through the same X_ORIG_PORT_A<k> record (logical index ->
    physical pin; a physical pin whose record names no single logical port is left out, as there) and the same
    canon_routed_cells() view of a bd_c2n_split pair.  An arc NOT in the map may carry either polarity to either: a
    binate input (a latch's enable, a mux select, an XOR), a pin with no permutation record, a cell with no INIT (FF,
    CARRY4, RAMB18E1, DSP48E1, MUXF7/8), or no routed netlist at all ({}: the walk below is then polarity-blind past the
    first cell).  Memoized per netlist file (path, size, mtime)."""
    sdf = SDF if sdf is None else pathlib.Path(sdf)
    jpath = sdf.with_name(sdf.stem + "_routed.json")
    if not jpath.exists():
        return {}
    st = jpath.stat()
    key = (str(jpath), st.st_size, st.st_mtime_ns)
    if key in _UNATE:
        return _UNATE[key]
    unate = {}
    top = list(json.loads(jpath.read_text())["modules"].values())[0]
    for name, cell in canon_routed_cells(top.get("cells", {})).items():
        init = cell.get("parameters", {}).get("INIT")
        conns = cell.get("connections", {})
        attrs = cell.get("attributes", {})
        outs = [p for p in conns if p.startswith("O")]
        if not init or not outs or set(init) - {"0", "1"}:
            continue
        n = len(init).bit_length() - 1
        if 1 << n != len(init):
            continue
        phys = {}
        for k in range(1, 7):
            orig = attrs.get(f"X_ORIG_PORT_A{k}")
            if orig and orig.startswith("I") and orig[1:].isdigit():
                phys[int(orig[1:])] = f"A{k}"
        bit = lambda a: init[len(init) - 1 - a]
        for k, pin in phys.items():
            if k >= n:
                continue
            up = down = False
            for a in range(len(init)):
                if not a >> k & 1:
                    lo, hi = bit(a), bit(a | 1 << k)
                    up, down = up or lo < hi, down or lo > hi
            if up == down:                    # binate (both), or dead (neither: false_arcs() cut it)
                continue
            for o in outs:
                unate[(f"{name}/{pin}", f"{name}/{o}")] = 1 if up else -1
    _UNATE.clear()
    _UNATE[key] = unate
    return unate


class WalkLimit(Exception):
    """shortest_to_pol() passed its expansion limit: the target may still be reachable, so this is never "no path"."""


def shortest_to_pol(edges, back, start, start_rise, target, target_rise, unate, limit=400000, sides=None):
    """shortest_to() with each pin's transition tracked: the shortest walk from a `start_rise` transition at `start` to a
    `target_rise` transition at `target`, through state nodes and round cycles.  None if not reached after an
    EXHAUSTIVE search; WalkLimit past `limit` expansions (two states a pin, so twice shortest_to's).
      * along a wire the polarity is kept; through a cell arc it follows arc_unateness() (+1 kept, -1 flipped) and any
        arc not in that map yields BOTH polarities (the walk takes the min over both there);
      * a FASTFALL side tap carries the fall only, a FASTRISE tap the rise only (fastfall_side_arcs /
        fastrise_side_arcs, the arcs Timing's early / early_fall tables drop): the other transition comes down the
        chain;
      * EVERY hop through a cell (an input pin to an output of the same instance) is charged elem_arc: the smallest of
        that output's live input arcs, not the arc of the input it entered by.  On a delay element crossed on its
        chain-forced transition, the element moves on its LAST input, whichever that was.  On any other cell, the
        GLS's tie rule: when two inputs of one cell change in the same picosecond, iverilog's specify paths take the
        SMALLER delay, even from the input whose move did not cause the output's (formal A124 condition 2,
        `iopath_hop_min`; formal/tools-A/polf/tie.v).  It costs nothing where a cell's input arcs are equal (every O6
        on the if_loop_3 r1 route); LUT O5 halves differ by up to 38 ps there, CARRY4 outputs by more.
    Every arc is read through arc_later(): the walk is a must-be-LATER term (rule F's t_back), so the corner sign-off
    (signoff_audit.install_twin) reads it at the corner's MIN, as it does shortest_to.  `sides`: (fastfall_side_arcs,
    fastrise_side_arcs) of `edges` when the caller has them (speed only)."""
    fall_only, rise_only = sides or (fastfall_side_arcs(edges), fastrise_side_arcs(edges))
    emin = {}

    def elem_arc(inst, out):
        r = emin.get(out)
        if r is None:
            r = emin[out] = min(arc_later(p, out, w) for p in back.get(out, ()) if pin_split(p)[0] == inst
                                for x, w in edges.get(p, ()) if x == out)
        return r

    best, heap, n = {(start, start_rise): 0}, [(0, start, start_rise)], 0
    while heap:
        t, pin, r = heapq.heappop(heap)
        if pin == target and r == target_rise:
            return t
        if t > best.get((pin, r), t):
            continue
        n += 1
        if n > limit:
            raise WalkLimit(f"{limit} expansions")
        inst = pin_split(pin)[0]
        skip = fall_only if r else rise_only
        cell_in = not is_output(pin)
        for dst, d in edges.get(pin, ()):
            if (pin, dst) in skip:
                continue
            through = cell_in and is_output(dst) and pin_split(dst)[0] == inst
            if through:                                                         # through the cell
                u = unate.get((pin, dst))
                outs = (r,) if u == 1 else (not r,) if u == -1 else (r, not r)
            else:                                                               # along a wire
                outs = (r,)
            v = t + (elem_arc(inst, dst) if through else arc_later(pin, dst, d))
            for r2 in outs:
                k = (dst, r2)
                if k not in best or v < best[k]:
                    best[k] = v
                    heapq.heappush(heap, (v, dst, r2))
    return None


RE_PAYLOAD = re.compile(r"/(ADDRARDADDR|DIADI|WEA)\d*$")      # a RAMB18E1's port-A payload: address, write data, we


def hold_delta(edges, ack, ram, limit=200000):
    """formal A115 Q3 (rule C's hold bound): how soon after the acknowledge RISES can `ram`'s payload change.  The
    emitted ports (bdc/mem.py emit_port) select the payload with an AND-OR mux on the slot request (plain port) or the
    arbiter's grant, and the station drops its request at done, right after the ack rises -- so the payload can change
    one path after the ack's rise.  -> (delta, pin): the shortest path from `ack` over EVERY arc of `edges` (no storage
    stops: tighten.walk would stop at the station's udone) to any ADDRARDADDR / DIADI / WEA pin of `ram`; a RAM clock
    pin is not walked through (the next access's edge, not this one's payload).  (None, None) if no pin is reached.
    The corner sign-off (signoff_audit.py install_twin) runs it on the corner's MIN arcs.  main hands it the RAW arcs
    (formal A116): parse_sdf's graph before prune_dead.  The pruned graph (every other rule's) assumes a LUT does not
    glitch when only a pin its function ignores changes; a glitch at the payload mux select is what would corrupt the
    sampled payload, so delta does not lean on it.  On gather_s4 the raw path enters the station's udone LUT6_2 site on
    a pin the LUT5 half ignores (udone$LUT5 A3 -> O5): 154-158 ps (FAST_MIN) shorter than the pruned graph's."""
    best, heap, n = {ack: 0}, [(0, ack)], 0
    while heap:
        t, pin = heapq.heappop(heap)
        if t > best.get(pin, t):
            continue
        if pin.startswith(ram + "/") and RE_PAYLOAD.search(pin):
            return t, pin
        n += 1
        if n > limit:
            return None, None
        if pin.endswith("/CLKARDCLK"):
            continue
        for dst, d in edges.get(pin, ()):
            if dst not in best or t + d < best[dst]:
                best[dst] = t + d
                heapq.heappush(heap, (t + d, dst))
    return None, None


def link_pins(edges, back):
    """Every delay-line element's (RE_LINK instance's) input pins and output pin, over the pins of `edges` and
    `back`: (inputs_of {inst: [pin, ...]}, output_of {inst: pin}).  A function of the pins alone, so corner_audit's
    CA_FAST memoizes it with the graph's topology."""
    inputs_of, output_of = defaultdict(list), {}
    for p in set(edges) | set(back):
        inst = pin_split(p)[0]
        if not RE_LINK.match(inst):
            continue
        if is_output(p):
            output_of[inst] = p
        else:
            inputs_of[inst].append(p)
    return inputs_of, output_of


NO_PATH_BACK = "no path back to its input (exhaustive)"


def audit_fastfall(edges, back, chains, timing, unate=None):
    """Rule F (see main): -> [(base, links, t_flush, t_reuse, guard, margin)],
    margin None (and t_flush a reason) when a line could not be traced.
    t_back is shortest_to_pol() from the tail's FALL to the input's next RISE; `unate` its arc polarities (None: read
    from the routed netlist beside SDF, arc_unateness())."""
    return audit_oneside(edges, back, chains, timing, unate, False)


def audit_fastrise(edges, back, chains, timing, unate=None):
    """Rule F' (see main): rule F with the polarities swapped, on every FASTRISE line (a Muller link's `.uack`
    ack-hold line, OR elements whose side taps carry the rise only).  Premise P3 of rule F's polarity walk: such a line
    is FILLED -- every element high -- before its input can fall again; where it is not, an element whose chain input
    is still low passes the fall in one hop and the walk's charge for crossing the line on its fall overstates t_back
    (formal A124 condition 1: `or_fall_needs_P3`; F and F' carry each other, `first_violation`).
    -> [(base, links, t_fill, t_reuse, guard, margin)] as audit_fastfall: t_fill every element's latest rise (an OR
    rises on its EARLIER input) and the ripple-in-flight term, t_reuse = the tail's earliest rise by its tap
    (timing.early) + shortest_to_pol() from the tail's RISE to the input's next FALL.  margin None and t_fill a reason
    where the line could not be timed; t_fill == NO_PATH_BACK only where an exhaustive search finds no path at all,
    polarity-blind, from the tail to the input (no rule F walk can then cross the line: formal A124
    `no_path_back_uncrossed`); every other None is a gap."""
    return audit_oneside(edges, back, chains, timing, unate, True)


def audit_oneside(edges, back, chains, timing, unate, rise):
    """Rules F (rise False: FASTFALL lines, flushed before the input RISES again) and F' (rise True: FASTRISE lines,
    filled before the input FALLS again): one code, the polarities swapped (research/data/signoff/polf/ARGUMENT.md
    4(e), formal A124)."""
    if unate is None:
        unate = arc_unateness()
    ffside, frside = fastfall_side_arcs(edges), fastrise_side_arcs(edges)
    sides = (ffside, frside)
    side_by_base = defaultdict(list)
    for (src, dst) in (frside if rise else ffside):
        m = RE_LINK.match(pin_split(dst)[0])
        side_by_base[m.group("base")].append((src, dst))
    arc_of = lambda a, b: max((d for x, d in edges.get(a, ()) if x == b),
                              default=None)
    inputs_of, output_of = link_pins(edges, back)
    rows = []
    for base in sorted(side_by_base):
        links = chains.get(base, [])
        head, tail = chain_endpoints(edges, back, links)
        srcs = {src for src, _ in side_by_base[base]}
        if len(srcs) != 1 or head is None or tail is None:
            rows.append((base, len(links), f"side taps from {len(srcs)} nets",
                         None, None, None))
            continue
        src = next(iter(srcs))
        late = timing.late(src)
        fall = prev = None
        t_flush = 0
        for i, inst in enumerate(links):
            ins = inputs_of.get(inst, ())
            out = output_of.get(inst)
            if out is None or not ins:
                fall = None
                break
            cand, ripple_in, tap_in = [], [], []
            for ip in ins:
                arc = arc_of(ip, out)
                if arc is None:
                    continue
                for sp in back.get(ip, ()):
                    if i > 0 and sp == prev:            # the ripple
                        ripple_in.append(fall + (arc_of(sp, ip) or 0))
                        cand.append(ripple_in[-1] + arc)
                    elif sp == src:                     # the side tap
                        d_tap = arc_of(sp, ip) or 0
                        # subtracted below as the FASTEST tap: must be LATER, read at the corner's MIN (A113)
                        tap_in.append(arc_later(sp, ip, d_tap))
                        # but as a fall candidate it is an upper bound (fall = min(cand), t_flush must not be early):
                        # the tap at its LATE arc, as the ripple and head candidates are (npnr 12-23 17:15, M5c)
                        cand.append(d_tap + arc)
                    elif i == 0 and ip in late:         # the head's input
                        cand.append(late[ip] + arc)
            if not cand:
                fall = None
                break
            # A value still in flight on the ripple wire: until the fall has
            # reached this stage's ripple input, a re-rise arriving at its side
            # tap passes straight through and the rise skips the links before
            # it.  So the input may rise again only once the ripple input is
            # low by the time the tap sees the rise: input fall + (ripple
            # arrival - tap delay), latest ripple against the fastest tap.
            # (F': the same with rise and fall swapped.)
            if ripple_in and tap_in:
                t_flush = max(t_flush, max(ripple_in) - min(tap_in))
            # an AND falls on its EARLIER input (F': an OR rises on its earlier input); the head (LUT1) has one
            fall, prev = min(cand), out
            t_flush = max(t_flush, fall)
        t_exit = (timing.early if rise else timing.early_fall)(src).get(tail)
        if fall is None or t_exit is None:
            rows.append((base, len(links), "chain not traceable in the SDF",
                         None, None, None))
            continue
        try:
            t_back = shortest_to_pol(edges, back, tail, rise, src, not rise, unate, sides=sides)
        except WalkLimit as e:
            if not rise:                                # rule F: a gap, as before
                t_back = None
            else:
                rows.append((base, len(links), f"the walk back from the tail passed its limit ({e})",
                             None, None, None))
                continue
        if t_back is None:
            if rise and src not in reaches(edges, tail, ()):
                rows.append((base, len(links), NO_PATH_BACK, None, None, None))
            else:
                rows.append((base, len(links), "no path from the tail back to "
                             "its input", None, None, None))
            continue
        t_reuse = t_exit + t_back
        guard = req_guard(None, t_flush)
        rows.append((base, len(links), t_flush, t_reuse, guard,
                     t_reuse - t_flush - guard))
    return rows


def reaches(edges, start, stops):
    """Every pin reachable from `start` without passing through a stop."""
    seen, work = {start}, [start]
    while work:
        p = work.pop()
        for d, _ in edges.get(p, ()):
            if d not in seen:
                seen.add(d)
                if d not in stops:
                    work.append(d)
    return seen


# BD_PEERS_CELL (default 1; =0 is the old test, for comparison only): what
# rule A calls DOWNSTREAM of a request -- the outputs it drops from the cell's
# peers -- is what the request's tail reaches without crossing storage AND
# WITHOUT LEAVING THE CELL.  The old test followed the tail anywhere, and a
# path that leaves the cell comes back in only through the cell's own inputs,
# i.e. through the consumer's response to the request: its acknowledge.  When
# that consumer acknowledges COMBINATIONALLY (the bench, cells/hw/gen_bench.py:
# o_ack_pl = (bench_busy ? bench_o_ack : ctrl_o_ack) & o_req_pl) and the cell
# feeds its own z_ack into its datapath (the divider's enable chain,
# hold = join | z_ack, bdc/compute.py div_datapath), the old test called the
# whole datapath "downstream of the request" and dropped it: on test_divui
# (`var1 / 1083`, the divider driving the kernel's output) rule A kept 117 of
# its 2510 outputs -- the stage subtracts' first carry bit, ~1-3 ns -- and the
# automatic flow cut the divider's line from 159 links to 5 against a ~100 ns
# datapath (farm suite10b tasks 9 / 10: every draw wrong).  The z_ack path
# cannot make any of those outputs move in the request's phase (hold is
# already up from the join); a "second line hanging off this one", which is
# what the exclusion is for, hangs off it inside the cell.  STORAGE the
# request reaches is still downstream wherever the path went: the C-elements
# on a bd_mux / bd_merge's acknowledge (uxa = C(j0, z_ack)) cannot fire before
# the acknowledge rises, and they were the only other outputs the confinement
# would have added (census over 55 routes of 25 kernels: one site in most loop
# kernels, 2-4 C-elements; with them kept downstream, test_divui's divider is
# the only site whose peers change).  Subagent divsize, 2026-11-19;
# cells/verify/test_peers_cell.py.
PEERS_CELL = __import__("os").environ.get("BD_PEERS_CELL", "1") != "0"


def downstream_of(edges, stops, parent, tail):
    """The pins rule A drops from `parent`'s peers as downstream of its
    request `tail`: reachable from the tail without crossing storage and
    (BD_PEERS_CELL, the default) without leaving the cell, plus every storage
    node the tail reaches by any path."""
    full = reaches(edges, tail, stops)
    if not PEERS_CELL:
        return full
    pfx = parent + "."
    seen, work = {tail}, [tail]
    while work:
        p = work.pop()
        for d, _ in edges.get(p, ()):
            if d not in seen:
                i = pin_split(d)[0]
                if i != parent and not i.startswith(pfx):
                    continue
                seen.add(d)
                if d not in stops:
                    work.append(d)
    return seen | {p for p in full if p in stops}


def site_peers(edges, stops, parent, head, tail, links):
    """Rule A's peers at one request site: every other output the parent
    cell produces -- minus the ones that are not peers at all: anything
    upstream of the chain (the OR that feeds it is not a datapath the chain
    must cover) and anything downstream of it inside the cell (a second line
    hanging off this one is not a race against it either; downstream_of()).
    -> sorted list.  (A function of the graph's topology alone, so
    research/tools/ca_fast.py can reuse it.)"""
    downstream = downstream_of(edges, stops, parent, tail)
    upstream   = {p for p in edges
                  if is_output(p) and head in reaches(edges, p, stops)}
    # The line's own links are not peers of their own output.
    own = set(links)
    return sorted({p for p in edges
                   if is_output(p)
                   and pin_split(p)[0].startswith(parent + ".")
                   and pin_split(p)[0] not in own
                   and p not in downstream
                   and p not in upstream})


def cell_boundary(edges, back, stops, parent):
    """The start points for a cell's OWN datapath: the nets that enter it from
    outside, plus any state node it contains.

    This is the part that has to be right.  A matched delay covers
    combinational logic inside one cell, so the guardband is a fraction of THAT
    path -- not of an arrival time accumulated through half the design before
    the cell was even reached.  Measuring from a distant state node inflates
    t_data, inflates 0.2*t_data with it, and turns every line in the design
    into a violation.
    """
    prefixes = (parent,) if isinstance(parent, str) else parent
    inside = {p for p in set(edges) | {d for l in edges.values() for d, _ in l}
              if any(pin_split(p)[0] == prefix or
                     pin_split(p)[0].startswith(prefix + ".")
                     for prefix in prefixes)}
    starts = set()
    for p in inside:
        for s in back.get(p, ()):
            if s not in inside:
                starts.add(s)
        if p in stops:
            starts.add(p)
    return starts


# The packer's tie-off drivers.  A net held at 0 or 1 for the life of the
# design never transitions, so it cannot be the start of a timing path -- yet
# it fans out to nearly every cell, which makes it the one "common source" that
# any two pins in the design are guaranteed to share.  Left in, it turns every
# setup check into a measurement between two arrivals that never happen.
CONST_DRV = ("$PACKER_GND_DRV", "$PACKER_VCC_DRV")


def is_const(pin):
    return pin_split(pin)[0] in CONST_DRV


def starts_reaching(back, pin, stops, limit=20000):
    seen, out, work = {pin}, set(), [pin]
    while work and len(seen) < limit:
        p = work.pop()
        srcs = back.get(p, ())
        if not srcs:
            out.add(p)
            continue
        for s in srcs:
            if is_const(s):
                continue
            if s in stops:
                out.add(s)
            elif s not in seen:
                seen.add(s); work.append(s)
    if work:                # stopped at `limit` with pins left to visit: the start set is partial (CUT)
        CUT.add(pin)
    return {p for p in out if not is_const(p)}


class Timing:
    """Arrival tables keyed by (start, confinement).

    A one-sided bd_delay tap propagates one transition only: the FASTFALL
    side of a request line carries the fall, the FASTRISE side of an ack-hold
    line carries the rise.  A shortest walk has to say which edge it is
    following -- early() is the rising request, early_fall() the falling
    acknowledge, early_any() a signal of either polarity (data) -- while the
    longest walk keeps the full graph, since more arcs can only make it later.
    """

    def __init__(self, edges, stops):
        self.edges, self.stops = edges, stops
        ff, fr = fastfall_side_arcs(edges), fastrise_side_arcs(edges)
        without = lambda side: {
            src: [(dst, delay) for dst, delay in links
                  if (src, dst) not in side]
            for src, links in edges.items()}
        self.early_edges, self.fall_edges = without(ff), without(fr)
        self._late, self._early, self._fall, self._any = {}, {}, {}, {}

    def late(self, s, confine=None):        # longest path: the data side
        k = (s, confine)
        if k not in self._late:
            self._late[k] = walk(self.edges, s, self.stops, True, confine)
        return self._late[k]

    def early(self, s, confine=None):       # shortest path: the request side
        k = (s, confine)
        if k not in self._early:
            self._early[k] = walk(self.early_edges, s, self.stops, False,
                                  confine)
        return self._early[k]

    def early_fall(self, s, confine=None):  # shortest path of a falling edge
        k = (s, confine)
        if k not in self._fall:
            self._fall[k] = walk(self.fall_edges, s, self.stops, False,
                                 confine)
        return self._fall[k]

    def early_any(self, s, confine=None):   # shortest path, either polarity
        k = (s, confine)
        if k not in self._any:
            self._any[k] = walk(self.edges, s, self.stops, False, confine)
        return self._any[k]


def check(timing, srcs, late_pins, early_pin, guard_of, confine=None):
    """Worst-case setup margin at `early_pin` against `late_pins`, over every
    start point that reaches both.  Returns (margin, guard, t_early, t_late,
    which_pin, which_start) or None if no common source pairs them."""
    worst = None
    for s in srcs:
        e_tab, l_tab = timing.early(s, confine), timing.late(s, confine)
        if early_pin not in e_tab:
            continue
        t_e = e_tab[early_pin]
        for p in late_pins:
            if p not in l_tab:
                continue
            t_l = l_tab[p]
            g = guard_of(p, t_l)
            margin = t_e - t_l - g
            if worst is None or margin < worst[0]:
                worst = (margin, g, t_e, t_l, p, s)
    return worst


def check_bundled(timing, srcs, late_pins, early_pin, guard_of, confine=None):
    """The same setup margin, for a cell whose request and data enter on
    DIFFERENT nets.  Returns (margin, guard, t_early, t_late, which_pin,
    early_start, late_start) or None.

    check() above pairs the two sides by requiring one start point that reaches
    both.  That is exact, and it is what every hand-written cell in rtl/ admits,
    because in all of them the request and the datapath fan out from the same
    net inside the cell.  A generated compute unit does not: its request arrives
    on a_req and its operands on a_data, so no single start pairs them and
    check() correctly reports that it cannot measure anything.  Under four-phase
    bundled data those wires are not independent -- they are two halves of one
    channel, and the upstream cell's OWN rule A is the guarantee that they are
    launched by one event.  That is precisely the property a common start point
    was standing in for, and the reason this pairing is legitimate rather than a
    relaxation.

    Pairing them without a shared start means assuming every boundary net can
    transition at t=0 together, and then taking the worst combination: the
    EARLIEST the request can leave (min over starts) against the LATEST the
    datapath can settle (max over starts).  Three things follow, and they are
    the whole argument for why this is safe to add:

      It can only ever be more pessimistic than check().  For any single start s
      the margin here is <= the margin check() computes from s, since the min
      and the max are taken over a set containing s.  So no cell that passes
      today can start failing because of a looser rule -- only because a real
      path was being skipped.

      Treating an incoming request as launching at t=0 UNDERSTATES it.  Rule A
      on the upstream cell says its request trails its data; ignoring that head
      start shortens the request side, which shrinks the margin.  Conservative.

      A state node inside the cell is in `srcs` too, and it cannot fire until
      the incoming request has already arrived.  Calling it t=0 on the data side
      overstates how late the data is.  Conservative again.

    So this can report a violation that is not real -- a pessimistic pairing --
    and it cannot hide one.  For a gate that is the correct direction to be
    wrong in, but it does mean a failure here is a reason to look, not proof.
    """
    t_e, e_src = None, None
    for s in srcs:
        tab = timing.early(s, confine)
        if early_pin in tab and (t_e is None or tab[early_pin] < t_e):
            t_e, e_src = tab[early_pin], s
    if t_e is None:
        return None

    worst = None
    for s in srcs:
        tab = timing.late(s, confine)
        for p in late_pins:
            if p not in tab:
                continue
            t_l = tab[p]
            g = guard_of(p, t_l)
            margin = t_e - t_l - g
            if worst is None or margin < worst[0]:
                worst = (margin, g, t_e, t_l, p, e_src, s)
    return worst


# ------------------------------------------------------------------ chains

def find_chains(edges):
    """{line base: its elements in stage order}, the bases in NAME order (str order = byte order for these names): the
    pins are a set, so the dict's order would otherwise be the set's hash order (PYTHONHASHSEED), and the order of the
    lines is read where two of them tie (the greedy shrink's equal-D lines; the first line under a parent).  Name order
    is the C++ round's (npnr FOR-RESEARCH 12-24 11:15 / 13:22: std::sort on the base names)."""
    links = defaultdict(dict)
    pins = set(edges)
    for lst in edges.values():
        pins.update(d for d, _ in lst)
    for pin in pins:
        inst, _ = pin_split(pin)
        m = RE_LINK.match(inst)
        if m:
            links[m.group("base")][int(m.group("i"))] = inst
    return {b: [links[b][i] for i in sorted(links[b])] for b in sorted(links)}


def chain_endpoints(edges, back, links):
    head = next((p for p in back if pin_split(p)[0] == links[0]
                 and not is_output(p)), None)
    tail = next((p for p in edges if pin_split(p)[0] == links[-1]
                 and is_output(p)), None)
    return head, tail


def request_sites(edges, back, chains):
    """Every OR-anchored cell whose outgoing request this rule applies to.

    Finding these by looking for delay chains was the obvious thing and it was
    wrong: bd_delay #(.N(0)) is a bare wire, so a cell with no delay at all --
    the one case that most needs auditing -- left nothing in the netlist to
    find and was silently skipped.  The anchor is instead the request OR that
    generated compute cells have, `<cell>.uor`.  The request output is the
    chain tail if there is a chain, and the OR's own output if there is not.
    A bd_link controller is not a `.uor` anchor and is not found here.

    -> [(parent, head, tail, links)]
    """
    sites = []
    insts = {pin_split(p)[0] for p in edges}
    insts |= {pin_split(d)[0] for l in edges.values() for d, _ in l}
    for inst in sorted(insts):
        if not inst.endswith(".uor"):
            continue
        parent = inst[: -len(".uor")]
        or_out = next((p for p in edges
                       if pin_split(p)[0] == inst and is_output(p)), None)
        if or_out is None:
            continue
        base = next((b for b in chains if b.rpartition(".")[0] == parent), None)
        if base:
            head, tail = chain_endpoints(edges, back, chains[base])
            if head and tail:
                sites.append((parent, head, tail, chains[base]))
                continue
        # No chain: the request leaves the cell straight off the OR.
        head = next((p for p in back if pin_split(p)[0] == inst
                     and not is_output(p)), None)
        sites.append((parent, head or or_out, or_out, []))
    return sites


# A bd_link is <link>.ctl.u.u plus <link>.lat.{pair[k],odd}.u; a bd_pipe is
# one of those under <pipe>.one.u or <pipe>.many.stage[i].u, and the stage
# is the link rule A folds in.
RE_UPSTREAM_BD_LINK = re.compile(
    r"^(.*?)\.(?:ctl\.(?:u\.u|ub|ua|uld|ult)|lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56])$")

# bd_link_dc (rtl/bd_link.v, `define BD_LINK_DC): the controller is four LUT6s
# under <link>.ctl -- ub (b, the capture node and outgoing request), ua (a,
# the acknowledge), uld (ld) and ult (lt, the latch enable, combinational in
# b, a and ack_out).  Everything that names "the controller" of a link below
# names b: it is the state node whose RISE closes the latch, so it stands
# where the Muller controller's C node stands in every rule, with the enable
# arc measured through ult.
RE_DC_B = re.compile(r"^(.*?)\.ctl\.ub$")
# What acknowledges a bd_link_dc: the next link's uack chain, or its `a`
# when that chain is empty.
RE_DC_ACK = re.compile(r"\.uack\.chain\.g\[\d+\]\.u$|\.ctl\.ua$")


def dc_link_of(node):
    """The bd_link_dc a state node is the capture node of, or None."""
    m = RE_DC_B.match(pin_split(node)[0])
    return m.group(1) if m else None


def dc_node(edges, link, name):
    """The output pin of <link>.ctl.<name>, or None."""
    inst = f"{link}.ctl.{name}"
    return next((p for p in edges if pin_split(p)[0] == inst and is_output(p)),
                None)


def dc_ack_exit(timing, link, tail, confine=None):
    """b's rise to the tail of the link's uack chain: through a, a state node
    the walk stops at, so two legs."""
    b = dc_node(timing.edges, link, "ub")
    a = dc_node(timing.edges, link, "ua")
    if b is None or a is None:
        return 0
    t_a = timing.early(b, confine).get(a)
    t_t = timing.early(a, confine).get(tail)
    if t_a is None or t_t is None:
        return 0
    return t_a + t_t
RE_LATCH_STOP = re.compile(
    r"^(?:.*\.)?lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56]$")


def upstream_bd_links(srcs):
    """Link prefixes represented by latch or controller boundary pins."""
    links = set()
    for pin in srcs:
        match = RE_UPSTREAM_BD_LINK.match(pin_split(pin)[0])
        if match:
            links.add(match.group(1))
    return tuple(sorted(links))


def upstream_data_lag(timing, back, confine, links, srcs):
    """Longest controller-to-final-latch path in folded upstream links."""
    lag = 0
    by_inst = None              # timing.edges' pins by instance, in its order (made once per call, when needed)
    for link in links:
        latch_pins = []
        for pin in srcs:
            inst, _ = pin_split(pin)
            if (inst.startswith(link + ".") and
                    RE_LATCH_STOP.match(inst.rsplit(link + ".", 1)[-1])):
                latch_pins.append(pin)
        for latch_pin in latch_pins:
            latch_inst, _ = pin_split(latch_pin)
            if by_inst is None:
                by_inst = {}
                for pin in timing.edges:
                    by_inst.setdefault(pin_split(pin)[0], []).append(pin)
            input_pins = [
                pin for pin in by_inst.get(latch_inst, ())
                if not is_output(pin)
            ]
            controllers = {
                source for pin in input_pins
                for source in back.get(pin, ())
                if source in timing.stops
                and pin_split(source)[0].startswith(link + ".")
                and ".lat." not in pin_split(source)[0]
            }
            # A decoupled link's enable is lt, combinational; the launch the
            # data is measured from is b (through ult -- see latch_enables).
            for pin in input_pins:
                for source in back.get(pin, ()):
                    if pin_split(source)[0].endswith(".ctl.ult"):
                        b = dc_node(timing.edges,
                                    pin_split(source)[0][:-len(".ctl.ult")],
                                    "ub")
                        if b is not None:
                            controllers.add(b)
            if not controllers:
                print(f"  WARNING: no upstream controller found for "
                      f"{latch_pin}")
                continue
            found = False
            for ctl in controllers:
                arrival = timing.late(ctl, confine).get(latch_pin)
                if arrival is not None:
                    lag = max(lag, arrival)
                    found = True
            if not found:
                print(f"  WARNING: no controller path reaches {latch_pin}")
    return lag


# ------------------------------------------------------------ H: the hold rule

# Every bd_latch instance the flow emits: a link's `lat` (rtl/bd_link.v) and a memory load's capture `ucap`
# (bdc/mem.py CAPTURE).  `ucap` was missing until 2026-11-19: each capture LUT (a storage node, its own feedback)
# was then read as a CONTROLLER whose "enables" were the consumer link latch's DATA pins, and rule H reported
# 100-625 ps hold "violations" between unrelated paths on every capture station (37 071 'unfixable' rows on the
# farm's memory routes; the only short rows on 23 of 49 shipped routes).  With it, the capture has no rule H row:
# its enable comes through ucapen from `done`, not from a storage node.  Its real hold race (the RAM's DOADO moves
# only on the port's next rising clock edge) is measured by research/tools/caphold.py (>= 17.6 ns on
# test_bool_array s1 it 6).  No design without a capture station changes (only bdc/mem.py emits `ucap`).
RE_BD_LATCH = re.compile(r"\.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$")
# The bd_delay a link's ack-fall hold lives on, and the DACK knob it is sized
# by: every stage of a bd_pipe has its own line but the pipe has one knob.
RE_ACK_CHAIN = re.compile(r"^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$")


RE_PIPE_STAGE = re.compile(r"^(.*)\.many\.stage\[(\d+)\]\.u$")


def ack_knob(base, ctl_inst):
    """The DACK knob that sizes a controller's ack-fall hold.  Named by the
    uack chain when there is one; DACK=0 leaves no chain in the netlist, and
    then the controller's own path names it (<link>.ctl.u.u -> <link>.uack),
    a pipe stage's line rolling up into the pipe's one knob either way."""
    if base:
        return RE_ACK_CHAIN.match(base).group(1) + ".uack"
    for suffix in (".ctl.u.u", ".ctl.ub"):
        if ctl_inst.endswith(suffix):
            link = ctl_inst[:-len(suffix)]
            return RE_ACK_CHAIN.match(link + ".uack").group(1) + ".uack"
    return None


def stage_delay_knob(up, ctl):
    """The request line between two link controllers and the knob that sizes
    it: (knob, chain base), or None when `up` is not a bd_link/bd_pipe stage.
    Inside a pipe every internal boundary shares the pipe's SDELAY; the last
    stage's line is the pipe's own DELAY, like a bare link's."""
    def link_of(node):
        inst = pin_split(node)[0]
        for suffix in (".ctl.u.u", ".ctl.ub"):
            if inst.endswith(suffix):
                return inst[:-len(suffix)]
        return None

    link = link_of(up)
    if link is None:
        return None
    base = link + ".rdly"
    ms = RE_PIPE_STAGE.match(link)
    mc = RE_PIPE_STAGE.match(link_of(ctl) or "")
    if ms and mc and ms.group(1) == mc.group(1) \
            and int(mc.group(2)) == int(ms.group(2)) + 1:
        return (ms.group(1) + ".sdelay", base)
    if ms:
        return (ms.group(1), base)
    m1 = re.match(r"^(.*)\.one\.u$", link)
    return (m1.group(1) if m1 else link, base)


def latch_enables(edges, ctl, later=False):
    """bd_latch input pins the state node drives directly, with the routed
    arc to each.  A controller is any state node that is not itself a latch
    and has some.  A bd_link_dc's b drives its latches through its own ult
    (one LUT6, no storage), and that path is folded in as b's enable arc;
    a and ack_out also feed ult but are not controllers of this latch.
    later=True: the arcs are a must-be-LATER term (a close), each read
    through arc_later (A113 Q-S1)."""
    inst = pin_split(ctl)[0]
    if RE_BD_LATCH.search(inst):
        return []
    al = arc_later if later else (lambda s_, d_, w_: w_)
    out = [(dst, al(ctl, dst, d)) for dst, d in edges.get(ctl, ())
           if not is_output(dst) and RE_BD_LATCH.search(pin_split(dst)[0])]
    link = dc_link_of(ctl)
    if link is not None:
        ult = link + ".ctl.ult"
        for lt_in, d1 in edges.get(ctl, ()):
            if pin_split(lt_in)[0] != ult or is_output(lt_in):
                continue
            for lt_out, d2 in edges.get(lt_in, ()):
                for dst, d3 in edges.get(lt_out, ()):
                    if not is_output(dst) and \
                            RE_BD_LATCH.search(pin_split(dst)[0]):
                        out.append((dst, al(ctl, lt_in, d1) + al(lt_in, lt_out, d2) + al(lt_out, dst, d3)))
    return out


def latch_data_pins(back, insts, en_pins):
    """The latches' inputs that are neither the enable nor their own feedback."""
    pins = set()
    for pin, drivers in back.items():
        inst = pin_split(pin)[0]
        if inst not in insts or is_output(pin) or pin in en_pins:
            continue
        if all(is_const(s) or pin_split(s)[0] == inst for s in drivers):
            continue
        pins.add(pin)
    return pins


def loop_wire(edges, inst):
    """The routed wire from a latch LUT's output back to its own input, in
    ps.  A mux-latch bit has captured D only once that new value is back at
    its feedback pin: close the enable before then and the stale value still
    on the loop is what gets held.  Up to ~700 ps on a route, so it is not
    a rounding term."""
    return max((w for o in (inst + "/O5", inst + "/O6")
                for d, w in edges.get(o, ())
                if not is_output(d) and pin_split(d)[0] == inst), default=0)


def req_guard(p, t):
    """The review's guardband: a fifth of the data path, floored at 200 ps,
    plus the search slack (0 outside resize.sh)."""
    return max(int(0.2 * t), 200) + SLACK


def input_lead(timing, back, req_start, data_starts, guard=None):
    """How far a channel's data must lead its request at a bd_link boundary,
    in ps -- the sender's half of the bundling constraint, which the link's
    consumer never audits: its rule A credits the controller-to-latch lag and
    assumes the data was at the latch's pins when the enable arrived.  Latest
    data arrival against earliest enable arrival at each latch the request's
    controllers drive, plus `guard(t_data)`; None when no latch reads it."""
    req = timing.early(req_start)
    enables, en_pins, settle = {}, set(), {}
    for ctl in req:
        if ctl not in timing.stops:
            continue
        for pin, arc in latch_enables(timing.edges, ctl):
            inst = pin_split(pin)[0]
            enables[inst] = min(enables.get(inst, math.inf), req[ctl] + arc)
            en_pins.add(pin)
            # A bd_link_dc latch is transparent between tokens and CLOSES on
            # this enable, so its D has to have gone through the LUT and
            # round the feedback loop by then.  The Muller link's latch
            # OPENS on it and closes a handshake later; nothing to add.
            if dc_link_of(ctl) is not None:
                settle[inst] = loop_wire(timing.edges, inst)
    pins = latch_data_pins(back, set(enables), en_pins)
    guard = guard or (lambda t: req_guard(None, t))
    need = None
    for start in data_starts:
        late = timing.late(start)
        for pin in pins:
            if pin in late:
                inst = pin_split(pin)[0]
                t = late[pin]
                if inst in settle:
                    t += settle[inst] + max((a for _, a in
                                             timing.edges.get(pin, ())),
                                            default=0)
                lead = guard(t) - (enables[inst] - t)
                need = lead if need is None else max(need, lead)
    return need


def earliest_disturbance(timing, start, targets, skip, falls=True):
    """Shortest arrival at any target pin from `start`, passing THROUGH state
    nodes -- each assumed to fire the moment it is reached -- except those
    `skip` names.  Returns (arrival or None, {state node: arrival}).

    Rule A walks stop at storage because a matched delay covers one cell's
    combinational logic.  Hold is different: the question is how soon the
    consequences of this node's fall -- the sender's controller firing, its
    latch opening, the next value rippling through the datapath -- can come
    back to this node's own latch inputs, and that path crosses storage by
    definition.  Letting every node fire instantly is the lower bound.
    """
    best = {start: 0}
    heap = [(0, start)]
    hit = None
    while heap:
        t, s = heapq.heappop(heap)
        if t > best.get(s, t):
            continue
        # The node itself FALLS (a Muller C node releasing) or RISES (a
        # bd_link_dc capture node); what fires downstream of it has no fixed
        # polarity, so from the second state node on every arc counts.
        if s == start:
            table = timing.early_fall(s) if falls else timing.early(s)
        else:
            table = timing.early_any(s)
        for pin, d in table.items():
            at = t + d
            if pin in targets and (hit is None or at < hit):
                hit = at
            if (pin in timing.stops and pin != s and not skip(pin)
                    and at < best.get(pin, math.inf)):
                best[pin] = at
                heapq.heappush(heap, (at, pin))
    return hit, best


def median_hop(edges):
    """A stand-in for one link's cost when the design has no chain to measure.
    The median ROUTED hop, which is what a link actually costs here."""
    d = sorted(x for lst in edges.values() for _, x in lst if x > 0)
    return d[len(d) // 2] if d else 1


def chain_link_costs(edges, chains):
    """What one MORE link costs, per bd_delay chain on this route, in ps.

    Adding a link to a chain adds that link's LUT arc AND the routed hop that
    now separates it from its neighbour.  A chain of n links is n LUT arcs and
    n - 1 hops, so its length divided by n -- what rule A used to price a link
    at -- is not that.  It is short by a hop / n, and at n == 1 it is the bare
    124 ps LUT arc with no wire at all.  That is how it1 of the xorshift sizing
    run priced ucontrol_merge1's 3162 ps shortfall at 124 ps a link, asked for
    27 links where a link on that route costs ~419 ps, and left the cell at 32
    links that its own later routes said should be 4.

    So: per chain with at least two links, the n - 1 link-to-next steps --
    the routed hop from link i's output into a pin of link i+1, plus link
    i+1's LUT arc from THAT pin (not from a FASTFALL/FASTRISE side tap, which
    the step does not pass through) -- the shortest such step, averaged over
    the chain.  Read straight off the routed SDF.  A one-link chain has no hop
    to measure and is not in the result.  Rules A, H, B and C all size a
    bd_delay chain, and all of them price it from here.
    -> {base: ps per added link}
    """
    where = {inst: (base, i) for base, links in chains.items()
             for i, inst in enumerate(links)}
    hop = defaultdict(dict)     # (base, i) -> {pin of link i+1: routed hop}
    lut = {}                    # input pin of a link -> its LUT arc
    for src, lst in edges.items():
        si = pin_split(src)[0]
        if si not in where:
            continue
        base, i = where[si]
        for dst, w in lst:
            di = pin_split(dst)[0]
            if di == si and not is_output(src) and is_output(dst):
                lut[src] = min(lut.get(src, math.inf), w)
            elif where.get(di) == (base, i + 1):
                hop[base, i][dst] = min(hop[base, i].get(dst, math.inf), w)
    out = {}
    for base, links in chains.items():
        steps = []
        for i in range(len(links) - 1):
            step = [w + lut[q] for q, w in hop.get((base, i), {}).items()
                    if q in lut]
            if not step:
                break
            steps.append(min(step))
        if steps and len(steps) == len(links) - 1:
            out[base] = sum(steps) / len(steps)
    return out


def line_links(n, margin, own_ps, route_ps, legacy_ps, floor=0):
    """How many links a bd_delay line needs on this route, for every rule
    that sizes one (A, H, B, C): the line is n links, and `margin` -- with the
    guardband already subtracted -- grows by one link's cost per link added.

    own_ps    what one more link costs on THIS line (chain_link_costs), or
              None when the line is too short to measure a hop on.
    route_ps  every chain_link_costs value on the route.
    legacy_ps the rule's old per-link price (line length / n, or a stand-in
              at n == 0).
    floor     the fewest links the rule allows (rule C keeps one).

    PADDING is priced at what one more link adds: the line's own link cost
    when it has a hop to measure, else the cheapest link seen on the route (a
    cheap link means more of them -- never under-pads).

    TIGHTENING is priced at the dearer of that (own cost, else the route's
    dearest link) and the legacy price, so it never removes more links than
    the old price did.  The legacy span is not wrong for removal: taking a
    line down to zero also removes the hop INTO it, which rule H's t_exit / n
    carries and a link-to-link step does not.  On gcd_hw routes the own-cost
    price alone took twelve rule H lines to 0 with less margin than t_exit
    (wtR2g_s2 ulink_n8__1 stage 1: margin 1575 ps, 419 ps a step, t_exit
    above 1575).  With no chain on the route at all, the legacy price.
    -> (links, ps per link used, which price it was)
    """
    if margin < 0:
        if own_ps:
            per, how = own_ps, "own chain"
        elif route_ps:
            per, how = min(route_ps), "route minimum"
        else:
            per, how = legacy_ps, "no chain on this route to measure"
    else:
        per, how = ((own_ps, "own chain") if own_ps else
                    (max(route_ps), "route maximum") if route_ps else
                    (legacy_ps, "no chain on this route to measure"))
        if legacy_ps and legacy_ps > per:
            per, how = legacy_ps, "old price, dearer"
    if margin >= 0:
        want = max(floor, n - int(margin // per))
    else:
        want = n + math.ceil(-margin / per)
    return want, per, how


rule_a_links = line_links


# Each rule's legacy price, kept only as line_links' last resort -- and why it
# is not the price.  Every one of them divided a measured span by n, and every
# span holds something besides the n - 1 link-to-link steps an added link
# repeats.
def rule_h_links(n, margin, own_ps, route_ps, t_exit, t_elem):
    """Rule H's uack line.  t_exit runs from the controller node to the line's
    tail, so t_exit / n also carries the hop from the node into the line."""
    legacy = (t_exit / n) if (n and t_exit) else t_elem
    return line_links(n, margin, own_ps, route_ps, legacy)


def rule_b_links(n, margin, own_ps, route_ps, chain_ps, hop):
    """Rule B's usetup line.  chain_ps / n is rule A's old price: n LUT arcs
    and only n - 1 hops."""
    legacy = (chain_ps / n) if (n and chain_ps) else hop
    return line_links(n, margin, own_ps, route_ps, legacy)


def rule_c_links(n, margin, own_ps, route_ps, best):
    """Rule C's uco line, which keeps at least one link.  best runs from the
    RAM's clock pin to the line's tail -- the same net feeds both, so it is
    the line plus a hop at most, and best / n under-prices a link the way
    rule A's chain / n did (bd_mem soak route: 337 ps against 436)."""
    return line_links(n, margin, own_ps, route_ps, best / n, floor=1)


def prune_dead(edges, dead):
    """Cut the false arcs `dead` {(src, dst)} out of `edges` in place; -> the number of arcs cut.  (corner_audit's
    CA_FAST puts its own in place: in a forked run it re-cuts only the pins the base run cut, fingerprint carried.)"""
    cut = 0
    for src in list(edges):
        keep = [(d, w) for d, w in edges[src] if (src, d) not in dead]
        cut += len(edges[src]) - len(keep)
        edges[src] = keep
    return cut


def back_map(edges):
    """{pin: {the pins with an arc into it}} (CA_FAST: the base run's, in a fresh dict)."""
    back = defaultdict(set)
    for src, lst in edges.items():
        for dst, _ in lst:
            back[dst].add(src)
    return back


def no_storage(edges, stops):
    """`edges` without the storage nodes' arcs out: the graph the combinational-cycle check walks."""
    return {s: lst for s, lst in edges.items() if s not in stops}


def routed_graph(sdf):
    """The timing graph of a routed SDF as every rule sees it: false arcs cut,
    the reverse map, and the storage nodes the walks stop at.  Raises on the
    two netlists no rule can size -- a pruning that removed storage, or a
    cycle with no storage in it."""
    edges, _, _, _ = parse_sdf(sdf)
    dead, _ = false_arcs(edges, sdf)
    before = len(storage_nodes(edges))
    for src in list(edges):
        edges[src] = [(d, w) for d, w in edges[src] if (src, d) not in dead]
    stops = storage_nodes(edges)
    if len(stops) != before:
        raise RuntimeError(f"{sdf}: pruning false arcs removed storage")
    acyclic = {s: lst for s, lst in edges.items() if s not in stops}
    if any(is_output(p) for p in state_nodes(acyclic)):
        raise RuntimeError(f"{sdf}: combinational cycle with no storage")
    back = defaultdict(set)
    for src, lst in edges.items():
        for dst, _ in lst:
            back[dst].add(src)
    return edges, back, stops


def false_arcs(edges, sdf=None):
    """Arcs the SDF carries that the logic cannot use.

    The SDF gives every physical LUT input an arc to the output, because the
    silicon propagates every pin.  The FUNCTION need not.  A LUT6_2 with two
    functions sharing one site is the normal case in this library: both halves
    are wired to all five pins, and each half typically ignores some of them.

    Those arcs are not conservative, they are wrong, and they are wrong in a
    direction that matters here.  bd_dr2bd's decode shares its site with the
    request OR: the OR is a function of the rails alone, but the site's pins
    include the decode's own feedback, so the SDF shows a path from the PAYLOAD
    into the REQUEST.  That is the bundling constraint running backwards.  Take
    it at face value and the RAM setup check measures a path that cannot exist,
    from a source half the design away.

    Whether a pin is real is not a judgement call -- it is the INIT constant.
    A function is independent of pin k exactly when flipping k changes nothing
    at any address, which is a finite check over the whole table, the same
    exhaustive argument verify/inits.py makes about the constants themselves.
    Only pins proved dead are cut, so this can never hide a path that exists.

    ONE TRAP, and it is the whole reason this function is longer than it looks.
    The packer permutes LUT inputs freely -- any function can go on any pin --
    and in the routed netlist the two halves of the cell disagree about which
    order they are in.  `connections` are PHYSICAL (A1..A6, what the SDF names)
    while `INIT` stays in the cell's ORIGINAL order (I0..I5).  Read the INIT
    against the physical pins and the answer is not merely approximate, it is
    scrambled: bd_latch_rst comes out "independent of A5" when A5 is the pin
    carrying its own feedback, and cutting that arc would delete the loop, take
    the latch out of the state-node set, and let every walk run straight
    through storage.  A gate that quietly stops seeing paths is worse than no
    gate.  nextpnr records the permutation as X_ORIG_PORT_A<k>, and that
    attribute is the only thing that makes the two orders comparable.
    """
    sdf = SDF if sdf is None else pathlib.Path(sdf)
    jpath = sdf.with_name(sdf.stem + "_routed.json")
    if not jpath.exists():
        return set(), jpath
    top = list(json.loads(jpath.read_text())["modules"].values())[0]

    dead = set()
    for name, cell in canon_routed_cells(top.get("cells", {})).items():
        init = cell.get("parameters", {}).get("INIT")
        conns = cell.get("connections", {})
        attrs = cell.get("attributes", {})
        outs = [p for p in conns if p.startswith("O")]
        if not init or not outs:
            continue
        n = len(init).bit_length() - 1
        if 1 << n != len(init):
            continue

        # logical index -> physical pin, from the packer's own record
        phys = {}
        for k in range(1, 7):
            orig = attrs.get(f"X_ORIG_PORT_A{k}")
            if orig and orig.startswith("I") and orig[1:].isdigit():
                phys[int(orig[1:])] = f"A{k}"

        bit = lambda a: init[len(init) - 1 - a]
        for k in range(n):
            if any(bit(a) != bit(a ^ (1 << k)) for a in range(len(init))):
                continue                      # the function uses this pin
            pin = phys.get(k)
            if pin is None:                   # no permutation record: say
                continue                      # nothing rather than guess
            for o in outs:
                dead.add((f"{name}/{pin}", f"{name}/{o}"))
    return dead, jpath


# --------------------------------------------------------------- rule D

def orig_ports(cell):
    """A placed LUT cell's logical input ports (I0..I5, as the Verilog wrote
    them) mapped to the physical pins the SDF actually names (A1..A6) --
    nextpnr's own X_ORIG_PORT_A<k> record, the identical permutation
    false_arcs() decodes above and for the identical reason: the packer puts
    any function on any pin, and this attribute is the only thing that says
    which original signal ended up on which one.  A physical pin whose
    record names more than one logical port -- ABC tying several constant
    inputs to one net -- is not any single one of them and is left out,
    same rule false_arcs() applies.
    """
    attrs = cell.get("attributes", {})
    out = {}
    for k in range(1, 7):
        v = attrs.get(f"X_ORIG_PORT_A{k}")
        if v and re.fullmatch(r"I\d+", v):
            out[v] = f"A{k}"
    return out


def select_consumers(jpath):
    """Every bd_steer and bd_mux instance in the routed netlist -- the
    consumers rule D audits -- found from the netlist's STRUCTURE rather
    than by matching this design's instance names.  cells/rtl/ is frozen,
    and both cells leave a fixed signature there that nextpnr cannot rename
    away, so the anchor is the same kind this file already uses for request
    chains (the ".uor" suffix in request_sites()) -- an internal instance
    name the LIBRARY commits to, not one the compiler chose per site.

    bd_steer is the one fracturable site in the library whose two functions
    are req.~s and req.s (bd_ctl.v, instance `u`), sharing that exact
    LUT6_2 pin for pin with bd_bd2dr -- "the same circuit", the source says
    so.  What tells them apart is `uack`, bd_steer's acknowledge OR: it is
    the only instance in the whole library named that, and bd_bd2dr's ack is
    a wire, not a gate, so a `u` with a sibling `uack` is a real steer and
    never a bd2dr converter.  Not needed today -- bdc/emit.py instantiates
    no bd_bd2dr -- but the check is one dict lookup and it is what makes
    this "structural" rather than "assumed".

    bd_mux's two joins are the library's only unfractured 6-input LUTs that
    feed their own input (bd_mux.v, instances `uj0`/`uj1`, always a pair).
    Real inputs land on logical I0 (x_req or y_req), I1 (ctl_req) and I2
    (s); I3 is the join's own feedback and I4 is rst.

    A LUT nextpnr recorded no X_ORIG_PORT_A<k> permutation for contributes
    nothing rather than a guess -- the same abstention false_arcs() makes.

    -> [(kind, parent instance, [request pin, ...], [select pin, ...])]
    """
    if not jpath.exists():
        return None
    top = list(json.loads(jpath.read_text())["modules"].values())[0]
    cells = canon_routed_cells(top.get("cells", {}))

    suffix = re.compile(r"^(.*)\.(u(?:\$LUT\d+)?|uack|uj0|uj1)$")
    by_parent = defaultdict(dict)
    for name in cells:
        m = suffix.match(name)
        if not m:
            continue
        parent, tag = m.groups()
        tag = re.sub(r"\$LUT\d+$", "", tag)   # a fractured u$LUT5/u$LUT6 is
        by_parent[parent].setdefault(tag, []).append(name)   # still tag "u"

    out = []
    for parent, tags in sorted(by_parent.items()):
        if "u" in tags and "uack" in tags:
            req, sel = [], []
            for cn in tags["u"]:
                ports = orig_ports(cells[cn])
                if "I0" in ports:
                    req.append(f"{cn}/{ports['I0']}")
                if "I1" in ports:
                    sel.append(f"{cn}/{ports['I1']}")
            if req and sel:
                out.append(("bd_steer", parent, req, sel))
        if "uj0" in tags and "uj1" in tags:
            req, sel = [], []
            for cn in tags["uj0"] + tags["uj1"]:
                ports = orig_ports(cells[cn])
                if "I1" in ports:
                    req.append(f"{cn}/{ports['I1']}")
                if "I2" in ports:
                    sel.append(f"{cn}/{ports['I2']}")
            if req and sel:
                out.append(("bd_mux", parent, req, sel))
    return out


def muxn_decode_sites(jpath):
    """The select gates of every bdc_muxnN (bdc/emit.py emit_muxn, a mux of N > 2 inputs) in the routed netlist:
    the one select gate select_consumers() does not find, because it is not a library cell.  skew.py rule E
    measures them with BD_SKEW_MUXN=1.

    bdc_muxnN decodes its index in logic of its own, outside its joins:

        sel[k] = ctl_req & (s == k)          one LUT per k (yosys / ABC: ctl_req and the index bits)
        uj<k>  = C(in<k>_req, sel[k])        bd_c2: I0 a = in<k>_req, I1 b = sel[k], I2 q, I3 rst

    so the race bd_mux's join LUT holds (its I1 ctl_req against its I2 s) sits here at the decode LUT, between
    its ctl_req pin and each of its index pins: if ctl_req rises there before an index bit has settled, sel[j] of
    the index the select USED to name (or of a code between the two) pulses high, and uj<j> fires if input j
    holds a token.  select_consumers() looks for cells named `<parent>.uj0` / `.uj1` (bd_mux's own LUT6s); a
    bdc_muxnN's joins are `<parent>.uj<k>.u` (the LUT inside bd_c2), so it never matched them, and no rule
    measured the decode (research/data/benchcap/notes.txt; research/data/muxsel/).

    Found by STRUCTURE, the way select_consumers() is: a parent with joins uj0..uj<N-1> and acknowledges
    ua0..ua<N-1> (each `.u`, a bd_c2) and a `.uor` -- emit_muxn's own instance names -- is a bdc_muxnN.  The
    decode of input k is the LUT driving uj<k>'s logical I1 (b).  Which of its pins is ctl_req is read off the
    LUTs' functions, not off any name: sel[0] = ctl_req & ~s[0] & ... is a single minterm whose ONLY positive
    literal is ctl_req, so the net on that pin is the request; on every decode LUT the pin on that net is the
    request pin and every other pin the function depends on is an index pin (each LUT must be one minterm over the
    pins it reads, the request among them, positive).  A mux whose decode does not have that shape (a decode split
    over several LUTs, a LUT holding more than a minterm, no permutation record) is
    reported in `notes` and not checked -- the same abstention select_consumers() and false_arcs() make.

    -> (sites, notes): sites [(parent, decode cell, request pin, [index pin, ...]), ...], k order;
       notes [str, ...]; None when there is no routed netlist."""
    if not jpath.exists():
        return None
    top = list(json.loads(jpath.read_text())["modules"].values())[0]
    cells = canon_routed_cells(top.get("cells", {}))
    drv = {}
    for cn, c in cells.items():
        for p, d in c.get("port_directions", {}).items():
            if d == "output":
                for b in c.get("connections", {}).get(p, []):
                    if isinstance(b, int):
                        drv[b] = cn
    joins = defaultdict(dict)
    for cn in cells:
        m = re.match(r"^(.*)\.uj(\d+)\.u$", cn)
        if m:
            joins[m.group(1)][int(m.group(2))] = cn

    def logic(cn):
        """{logical input: physical pin} the LUT's function depends on, and its true rows over them; or None."""
        c = cells[cn]
        init = c.get("parameters", {}).get("INIT")
        if not init or c.get("type") != "SLICE_LUTX" or set(init) - {"0", "1"}:
            return None
        n = len(init).bit_length() - 1
        if 1 << n != len(init):
            return None
        bit = lambda a: init[len(init) - 1 - a] == "1"
        ports = orig_ports(c)
        dep = [k for k in range(n) if any(bit(a) != bit(a ^ (1 << k)) for a in range(len(init)))]
        if any("I%d" % k not in ports for k in dep):
            return None
        rows = {tuple((a >> k) & 1 for k in dep) for a in range(len(init)) if bit(a)}
        return {"I%d" % k: ports["I%d" % k] for k in dep}, dep, rows

    def net(cn, pin):
        b = cells[cn].get("connections", {}).get(pin, [])
        return b[0] if len(b) == 1 and isinstance(b[0], int) else None

    sites, notes = [], []
    for parent, js in sorted(joins.items()):
        n = len(js)
        if (n < 3 or sorted(js) != list(range(n)) or parent + ".uor" not in cells
                or not all("%s.ua%d.u" % (parent, k) in cells for k in range(n))):
            continue
        dec, why = {}, None
        for k in range(n):
            b_pin = orig_ports(cells[js[k]]).get("I1")
            d = drv.get(net(js[k], b_pin)) if b_pin else None
            lg = logic(d) if d and d.startswith(parent + ".") else None
            if lg is None:
                why = "uj%d's select input is not driven by a LUT of the mux with a recorded pin permutation" % k
                break
            dec[k] = (d, lg)
        if why is None:
            ins0, dep0, rows0 = dec[0][1]
            pos = [k for i, k in enumerate(dep0) if next(iter(rows0))[i] == 1] if len(rows0) == 1 else []
            if len(pos) != 1:
                why = "sel[0]'s LUT is not one minterm with a single positive literal (the request)"
            else:
                req_net = net(dec[0][0], ins0["I%d" % pos[0]])
        rows = []
        for k in range(n) if why is None else ():
            d, (ins, dep, rws) = dec[k]
            on = [ins["I%d" % i] for i in dep if net(d, ins["I%d" % i]) == req_net]
            sel = [ins["I%d" % i] for i in dep if net(d, ins["I%d" % i]) != req_net]
            ri = [j for j, i in enumerate(dep) if net(d, ins["I%d" % i]) == req_net]
            if len(on) != 1 or not sel or len(rws) != 1 or next(iter(rws))[ri[0]] != 1:
                why = "sel[%d]'s LUT (%s) is not ctl_req AND a minterm of the index" % (k, d)
                break
            rows.append((parent, d, "%s/%s" % (d, on[0]), ["%s/%s" % (d, p) for p in sorted(sel)]))
        if why is not None:
            notes.append("%s (bdc_muxn, %d inputs): %s -- its select decode is not checked" % (parent, n, why))
            continue
        sites += rows
    return sites, notes


def mux_ack_sites(jpath):
    """Rule W's sites (formal A121 Q2): every bd_mux and bdc_muxnN in the routed netlist, found by STRUCTURE from the
    instance names the library / emit_muxn commit to (select_consumers' and muxn_decode_sites' anchors):

        bd_mux:     joins <p>.uj0 / <p>.uj1 (LUT6: I0 x_req / y_req, I1 ctl_req, I2 s, I3 own q, I4 rst),
                    acknowledges <p>.uxa.u / <p>.uya.u (bd_c2: I0 a = j_k, I1 b = z_ack, I2 own q, I3 rst)
        bdc_muxnN:  joins <p>.uj<k>.u (bd_c2, b = sel[k]), acknowledges <p>.ua<k>.u (bd_c2), the decode of input k
                    (muxn_decode_sites: the LUT driving uj<k>'s b) with its ctl_req pin

    -> [(parent, kind, legs, why)], legs = [(k, join output pin, ctl_req pin of leg k, ack output pin, ack z_ack pin,
    ack feedback pin)] in k order; why a reason the mux cannot be timed (its legs then empty), else None.  None when
    there is no routed netlist.  A LUT without a recorded pin permutation, or an acknowledge whose feedback pin does
    not carry its own output, is reported (why), never guessed."""
    if not jpath.exists():
        return None
    top = list(json.loads(jpath.read_text())["modules"].values())[0]
    cells = canon_routed_cells(top.get("cells", {}))

    def out_pin(cn):
        c = cells.get(cn) or {}
        outs = [p for p, d in c.get("port_directions", {}).items() if d == "output" and c.get("connections", {}).get(p)]
        return "%s/%s" % (cn, outs[0]) if len(outs) == 1 else None

    def lpin(cn, logical):
        p = orig_ports(cells.get(cn) or {}).get(logical)
        return "%s/%s" % (cn, p) if p else None

    def net(pin):
        cn, p = pin.rsplit("/", 1)
        b = (cells.get(cn) or {}).get("connections", {}).get(p, [])
        return b[0] if len(b) == 1 else None

    def ack(cn):
        """(out, z pin, fb pin, why) of a bd_c2 acknowledge cell"""
        if cn not in cells:
            return None, None, None, "no cell %s" % cn
        o, z, fb = out_pin(cn), lpin(cn, "I1"), lpin(cn, "I2")
        if not (o and z and fb):
            return None, None, None, "%s has no single output or no recorded permutation for I1 / I2" % cn
        if net(fb) != net(o):
            return None, None, None, "%s's I2 is not its own feedback" % cn
        return o, z, fb, None
    sites = []
    for parent in sorted({n[:-len(".uj0")] for n in cells if n.endswith(".uj0")}):   # bd_mux
        if parent + ".uj1" not in cells:
            continue
        legs, why = [], None
        for k, (jn, an) in enumerate(((parent + ".uj0", parent + ".uxa.u"), (parent + ".uj1", parent + ".uya.u"))):
            o, z, fb, w = ack(an)
            jo, ctl = out_pin(jn), lpin(jn, "I1")
            if w or not (jo and ctl):
                why = w or "%s has no single output or no recorded permutation for I1 (ctl_req)" % jn
                break
            legs.append((k, jo, ctl, o, z, fb))
        sites.append((parent, "bd_mux", legs if why is None else [], why))
    dec = muxn_decode_sites(jpath)
    if dec is not None:
        per = defaultdict(list)
        for parent, d, req_pin, _ in dec[0]:
            per[parent].append(req_pin)
        for note in dec[1]:                         # a bdc_muxn whose decode muxn_decode_sites could not read
            sites.append((note.split()[0], "bdc_muxn", [], "its select decode is not read (%s)" % note))
        for parent, reqs in sorted(per.items()):
            legs, why = [], None
            for k, ctl in enumerate(reqs):
                jn = "%s.uj%d.u" % (parent, k)
                o, z, fb, w = ack("%s.ua%d.u" % (parent, k))
                jo = out_pin(jn)
                if w or not jo:
                    why = w or "%s has no single output" % jn
                    break
                legs.append((k, jo, ctl, o, z, fb))
            sites.append((parent, "bdc_muxn", legs if why is None else [], why))
    return sites


def cross_shortest(timing, start, targets, avoid=frozenset(), limit=4000):
    """The earliest arrival of a RISING chain from `start` at each pin of `targets`, crossing state nodes: a Dijkstra
    over state nodes whose steps are timing.early walks (the request's graph, FASTFALL side taps carry no rise; the
    corner sign-off's twin reads those walks at the corner's MIN), so a chain of waiting events through any number of
    C-elements, latches and lines is bounded below by it (formal A121 Q3's chain_bound argument, the same one rule F's
    shortest_to rests on).  A state node in `avoid` is never crossed (the chain being bounded does not pass it; leaving
    it out can only raise the bound towards that chain, never above it).  -> ({target: t}, complete): complete False
    when `limit` state nodes were expanded first (the caller reports the missing targets as not audited)."""
    dist, heap, found, n = {start: 0}, [(0, start)], {}, 0
    targets = set(targets)
    while heap:
        d, s = heapq.heappop(heap)
        if d > dist.get(s, d):
            continue
        if len(found) == len(targets) and d >= max(found.values()):
            return found, True
        n += 1
        if n > limit:
            return found, False
        tab = timing.early(s)
        for t in targets:
            v = tab.get(t)
            if v is not None and d + v < found.get(t, math.inf):
                found[t] = d + v
        for p, v in tab.items():
            if p != s and p in timing.stops and p not in avoid and d + v < dist.get(p, math.inf):
                dist[p] = d + v
                heapq.heappush(heap, (d + v, p))
    return found, True


def audit_mux_ack(edges, back, timing, legs):
    """Rule W (see main) for one mux: -> (rows, why) with rows [(j, k, t_rise, t_fall, loop, guard, margin)], one per
    ordered pair j != k, or why (a reason it was not measured, rows then empty).

    The race (formal A121 Q2): after a token through input j, ack_j = C(j_j, z_ack) is excited to fall when z_ack
    falls; the next token through input k brings z_ack back up, and if that rise reaches ack_j's pin before ack_j's
    fall has gone round its own feedback, ack_j holds 1 (a lost or runt acknowledge on input j's link).  Both events
    are timed from D, the driver of z_ack's net (its fall at 0):
      EARLIER (the corner's MAX):  t_fall = D -> ack_j's z_ack pin (longest walk) + loop, loop = ack_j's own feedback
                                   (its output -> its I2 pin, and that pin's arc back to the output: ce_return.py's
                                   loop; the z_ack pin's own LUT arc is on both sides and cancels)
      LATER (the corner's MIN):    t_rise = D -> leg k's ctl_req pin (z_ack is ctl_ack: the select link's C node rises,
                                   its line, ctl_req) -> join k -> D (the OR, the mux's line(s), the consumer, back to
                                   z_ack's driver) -> ack_j's z_ack pin (that arc read through arc_later)
    each walk crossing state nodes (cross_shortest), never through the mux's own acknowledges: no causal chain from
    z_ack's fall to its next rise passes them (ack_k cannot rise before z_ack does).
    margin = t_rise - (t_fall + loop) - guard, guard = req_guard(None, t_fall + loop) (0 at the sign-off corners)."""
    drivers = {s for _, _, _, _, z, _ in legs for s in back.get(z, ())}
    if len(drivers) != 1:
        return [], "the acknowledges' z_ack pins have %d drivers in the SDF (one expected)" % len(drivers)
    D = next(iter(drivers))
    avoid = {o for _, _, _, o, _, _ in legs}
    arc = lambda a, b: max((w for x, w in edges.get(a, ()) if x == b), default=None)
    seg1, ok1 = cross_shortest(timing, D, {ctl for _, _, ctl, _, _, _ in legs}, avoid)
    rise = {}
    for k, jo, ctl, _, _, _ in legs:
        if ctl not in seg1:
            return [], "no path from z_ack's driver %s to leg %d's ctl_req pin %s%s" % (
                D, k, ctl, "" if ok1 else " within the walk's limit")
        t2 = timing.early(ctl).get(jo)
        if t2 is None:
            return [], "no path from leg %d's ctl_req pin %s to its join %s" % (k, ctl, jo)
        seg3, ok3 = cross_shortest(timing, jo, {D}, avoid)
        if D not in seg3:
            return [], "no path from join %s back to z_ack's driver %s%s" % (
                jo, D, "" if ok3 else " within the walk's limit")
        rise[k] = seg1[ctl] + t2 + seg3[D]
    rows = []
    for j, _, _, o, z, fb in legs:
        t_fall = timing.late(D).get(z)
        a_dz, a_ofb, a_fbo = arc(D, z), arc(o, fb), arc(fb, o)
        if t_fall is None or a_dz is None or a_ofb is None or a_fbo is None:
            return [], "ack %s: no arc D -> z_ack pin or no feedback arc in the SDF" % o
        loop = a_ofb + a_fbo
        guard = req_guard(None, t_fall + loop)
        for k, *_ in legs:
            if k == j:
                continue
            t_rise = rise[k] + arc_later(D, z, a_dz)
            rows.append((j, k, t_rise, t_fall, loop, guard, t_rise - t_fall - loop - guard))
    return rows, None


def main():
    if not SDF.exists():
        print(f"no routed SDF at {SDF} -- run ./flow.sh first", file=sys.stderr)
        return 2

    edges, celltype, n_io, n_ic = parse_sdf(SDF)

    dead, jpath = false_arcs(edges)
    raw = {s: list(lst) for s, lst in edges.items()}  # the RAW arcs, before prune_dead: rule Ch's delta (formal A116)
    if dead:
        before = len(storage_nodes(edges))
        cut = prune_dead(edges, dead)
        after = len(storage_nodes(edges))
        # storage_nodes IS the census of latches and C-elements -- a LUT that
        # feeds its own input, and nothing else.  Cutting an arc must never
        # change it: if it does, a real dependence has been pruned and the
        # analysis has just been handed permission to walk through a latch.
        if after != before:
            print(f"false arcs   ABORT: pruning removed {before - after} "
                  f"feedback loop(s).  A pin the INIT calls dead is carrying a "
                  f"real dependence, so the pin permutation is being read "
                  f"wrong.  Refusing to analyse a netlist with storage in it "
                  f"that this pass can no longer see.", file=sys.stderr)
            return 2
        print(f"false arcs   {cut} pin-to-output arcs cut -- pins the INIT "
              f"proves the function ignores ({before} loops, unchanged)")
    elif not jpath.exists():
        print(f"false arcs   no routed netlist at {jpath} -- NOT pruned, and a "
              f"shared LUT6_2 site will report paths that cannot happen")
    back = back_map(edges)

    stops = storage_nodes(edges)

    # The invariant that makes cutting at storage legitimate: with every
    # storage node removed, nothing is left on a cycle.  If something is, it is
    # a ring of combinational gates with no rendezvous in it -- a real
    # combinational loop, and one no matched delay can be sized against.  Say
    # which pins, and stop.
    acyclic = no_storage(edges, stops)
    left = {p for p in state_nodes(acyclic) if is_output(p)}

    # --osc removes a DECLARED oscillator's pins from the abort set -- and
    # only those pins; every pin left in `left` afterward still aborts below,
    # by name, exactly as it would with no flag at all.  Cutting every arc
    # SOURCED from the declared instance (not just the ones that were on the
    # cycle) is what actually stops the ring: it is what makes the walk below
    # terminate, and it is what keeps no arrival time from ever being measured
    # by going around the oscillator.  The count reported, though, is scoped
    # to the cycle -- that is the only thing this flag is allowed to change.
    if OSC:
        all_insts = {pin_split(p)[0] for p in edges}
        all_insts |= {pin_split(d)[0] for lst in edges.values() for d, _ in lst}
        for prefix in OSC:
            def under(i, prefix=prefix):
                return i == prefix or i.startswith(prefix + ".")
            matched_left = {p for p in left if under(pin_split(p)[0])}
            if matched_left:
                for src in list(edges):
                    if under(pin_split(src)[0]):
                        edges[src] = []
                left -= matched_left
                print(f"osc          {len(matched_left)} pin(s) under "
                      f"{prefix}.* excluded -- declared free-running "
                      f"instrument, NOT audited")
            elif any(under(i) for i in all_insts):
                print(f"osc          0 pin(s) under {prefix}.* excluded -- "
                      f"that instance has no pin on the storage-free-cycle "
                      f"set, so --osc {prefix} had no effect")
            else:
                print(f"osc          0 pin(s) under {prefix}.* excluded -- "
                      f"no instance matches this prefix in the routed SDF; "
                      f"--osc {prefix} is stale")

    if left:
        print(f"storage      ABORT: {len(left)} pin(s) lie on a cycle that "
              f"contains no latch or C-element.  That is a combinational loop "
              f"with no storage in it, not a handshake, and no delay length "
              f"makes it safe:")
        for p in sorted(left)[:10]:
            print(f"               {p}")
        return 2
    timing = Timing(edges, stops)
    chains = find_chains(edges)

    # Which nextpnr measured this.  Every margin below is a routed arrival time
    # from one placer's answer, so a margin quoted without its build is not a
    # fact about the design -- it is a fact about a build that may since have
    # been replaced.  flow.sh writes the stamp beside the SDF.
    stamp = SDF.parent / "toolchain.txt"
    if stamp.exists():
        nx = next((l.strip() for l in stamp.read_text().splitlines()
                   if "nextpnr" in l), "")
        print(f"toolchain    {nx or 'stamp present but no nextpnr line'}")
    else:
        print(f"toolchain    UNSTAMPED -- no {stamp.name} beside the SDF, so "
              f"the margins below cannot be attributed to a nextpnr build")

    print(f"routed SDF   {n_io} cell arcs, {n_ic} routed nets")
    if UNREAD.get(str(SDF)):
        print(f"routed SDF   {len(UNREAD[str(SDF)])} IOPATH / INTERCONNECT line(s) with no readable delay -- their arcs "
              f"are absent from the graph, NOT audited (e.g. {UNREAD[str(SDF)][0][:100]})")
    print(f"state nodes  {len(stops)} LUT feedback loops -- start and stop points")
    print(f"delay lines  {len(chains)}")
    if SLACK:
        print(f"search slack {SLACK} ps added to every guardband below -- a "
              f"VIOLATION here is a margin under {SLACK} ps, not under zero")

    problems = 0
    sized = {}          # instance path -> recommended link count

    # ---------------------------------------------------- A: the request rule
    print()
    print("A. the request is the last thing its cell emits")
    print("-" * 78)
    hop = median_hop(edges)
    sites = request_sites(edges, back, chains)
    # Request-side arcs only, as the chain is timed below: a fast-fall tap is
    # not a link.
    link_ps = chain_link_costs(timing.early_edges, chains)
    if link_ps:
        print(f"link cost    one more link costs {min(link_ps.values()):.0f}-"
              f"{max(link_ps.values()):.0f} ps on this route (LUT + routed "
              f"hop, {len(link_ps)} chains of 2+ links)")

    audited = set()
    for parent, head, tail, links in sites:
        audited.add(parent)
        n = len(links)
        label = parent

        peers = site_peers(edges, stops, parent, head, tail, links)
        if not peers:
            print(f"  {label:<22} {n:>2} links   nothing inside {parent} for "
                  f"this request to wait for")
            continue

        parent_srcs = cell_boundary(edges, back, stops, parent)
        upstream_links = upstream_bd_links(parent_srcs)
        region = (parent,) + upstream_links
        srcs = cell_boundary(edges, back, stops, region)
        confine = region if upstream_links else parent
        res = check(timing, srcs, peers, tail, req_guard, confine=confine)
        # A cell whose request and data arrive on different nets -- every
        # generated compute unit -- has no common start point, and used to be
        # skipped here with a message.  Skipping is the one outcome this pass
        # must not have: a delay that was never audited reads exactly like a
        # delay that passed.  Fall back to pairing the channel's two halves.
        pairing = "common source"
        if res is None:
            res = check_bundled(timing, srcs, peers, tail, req_guard,
                                confine=confine)
            pairing = "bundled channel"
        if res is None:
            print(f"  {label:<22} {n:>2} links   nothing outside {parent} "
                  f"reaches its request -- not audited")
            continue

        upstream_lag = (upstream_data_lag(timing, back, confine,
                                          upstream_links, srcs)
                        if pairing == "bundled channel" else 0)
        margin, guard, t_e, t_l, pin, s = res[:6]
        late_src = res[6] if len(res) > 6 else s
        if upstream_lag:
            margin -= upstream_lag
            t_l += upstream_lag
        # what the chain itself contributes, on the path being measured
        chain_ps = None
        e_tab = timing.early(s, parent)
        if head in e_tab and tail in e_tab:
            chain_ps = e_tab[tail] - e_tab[head]
        # One link's cost: what ONE MORE link adds on this route, LUT plus hop
        # (chain_link_costs).  The cell's own chain when it has a hop to
        # measure; otherwise the route's cheapest link when padding and its
        # dearest when tightening, so a guess always errs long (line_links).
        base = next((b for b in chains if b.rpartition(".")[0] == parent),
                    None) if n else None
        legacy = (chain_ps / n) if (chain_ps and n) else hop
        want, per, how = line_links(n, margin, link_ps.get(base),
                                    list(link_ps.values()), legacy)

        if want > n:
            verdict = f"PAD to {want} -- VIOLATION"
            problems += 1
        elif want == 0:
            verdict = "0 links -- the request already trails without help"
        elif want < n:
            verdict = f"tighten to {want}"
        else:
            verdict = "already exact"
        sized[parent] = want
        if n:
            AUDITED.append((t_l, parent, n))
        shown = f"{chain_ps} ps" if chain_ps is not None else "-"
        print(f"  {label:<22} {n:>2} links {shown:>9}   "
              f"req {t_e:>5}  peak {t_l:>5}  guard {guard:>4}  "
              f"margin {margin:>6}   {verdict}")
        print(f"  {'':<22} latest peer: {pin_split(pin)[0]}")
        if want != n:
            print(f"  {'':<22} priced at {per:.0f} ps/link ({how})")
        if upstream_lag:
            print(f"  {'':<22} upstream link data lag: "
                  f"{upstream_lag} ps")
        # Never let the pairing be invisible.  The two rules answer the same
        # question with different amounts of evidence, and which one produced a
        # number changes how much it is worth.
        if pairing == "common source":
            print(f"  {'':<22} paired by common source: {s}")
        else:
            print(f"  {'':<22} paired as one bundled channel (no common "
                  f"source):")
            print(f"  {'':<22}   request from {s}")
            print(f"  {'':<22}   data    from {late_src}")
        if upstream_links:
            print(f"  {'':<22} paired through upstream link(s) "
                  f"{', '.join(upstream_links)} (common source "
                  f"{s if pairing == 'common source' else 'not shared'})")

    for base in sorted(chains):
        parent = base.rpartition(".")[0]
        if parent in audited:
            continue
        print(f"  {base:<22} {len(chains[base]):>2} links   not an outgoing "
              f"request -- see rule {'H' if base.endswith('.uack') else 'B or C'}")

    # ------------------------------------------------------- H: the hold rule
    print()
    print("H. the acknowledge is released after every latch bit has closed")
    print("-" * 78)
    t_elem = sdf_delay_element(SDF) or T_DELAY_RISE_FALLBACK
    ack_chains = {}
    for base, links in chains.items():
        if not base.endswith(".uack"):
            continue
        head, tail = chain_endpoints(edges, back, links)
        for ctl in back.get(head, ()):
            ack_chains[ctl] = (base, head, tail)
    controllers = sorted(s for s in stops if latch_enables(edges, s))
    if not controllers:
        print("  no bd_latch in this design")
    for ctl in controllers:
        enables = latch_enables(edges, ctl)
        en_pins = {p for p, _ in enables}
        insts = {pin_split(p)[0] for p in en_pins}
        label = pin_split(ctl)[0]
        # The latch closes one arc after the enable lands: the enable's own
        # path through the LUT to the feedback is what ends transparency.
        t_en = max(d + max((a for _, a in edges.get(p, ())), default=0)
                   for p, d in enables)
        d_pins = latch_data_pins(back, insts, en_pins)
        if not d_pins:
            print(f"  {label:<40} {len(insts):>2} latch LUT(s)   no data input "
                  f"that anything drives -- nothing to hold")
            continue

        def own(pin, insts=insts):
            return pin_split(pin)[0] in insts

        dc = dc_link_of(ctl)
        if dc is not None:
            # The uack chain hangs off a, not b; find it by the link's name.
            base = dc + ".uack" if dc + ".uack" in chains else None
            head, tail = chain_endpoints(edges, back, chains[base]) \
                if base else (None, None)
        else:
            base, head, tail = ack_chains.get(ctl, (None, None, None))
        n = len(chains[base]) if base else 0
        if not tail:
            t_exit = 0
        elif dc is not None:
            t_exit = dc_ack_exit(timing, dc, tail, dc)
        else:
            t_exit = timing.early_fall(ctl, base[:-len(".uack")]).get(tail, 0)
        # A Muller controller releases the sender when its node FALLS (the
        # ack falls with it); a decoupled one when b RISES (a rises one arc
        # later, and a BROAD=0 sender reopens on the rise).
        t_int, reached = earliest_disturbance(timing, ctl, d_pins, own,
                                              falls=dc is None)
        # Data whose source this node's fall can never reach is coming from
        # outside the design -- a pin, or the soak harness's spine -- and the
        # environment may release it the moment the acknowledge leaves.  The
        # protocol allows exactly that, so credit only the path from where it
        # enters to the latch.
        t_ext, ext_src = None, None
        for dp in d_pins:
            for s in starts_reaching(back, dp, stops):
                if s in reached or own(s):
                    continue
                at = timing.early(s).get(dp)
                if at is not None and (t_ext is None or t_exit + at < t_ext):
                    t_ext, ext_src = t_exit + at, s
        arrivals = [(t, k) for t, k in ((t_int, "sender"), (t_ext, "outside"))
                    if t is not None]
        if not arrivals:
            print(f"  {label:<40} {len(insts):>2} latch LUT(s)   no path from "
                  f"this node back to its own data -- not audited")
            continue
        t_d, via = min(arrivals)
        guard = req_guard(None, t_en)
        margin = t_d - t_en - guard
        # Priced like rule A (line_links): this line's own link cost when it
        # has a hop to measure, else the route's cheapest link to pad and its
        # dearest to tighten.  t_exit / n, the old price, also carries the hop
        # from the node into the line, which adding a link does not repeat.
        want, per, how = rule_h_links(n, margin, link_ps.get(base),
                                      list(link_ps.values()), t_exit, t_elem)
        knob = ack_knob(base, label)
        if want > n:
            verdict = f"PAD to {want} -- VIOLATION" if base else (
                f"PAD to {want} -- VIOLATION (no DACK line routed; "
                f"priced at {per:.0f} ps per link)" if knob else
                "VIOLATION -- no DACK line here to pad")
            problems += 1
        elif not base:
            verdict = "ok"
        elif want == 0:
            verdict = "0 links -- the sender is slow enough on its own"
        elif want < n:
            verdict = f"tighten to {want}"
        else:
            verdict = "already exact"
        if knob and (base or want > n):
            sized[knob] = max(sized.get(knob, 0), want)
        print(f"  {label:<40} {n:>2} links   "
              f"enable {t_en:>5}  data {t_d:>5} ({via})  guard {guard:>4}  "
              f"margin {margin:>6}   {verdict}")
        if via == "outside":
            print(f"  {'':<40} data released at {ext_src}")
        if base and want != n:
            print(f"  {'':<40} priced at {per:.0f} ps/link ({how})")

    # -------------------------------------------------- I: the capture rule
    # The other half of the hold window.  H asks whether the NEXT value can
    # reach a latch before it has closed; this asks whether the CURRENT one
    # has arrived by then.  A latch closes when its node falls, and inside a
    # pipe the node falls one controller arc after the stage before it fell
    # -- while the data it is supposed to be holding arrives one LATCH arc
    # after the stage before it settled.  The latch arc is the slower of the
    # two (152 against 124 ps in sim/bd_prims_sim.v, before routing), so an
    # empty pipe filling behind an environment that returns to zero at once
    # closes each stage a little sooner after its data than the last, and
    # deep enough it closes on garbage.  The old bd_pipe hid this in
    # simulation by putting alternate controllers on a LUT6_2's O5, whose
    # fall arc happens to match the latch's; it was never checked on a route.
    #
    # From the upstream node's rise: the earliest its successor can rise,
    # acknowledge it (FASTRISE, the fast side), let it fall, and fall itself
    # -- against the latest the data it launched settles through the latch.
    # Every request line between the two is on the closing path twice (rise
    # and fall) and on the data path not at all, which is why the request
    # line is the knob, and why a bd_pipe now carries one on every internal
    # boundary (SDELAY) instead of relying on the arc it cannot see.
    print()
    ffside_all = fastfall_side_arcs(edges)
    print("I. the stage closes only after the data it holds has arrived")
    print("-" * 78)
    # Speed, not semantics (2026-12-05, npnr's rule6t): a controller's early table and its latches' instances, kept
    # from the first time the (controller, upstream) scan below asks for them: the same call returns the same table
    # within a run, and the scan asked for each once per pair.
    i_early_c, i_lat_c = {}, {}

    def i_early(up):
        r = i_early_c.get(up)
        if r is None:
            r = i_early_c[up] = timing.early(up)
        return r

    def i_lat(up):
        r = i_lat_c.get(up)
        if r is None:
            r = i_lat_c[up] = {pin_split(p)[0] for p, _ in latch_enables(edges, up)}
        return r

    for ctl in controllers:
        enables = latch_enables(edges, ctl, later=True)
        en_pins = {p for p, _ in enables}
        insts = {pin_split(p)[0] for p in en_pins}
        label = pin_split(ctl)[0]
        d_pins = latch_data_pins(back, insts, en_pins)
        if not d_pins:
            continue
        # The bit that closes first: its enable arc plus its own LUT arc.
        t_close_rel = min(d + min((arc_later(p, q, a) for q, a in edges.get(p, ())), default=0)
                          for p, d in enables)
        # The upstream stages: controllers whose rise requests this one and
        # whose own latches feed its data.  Data crosses one storage node on
        # the way (the sender's latch output), so its arrival is composed:
        # sender node -> sender latch -> ... -> this latch's D pin.
        feeders = set()
        for dp in d_pins:
            feeders |= {s for s in starts_reaching(back, dp, stops)
                        if s in stops and RE_BD_LATCH.search(pin_split(s)[0])}
        ups = [up for up in controllers if up != ctl
               and ctl in i_early(up)
               and any(pin_split(f)[0] in i_lat(up) for f in feeders)]
        if not ups:
            print(f"  {label:<40} data enters from outside the design, or "
                  f"from no link stage that also requests -- not audited")
            continue
        worst = None
        dc = dc_link_of(ctl)
        for up in ups:
            t_rise = timing.early(up)[ctl]
            if dc is not None:
                # b rises on the request alone and lt falls one arc after:
                # no acknowledge on the closing path.  The data side keeps
                # the sender's node -> its enable -> its Q composition, which
                # for a transparent latch that was open since before its own
                # request rose overstates how late Q settled -- conservative.
                t_close = t_rise + t_close_rel
            else:
                t_ack = timing.early(ctl).get(up)
                if t_ack is None:
                    continue
                t_fall = timing.early_fall(up).get(ctl)
                if t_fall is None:
                    continue
                t_close = t_rise + t_ack + t_fall + t_close_rel
            own_lat = {pin_split(p)[0] for p, _ in latch_enables(edges, up)}
            l_up = timing.late(up)
            arrivals = []
            for f in feeders:
                if pin_split(f)[0] not in own_lat or f not in l_up:
                    continue
                l_f = timing.late(f)
                arrivals += [(l_up[f] + l_f[dp]
                              + max((a for _, a in edges.get(dp, ())),
                                    default=0)
                              + loop_wire(edges, pin_split(dp)[0]), dp)
                             for dp in d_pins if dp in l_f]
            if not arrivals:
                continue
            t_data, dpin = max(arrivals)
            guard = req_guard(None, t_data)
            margin = t_close - t_data - guard
            if worst is None or margin < worst[0]:
                worst = (margin, guard, t_close, t_data, up, dpin)
        if worst is None:
            print(f"  {label:<40} no upstream node both requests and feeds "
                  f"this latch -- not audited")
            continue
        margin, guard, t_close, t_data, up, dpin = worst
        knob = stage_delay_knob(up, ctl)
        n = len(chains.get(knob[1], ())) if knob else 0
        # One added link delays the close by its rise AND its fall -- unless
        # the line is FASTFALL (bd_link RFAST), whose fall is one hop whatever
        # its length: then a link buys its rise only.
        fast = knob is not None and any(
            RE_LINK.match(pin_split(d)[0]).group("base") == knob[1]
            for _, d in ffside_all)
        per = (1 if fast else 2) * t_elem
        want = max(0, n - int(margin // per)) if margin >= 0 \
               else n + math.ceil(-margin / per)
        # Only a pipe's SDELAY is this rule's own knob.  A bare link's DELAY
        # is also somebody else's (rule D's select padding, a boundary the
        # designer padded by hand), so slack found here is reported, never
        # taken; a deficit is padded wherever the line is.
        owned = knob is not None and knob[0].endswith(".sdelay")
        if margin < 0:
            verdict = f"PAD to {want} -- VIOLATION" if knob else \
                      "VIOLATION -- no request line between them to pad"
            problems += 1
        elif not knob:
            verdict = "ok"
        elif want < n:
            verdict = f"tighten to {want}" if owned else \
                      f"{n - want} link(s) of slack on {knob[0]}"
        else:
            verdict = "already exact"
        if knob and (owned or want > n):
            sized[knob[0]] = max(sized.get(knob[0], 0), want)
        print(f"  {label:<40} {n:>2} links   "
              f"close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  "
              f"margin {margin:>6}   {verdict}")
        print(f"  {'':<40} from {pin_split(up)[0]}, latest bit {dpin}")

    # ------------------------------------------- F: a fast fall is a flush
    # A FASTFALL line (bd_delay #(.FASTFALL(1)), bd_delay_gated) falls at its
    # TAIL as soon as its own side tap sees the input fall -- it does not wait
    # for the fall to ripple through.  Its next RISE is matched only if every
    # stage has fallen by the time the input can rise again: a stage still
    # high when the input returns lets the rise skip every link in front of
    # it, and the next token's request outruns its data (or its select) with
    # nothing in any static walk to show it -- rules A/D/E all measure the
    # rise from a fully drained line.  The input cannot rise again before the
    # tail's fall has reached the consumer and the consumer has answered: at
    # least two LUT arcs (the consumer's node, then the producer's), no wire
    # credited.  So: every stage's LATEST fall must come before the tail's
    # EARLIEST fall plus two LUT arcs.  A stage falls on whichever of its two
    # inputs falls first -- its own side tap or the stage before it -- so the
    # latest fall is computed with that min, from the longest arcs.  The way
    # back (t_back) follows the tail's FALL to the input's next RISE through
    # each cell's unateness, and a one-sided tap only on the transition it
    # carries: an ack-hold (FASTRISE) line crossed on its fall is crossed
    # through every element (shortest_to_pol).
    f_rows = audit_fastfall(edges, back, chains, timing)
    if f_rows:
        print()
        print("F. a fast-fall line is flushed before its input can rise again")
        print("-" * 78)
    f_worst = None
    for base, n, t_flush, t_reuse, guard, margin in f_rows:
        if margin is None:
            print(f"  {base:<40} {t_flush} -- not audited")
            problems += 1
            continue
        if f_worst is None or margin < f_worst[0]:
            f_worst = (margin, base)
        if margin < 0:
            problems += 1
            print(f"  {base:<40} {n:>2} links   flushed {t_flush:>5}  "
                  f"reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   "
                  f"VIOLATION")
    for base, n, t_flush, t_reuse, guard, margin in sorted(
            (r for r in f_rows if r[-1] is not None and r[-1] >= 0),
            key=lambda r: r[-1])[:3]:
        print(f"  {base:<40} {n:>2} links   flushed {t_flush:>5}  "
              f"reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   ok")
    if f_rows:
        print(f"  {len(f_rows)} fast-fall lines audited; worst margin "
              f"{f_worst[0] if f_worst else 'n/a'} ps"
              f"{(' (' + f_worst[1] + ')') if f_worst else ''}")

    # ---------------------------------- F': a fast rise is a fill (formal A124)
    # Rule F's way back credits a FASTRISE (Muller ack-hold) line crossed on
    # its FALL with the ripple through every element.  That holds only if the
    # line was FILLED -- every element high -- before its input fell (premise
    # P3; an element whose chain input is still low passes the fall in one
    # hop).  So the same check as F with the polarities swapped: every
    # element's latest rise against the tail's earliest rise plus the
    # shortest routed path from the tail's RISE back to the input's next
    # FALL.  F and F' carry each other (formal A124, first_violation): both
    # gate.  Only an exhaustive "no path back at all" excuses a line: no rule
    # F walk can then cross it (formal A124, no_path_back_uncrossed).
    fr_rows = audit_fastrise(edges, back, chains, timing)
    if fr_rows:
        print()
        print("F'. a fast-rise line is filled before its input can fall again")
        print("-" * 78)
    fr_worst = None
    for base, n, t_fill, t_reuse, guard, margin in fr_rows:
        if margin is None:
            if t_fill == NO_PATH_BACK:
                print(f"  {base:<40} {t_fill}: no rule F walk crosses this line")
                continue
            print(f"  {base:<40} {t_fill} -- not audited")
            problems += 1
            continue
        if fr_worst is None or margin < fr_worst[0]:
            fr_worst = (margin, base)
        if margin < 0:
            problems += 1
            print(f"  {base:<40} {n:>2} links   filled {t_fill:>5}  "
                  f"reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   "
                  f"VIOLATION")
    for base, n, t_fill, t_reuse, guard, margin in sorted(
            (r for r in fr_rows if r[-1] is not None and r[-1] >= 0),
            key=lambda r: r[-1])[:3]:
        print(f"  {base:<40} {n:>2} links   filled {t_fill:>5}  "
              f"reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   ok")
    if fr_rows:
        print(f"  {len(fr_rows)} fast-rise lines audited; worst margin "
              f"{fr_worst[0] if fr_worst else 'n/a'} ps"
              f"{(' (' + fr_worst[1] + ')') if fr_worst else ''}")

    # ------------------------------- W: the mux acknowledge race (formal A121)
    # bd_mux / bdc_muxnN acknowledge input k with ack_k = C(j_k, z_ack), and
    # ctl_ack IS z_ack.  After a token through input j, z_ack's fall excites
    # ack_j to fall; the next token, through input k != j, can bring z_ack back
    # up through the select link (ctl_ack falls, its C node rises, its line,
    # ctl_req), join k, the mux's line(s) and the consumer.  If that rise
    # reaches ack_j's pin before ack_j's fall has gone round its own feedback,
    # ack_j holds 1: input j's link sees a lost or runt acknowledge.  No other
    # rule times it (formal A121 Q2: the only violation of its speed-independent
    # search with this assumption off; pre-existing in the one-line cell).  One
    # row per mux and ordered pair j != k: the earliest next rise of z_ack at
    # ack_j's pin against the latest fall there plus ack_j's loop (audit_mux_ack).
    w_sites = mux_ack_sites(jpath)
    if w_sites or w_sites is None:
        print()
        print("W. a mux input's acknowledge has fallen before z_ack can rise again")
        print("-" * 78)
    if w_sites is None:
        print(f"  {jpath.name}: no routed netlist, so no mux can be found -- not audited (a gap, not a pass)")
        problems += 1
    w_worst, w_n = None, 0
    for parent, kind, legs, why in w_sites or ():
        rows = []
        if why is None:
            rows, why = audit_mux_ack(edges, back, timing, legs)
        if why is not None:
            print(f"  {parent:<40} ({kind}) {why} -- not audited")
            problems += 1
            continue
        for j, k, t_rise, t_fall, loop, guard, margin in rows:
            w_n += 1
            if w_worst is None or margin < w_worst[0]:
                w_worst = (margin, parent)
            if margin < 0:
                problems += 1
            print(f"  {parent}.ack{j}.vs{k:<10} ({kind})  z_ack falls at ack{j} {t_fall:>6} "
                  f"+ loop {loop:>4}  rises again {t_rise:>7}  guard {guard:>4}  margin {margin:>7}   "
                  f"{'VIOLATION' if margin < 0 else 'ok'}")
    if w_sites:
        # no "margin N" in this line: corner_audit's parse_logs would read it as one more row (rule F's summary
        # is skipped there because F's rows come from f_rows; W's come from this log)
        print(f"  {len(w_sites)} mux(es), {w_n} ordered pair(s) audited; the worst row at "
              f"{w_worst[0] if w_worst else 'n/a'} ps{(' (' + w_worst[1] + ')') if w_worst else ''}")

    # ------------------------------------------------- L: the load rule (dc)
    # bd_link_dc only.  Its latch is transparent between tokens and the next
    # capture may come as soon as ld says the latch is loaded: lt rises, ld
    # one arc later, b one more (the request is already up), lt falls one
    # more, the latch closes one latch arc after that.  Against it: Q has to
    # have followed D through every bit -- lt's rise to the farthest bit plus
    # its own arc.  The enable net is on both sides, so its fanout skew mostly
    # cancels; what is measured is three LUT6 arcs and their wires against one
    # latch arc.  LDN (rtl/bd_link.v) lengthens the ld path when a route
    # needs it; no kernel has yet, so there is no knob to size, only a verdict.
    dcs = [ctl for ctl in controllers if dc_link_of(ctl) is not None]
    if dcs:
        print()
        print("L. the latch has followed its input before it can close again")
        print("-" * 78)
    for ctl in dcs:
        link = dc_link_of(ctl)
        label = pin_split(ctl)[0]
        lt = dc_node(edges, link, "ult")
        ld = dc_node(edges, link, "uld")
        enables = latch_enables(edges, ctl)
        insts = {pin_split(p)[0] for p, _ in enables}
        if lt is None or ld is None or not enables:
            print(f"  {label:<40} controller incomplete in the SDF -- not audited")
            problems += 1
            continue
        t_ld = timing.early(lt, link).get(ld)
        t_b = timing.early(ld, link).get(ctl)
        if t_ld is None or t_b is None:
            print(f"  {label:<40} lt -> ld -> b path not routed -- not audited")
            problems += 1
            continue
        lat_pins = [p for p, _ in enables]
        # closing: b -> ult -> the nearest bit, plus that bit's own arc
        t_close = t_ld + t_b + min(d_l + min((arc_later(p, q, a) for q, a in edges.get(p, ())),
                                             default=0)
                                   for p, d_l in latch_enables(edges, ctl, later=True))
        # following: lt -> the farthest bit, plus its arc and its feedback
        # wire, so Q holds D
        l_lt = timing.late(lt, link)
        t_follow = max(l_lt.get(p, 0) + max((a for _, a in edges.get(p, ())),
                                            default=0)
                       + loop_wire(edges, pin_split(p)[0])
                       for p in lat_pins)
        guard = req_guard(None, t_follow)
        margin = t_close - t_follow - guard
        if margin < 0:
            verdict = "VIOLATION -- add LDN to this link"
            problems += 1
        else:
            verdict = "ok"
        print(f"  {label:<40} {len(insts):>2} latch LUT(s)   "
              f"reclose {t_close:>5}  follow {t_follow:>5}  guard {guard:>4}  "
              f"margin {margin:>6}   {verdict}")

    # ---------------------------------------------- K: the capture rule (dc)
    # bd_link_dc only, and the rule that decides whether it can be used at
    # all.  A Muller link's latch is opaque between tokens and OPENS on the
    # request, so the data has the whole downstream handshake to arrive
    # (rule I is about the far end of that window).  The dc latch is the
    # other way round: transparent between tokens and CLOSED by the request,
    # so every bit has to have come through its LUT and round its feedback
    # wire before b -> lt -> its enable pin gets there.  That is a setup
    # check at the receiving link's pins that no other rule makes: rule A
    # holds at the SENDER's boundary and says nothing about the 32 data
    # wires and one request wire between the two cells.  Both halves are
    # taken as launched together from the sender's outputs -- the same
    # pairing as check_bundled, conservative by the sender's rule A lead --
    # and the request is whichever ub input shares the most of its name
    # with the drivers of the data.
    if dcs:
        print()
        print("K. the latch has captured its input before the request closes it")
        print("-" * 78)
    for ctl in dcs:
        link = dc_link_of(ctl)
        label = pin_split(ctl)[0]
        enables = latch_enables(edges, ctl)
        en_pins = {p for p, _ in enables}
        insts = {pin_split(p)[0] for p in en_pins}
        d_pins = latch_data_pins(back, insts, en_pins)
        d_drivers = {s for dp in d_pins for s in back.get(dp, ())
                     if not is_const(s)}
        b_inputs = [p for p in back if pin_split(p)[0] == pin_split(ctl)[0]
                    and not is_output(p)]
        outside = {s for p in b_inputs for s in back[p]
                   if not is_const(s) and not pin_split(s)[0].startswith(link + ".")}

        def shared(a, b):
            n = 0
            for x, y in zip(a.split("."), b.split(".")):
                if x != y:
                    break
                n += 1
            return n
        # The acknowledge is a uack tail or a bare `a`; whatever else feeds
        # b from outside is the request or the reset, and the reset shares
        # no name with the data.
        scored = sorted(((max((shared(pin_split(s)[0], pin_split(d)[0])
                               for d in d_drivers), default=0), s)
                         for s in outside
                         if not RE_DC_ACK.search(pin_split(s)[0])),
                        reverse=True)
        top = [s for n, s in scored if scored and n == scored[0][0] and n > 0]
        if not d_pins or len(top) != 1:
            print(f"  {label:<40} cannot tell the request from the "
                  f"acknowledge among b's inputs -- not audited")
            problems += 1
            continue
        req_src = top[0]
        t_req = timing.early(req_src).get(ctl)
        if t_req is None:
            print(f"  {label:<40} {pin_split(req_src)[0]} does not reach b "
                  f"-- not audited")
            problems += 1
            continue
        worst = None
        for p, d in latch_enables(edges, ctl, later=True):
            inst = pin_split(p)[0]
            t_close = t_req + d + min((arc_later(p, q, a) for q, a in edges.get(p, ())),
                                      default=0)
            for dp in d_pins:
                if pin_split(dp)[0] != inst:
                    continue
                for drv in back[dp]:
                    if is_const(drv):
                        continue
                    t_data = (dict(edges[drv]).get(dp, 0)
                              + max((a for _, a in edges.get(dp, ())),
                                    default=0)
                              + loop_wire(edges, inst))
                    guard = req_guard(None, t_data)
                    margin = t_close - t_data - guard
                    if worst is None or margin < worst[0]:
                        worst = (margin, guard, t_close, t_data, dp)
        if worst is None:
            print(f"  {label:<40} no data pin paired with the request "
                  f"-- not audited")
            problems += 1
            continue
        margin, guard, t_close, t_data, dpin = worst
        if margin < 0:
            verdict = (f"VIOLATION -- the request from "
                       f"{pin_split(req_src)[0]} needs {-margin} ps more lead")
            problems += 1
        else:
            verdict = "ok"
        print(f"  {label:<40} {len(insts):>2} latch LUT(s)   "
              f"close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  "
              f"margin {margin:>6}   {verdict}")
        print(f"  {'':<40} request {pin_split(req_src)[0]}, latest bit {dpin}")

    # ------------------------------------------------ B and C: the RAM boundary
    rams = [i for i, t in celltype.items() if t and "RAMB" in t]
    print()
    print("B. the RAM boundary, against the vendor's own setup windows")
    print("-" * 78)
    if not rams:
        print("  no RAM in this design")
    ram_ports = [(ram, "CLKARDCLK", T_SU, "usetup", "") for ram in rams]
    # port B (bd_mem2p): only where its clock is driven -- a bd_mem's port B is tied off and prints nothing here
    ram_ports += [(ram, "CLKBWRCLK", T_SU_B, "usetup_b", " port B") for ram in rams
                  if any(not is_const(src) for src in back.get(f"{ram}/CLKBWRCLK", ()))]
    # Each RAM's pins in `back`, found in one pass (nothing below adds to `back`), in place of one pass per port.
    ram_pins = {}
    if ram_ports:
        ramset = set(rams)
        for p in back:
            i = pin_split(p)[0]
            if i in ramset:
                ram_pins.setdefault(i, []).append(p)
    for ram, clkpin, tsu, setup_sfx, tag in ram_ports:
        clk = f"{ram}/{clkpin}"
        payload = sorted({p for p in ram_pins.get(ram, ())
                          if any(pin_split(p)[1].startswith(k) for k in tsu)})
        if clk not in back:
            print(f"  {ram}: clock pin not driven?")
            continue
        srcs = starts_reaching(back, clk, stops)

        def guard_of(p, t, tsu=tsu):
            port = pin_split(p)[1]
            for k, v in tsu.items():
                if port.startswith(k):
                    return v + SLACK + RAM_GUARD
            return 200 + SLACK + RAM_GUARD

        res = check(timing, srcs, payload, clk, guard_of)
        if res is None:
            print(f"  {ram}{tag}: no common source between the clock and the payload")
            print("        -- in this soak design the payload comes from outside")
            print("           the cell, so the setup window is the caller's to")
            print("           meet; tb_mem enforces it in simulation instead.")
        else:
            margin, guard, t_e, t_l, pin, s = res
            state = "ok" if margin >= 0 else "VIOLATION"
            if margin < 0:
                problems += 1
            print(f"  {ram}{tag}: clk {t_e} ps, latest payload {pin_split(pin)[1]} "
                  f"{t_l} ps, t_su {guard} -> margin {margin} ps  {state}")
            # Both arrivals are measured from this pin.  Print it: a setup
            # check is meaningless without saying what it is relative to, and
            # when the number moves it is usually the source that moved.
            print(f"  {'':<{len(ram)}}  both measured from {s}")
            # size the setup line that drives this clock
            setup = next((b for b in chains
                          if b.endswith(setup_sfx)
                          and ram.startswith(b.rpartition(".")[0] + ".")), None)
            if setup:
                nn = len(chains[setup])
                h, t = chain_endpoints(edges, back, chains[setup])
                chain_ps = None
                for st in srcs:
                    e = timing.early(st)
                    if h in e and t in e and nn:
                        chain_ps = e[t] - e[h]
                        break
                want, per, how = rule_b_links(nn, margin, link_ps.get(setup),
                                              list(link_ps.values()),
                                              chain_ps, hop)
                sized[setup] = want
                print(f"  {'':<{len(ram)}}  sized for this route: {want} links "
                      f"(one link is {per:.0f} ps here, {how})")

    print()
    print("C. clock-to-out: the acknowledge must trail the read data")
    print("-" * 78)
    co = [b for b in chains if b.endswith(".uco")]
    if not co:
        print("  no clock-to-out line in this design")
    for base in co:
        links = chains[base]
        head, tail = chain_endpoints(edges, back, links)
        # Pair each clock-to-out line with the RAM IN ITS OWN bd_mem instance,
        # the way rule B above already picks its setup line.  This used to be
        # `rams[0]`, which is right for one RAM and WRONG for a gang -- a
        # 32-bit port is two bd_mem instances, because RAMB18E1 carries 16 data
        # bits in x18 mode.
        #
        # The failure is worse than it looks.  The expectation was that pairing
        # umem1's chain with umem0's clock would find no path and print "cannot
        # pair", leaving half a wide port unaudited.  It does not: the two RAMs
        # share the port request, so a path EXISTS and the arithmetic goes
        # through.  Measured on build/pnr/bdcmem/soak.sdf, the old code reported
        # umem1's acknowledge trailing the clock by 5686 ps when against its own
        # clock it trails by 4891 -- margin overstated by 795 ps, and the
        # proposal that follows is 6 links where the route needs 7.
        #
        # So it is not a blind gate, it is a confident wrong answer in the
        # unsafe direction: a matched delay proposed SHORTER than its route
        # supports is a setup violation that no simulation with a perfect
        # protocol can show.
        parent = base.rpartition(".")[0]        # <...>.umemN
        own = [r for r in rams if r.startswith(parent + ".")]
        if len(own) > 1:
            print(f"  {base}: {len(own)} RAMs inside {parent} -- cannot tell "
                  f"which one this line belongs to")
            problems += 1
            continue
        ram = own[0] if own else None
        if not ram or head is None:
            print(f"  {base}: cannot pair with a RAM in its own instance "
                  f"({parent})")
            problems += 1
            continue
        srcs = starts_reaching(back, head, stops)
        best = None
        for s in srcs:
            e = timing.early(s)
            # the clock is the must-be-EARLIER leg (DO = clock + T_CO): its LATEST arrival (formal A113 Q-S1; it was
            # read from the same shortest table as the ack, which the corner sign-off's MIN twin made optimistic)
            l_ = timing.late(s)
            if tail in e and f"{ram}/CLKARDCLK" in l_:
                d = e[tail] - l_[f"{ram}/CLKARDCLK"]
                c_pair(base, s, tail, f"{ram}/CLKARDCLK", d, timing)
                if best is None or d < best:
                    best = d
        if best is None:
            print(f"  {base}: no path from the RAM clock to the acknowledge")
            continue
        margin = best - T_CO - SLACK
        want, per, how = rule_c_links(len(links), margin, link_ps.get(base),
                                      list(link_ps.values()), best)
        state = "ok" if margin >= 0 else "VIOLATION"
        if margin < 0:
            problems += 1
        sized[base] = want
        print(f"  {base}: {len(links)} links, ack trails the clock edge by "
              f"{best} ps, t_co {T_CO} -> margin {margin} ps  {state}")
        print(f"  {'':<{len(base)}}  sized for this route: {want} links "
              f"(one link is {per:.0f} ps here, {how})")

        # The same number bounds HOLD, which nothing else here audits
        # (formal A115 Q3; this replaces the "2x" bound, which assumed the
        # payload is released after the ack FALLS, and A114's 1x on fast-fall
        # lines).  The emitted ports (bdc/mem.py emit_port) select the RAM's
        # address / write data / we with an AND-OR mux on the slot request
        # (plain port) or the arbiter's grant, and the station drops its
        # request p_req = joined & ~done as soon as done rises -- which needs
        # this RAM's ack to RISE.  So the payload can change one path after
        # the ack rises, before it falls:
        #
        #   hold = t(payload changes) - t(ram_clk rises)
        #       >= (t(ack rises) - t(ram_clk rises)) + delta >= best + delta
        #
        # with delta the shortest path, over every arc and through storage,
        # from the ack to any payload pin of the same RAM (hold_delta).  Valid
        # on every line, fast-fall or not (1x is the case delta >= 0).  The
        # requirement is max(T_HOLD), as before (per pin it would be smaller).
        # delta is taken on the RAW arcs (formal A116), false arcs included:
        # the pruned graph assumes a LUT does not glitch on a pin its function
        # ignores, and a glitch at the payload mux select is exactly what
        # would corrupt the sampled payload.
        delta, dpin = hold_delta(raw, tail, ram)
        worst_hold = max(T_HOLD.values())
        if delta is None:
            problems += 1
            print(f"  {base}: hold not checked: no path from the acknowledge "
                  f"to a payload pin of {ram}")
            continue
        hold_lb = best + delta
        hstate = "ok" if hold_lb >= worst_hold else "TOO SHORT"
        if hold_lb < worst_hold:
            problems += 1
        print(f"  {'':<{len(base)}}  hold is bounded below by best + delta: "
              f"{hold_lb} ps vs {worst_hold} ps needed  {hstate}  (delta "
              f"{delta} ps on raw arcs: ack -> {pin_split(dpin)[1]}, formal A115 / A116)")

    # -------------------------------------------------- D: the select boundary
    print()
    print("D. the select is stable before the request edge that samples it")
    print("-" * 78)
    # Price the recommendation in links of THIS design's own delay chains.  A
    # recommendation is only ever acted on by adding links, so the unit has to
    # be what a link costs here -- see measure_delay_element and the note above
    # T_DELAY_RISE_FALLBACK for why the 56 ps this used to assume was not it.
    t_elem = sdf_delay_element(SDF)
    if t_elem is None:
        t_elem = T_DELAY_RISE_FALLBACK
        print(f"  element cost: no bd_delay chain in this design to measure, "
              f"falling back to {t_elem} ps/link -- recommendations below are "
              f"priced on another route's number, so treat them as indicative")
    else:
        print(f"  element cost: {t_elem} ps per bd_delay link, measured off "
              f"this route's own chains (median LUT arc + median hop)")
    consumers = select_consumers(jpath)
    if consumers is None:
        print(f"  no routed netlist at {jpath} -- select consumers cannot be "
              f"told apart from every other cell named the same thing without "
              f"it, so rule D did not run.  This is a gap, not a pass.")
    elif not consumers:
        print("  no bd_steer or bd_mux instance in this design")
    else:
        worst_pad = None
        pads = {}
        for kind, parent, req_pins, sel_pins in consumers:
            best = None
            for rp in req_pins:
                srcs = starts_reaching(back, rp, stops)
                for sp in sel_pins:
                    srcs |= starts_reaching(back, sp, stops)
                res = check_bundled(timing, srcs, sel_pins, rp, req_guard)
                if res is not None and (best is None or res[0] < best[0]):
                    best = res
            label = f"{parent} ({kind})"
            if best is None:
                print(f"  {label:<32} no source reaches both the select and "
                      f"the request that samples it -- not audited")
                continue
            margin, guard, t_e, t_l, sel_pin, req_src, sel_src = best
            # The fix goes on the REQUEST side, not the select side.  The
            # violation is "req arrived before s settled", and the only cure is
            # to move req later; delaying the link that SOURCES the select moves
            # s later too and makes the violation worse, not better.  bd_link's
            # DELAY pads req_out alone (bd_link.v:99), so the link named by
            # req_src is exactly the one whose knob moves the offending edge.
            #
            # Keying this on sel_src instead -- which an earlier version did --
            # produced a file naming nine links that all carried DELAY 0 and none
            # of the 24 that emit.py had already padded.  Two disjoint sets is
            # the signature of reading the wrong end of the boundary, and it is
            # worth stating here because both ends print two lines below and the
            # wrong one looks entirely plausible.
            m_link = RE_SEL_LINK.search(req_src)
            link = m_link.group(1) if m_link else None
            if margin < 0:
                need = math.ceil(-margin / t_elem)
                if link:
                    # Two consumers can share one link (a fork of the same
                    # condition), and they will not need the same padding.  The
                    # link can only have one length, so the worst wins.
                    pads[link] = max(pads.get(link, 0), need)
                verdict = (f"PAD by {need} bd_delay element(s) "
                           f"({t_elem} ps ea) -- VIOLATION")
                problems += 1
                worst_pad = need if worst_pad is None else max(worst_pad, need)
            else:
                slack = int(margin // t_elem)
                verdict = (f"{slack} bd_delay element(s) ({t_elem} ps ea) of slack"
                           if slack else "no slack, but not a violation")
            print(f"  {label:<32} req {t_e:>5}  sel {t_l:>5}  guard {guard:>4}  "
                  f"margin {margin:>6}   {verdict}")
            print(f"  {'':<32} latest select pin: {sel_pin}")
            # Same transparency rule A holds itself to: a bundled-channel
            # pairing has no shared start, so say what each side WAS measured
            # from, or the number means nothing when the route changes it.
            print(f"  {'':<32} paired as one bundled channel (no common source):")
            print(f"  {'':<32}   request from {req_src}")
            print(f"  {'':<32}   select  from {sel_src}")
        if PADS is not None:
            PADS.write_text(json.dumps(dict(sorted(pads.items())), indent=1))
            print(f"\n  wrote {len(pads)} per-link requirement(s) to {PADS} "
                  f"-- ADDITIONAL links, add to what each already carries")
        if worst_pad is not None:
            # State what this number IS before quoting it, because it reads like
            # a sizing result and is not one.  check_bundled's own docstring:
            # "this can report a violation that is not real -- a pessimistic
            # pairing"; "a failure here is a reason to look, not proof."  It
            # pairs the EARLIEST the request could leave against the LATEST the
            # select settles, treating every incoming net as launching at t=0,
            # so it discards whatever matched delay is already upstream.  On the
            # gcd build that is ~10 ns of it: this rule reports a 150 ps request
            # at a bd_steer whose request actually arrives around 10152 ps, and
            # calls 38 of 39 branches violations.
            #
            # MEASURED 2026-08-17, and the reason this warning exists: acting on
            # this number changes nothing.  Same netlist, same seed,
            # BDC_SELECT_PAD 4 vs 32 -- 96 versus 768 delay elements -- produced
            # a byte-identical failing mask on silicon (ok_sticky = 0xC61F,
            # 9 of 16 both times).  It cost area and ~15-20% latency on
            # branch-taking vectors and bought nothing.
            print(f"  worst case would need SELECT_PAD (bdc/emit.py) >= "
                  f"{worst_pad} to clear this SCREEN on this route")
            print( "  -- but this rule is a SCREEN, not a measurement.  It is "
                   "one-sided by construction")
            print( "     (check_bundled: earliest request vs latest select, "
                   "every input assumed to")
            print( "     launch at t=0), so it cannot see matched delay already "
                   "in the request path.")
            print( "     Confirm against rule A on the upstream cell before "
                   "changing any length:")
            print( "     on gcd, rule A passes every comparator with +2.0 to "
                   "+11.1 ns and says TIGHTEN.")
        # Not written to `sized`/--emit: the padding above prices the DEFICIT
        # measured on the winning path, which -- see the docstring on
        # select_consumers -- is frequently not even routed through the one
        # link SELECT_PAD actually controls.  Naming a macro here would claim
        # an attribution this pass did not establish.

    if EMIT is not None:
        lines = ["// GENERATED by verify/tighten.py -- do not edit, and do not",
                 "// check in as if it were a design constant.  These lengths",
                 "// belong to ONE route.  Anything that moves invalidates them,",
                 f"// including applying them.  Source: {SDF}",
                 ""]
        for k in sorted(sized):
            lines.append(f"`define {macro(k)} {sized[k]}")
        EMIT.parent.mkdir(parents=True, exist_ok=True)
        EMIT.write_text("\n".join(lines) + "\n")
        print()
        print(f"wrote {len(sized)} size(s) to {EMIT}")

    print()
    if problems:
        print(f"{problems} boundary/boundaries do not meet their constraint as "
              f"routed.")
        print("That is not a sizing result.  Re-place, or shorten the datapath;")
        print("padding a delay line is the last resort, never the first.")
        return 1
    print("Every boundary meets its constraint on this route.  The lengths "
          "above are what")
    print("the placeholders should become FOR THIS ROUTE and for no other -- "
          "they are")
    print("measurements, not design constants, and they expire the next time "
          "anything moves.")
    return 0


def list_audited():
    """--list-audited: the report is run in full but thrown away, and only the
    machine-readable census is printed.  Running it in full is the point -- the
    list has to be the cells rule A ACTUALLY audits, not a guess at which ones
    it would, or teeth.sh is back to picking a victim the gate never looks at.
    """
    import contextlib, io
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        main()
    for peak, parent, links in sorted(AUDITED, reverse=True):
        print(f"{macro(parent)} {parent} {peak}")
    return 0


if __name__ == "__main__":
    sys.exit(list_audited() if LIST else main())
