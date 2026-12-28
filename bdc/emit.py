#!/usr/bin/env python3
"""Stage 1 Phase 3: a parsed handshake graph -> bundled-data Verilog.

Every channel becomes three nets and nothing else:

    <v>_req    producer -> consumer
    <v>_ack    consumer -> producer
    <v>_data   producer -> consumer, absent entirely on a control channel

That is the whole data model, and it is only this simple because
--handshake-materialize has already guaranteed one producer and one consumer
per value.  Without that guarantee a channel would be a fan-out problem and
every op lowering would have to solve it again; with it, a channel is a bundle
of wires with exactly two ends.  bdc/AUDIT.md section 5 is where that
guarantee is checked rather than assumed.

WHAT THIS FILE REFUSES TO DO

Guess.  An op with no lowering here raises by name.  A width that cannot be
derived raises by name.  An arity the lowering does not cover raises by name.
The reason is the same one bdc/map.py's header gives: a wrong cell is a silent
miscompile, and every gate in this project measures topology and timing, not
arithmetic -- flow.sh will happily route the wrong circuit, and tighten.py will
happily prove its matched delays are long enough.  Nothing downstream would
catch it.  So the failure has to be here, and it has to be loud.

THE DELAY KEYS ARE THE PART MOST EASILY GOT WRONG

Every cell that carries a matched delay needs a `BD_SZ_*` override keyed on its
INSTANCE PATH, because verify/resize.sh and verify/teeth.sh drive a design only
by writing those defines and never by editing source.  Get the key right and
the name wrong -- key it on the module, say -- and resize.sh proposes lengths
under a name no source file reads: the tightening loop then reports success
having changed nothing, and every other gate still passes.  bdc/compute.py's
header records that exact failure being reached twice by different routes.

So the module here takes one `parameter DELAY_<inst>` per delay-bearing
instance and the emitted top spells `BD_SZ_UUT_<INST>` for each, matching
verify/tighten.py's own naming (macro('umem.usetup') -> BD_SZ_UMEM_USETUP).
The kernel module stays instance-name-agnostic; only the top, which knows what
it called the thing, spells the key.

Usage:
    python3 bdc/emit.py build/frontend/test_loop_free/comp/handshake_transformed.mlir
"""

import argparse
import collections
import heapq
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compute  # noqa: E402
import mem  # noqa: E402
import mirs_check  # noqa: E402  (the MIRS deadlock-class check, emit_func)

# Delay elements placed per pipeline stage in front of a SELECT (a cond_br
# condition or a mux control).  Overridable so the value can be swept against
# real hardware instead of argued about: BDC_SELECT_PAD=32 python3 bdc/emit.py ...
SELECT_PAD = int(os.environ.get("BDC_SELECT_PAD", "4"))
# Placeholder for a link's acknowledge-fall delay (bd_link.v DACK).  Rule H in
# verify/tighten.py sizes it per route; generous so the placeholder build
# passes and the search only ever shrinks.
ACK_PAD = int(os.environ.get("BDC_ACK_PAD", "6"))
# Placeholder for the request line between two stages of a bd_pipe (SDELAY),
# rule I's knob; the same generous-then-shrink arrangement.
STAGE_PAD = int(os.environ.get("BDC_STAGE_PAD", "3"))
# BDC_MERGE_OUT_LINK=inst[,inst...] (empty by default; the shipped build is byte-identical without it): put one
# bd_link stage between the named arbitrated control_merge (bdc_amerge) and the fork that splits its output into
# result and index, latching the index (and the result's data, if any).  A MEASUREMENT knob for the owner's
# second-latch lead (research/data/itercost/second_latch): the arbiter's output request is its granted input's, so it
# cannot return to zero before that input does; storage on its OUTPUT is the test of whether that is what keeps the
# loop counter ring changing polarity at the merge.  The index is a select, so the link's request delay defaults to
# SELECT_PAD, its acknowledge delay to ACK_PAD (macros DELAY_<INST>_OLINK / _OLINK_UACK; tighten/size them as usual).
MERGE_OUT_LINK = set(filter(None, os.environ.get("BDC_MERGE_OUT_LINK", "").split(",")))
# BDC_MERGE_RES_LINK=inst[,inst...] (empty by default; byte-identical without it): one bd_link on the RESULT branch of
# the named arbitrated merge's output fork (between `<inst>_f` and the result's consumer).  A MEASUREMENT knob for
# PROGRAM.md's 15 ns lead (research/data/fifteen): on xorshift that fork's acknowledge waits for the loop-control steer,
# which waits for the whole counter computation, so the select token's return-to-zero is coupled to the counter's
# rising pass; the timed event graph predicts this one latch removes every polarity change from the critical cycle.
# Request delay DELAY_<INST>_RLINK (default STAGE_PAD), acknowledge delay 0 for a control token (ACK_PAD otherwise).
MERGE_RES_LINK = set(filter(None, os.environ.get("BDC_MERGE_RES_LINK", "").split(",")))
# BDC_RING_COUNT_OLINKS=1 (off by default; byte-identical without it): ring_depths() counts the storage stage that
# BDC_MERGE_OUT_LINK puts on both of a merge's outputs and BDC_MERGE_RES_LINK on its result, so a ring that gets its
# floor of RING_MIN_STAGES from those links no longer needs a deeper bd_pipe elsewhere on it (research/data/fifteen).
RING_COUNT_OLINKS = os.environ.get("BDC_RING_COUNT_OLINKS", "0") == "1"
# BDC_FORK_OUT_LINK=chan[,chan...] (empty by default; byte-identical without it): one bd_link on the named OUTPUT channel
# of a fork (the channel's Verilog base name, e.g. n11__0), between the fork and that output's consumer.  A measurement
# knob for research/data/fifteen: a fork's acknowledge waits for all its consumers, so a consumer that joins with a slow
# token (a loop steer waiting for the loop compare) couples the fork's return-to-zero to that token; the latch decouples
# it.  Request delay DELAY_ULINK_<CHAN>_FOLINK (default STAGE_PAD), acknowledge delay ACK_PAD for data (0 for control).
FORK_OUT_LINK = set(filter(None, os.environ.get("BDC_FORK_OUT_LINK", "").split(",")))
# BDC_FORK_OUT_FASTFALL=1 (off by default; byte-identical without it): RFAST on every BDC_FORK_OUT_LINK link (the fast
# request fall BDC_LINK_FASTFALL gives bare links; rtl/bd_link.v RFAST, audited by verify/tighten.py rule F).  Separate
# from BDC_LINK_FASTFALL so builds made before it keep their emitted text.  research/data/fifteen lever 9: on xorshift
# without the merge olink, the rounds ring's latch on n11__0 binds through its slow request fall.
FORK_OUT_FASTFALL = os.environ.get("BDC_FORK_OUT_FASTFALL", "0") == "1"
# BDC_MERGE_RES_DEPTH=N (default 1; byte-identical at 1): the BDC_MERGE_RES_LINK stage is a bd_pipe of N stages
# (SDELAY DELAY_<INST>_RLINK_SDELAY, default STAGE_PAD).  research/data/fifteen lever 9: without the merge olink, the
# arbiter's output return-to-zero waits for the result latch's, which waits for the loop steer; a second stage lets the
# first empty while the steer holds the second.
MERGE_RES_DEPTH = int(os.environ.get("BDC_MERGE_RES_DEPTH", "1"))
# BDC_SPLIT_SOURCES=1 (off by default; byte-identical without it): a `source` whose token is FORKED to several constants
# (Dynamatic shares one source between the literals of a block: collatz's source2 -> fork5 -> {true, 1 -> fork6 -> five
# readers}) is replaced by one source + constant per reader, so each literal has one reader and compute_fusion folds it
# into its fused region like every unshared literal (no channel, no join input).  Why: the shared fork cannot take the
# next token before EVERY reader has acknowledged, so the readers' return-to-zero is coupled across the loop body;
# research/data/eventgraph/search_all.md (subagent graphsearch): the critical cycle runs through such a fork on 7 of 11
# automatic collatz / ipow / collatz64 routes (0.5-2.9 ns of the period in the timed event graph).  Only where it is the
# same function: every reader is a fused-able op with another operand that is NOT a source's literal (so it fires once
# per arrival of that operand, and an infinite stream of one value in place of another infinite stream of the same value
# changes nothing it computes), or a sink (dropped with its literal: a lone source -> sink pair would oscillate).  A tree
# with any other reader is left as it is.  split_shared_sources() below.
SPLIT_SOURCES = os.environ.get("BDC_SPLIT_SOURCES", "0") == "1"
# BDC_NO_LINK=ulink_<chan>[,...] (empty by default; byte-identical without it): drop the named links from the link set
# before ring_depths() runs, so a ring that needs storage still gets it (ring_depths deepens another link on it, or
# refuses).  A measurement knob for research/data/fifteen: a rule-1 (measurability) link on a loop's ring costs a
# C-element and its request delay every iteration; without it verify/tighten.py loses that start point, and the full
# gate, not the rules, decides whether the design is still correct.
NO_LINK = set(filter(None, os.environ.get("BDC_NO_LINK", "").split(",")))
# BDC_SPEC_INC=inst:k:nshort[,...] (empty by default; byte-identical without it): speculative completion on a fused
# `addi x, 1` unit (research/data/fifteen/speculative.md, Nowick 1996).  The unit gets a second, short request line
# (DELAY_SHORT, sizes key BD_SZ_<INST>_SHORT, default nshort) beside the full one, and a LUT3 picks the long line when
# the low k bits of x are all ones (this increment carries past bit k) or all zeros (the previous one did, and the
# carry chain still has to discharge): abort = &x[k-1:0] | ~|x[k-1:0].  Both lines fall fast from the join.
SPEC_INC = {}
for _item in filter(None, os.environ.get("BDC_SPEC_INC", "").split(",")):
    _i, _k, _n = _item.split(":")
    SPEC_INC[_i] = (int(_k), int(_n))

def load_select_pads():
    """Per-instance select padding, in bd_delay elements, from a JSON file.

    Set BDC_SELECT_PADS to a path holding {"ulink_n120": 12, ...}.  The
    intended producer is verify/tighten.py run against a routed SDF: it knows
    the actual arrival skew between a select's request and its value on the
    route that was actually built, and a global constant does not.

    Missing file is an ERROR, not a fallback.  Silently reverting to the
    constant would produce a build that looks sized and is not -- the same
    failure mode flow.sh's BD_SIZES comment warns about, where every gate
    passes on a design that ignored its own measurements.
    """
    path = os.environ.get("BDC_SELECT_PADS")
    if not path:
        return {}
    with open(path) as f:
        raw = json.load(f)
    out = {}
    for k, v in raw.items():
        n = int(v)
        if n < 0:
            raise ValueError(f"select pad for {k!r} is negative: {n}")
        out[str(k)] = n
    return out


from hs import parse  # noqa: E402
from map import Table, Unmapped  # noqa: E402


class EmitError(Exception):
    """A construct this emitter will not guess at.  Always names the op."""


# Internal channels to bring out as read-only probe ports.  Set by --probe or
# by BDC_PROBE in the environment, so a build script can turn the probe on
# without the emitter's caller learning a new flag.  See the long comment at
# the probe-port block in emit_func for what a probe is and is not.
PROBE = [p for p in os.environ.get("BDC_PROBE", "").split(",") if p]

# --host-mem / BDC_HOST_MEM=1: a HOST PORT on every memory, so a test harness
# can fill an array before a call and read it back after one (suiteb,
# 2026-11-17; research/data/suite/bench/README.md).  Off, nothing changes: the
# output is byte-identical to before this existed, and so it is for any kernel
# without a memref argument even when it is on.  On, each mem_controller's
# plain port gets ONE MORE one-hot slot, the last one, wired to six new kernel
# ports per memref argument, in signature order:
#
#     <m>_host_req  in     <m>_host_addr[AW-1:0]  in    <m>_host_we  in
#     <m>_host_ack  out    <m>_host_wdata[DW-1:0] in    <m>_host_rdata[DW-1:0] out
#
# It is the bdc_memport's own slot protocol and nothing else: four-phase on
# req/ack, addr/wdata/we bundled by req, rdata valid while ack is high.  The
# ack is the port's SHARED acknowledge, so the host sees the kernel's accesses
# too -- which is how it can wait for the port to be quiet before it asks.
# No new cell and no arbiter: the one-hot obligation the plain port puts on
# its caller is discharged by the harness, which only drives this slot while
# the kernel is between calls (cells/hw/gen_bench.py refuses a host access
# while a batch is running or the kernel is held in reset).  The port's
# simulation check still fires if anyone breaks that.
HOST_MEM = os.environ.get("BDC_HOST_MEM", "0") == "1"
# BDC_MEM_NOCAP=1: a load on an arbitrated port WITHOUT its capture latch (bdc/mem.py CAPTURE) -- the negative
# control of the load-first lowering (_resolve_mem_accessors), never for a build anyone believes.
MEM_NOCAP = os.environ.get("BDC_MEM_NOCAP", "0") == "1"
# BDC_MEM_TOKLINK=1 (opt-in, 2026-11-29; unset: byte-identical): a bd_link on the program-order token of a load-first
# chain (LS: the load's completion is the store's token), for a controller whose both accessors Dynamatic's dependence
# analysis marked `mem_interface<MC>` with no `handshake.deps` (see _mc_marked). Without it the store station
# acknowledges that token only at its own port-quiet (bdc/mem.py `hold`), so the load station takes the next address only
# after this iteration's store has landed: an in-place loop runs load, compute, store, next load, one after the other,
# whatever its control does (research/data/storetoken/README.md, "=2"). With the latch the load's completion is taken when
# the latch closes; the next load may then be issued while this store waits for the port, and the two meet at the
# arbiter in either order. Which order they take is what the analysis vouches for: a store of iteration k and a load of
# iteration k+1 touch different words (else it reports a dependence and the array gets an LSQ, which bdc refuses).
# The latch holds one token, so a load can run at most one iteration ahead of its store (the load of k+2 waits for the
# store of k). Nothing here helps unless the loop's control stops waiting for the store too (BDC_STORE_LOOPTOKEN=2).
# Negative control: kernels/rawdep (a read-after-write across iterations) with its deps list stripped.
MEM_TOKLINK = os.environ.get("BDC_MEM_TOKLINK", "0") == "1"
# BDC_MEM_2PORT=1 (opt-in, 2026-11-30; unset: byte-identical): an arbitrated controller whose slot 0 is a load and
# slot 1 a store, both `mem_interface<MC>` with no `handshake.deps` (_mc_marked), gets bdc/mem.py's TWO-PORT port: the
# load (and the bench's host slot) on RAMB18 port A, the store on port B (cells/rtl/optin/bd_mem2p.v), no arbiter
# between them. Why: under BDC_STORE_LOOPTOKEN=2 + BDC_MEM_TOKLINK an in-place loop is bound by its one port's
# load-then-store sequence (graph bounds, research/data/storetoken/README.md 2026-11-30: test_stdint's FIFO route -31 %
# with three links one stage deeper, image_resize v14 -40 %). The ordering the arbiter gave for free is then the
# token chain's (the store's token is its own load's completion) and the analysis's (a store of k and a load of k+j
# touch different words); a same-word overlap at the RAM is what would break, and cells/sim/bd_prims_sim.v reports it
# (RAMB18 COLLISION). Formal asked (research/FOR-FORMAL.md 2026-11-30). Rule B for port B's lines and port B in the GLS
# RAM model are not written yet: RTL only until they are.
MEM_2PORT = os.environ.get("BDC_MEM_2PORT", "0") == "1"
# The tree chain L L S that M3 latches (tree_tl), under BDC_MEM_2PORT, gets bdc/mem.py's emit_port_2p_arb: its two loads
# arbitrated on RAMB18 port A (the host slot outside the arbiter), its store alone on port B, as Dynamatic's memory
# controller puts loads and stores on two ports. ADOPTED 2026-12-24 as a fix (no knob): A/B memtree2p_ab vs the v34
# refresh, tm10 0.892 / tm18 0.839 kwin geomean, 8 / 8 PASS CLEAN, 0 collisions (research/data/heldout5/); formal A120
# (A104's two-port model covers it; "store last" is implied by the [load, load, store] check below).
# BDC_PSTORE (was a knob, opt-in, 2026-12-06, a testbed: research/data/twostore): the predicated form's
# second store, a[go ? j1 : j] = go ? x2 : x1 (research/data/storepred/fill_x2.c), becomes a PREDICATED store: it writes
# a[j1] = x2 when go and nothing otherwise (bdc/mem.py pstore: p_we = the guard). Off the path it only repeated the
# first store's write (the same word, the same value, the same block execution), so dropping that write changes no
# memory state. Matched only exactly (pstore_rewrite): one controller, two stores in one block, the second's address and
# data each a select whose false arm is the first store's own operand (the same fork root) and whose conditions share a
# root, and Dynamatic's deps list of the pair naming only each other at distance 0 -- the alias the off-path repeat
# makes. The deps are dropped: with the repeat gone, the pair's remaining same-word question is the kernel's own, and
# since 2026-12-06 (research/data/storegen) pstore_rewrite PROVES it (before, this knob asserted it): store0's address
# and store1's own address each keep one constant bit 0 in every token (addr_bit0), and the two bits differ; a pair
# not proven is left as it was. (fill's dead-on-exit form, research/data/deadsel, is proven: j's bit 0 is 1, j1's 0;
# twostore's fill_x2, whose j holds `j1 + (7 & m)`, is not.)
# With BDC_MEM_2PORT the pair then goes unchained onto the RAM's two ports (store0 and the host on A, store1 on B).
# ADOPTED 2026-12-06 (no knob: PROGRAM, owner 2026-12-03 18:30 "a fix is just fixed"): the A/B suite13t_s5a_v21sg (fill
# as the frontend makes it, research/data/storegen RESULT: -30.2 % call latency against v20 on 4 seeds, every seed
# faster) met its rule. pstore_rewrite runs whenever BDC_MEM_2PORT does (the predicated store is built only there);
# with both on, all 111 flow fixtures emit byte-identically to the knob unset (research/data/storegen/adopt.txt).
# BDC_PSTORE_NEG=addr: THE NEGATIVE CONTROL, WRONG ON PURPOSE -- the predicated store keeps the FIRST store's address
# (the address select's false arm) instead of its own, so with the guard on it writes a[j] = x2 on port B while port A
# writes a[j] = x1: a same-word write on both ports (RAMB18 COLLISION in the RTL model) and a[j1] never written.
PSTORE_NEG = os.environ.get("BDC_PSTORE_NEG", "")
# BDC_MEM_BANK (was a knob, opt-in, 2026-12-06, a testbed: research/data/bank): a controller with FOUR
# accessors -- load, store, load, store in program order, one block, all MC with no deps (fe_unroll's x2 copies of an
# in-place loop, FE_UNROLL_MEMOK=1) -- whose addresses addr_bit0 PROVES split by parity (the first pair's bit 0 one
# constant, the second pair's the other) gets bdc/mem.py's BANKED two-port port: two RAM gangs, bank b holding the
# words whose address has bit 0 = b at index addr >> 1, each bank's load on its port A and store on its port B, the pair
# chained load-first as BDC_MEM_2PORT's one pair is (token, BDC_MEM_TOKLINK latch, BDC_STORE_OPLINK). The two pairs
# never touch one word (the proof), so nothing orders them against each other; within a bank the order is the 2PORT
# pair's. The bench's host slot reaches both banks' port A (its write enable per bank by its address bit 0, its read
# data muxed by it: payload only, no request gated). Needs BDC_MEM_2PORT=1. Anything else with four accessors is still
# refused.
# ADOPTED 2026-12-06 (no knob): suite13t_s5a_v21bk (image_resize unrolled x2 into two banks, research/data/bank RESULT:
# -45.9 % call latency against v20 on 4 seeds) met its rule. Taken whenever BDC_MEM_2PORT is on. No flow fixture has
# the shape until fe_unroll makes it (FE_UNROLL_MEMOK, A/B suite13t_s5a_v21um_a / _b): all 111 emit byte-identically.
# BDC_TREE_NEG=nochain: THE ARBITER TREE'S NEGATIVE CONTROL, WRONG ON PURPOSE -- a controller with more than two
# accessors gets its tree but NO token chain (every station plain), so only the dataflow and the arbiters' whims order a
# block's accesses: a dependence the chain was carrying (research/data/tree: test_memory_5's a[i-1] read after the
# previous trip's write) can read a stale word. The deps check still passes (it trusts the chain this switch removes),
# and the chain-order monitor is still emitted, so it is seen to fire.
# BDC_MEM_SL_NEG=1: THE STORE-BEFORE-LOAD FORK'S NEGATIVE CONTROL, WRONG ON PURPOSE (2026-12-08) -- a 2-way arbitrated port
# whose first accessor is a store with a completion channel and whose second is a LOAD gets two plain stations: no token,
# no fork (the store's completion goes to its block's join alone), so the load may take the port before the store of
# its own trip and read a stale word (kernels/sl_raw: c[i] == b[i]). The deps check still passes: it trusts the chain this
# switch removes. Never for a build anyone believes.
MEM_SL_NEG = os.environ.get("BDC_MEM_SL_NEG", "0") == "1"
TREE_NEG = os.environ.get("BDC_TREE_NEG", "")
if TREE_NEG not in ("", "nochain"):
    raise SystemExit(f"BDC_TREE_NEG={TREE_NEG!r}: nochain or unset")
# BDC_MEM_BANK_NEG=keepbit: THE NEGATIVE CONTROL, WRONG ON PURPOSE -- the kernel's slots index their bank by the WHOLE
# address (bit 0 kept, bdc/mem.py emit_port_2p_bank keepbit) while the host's slot drops it: the kernel's word j lands
# in the host's word 2j + bank, so half the words the host reads back were never written. (A first control, swapping
# the pairs' banks, PASSED and is not one: on an elementwise in-place kernel a one-to-one relabelling of words is
# invisible -- each pair stores to the cell its own load read. research/data/bank/README.md.)
MEM_BANK_NEG = os.environ.get("BDC_MEM_BANK_NEG", "")
if MEM_BANK_NEG not in ("", "keepbit"):
    raise SystemExit(f"BDC_MEM_BANK_NEG={MEM_BANK_NEG!r}: keepbit or unset")
# BDC_STORE_OPLINK=N (opt-in, 2026-11-30; unset / 0: byte-identical): N link stages on the address and data operands of
# the store of an in-place LS controller whose both accessors are MC with no deps (the BDC_MEM_TOKLINK shape). A store
# station acknowledges its operands only at its own port-quiet (bdc/mem.py `hold`), so without a latch the loop's value
# rings that feed it (rawdep / fill: a fork of i straight into the store's address) wait for every store to land; with
# one they are released when the latch closes. Graph bound on test_stdint's FIFO route: the store acknowledging at issue
# -11.7 %, -37 % with a second port (research/data/storetoken/README.md). The order this gives up -- a load of k+1
# reaching the RAM before the store of k -- is the analysis's to vouch for (no deps), as for TOKLINK; formal asked
# (research/FOR-FORMAL.md 2026-11-30). Negative control: kernels/rawdep2 with its deps list stripped.
STORE_OPLINK = int(os.environ.get("BDC_STORE_OPLINK", "0") or 0)
# BDC_MEM_TOKLINK_DEPTH=D (opt-in, 2026-11-30; default 1: byte-identical): the BDC_MEM_TOKLINK latch becomes a D-stage
# bd_pipe, so a load may run up to D iterations ahead of its store (at 1 the load of k+2 waits for the store of k). The
# premise is TOKLINK's at distance D (formal asked, research/FOR-FORMAL.md 2026-11-30).
MEM_TOKLINK_DEPTH = int(os.environ.get("BDC_MEM_TOKLINK_DEPTH", "1") or 1)


def _acc_name(node):
    """An access's handshake.name (Dynamatic's deps lists name accesses by it)."""
    v = node.attrs.get("handshake.name")
    return str(getattr(v, "value", v))


def _mc_marked(node):
    """True when Dynamatic's dependence analysis marked this access `mem_interface<MC>` and gave it no dependence list
    (`handshake.deps`, its MemDependenceArrayAttr; a force-mc fixture keeps the list beside an MC marking)."""
    a = node.attrs.get("handshake.mem_interface")
    return (getattr(a, "raw", None) == "#handshake.mem_interface<MC>"
            and not any(k.split(".")[-1] == "deps" for k in node.attrs))


# Verilog keywords that a Dynamatic argName/resName can collide with.  `end`
# is not hypothetical: it is the resName of every kernel's completion channel.
RESERVED = {
    "end", "begin", "module", "wire", "reg", "input", "output", "inout",
    "assign", "always", "initial", "parameter", "localparam", "generate",
    "endmodule", "case", "default", "function", "task", "and", "or", "not",
    "buf", "xor", "nand", "nor", "xnor", "if", "else", "for", "while",
}


def host_base(func, memref_ssa):
    """The port base of a memref argument's host port (HOST_MEM): `<m>_host`."""
    for arg in func.args:
        if arg.ssa_name == memref_ssa:
            return portname(arg.name) + "_host"
    raise EmitError(f"memref %{memref_ssa} is not an argument of @{func.name}")


def vname(ssa):
    """An SSA value name as a Verilog identifier.

    `#` becomes a DOUBLE underscore so that %1#0 and %1_0 -- both of which
    Dynamatic emits -- cannot collide on a single underscore.  emit_func
    asserts the whole mapping is injective rather than trusting this.
    """
    s = ssa.lstrip("%").replace("#", "__")
    s = re.sub(r"[^A-Za-z0-9_]", "_", s)
    return ("n" if s[:1].isdigit() else "n_") + s


def _needs_prefix(s):
    """True if S takes portname()'s "p_": a reserved word, a non-letter start, or "p_" + a name that does (so the
    prefix stays one-to-one: `end` -> p_end, and bicg's memEnd result for its memref `p`, itself named `p_end`,
    -> p_p_end rather than a second p_end; any other name, i.e. every name a circuit routed before this had, is
    unchanged)."""
    return s in RESERVED or not s[:1].isalpha() or (s.startswith("p_") and _needs_prefix(s[2:]))


def portname(name):
    """A function argName/resName as a Verilog port base."""
    s = re.sub(r"[^A-Za-z0-9_]", "_", name)
    if _needs_prefix(s):
        s = "p_" + s
    return s


def instname(node, index):
    """An instance name, from Dynamatic's own handshake.name where it exists.

    Using their name rather than a counter is not cosmetic: it is what makes a
    BD_SZ key traceable back to a line of MLIR, and what keeps the key stable
    when an unrelated op is added earlier in the function.  A key that moves
    when the graph changes would silently re-point a measured delay length at
    a different cell.
    """
    name = node.attrs.get("handshake.name")
    if isinstance(name, str) and name:
        return "u" + re.sub(r"[^A-Za-z0-9_]", "_", name)
    return f"u{node.op}_{index}"


# ---------------------------------------------------------------------------
# Widths
#
# A channel is (width, is_control).  Control is width 0 and is NOT the same as
# width 1: a control channel has no data net at all, and the bd-config
# convention (W=1, inputs tied low, output dangling) exists precisely so that
# cells needing a width can be handed one without a data net existing.

CONTROL = (0, True)


def _atoms(sig):
    """Every top-level `<...>` in a type clause, decoded.

    `<i32>` -> (32, False);  `<>` -> (0, True).  Anything else raises: an
    unrecognised channel type is exactly the case where guessing a width
    produces a circuit that routes and computes the wrong thing.
    """
    out, depth, start = [], 0, None
    for i, ch in enumerate(sig):
        if ch == "<":
            if depth == 0:
                start = i
            depth += 1
        elif ch == ">":
            depth -= 1
            if depth == 0:
                out.append(sig[start:i + 1])
    decoded = []
    for a in out:
        inner = a[1:-1].strip()
        if inner == "":
            decoded.append(CONTROL)
        elif re.fullmatch(r"i\d+", inner):
            decoded.append((int(inner[1:]), False))
        else:
            raise EmitError(f"unrecognised channel type {a!r} in type clause "
                            f"{sig!r} -- add a rule, do not assume a width")
    return decoded


def _result_atoms(sig):
    """The result half of a type clause: everything after ` to `, if present."""
    parts = re.split(r"\bto\b", sig)
    return _atoms(parts[-1])


def _known(chs):
    """The first operand width that is already resolved, or None.

    A merge, a mux and a cond_br all produce the width their data operands
    carry, and those operands all carry the SAME width -- the IR would be
    ill-typed otherwise.  So any one of them that is already known answers the
    question, and insisting on a particular one is what deadlocks a loop: in
    gcd the first data input of the loop-header mux is the value coming back
    around the loop, whose width is exactly what is being asked for.  Taking
    whichever input is known breaks that ring at the one place it is not
    actually circular -- the input coming in from outside the loop.
    """
    return next((c for c in chs if c is not None), None)


def result_channels(node, operand_ch):
    """The (width, is_control) of each of `node`'s results.

    Explicitly per-op.  A generic rule does not exist -- `cmpi`'s type clause
    spells its OPERAND type and never mentions the i1 it produces, while
    `control_merge`'s spells both results after a `to`.  Anything not listed
    raises by name.

    An entry of `operand_ch` may be None, meaning that operand's width is not
    known yet.  A rule that needs it returns None in that result's place and
    the caller tries again later; a rule that does not need it -- and several
    genuinely do not -- answers straight away.  Returning None is NOT a way to
    express "unknown width": it means "ask me again", and the fixpoint fails
    loudly if the answer never arrives.
    """
    op = node.op
    nres = len(node.results)

    if op in ("fork", "lazy_fork"):
        return [operand_ch[0]] * nres
    if op == "source":
        return [CONTROL]
    if op == "constant":
        value = node.attrs.get("value")
        t = getattr(value, "type", None)
        if isinstance(t, str) and re.fullmatch(r"[iu]\d+", t):
            return [(int(t[1:]), False)]
        return [_result_atoms(node.type_sig)[-1]]
    if op == "cmpi":
        return [(1, False)]
    if op in ("addi", "subi", "muli", "andi", "ori", "xori",
              "shli", "shrsi", "shrui") or op in compute.MINMAX:
        return [operand_ch[0]]
    if op in compute.DIV:
        # divui / divsi / remsi (and remui, which Dynamatic's dialect lacks): the dividend's width, as for the
        # other binary ops (HandshakeArithOps.td fixes all three at i32; bdc/compute.py div_datapath is
        # width-generic).
        return [operand_ch[0]]
    if op == "select":
        return [operand_ch[1]]
    if op == "cond_br":
        return [operand_ch[1], operand_ch[1]]
    if op in ("br", "buffer"):
        return [operand_ch[0]]
    if op == "merge":
        return [_known(operand_ch)]
    if op in ("trunci", "extui", "extsi"):
        # `trunci %19 : <i32> to <i1>` -- the width that matters is the one
        # after the `to`, and it is the only place it appears.  These are the
        # ops bdc/compute.py's header deliberately refuses: a slice or a
        # concatenation is wire, not logic, so it is lowered here and gets no
        # compute unit and no matched delay.
        return [_result_atoms(node.type_sig)[-1]]
    if op == "mux":
        return [_known(operand_ch[1:])]
    if op == "control_merge":
        atoms = _result_atoms(node.type_sig)
        if len(atoms) != 2:
            raise EmitError(f"control_merge type clause {node.type_sig!r} did "
                            f"not yield a (result, index) pair")
        return atoms
    if op in ("sink", "end"):
        return []
    if op == "join":
        return [CONTROL]
    if op in ("load", "store"):
        # `<i10>, <i32>, <i10>, <i32>` -- (addr-in, data-in, addr-out,
        # data-out) atoms in that fixed order regardless of load vs store;
        # the results are always (addressResult, dataResult).  addressResult
        # is absorbed into the owning mem_controller (see _op_load/_op_store)
        # but still needs a real width for the fixpoint.
        atoms = _atoms(node.type_sig)
        if len(atoms) != 4:
            raise EmitError(f"{op} type clause {node.type_sig!r} has "
                            f"{len(atoms)} atom(s), expected 4 (addr-in, "
                            f"data-in, addr-out, data-out)")
        if (op == "store" and len(node.results) == 3
                and node.results[2].endswith(STORE_DONE_SFX)):
            # store_completion_rewrite's third result: the access completing.
            return atoms[2:4] + [CONTROL]
        if op == "load" and len(node.results) == 3 and node.attrs.get("bdc.xtok") is True:
            # mem_xblock_rewrite's third result: the load completing, the controller's next program-order token
            return atoms[2:4] + [CONTROL]
        if len(node.results) != 2:
            raise EmitError(f"{op} at line {node.src_line} has "
                            f"{len(node.results)} result(s), expected 2 "
                            f"(addressResult, dataResult)")
        return atoms[2:4]
    if op == "mem_controller":
        # '(...) -> (...)' -- everything left of '->' is inputs (memref,
        # memStart, the accessor group, ctrlEnd); everything right of it is
        # the data result(s) this controller hands back to its load
        # accessor(s), one atom per result other than the trailing memEnd.
        if not node.results:
            raise EmitError(f"mem_controller at line {node.src_line} has no "
                            f"results; expected at least memEnd")
        n_out = len(node.results) - 1
        parts = node.type_sig.split("->", 1)
        if len(parts) != 2:
            raise EmitError(f"mem_controller at line {node.src_line}: type "
                            f"clause {node.type_sig!r} has no '->' "
                            f"separating inputs from outputs")
        out_atoms = _atoms(parts[1])
        if len(out_atoms) != n_out:
            raise EmitError(f"mem_controller at line {node.src_line}: type "
                            f"clause promises {len(out_atoms)} data "
                            f"result(s), node has {n_out} (results minus "
                            f"memEnd)")
        return out_atoms + [CONTROL]
    raise EmitError(f"no width rule for handshake op {op!r} -- add one to "
                    f"result_channels(), do not assume")


# ---------------------------------------------------------------------------
# Generated helper cells
#
# The arbitrated merge is not a cell in cells/rtl/ and cannot be: the library
# is frozen, and what is needed is a composition of three cells that already
# exist.  bdc/AUDIT.md section 1 fixes the composition -- "a data-carrying
# arbitrated merge adds bd_merge's select LUT, data mux and matched delay on
# R0" -- and the arbiter's own header fixes why bd_merge itself is the wrong
# cell to stack on top: bd_arbiter ALREADY merges the two requests (R0 = g1 +
# g2) and already returns both acknowledges (A1 = C(g1,A0)), so putting a
# bd_merge behind it would acknowledge every token twice.

AMERGE_HEADER = """
// ---------------------------------------------------------------------------
// bdc_amerge -- two channels in, one out, arbitrated.
//
// handshake.merge does NOT promise its inputs are exclusive and bd_merge
// REQUIRES it, so every multi-input merge gets an arbiter.  Unconditionally:
// bdc/AUDIT.md section 1 records the decision not to prove exclusivity and
// skip it, on the owner's call, with the exposure measured in
// cells/verify/MTBF.md taken as sufficient.
//
//     bd_arbiter    r1/r2 -> R0, and the two acknowledges
//     bd_datamux    the winner's data, selected by the grant
//     uor + udly    the matched delay that makes the data valid before R0
//
// The grants are levels off the same state node R0 is a function of, so g2
// and R0 leave the arbiter together and the mux output is NOT valid when R0
// rises.  That is what the delay is for, and it is the whole bundling
// obligation of this cell.
//
// `uor` is a pass-through LUT1 and it is load-bearing: verify/tighten.py
// finds the cells it must audit by looking for `<cell>.uor`, and its own
// comment says why keying off the delay chain instead was wrong -- bd_delay
// #(.N(0)) is a bare wire, so the cell that most needs auditing would leave
// nothing in the netlist to find and be skipped in silence.  It costs
// nothing: a LUT1 in front of a LUT1 chain is one more link of that chain,
// so DELAY is one shorter to compensate.
// ---------------------------------------------------------------------------
"""


def _ports(n, dw, kind):
    """The N repeated channel ports, as Verilog text."""
    pad = "     " if dw > 9 else "      "
    out = []
    for k in range(n):
        out.append(f"""     input  wire             {kind}{k}_req,
     output wire             {kind}{k}_ack,
     input  wire [{dw - 1}:0]{pad}{kind}{k}_data,
""")
    return "\n".join(out)


def _index_expr(n, sig):
    """Winner index from the per-stage grants, as a priority chain.

    Stage k's grant is only meaningful when no LATER stage won, because a
    later stage that granted is still holding its A0 low and stage k's own
    grant is whatever it was when it last fired.  Reading them newest-first
    is what makes the stale ones unreachable rather than merely unlikely.
    """
    iw = max(1, (n - 1).bit_length())
    expr = f"{iw}'d0"
    for k in range(1, n):
        expr = f"{sig}[{k}] ? {iw}'d{k} : ({expr})"
    return iw, expr


def _data_mux(n, dw, sel, name):
    """z_data as a chain of conditionals on `sel`."""
    expr = f"{name}0_data"
    for k in range(1, n):
        expr = f"({sel} == {k}) ? {name}{k}_data : ({expr})"
    return expr


def emit_amerge(width, n=2):
    """The N-input arbitrated data merge, as a module.

    N inputs is a CASCADE of two-input bd_arbiters, not a balanced tree: each
    stage arbitrates the accumulated winner so far against one more input, so
    stage k's R0/A0 is stage k+1's r1/A1.  A cascade because that is the shape
    whose grant decoding is a priority chain over the stage grants -- a
    balanced tree needs the same number of arbiters and gives an encoding that
    is harder to argue about, for a fairness gain that is not measured
    anywhere and is not what this cell is for.

    At n=2 this reduces to exactly one bd_arbiter with index = g2, which is
    the circuit that was here before N inputs existed.

    Fairness across the cascade is deliberately not claimed: input 0 goes
    through every stage and input n-1 through one, so a saturated input n-1
    can starve input 0.  handshake.merge makes no fairness promise for this to
    violate, and the graphs this backend sees have at most three predecessors
    on a control_merge.  If a kernel ever depends on it, that is a design
    question and it should be answered deliberately, not by quietly changing
    the topology here.
    """
    dw = max(width, 1)
    pad = "     " if dw > 9 else "      "
    iw, idx_expr = _index_expr(n, "won")
    won_lines = "\n".join(
        f"    assign won[{k}] = g2[{k}] | in{k}_ack;" for k in range(1, n))

    stages = []
    acc_req, acc_ack = "in0_req", "in0_ack"
    for k in range(1, n):
        last = (k == n - 1)
        r0 = "r0" if last else f"acc{k}_req"
        a0 = "z_ack" if last else f"acc{k}_ack"
        if not last:
            stages.append(f"    wire {r0}, {a0};")
        stages.append(f"""    bd_arbiter uarb{k} (
        .rst(rst),
        .r1({acc_req}), .A1({acc_ack}),
        .r2(in{k}_req), .A2(in{k}_ack),
        .R0({r0}),{' ' * max(1, 8 - len(r0))}.A0({a0}),
        .g1(g1[{k}]),  .g2(g2[{k}]));""")
        acc_req, acc_ack = r0, a0

    return AMERGE_HEADER + f"""
(* keep_hierarchy *)
module bdc_amerge{n}_{width} #(parameter DELAY = 4)
    (input  wire             rst,

{_ports(n, dw, "in")}
     output wire             z_req,
     input  wire             z_ack,
     output wire [{dw - 1}:0]{pad}z_data,

     output wire [{iw - 1}:0]{pad}index);

    wire r0;
    wire [{n - 1}:1] g1, g2;

{chr(10).join(stages)}

    // Which input won, as ordinary channel data -- and NOT the bare grant.
    //
    // cells/rtl/bd_merge.v states the rule this obeys, and states it as the
    // reason it does not select on the request:
    //
    //     "The select cannot be the request.  Selecting on x_req flips the
    //      mux the moment x enters phase three, while the downstream latch is
    //      still transparent.  The select must rise with the request and fall
    //      with the ack."
    //
    // g2 IS effectively the request here: g2 = r2 . ~q, so it falls when the
    // input request falls, which is when R0 falls -- and A0, the ack that
    // ends the downstream latch's hold window, falls strictly later.  That
    // leaves a window where this cell is still being read and has already
    // stopped saying who won.  bd_link's own header is explicit that its data
    // must hold until ACK-fall and not req-fall.
    //
    // g2 | ack is bd_merge's `x_req + x_ack` written for a grant: it rises
    // with the grant and falls only once the acknowledge has gone too.
    wire [{n - 1}:1] won;
{won_lines}
    assign index = {idx_expr};

    assign z_data = {_data_mux(n, dw, "index", "in")};

    wire either;
    (* keep *) LUT1 #(.INIT(2'h2)) uor (.I0(r0), .O(either));
    {compute.request_delay("r0")}

    // g1 is read so the arbiter's own output cannot be optimised away; the
    // grants are a fractured pair and deleting one changes the cell that
    // cells/verify/MTBF.md characterised.
    wire unused_g1 = |g1;
endmodule
"""


MUXN_HEADER = """
// ---------------------------------------------------------------------------
// bdc_muxn -- N channels in, one out, picked by an index channel.
//
// cells/rtl/bd_mux.v generalised from two inputs to N.  Its structure is kept
// exactly, because its correctness argument is about the SHAPE and not about
// the arity:
//
//     j_k    = C(in_k_req, ctl_req . (s == k))
//     z_req  = delta(OR of all j_k)
//     in_k_ack = C(j_k, z_ack)
//     ctl_ack  = z_ack
//     z_data   = in_s_data
//
// Only the selected input is acknowledged, because in_k_ack can only rise if
// j_k fired and j_k can only fire if the index said k.  Every other input
// keeps its token untouched, which is what a loop header needs.
//
// WHY THIS IS NOT A TREE OF bd_mux, which is the obvious thing to try and is
// wrong: a tree needs the index at every level, so the index channel has to
// be forked.  A fork does not complete until every branch acknowledges, and
// the branch feeding a level that the index did not select never fires -- so
// it never acknowledges, and the fork deadlocks.  The one-level form has one
// consumer of the index and cannot deadlock that way.
//
// bd_mux folds its decode into the join's LUT6, which at two inputs is free
// because ~s and s are one wire.  At N inputs the decode is a comparison
// against a multi-bit index and does not fit, so it is left as ordinary logic
// for yosys to map.  That is safe for the same reason bd_mux's own comment
// gives for trusting s: the index is ordinary channel data, held by the
// control channel's contract from ctl_req-rise to ctl_ack-fall, so the decode
// is a monotonic function of ctl_req over a window where everything else it
// reads is already stable.  It cannot glitch a join input high.
//
// The OR feeding the delay cannot glitch either: the decode is one-hot, so at
// most one j_k is ever changing.
// ---------------------------------------------------------------------------
"""


def emit_muxn(width, n):
    """The N-input index-selected mux, as a module."""
    dw = max(width, 1)
    pad = "     " if dw > 9 else "      "
    iw = max(1, (n - 1).bit_length())

    joins = []
    for k in range(n):
        joins.append(
            f"    assign sel[{k}] = ctl_req & (s == {iw}'d{k});\n"
            f"    bd_c2 uj{k} (.a(in{k}_req), .b(sel[{k}]), .rst(rst), "
            f".q(j[{k}]));")
    acks = "\n".join(
        f"    bd_c2 ua{k} (.a(j[{k}]), .b(z_ack), .rst(rst), "
        f".q(in{k}_ack));" for k in range(n))

    return MUXN_HEADER + f"""
(* keep_hierarchy *)
module bdc_muxn{n}_{width} #(parameter DELAY = 4)
    (input  wire             rst,

{_ports(n, dw, "in")}
     input  wire             ctl_req,
     output wire             ctl_ack,
     input  wire [{iw - 1}:0]{pad}s,

     output wire             z_req,
     input  wire             z_ack,
     output wire [{dw - 1}:0]{pad}z_data);

    wire [{n - 1}:0] sel, j;

{chr(10).join(joins)}

    wire either;
    (* keep *) LUT1 #(.INIT(2'h2)) uor (.I0(|j), .O(either));
    {compute.request_delay("|j")}

{acks}

    assign ctl_ack = z_ack;

    assign z_data = {_data_mux(n, dw, "s", "in")};
endmodule
"""


# ---------------------------------------------------------------------------
# Storage placement
#
# THIS IS A POLICY AND IT IS EXPECTED TO CHANGE.  It is isolated in one
# function so that changing it is a change to one function.
#
# Dynamatic's --handshake-place-buffers is the pass we deliberately do not run
# (COMPILER-PLAN.md cuts immediately above it: it is a MILP against a target
# clock period, and there is no clock).  So the graph arrives with no storage
# on any channel, and something here has to put it back.
#
# bdc/slack.py already covers one reason to need storage -- a cycle with none
# is a combinational loop and no routing saves it.  This is a SECOND and
# independent reason, found by routing the first emitted kernel and asking
# verify/tighten.py the only question that matters for bundled data: does each
# cell's request come out AFTER that cell's own data?  For 7 of 9 matched
# delays it could not answer, all with the same shape.
#
#     uut.uaddi0   8 links   req 0  peak 3701  guard 740  margin -4441
#                  paired as one bundled channel (no common source):
#                    request from uut.uaddi0.udly.chain.g[7].u/O6
#                    data    from upipe.many.lat[3].u.pair[42].u$LUT5/O5
#
# Both halves are arrival times, and they were measured from different places,
# so subtracting them means nothing.  The request's clock starts at the cell's
# own join C-element, because a C-element is a feedback loop and an arrival
# time cannot be carried through one.  The data's clock starts 3.7 ns earlier,
# at the last latch upstream, because nothing cut that path at all.  The
# analysis says so rather than staying quiet, which is the right call -- a
# delay that was never checked looks exactly like a delay that passed.
#
# A bd_link on the channel fixes both halves at once.  The data then leaves the
# link's latch and the request leaves the link's delay, and both start from the
# link's own control node -- so the cell's delay becomes a local quantity that
# can be measured, instead of an accumulation across everything upstream of it.
#
# The rule below is the narrowest one that does that: storage in front of the
# cells that carry a matched delay, and nowhere else.  Every other channel
# stays wire, and wire is free.

# Ops that instantiate a cell carrying a matched delay -- i.e. the ops whose
# data inputs have to arrive from a known start point for rule A to work.
DELAY_BEARING = {
    "addi", "subi", "muli", "cmpi", "andi", "ori", "xori",
    "shli", "shrsi", "shrui", "select", "mux",
} | set(compute.DIV) | compute.MINMAX


# ---------------------------------------------------------------------------
# BDC_OP_FUSION -- fuse a maximal region of purely combinational arithmetic
# into ONE generated cell, instead of one cell (one keep_hierarchy boundary,
# one bd_join, one matched delay, one storage stage) per op.
#
# The problem this fixes is not really "constants cost too much": a constant
# operand passed as a full handshake channel hides its own value from yosys
# behind a keep_hierarchy boundary, so `x << 13` synthesises as a general
# 32-bit barrel shifter instead of wiring.  But that is a SYMPTOM of the
# coarser problem, which is that this backend lowers one handshake op to one
# cell no matter how small the op is or how directly it feeds the next one --
# so xorshift's loop body, about 3 LUT levels of real logic (three constant
# shifts and three XORs), pays for 6 sealed module boundaries, 3 fork/join
# pairs and 7 handshake stages on its ring.  Fusing the region fixes both at
# once: constants land inside the one remaining boundary, where yosys folds
# them for free, and the redundant interior joins disappear because they were
# rendezvousing branches of the SAME transaction that were never going to
# arrive apart.
#
# What must NOT be fused across is anything that is not combinational: a
# buffer, a mux/control_merge/cond_br (real control flow, whose branches
# really can arrive apart), a memory op, or anything else that carries its
# own handshake state.  FUSABLE_OPS is DELAY_BEARING minus "mux" for exactly
# this reason -- "mux" is an ARBITRATED n-way rendezvous over control that can
# come from a different iteration than its data (see _op_mux), not a wire-
# level expression, and fusing across it would dissolve a real boundary
# rather than a redundant one.
#
# This does NOT cost auditability, which is the reason keep_hierarchy and
# rule 1 (measurability_sites) exist in the first place.  A fused cell still
# has exactly one keep_hierarchy boundary and one matched delay, sized off
# the one storage stage in front of it -- there are just fewer delays to size
# and check, not a boundary removed from checking.
#
# NOW DEFAULT ON.  It was default OFF for two reasons and both are spent.
#
# The first was that the single-consumer premise fusion rests on was asserted
# in a comment rather than checked, so a graph that broke it would have been
# mis-emitted silently.  That is fixed and has a negative control in
# test_fusion_sharing.py.
#
# The second was that a default-on change would silently alter a build someone
# else had in flight.  That is a real cost, and it is smaller than what
# staying off costs: on xorshift, folding is the difference between 12 and 15
# delay-bearing cells, because `x ^= x << 13` becomes a full handshake cell
# with its own matched delay when a constant shift is nothing but rewiring.
# Measured through the default path, that is 82.4 ns of built matched delay
# against 33.4 ns -- and the 33.4 ns build is the one every speedup on this
# board was measured from.  Leaving it off meant the default build was 2.5x
# looser than the numbers being quoted for it.
#
# Read once at module scope, same convention as BDC_SELECT_PAD/BDC_RING_PAD.
# Set BDC_OP_FUSION=0 for the unfused lowering.
#
# It was called BDC_OP_FUSION, which named the smallest thing it does.
# Absorbing a constant is one step INSIDE the transform; the transform itself
# fuses a maximal region of combinational ops into a single cell, and the
# saving is the per-op handshake overhead -- one keep_hierarchy boundary, one
# bd_join, one matched delay, one storage stage each -- not the constants.
# The old name is still accepted so a script or an in-flight build that sets
# it does not silently get the other lowering.
_fusion_env = os.environ.get("BDC_OP_FUSION",
                             os.environ.get("BDC_CONST_FOLD", "1"))
BDC_OP_FUSION = _fusion_env == "1"

# Ops safe to fuse across: DELAY_BEARING minus "mux" -- see the block comment
# above for why "mux" is excluded.
FUSABLE_OPS = DELAY_BEARING - {"mux"} - set(compute.DIV)
# Cast fusion (on by default since flow v29, 2026-12-14, with trip fusion below; BDC_CAST_FUSE=0 turns it off, and
# _base_fusion uses that off value): the width casts are fusable too.  A cast passes its handshake straight through (_op_trunci / _op_extui / _op_extsi: no cell, no delay)
# but it is not in DELAY_BEARING, so it ends the region in front of it and starts a new one behind it: one more join,
# matched delay and link on whatever path it sits on.  That is the cut research/data/varshift_cycle found in 6 headline
# kernels (andi > extui > shli, shli > trunci > addi), and the one that keeps every copy of a predicated collatz64 trip
# in its own regions (n1 -> trunci -> andi -> cmpi, the copy's parity test).  Inside a region a cast is a slice or an
# extension of its operand's wire (_fused_node_expr): no logic.
CAST_OPS = ("trunci", "extui", "extsi")
# Trip fusion (flow v29, 2026-12-14: adopted from the BDC_TRIP_FUSE=1 A/B, research/data/tripfuse, and the knob
# removed): an unrolled trip's datapath as one region -- cast fusion on, BDC_MAX_FUSE_NODES and BDC_RING_FUSE_MAX 64
# (128 from flow v30; not 4 / 8), BDC_SIBLING_FUSE on (each still overridden when set explicitly), and a fused region's placeholder DELAY
# is its longest member path (sum of the members' default_delay along it), not the sum over all members: with 55
# members the sum (1702 elements on collatz64's K = 4 trip) counts the copies' parallel compares as if in series.
# Why: research/data/tripfuse/README.md.  TRIP_FUSE is a module flag only so that _base_fusion can build one function
# as the base fusion (a trip region that would wait on its own result); nothing outside this file sets it.
TRIP_FUSE = True
# The removed names are REFUSED when they ask for the code they used to switch off (audit T265, 2026-12-15: BDC_TRIP_FUSE=0
# and BDC_TRIP_SPLIT=1 / 2 built flow v29 silently, so a "v28 control" run at HEAD would have been v29 without saying so).
# The values the v29 A/B arms set (BDC_TRIP_FUSE=1, BDC_TRIP_SPLIT=3) still pass, so older specs and requests rebuild as
# before.  A pre-v29 build comes from a pre-v29 tree.
REMOVED_KNOBS = (("BDC_TRIP_FUSE", "1"), ("BDC_TRIP_SPLIT", "3"))
for _name, _v29 in REMOVED_KNOBS:
    if os.environ.get(_name, _v29) != _v29:
        sys.exit("bdc/emit.py: %s=%s asks for code removed in flow v29 (only %s=%s, its behaviour, is accepted); "
                 "build that from a pre-v29 tree" % (_name, os.environ[_name], _name, _v29))
# BDC_TRIP_FUSE_NEGCTL=1: the NEGATIVE CONTROL of the fused casts (never for a build): a fused trunci takes the bits one
# above the right ones, so a fused cast that a check cannot see would pass it anyway.
TRIP_FUSE_NEGCTL = os.environ.get("BDC_TRIP_FUSE_NEGCTL", "0") == "1"
# The sink-class split (flow v29, 2026-12-14: adopted from the BDC_TRIP_SPLIT=3 A/B, research/data/tripfuse
# "Sink-class split", the knob and its modes 1 / 2 removed; trip fusion only): no region mixes members whose results
# end in different kinds of sink (_sink_classes): S, a steer's or a mux's select (the loop test); C, a steer's data or a
# mux / merge data input (a loop-carried or live-out value); O, anything else (a store's value or address, a load's
# address, the return).  A fused region has ONE matched delay, its longest member path, so a short loop-carried output
# in a region with a long one waits for the long one every trip: countloop's exit test behind its accumulator's 8-op
# chain, share_test_2's acc behind the store's multiplies (both lost to v28 under trip fusion alone).  A node's kind is
# the first of S, C, O over its READ COMPONENT (members joined wherever one reads another's result, directly or through
# forks / br / buffer), so a kind is split off only where the region joined it through forks / siblings / rings, never
# where one kind reads another's result inside the region (collatz's step count reads the parity: split, each such
# read would cross a link every trip) -- but a read by an O member (a store's value, the return: off every loop cycle)
# does not join the components: what is off the cycle may wait one more link; what is on it (S, C) may not.
# BDC_FORK_DEDUP=1 (opt-in, 2026-12-13, research/data/tripfuse "Fork dedup"; needs BDC_OP_FUSION; unset, the graph and
# the output are untouched): a fork outside every region with k >= 2 (but not all) of its outputs read by members of
# ONE fused region gives that region one channel, not k.  fork_dedup_rewrite: F -> [the other outputs, v], and a new
# fork F' = fork [k] v -> the k outputs, whose whole fanout is in the region, so _absorb_forks takes it as it takes
# any such fork.  The region joins one copy instead of k (countloop x4's accumulator: 9 requests, 2 C-element levels
# -> 3, one level), F loses k - 1 outputs (and their acknowledges), and the region k - 1 input links.  Every member
# still reads the same value; F' and the k copies fire together in one firing of the region, as before.  Applied
# only if the regions (their member sets) come out the same, else undone with a note.
FORK_DEDUP = os.environ.get("BDC_FORK_DEDUP", "0") == "1"
CAST_FUSE = os.environ.get("BDC_CAST_FUSE", "1") == "1"
if CAST_FUSE:
    FUSABLE_OPS = FUSABLE_OPS | set(CAST_OPS)
# The dividers (compute.DIV) are not fused either: a fused region writes each op as one expression
# (_fused_node_expr), a divider is ~W*W/2 primitives of its own (compute.div_datapath), and its own matched delay
# dwarfs whatever a region would save.  So a divider stays one unit, with its own link in front (DELAY_BEARING).

# Channel-position map for each fusable op.  Exactly _bind_compute's mapping,
# duplicated here (rather than imported from it) because fusion analysis has
# to walk operands before any Emitter, and before any per-op cell, exists.
_FUSABLE_CHANS = {
    op: ({"s": 0, "a": 1, "b": 2} if op == "select" else {"a": 0} if op in CAST_OPS else {"a": 0, "b": 1})
    for op in FUSABLE_OPS
}

BDC_FORK_FUSION = os.environ.get("BDC_FORK_FUSION", "1") == "1"

# BDC_CONST_DATA=1 (OFF by default; the shipped build is byte-identical without it): a fused region reads an
# external operand whose value is a KNOWN constant -- a `constant` node's result, or a fork output whose input is
# one -- as a literal in its datapath, while the channel itself stays: its link, its request in the region's
# bd_join, its acknowledge.  Only the data wire is replaced by the value that wire always carries, so the handshake
# is unchanged and the result is the same function.  Why: constant absorption (compute_fusion) only folds a
# constant fired by a bare `source` with one reader; collatz's shift-by-one (`constant4`, fired by the loop's control
# and forked five ways) is left as a 32-bit data channel, so `n << e1` and `n >>> e3` are synthesised as barrel
# shifters and their matched delays are sized to them (research/data/itercost: 14.6-16.3 ns of excess delay per
# iteration on collatz's critical cycle).
BDC_CONST_DATA = os.environ.get("BDC_CONST_DATA", "0") == "1"
# The caps are 128 from flow v30 (2026-12-16, research/data/pred8v29): at 64 a predicated loop at K = 8 (step 4e,
# FE_PRED_K=8, the p8 form suite_x4.sh tries) split its trip into several regions (collatz64 K = 8: no faster than
# K = 4) or fell back to the base fusion (sqrtsub K = 8, 109 links; 13 at 128); at 128 no shipped form of flow v29
# changes (77 / 77 suite forms and 63 / 63 (MLIR, BDC_* knob set) pairs of v29's shipped specs byte-identical).
MAX_FUSE_NODES = int(os.environ.get("BDC_MAX_FUSE_NODES", "128"))   # 4 before flow v29 (trip fusion), 64 in v29
# BDC_RING_FUSE=1 (OFF by default; unset, compute_fusion and the emitted Verilog are byte-identical): fusion goes on
# through a fork that splits a region's result between a fusable reader and anything else -- the shape of every loop's
# update and test, `x' = f(x); c = test(x'); steer(c, x')`, where today the fork between f and the test stops fusion
# (a region may have only one result) and leaves a rule-1 link, a bd_join, a uor and a second matched delay on the
# loop's ring (research/data/ringfuse/README.md: countloop, xorshift, collatz, ipow all have it).  The merged region
# is one cell with one join over its external inputs, one matched delay covering the whole merged datapath, and as
# many results as leave it: one request (the delay's) split by a bd_fork, each result its slice of the data.  Taken
# only where it cannot deadlock (_ring_merge: every member in one basic block, and no path from a result back into the
# region that does not cross a mux / merge / control_merge, i.e. an iteration boundary) and the merged region has at
# most BDC_RING_FUSE_MAX members (default 8).  Nothing is keyed on a kernel: the pass matches the fork shape anywhere.
# BDC_RING_FUSE=2: the same merge, and one bd_link on every result of a multi-result cell that has no storage yet
# (a BDC_FORK_OUT_LINK on it).  Why: the merge takes off the ring the link that stood between the update and the test,
# and with it the decoupling it gave -- the fused cell cannot take its next inputs until every steer its test feeds
# has acknowledged.  Measured on the first fused routes (countloop / xorshift / collatz seed 1, flow v7): the rising
# floor fell to 16.9 / 16.8 ns but return-to-zero came onto the cycle (P 24.9 / 21.4 / 29.0), and the flow's storage
# search found, at zero extra wire, the 1-bit link on the test's output the single best stage on all three
# (-> 20.9 / 18.7 / 22.2 ns predicted).  =2 builds that link from the start, so the loop sizes the structure it ships.
# Default under BDC_AUTO=1 since 2026-11-19 (flow v8): "2" (farm ringfuse1, the whole automatic flow, 8 seeds x
# xorshift / collatz / countloop / ipow against the same seeds without it: faster on 19 of 29 paired seeds, median
# -1.27 ns; xorshift 8 / 8, -1.87; collatz 5 / 8, -1.17; countloop and ipow neutral; every draw passing on the shipped
# routes but one NOT CLEAN last route, which the loop's least-short rule now avoids). Without BDC_AUTO, or with
# BDC_RING_FUSE=0, the pass is off and the output is what it was.
_RING_FUSE_DEFAULT = "2" if os.environ.get("BDC_AUTO", "0") == "1" else "0"
RING_FUSE = os.environ.get("BDC_RING_FUSE", _RING_FUSE_DEFAULT) in ("1", "2")
RING_FUSE_LINK = os.environ.get("BDC_RING_FUSE", _RING_FUSE_DEFAULT) == "2"
RING_FUSE_MAX = int(os.environ.get("BDC_RING_FUSE_MAX", "128"))     # 8 before flow v29 (trip fusion), 64 in v29; 128: see MAX_FUSE_NODES
# BDC_SIBLING_FUSE=1 (opt-in, 2026-11-20; needs BDC_RING_FUSE for multi-result cells; unset, compute_fusion and the
# emitted Verilog are byte-identical): a fork whose every output feeds a fusable op, in two or more regions, merges
# those regions into ONE multi-result cell -- one join over their external inputs (the fork's operand read once), one
# matched delay covering the merged datapath, whose branches now run side by side.  The shape is a loop's update and
# its test both reading the loop value, which formal's proved plain loop-test move produces (`i + 1 < n` ->
# `i < n - 1`, research/data/autorw/): without this the increment and the test stay two cells with a fork and links
# between them; with it the cell's line covers max(add, compare) instead of the two carry chains in series.  The same
# conditions as BDC_RING_FUSE (one basic block, at most BDC_RING_FUSE_MAX members, no same-firing path out of the merged
# region and back into it).
SIBLING_FUSE = os.environ.get("BDC_SIBLING_FUSE", "1") == "1"      # off before flow v29 (trip fusion)
# BDC_RING_FUSE_NEGCTL=1: the NEGATIVE CONTROL of the pass (never for a build): a multi-result region drives every
# result after the first with the first result's low bits, so a wrong slice is visible in simcheck / memtb.
RING_FUSE_NEGCTL = os.environ.get("BDC_RING_FUSE_NEGCTL", "0") == "1"
BDC_FASTFALL = compute.BDC_FASTFALL
# Opt-in, default off: a fast fall on every bare bd_link's request line (RFAST)
# and every bd_mux's output delay (FASTFALL).  Off emits the same text as
# before, byte for byte.  rtl/bd_link.v RFAST says why it is safe and where it
# is not (bd_pipe, bd_mem); verify/tighten.py rule F audits the drain.
BDC_LINK_FASTFALL = os.environ.get("BDC_LINK_FASTFALL", "0") == "1"

# BDC_AUTO=1 (off by default; unset, nothing below runs and the output is byte-identical): the hand recipes' general
# knobs on, and their instance-named ones replaced by rules over the graph (bdc/auto.py; research/data/auto/README.md).
# A knob set explicitly in the environment wins over what AUTO would choose.  Per function, in Emitter.__init__:
# BDC_MERGE_OUT_LINK + BDC_MERGE_RES_LINK on every loop-header arbitrated control_merge (rule M), BDC_FORK_OUT_LINK on
# every fork output that feeds its loop steer while a sibling feeds that steer's test (rule F), BDC_LINK_FASTFALL where
# the function has no memory port (fast fall is not audited there).  Here: BDC_CONST_DATA and BDC_RING_COUNT_OLINKS.
import auto as _auto  # noqa: E402
_ENV_MO, _ENV_MR, _ENV_FO = set(MERGE_OUT_LINK), set(MERGE_RES_LINK), set(FORK_OUT_LINK)
if _auto.AUTO:
    if "BDC_CONST_DATA" not in os.environ:
        BDC_CONST_DATA = True
    if "BDC_RING_COUNT_OLINKS" not in os.environ:
        RING_COUNT_OLINKS = True


def _auto_apply(func):
    """BDC_AUTO's per-function choices, written into the module knobs the emitter already reads."""
    global MERGE_OUT_LINK, MERGE_RES_LINK, FORK_OUT_LINK, BDC_LINK_FASTFALL
    hdr = _auto.loop_header_merges(func, instname)
    if "BDC_MERGE_OUT_LINK" not in os.environ:
        MERGE_OUT_LINK = _ENV_MO | hdr
    if "BDC_MERGE_RES_LINK" not in os.environ:
        MERGE_RES_LINK = _ENV_MR | hdr
    if "BDC_FORK_OUT_LINK" not in os.environ:
        FORK_OUT_LINK = _ENV_FO | _auto.steer_fork_outputs(func, vname)
    if "BDC_LINK_FASTFALL" not in os.environ:
        BDC_LINK_FASTFALL = not _auto.has_memory(func)
    print(f"auto: {func.name}: merge out/res links {sorted(MERGE_OUT_LINK)} / {sorted(MERGE_RES_LINK)}; "
          f"fork out links {sorted(FORK_OUT_LINK)}; link fast fall {int(BDC_LINK_FASTFALL)}; "
          f"const data {int(BDC_CONST_DATA)}; ring counts olinks {int(RING_COUNT_OLINKS)}", file=sys.stderr)


class _UnionFind:
    """Union-find with a hard cap on merged component size."""

    def __init__(self, items, weight=None, cls=None):
        self.parent = {i: i for i in items}
        self.size = {i: (1 if weight is None else weight.get(i, 1)) for i in items}
        self.cls = cls                    # the sink-class split: item -> sink class; components never mix classes

    def find(self, x):
        while self.parent[x] != x:
            self.parent[x] = self.parent[self.parent[x]]
            x = self.parent[x]
        return x

    def union_if(self, a, b, cap):
        """Merge a's and b's components iff the result is <= cap.  Returns
        whether they ended up in the same component (True if they already
        were, whether or not this call did anything)."""
        ra, rb = self.find(a), self.find(b)
        if ra == rb:
            return True
        if self.size[ra] + self.size[rb] > cap:
            return False
        if self.cls is not None and self.cls[ra] != self.cls[rb]:
            return False
        self.parent[rb] = ra
        self.size[ra] += self.size[rb]
        return True


class Region:
    """One fused combinational region.

    `node_ids` is every member, func.nodes indices, in topological order.
    `anchor` is the sink: the one member whose result leaves the region (see
    _build_region for why there is guaranteed to be exactly one).
    `ext_inputs` is the region's true external operands, in first-encountered
    order -- these are the only channels that get a bd_join branch.
    `ref[(node_id, port)]` says how that node's operand is wired:
    `("const", value)` for a folded literal, `("ext", k)` for
    `ext_inputs[k]`, `("wire", producer_id)` for another member's result.
    """

    def __init__(self, node_ids):
        self.node_ids = node_ids
        self.anchor = None
        self.ext_inputs = []
        self.const_of = {}
        self.ref = {}
        # BDC_RING_FUSE only: [(ssa value, member that computes it), ...] when the region has more than one result
        # (or its one result is a fork output); None for every region built the original way.
        self.outputs = None
        # The operand _build_region's safety net un-folded back into a live channel (every operand of the region was a
        # literal); compute_fusion then emits its constant and source again.  None everywhere else.
        self.unfolded = None


class FusionPlan:
    """compute_fusion()'s answer for one handshake.func.

    `skip` is every node index emit_func's driver loop must NOT lower
    individually: absorbed (source, constant) pairs, and every fused region
    member except its anchor.  `anchor_region` maps a region's anchor index
    to its Region, which is where the driver loop instantiates the whole
    fused cell.  `dead_values` is every SSA result that ends up with no net
    at all in the emitted module -- decls and --probe both have to know not
    to reference one.
    """

    def __init__(self):
        self.skip = set()
        self.region_of = {}
        self.anchor_region = {}
        self.dead_values = set()
        self.trip = TRIP_FUSE        # False for a function _base_fusion fell back on (its regions get the base placeholder)


def _topo_order(nodes, members, value_producer, member_set, aliases):
    """`members`, ordered so every node follows every in-region producer of
    its operands.  A plain DFS postorder: fusable regions cannot contain a
    cycle (a cycle needs a mux/control_merge to close, and those are never
    fusable), so this always terminates and is always a valid order."""
    deps = {}
    for i in members:
        d = []
        for opnd in nodes[i].operands:
            p = value_producer.get(aliases.get(opnd, opnd))
            if p in member_set:
                d.append(p)
        deps[i] = d
    order, visited = [], set()

    def visit(i):
        if i in visited:
            return
        visited.add(i)
        for d in deps[i]:
            visit(d)
        order.append(i)

    for i in sorted(members):
        visit(i)
    return order


def _same_firing_succ(nodes, value_consumers, chain=None):
    """Trip fusion's walks: node -> the readers of its results, less a mem_controller's edges into its loads.  A load
    and its controller are one station (Emitter._resolve_mem_accessors): the data it returns follows THAT load's own
    address, which the walk reaches through the load itself; through the controller, a store's address would seem to
    reach every load's data (share_test_2, video_filter: a false same-firing cycle).  The controller's other results
    (completion) stay reachable from all its inputs.

    And bdc's own PROGRAM-ORDER CHAIN, which is wiring, not an MLIR edge: an access waits for the access before it on
    its controller, in the same block, to complete (Emitter._resolve_mem_accessors: a load's z or a store's completion
    is the next station's token).  So an access reaches the next one: `chain`, the Emitter's own record of the chains
    it builds (Emitter.mem_chain), or without one (a graph built by hand) _mem_chain_succ's superset.  Without it, a region that
    reads a later load's data and makes an earlier store's data -- an unrolled trip's two copies in one region -- waits
    on itself through the port and hangs (audit T262 tf7 / tf49, force-mc fixtures)."""
    chain = _mem_chain_succ(nodes) if chain is None else chain
    succ = {}
    for i, n in enumerate(nodes):
        out = [c for r in n.results for c in value_consumers.get(r, [])]
        if n.op == "mem_controller":
            out = [c for c in out if nodes[c].op != "load"]
        succ[i] = out + chain.get(i, [])
    return succ


def _mem_chain_succ(nodes):
    """access -> [the access its completion releases]: for every mem_controller, its accessors in program order (its
    operands between memStart and ctrlEnd, as Emitter._resolve_mem_accessors reads them), each followed by the next one
    OF THE SAME BLOCK.  A superset of the chains the emitter builds (it chains only within one block, and not a
    BDC_PSTORE pair or an arbiter-less port): an edge it does not build can only make the walk see a cycle that is not
    there, which costs a fallback, never a hang."""
    producer = {r: i for i, n in enumerate(nodes) for r in n.results}
    nxt = {}
    for n in nodes:
        if n.op != "mem_controller":
            continue
        ordered = []
        for v in n.operands[2:-1]:
            p = producer.get(v)
            if p is not None and nodes[p].op in ("load", "store") and p not in ordered:
                ordered.append(p)
        last = {}
        for a in ordered:
            b = _bb(nodes[a])
            if b in last:
                nxt.setdefault(last[b], []).append(a)
            last[b] = a
    return nxt


def _fusion_deadlocks(nodes, uf, value_producer, value_consumers, fork_owners, partial, chain=None):
    """The fused graph's same-firing cycles: a fused region (its members, and the forks it absorbed whole or in part)
    whose result reaches one of its own inputs without crossing an iteration boundary (_ITER_BOUNDARY), walking the
    graph with every region as ONE node (it fires when all its inputs are in).  `value_consumers` is the original map.
    Returns [(region root, the walk's path of node indices)]; empty means none."""
    unit = {i: uf.find(i) for i in uf.parent}
    for f, t in fork_owners.items():
        unit[f] = uf.find(t)
    for f in partial:
        unit[f] = uf.find(value_producer[nodes[f].operands[0]])
    members = {}
    for i, u in unit.items():
        members.setdefault(u, []).append(i)
    succ = _same_firing_succ(nodes, value_consumers, chain)
    bad = []
    for u, ms in sorted(members.items()):
        if len([i for i in ms if i in uf.parent]) < 2:
            continue
        own = set(ms)
        stack = [(c, (i, c)) for i in ms for c in succ[i] if c not in own]
        seen = set()
        while stack:
            x, path = stack.pop()
            if x in seen:
                continue
            if nodes[x].op in _ITER_BOUNDARY:
                seen.add(x)
                continue
            group = members[unit[x]] if x in unit else [x]
            seen.update(group)
            hit = None
            for m in group:
                for c in succ[m]:
                    step = (c,) if m == x else (m, c)
                    if c in own:
                        hit = path + step
                    elif c not in seen:
                        stack.append((c, path + step))
            if hit:
                bad.append((u, hit))
                break
    return bad


def _build_region(func, members, value_producer, value_consumers, const_of,
                  aliases=None, known=None, leaving=None):
    """`leaving` (BDC_RING_FUSE only; None otherwise, and then nothing below differs from the original): {member:
    [fork outputs that leave the region carrying that member's result]} for the forks _ring_merge absorbed in part.
    With it the region may have several results (Region.outputs)."""
    aliases = aliases or {}
    nodes = func.nodes
    member_set = set(members)
    region = Region(_topo_order(nodes, members, value_producer, member_set,
                               aliases))

    # --handshake-materialize guarantees one consumer per SSA value (see this
    # file's own header), and every FUSABLE_OPS node has exactly one result
    # (checked below).  So every member's out-edge either stays inside the
    # region (its single consumer is another member) or leaves it -- and a
    # member cannot do both.  Two members leaving would need one of them to
    # be reachable from the other AND from outside, which the single-consumer
    # guarantee forbids; so this set has exactly one member in it whenever the
    # guarantee holds.  Asserted, not assumed: if some future op breaks the
    # premise, this must fail loudly rather than silently drop a result.
    sinks = []
    for i in region.node_ids:
        if len(nodes[i].results) != 1:
            raise EmitError(
                f"BDC_OP_FUSION: fusable op {nodes[i].op!r} at line "
                f"{nodes[i].src_line} has {len(nodes[i].results)} results, "
                f"not the 1 every FUSABLE_OPS lowering assumes")
        # A member is a sink if ANY consumer of its result sits outside the
        # region -- or if nothing consumes it at all, which is still a result
        # that has to leave.  Asking only about the first consumer was how an
        # externally-read value could be mistaken for an internal one.
        eaters = value_consumers.get(nodes[i].results[0], [])
        if not eaters or any(c not in member_set for c in eaters):
            sinks.append(i)
    if leaving is not None:
        outs = [(nodes[i].results[0], i) for i in sinks]
        for i in region.node_ids:
            outs.extend((v, i) for v in leaving.get(i, []))
        if not outs:
            raise EmitError(f"BDC_RING_FUSE: fused region {[nodes[i].op for i in region.node_ids]} has no result")
        if len(outs) == 1 and outs[0][0] == nodes[outs[0][1]].results[0]:
            sinks = [outs[0][1]]          # one result, a member's own: the original single-result region
        else:
            region.outputs = outs
            region.anchor = region.node_ids[-1]
            sinks = None
    if sinks is None:
        pass
    elif len(sinks) != 1:
        raise EmitError(
            f"BDC_OP_FUSION: fused region "
            f"{[nodes[i].op for i in region.node_ids]} has {len(sinks)} "
            f"external result(s), expected exactly 1 -- the single-consumer "
            f"guarantee --handshake-materialize gives every value does not "
            f"hold here, and fusion cannot assume a single external output")
    if sinks is not None:
        region.anchor = sinks[0]

    region.const_of = {(i, port): v for (i, port), v in const_of.items()
                        if i in member_set}

    ext_index = {}
    for i in region.node_ids:
        n = nodes[i]
        for port, pos in _FUSABLE_CHANS[n.op].items():
            if (i, port) in region.const_of:
                region.ref[(i, port)] = ("const", region.const_of[(i, port)])
                continue
            opnd = aliases.get(n.operands[pos], n.operands[pos])
            p = value_producer.get(opnd)
            if p in member_set:
                region.ref[(i, port)] = ("wire", p)
                continue
            if opnd not in ext_index:
                ext_index[opnd] = len(region.ext_inputs)
                region.ext_inputs.append(opnd)
            region.ref[(i, port)] = ("ext", ext_index[opnd])
            if known and opnd in known:
                # BDC_CONST_DATA: the channel stays an external input (joined, linked, acknowledged); only its data
                # wire is read as the literal it always carries.
                region.ref[(i, port)] = ("const", known[opnd])

    if not region.ext_inputs:
        # Every operand of every node in this region folded to a literal, so
        # there is nothing left to drive the join's request -- the region
        # would never fire.  Expected to never trigger on a real kernel (the
        # frontend already constant-folds const-op-const before this backend
        # ever sees it), so this is a safety net, not a measured path: un-fold
        # ONE constant back into a live channel rather than emit a cell with
        # no way to start.  That channel needs a driver: compute_fusion emits
        # the constant (and its source) again for `region.unfolded`.  Before it
        # did, both stayed absorbed and the region's join waited on an
        # undriven request (audit T262: it does trigger, on the frontend's x2
        # form of random kernels, `andi %430, %431` of two literals; 9 hung).
        (i, port) = next(iter(region.const_of))
        del region.const_of[(i, port)]
        opnd = nodes[i].operands[_FUSABLE_CHANS[nodes[i].op][port]]
        region.ext_inputs.append(opnd)
        region.ref[(i, port)] = ("ext", 0)
        region.unfolded = opnd

    return region


def _absorb_forks(nodes, uf, value_producer, value_consumers, max_nodes):
    """Contract forks whose entire fanout reconverges in one arithmetic region."""
    owners = {}
    pending = {i for i, n in enumerate(nodes) if n.op == "fork"}

    def owner(i):
        if i in uf.parent:
            return uf.find(i)
        if i in owners:
            return uf.find(owners[i])
        return None

    changed = True
    while changed:
        changed = False
        for i in sorted(pending):
            n = nodes[i]
            if len(n.operands) != 1 or not n.results:
                continue
            if value_consumers.get(n.operands[0]) != [i]:
                continue
            consumers = [value_consumers.get(r, []) for r in n.results]
            if any(len(cs) != 1 for cs in consumers):
                continue
            targets = {owner(cs[0]) for cs in consumers}
            if None in targets or len(targets) != 1:
                continue
            target = targets.pop()
            source = owner(value_producer.get(n.operands[0]))
            if source == target:
                continue
            owners[i] = target
            pending.remove(i)
            changed = True
            if source is not None:
                uf.union_if(source, target, max_nodes)

    aliases = {r: nodes[i].operands[0] for i in owners for r in nodes[i].results}
    for value in aliases:
        src = aliases[value]
        while src in aliases:
            src = aliases[src]
        aliases[value] = src
    return owners, aliases


# An iteration boundary for _ring_merge's deadlock check: a token that enters one of these leaves it as part of the
# next firing of a loop header (or of a branch join) -- never as an input of the firing that produced it.
_ITER_BOUNDARY = ("mux", "merge", "control_merge")


def _ring_bb(node):
    """A node's basic block (handshake.bb), parsed (a TypedLiteral) or plain; None when it has none."""
    v = node.attrs.get("handshake.bb")
    return getattr(v, "value", v)


_SPLIT_PASS = ("fork", "br", "buffer") + CAST_OPS


def _sink_classes(nodes, fusable, value_consumers):
    """The sink-class split: fusable node -> its sink class, 0 (S), 1 (C) or 2 (O); see its block comment.  Forward from the node's
    results through fusable nodes, forks, br / buffer and casts to the first other reader: operand 0 of a cond_br or a
    mux is S; another operand of a cond_br or a mux, or a merge, is C; any other reader is O.  The class is the
    smallest kind reached (a node reaching no reader at all is O)."""
    cls = {}
    for m in fusable:
        best, seen, stack = 2, set(), list(nodes[m].results)
        while stack and best > 0:
            v = stack.pop()
            if v in seen:
                continue
            seen.add(v)
            for c in value_consumers.get(v, []):
                n = nodes[c]
                if c in fusable or n.op in _SPLIT_PASS:
                    stack.extend(n.results)
                elif n.op in ("cond_br", "mux"):
                    best = min(best, 0 if n.operands and n.operands[0] == v else 1)
                elif n.op == "merge":
                    best = min(best, 1)
        cls[m] = best
    # the read components (the split's former mode 2): a node's class is the lowest over its component
    comp = _UnionFind(fusable)
    for m in fusable:                 # m's result reaches c through forks / br / buffer only: c reads m
        seen, stack = set(), list(nodes[m].results)
        while stack:
            v = stack.pop()
            if v in seen:
                continue
            seen.add(v)
            for c in value_consumers.get(v, []):
                if c in fusable:
                    if cls[c] != 2:   # an O reader does not join (the former mode 3)
                        comp.union_if(m, c, len(fusable) + 1)
                elif nodes[c].op in _SPLIT_PASS:
                    stack.extend(nodes[c].results)
    low = {}
    for m in fusable:
        low[comp.find(m)] = min(low.get(comp.find(m), 2), cls[m])
    cls = {m: low[comp.find(m)] for m in fusable}
    return cls


def _sibling_merge(nodes, uf, value_producer, value_consumers, cap):
    """BDC_SIBLING_FUSE: union the regions fed by one fork when ALL the fork's outputs go to fusable nodes (one each) in
    two or more regions, the fork's operand comes from outside them, and the merge is safe by _ring_merge's three
    conditions.  Run before _absorb_forks, which then absorbs the fork (its whole fanout now reconverges in one region).
    Returns the roots of the merged regions (their emission takes the multi-result path)."""
    roots_out = set()
    for fi, f in enumerate(nodes):
        if f.op != "fork" or len(f.operands) != 1 or len(f.results) < 2:
            continue
        cons = [value_consumers.get(r, []) for r in f.results]
        if any(len(c) != 1 for c in cons) or any(c[0] not in uf.parent for c in cons):
            continue
        roots = {uf.find(c[0]) for c in cons}
        if len(roots) < 2:
            continue
        if uf.cls is not None and len({uf.cls[r] for r in roots}) > 1:
            continue                      # the sink-class split: all or none (a subset is not checked by (3) below)
        p = value_producer.get(f.operands[0])
        if p is not None and p in uf.parent and uf.find(p) in roots:
            continue
        members = {i for i in uf.parent if uf.find(i) in roots}
        if len(members) > cap:
            continue
        if len({_ring_bb(nodes[i]) for i in members} | {_ring_bb(f)}) != 1 or _ring_bb(f) is None:
            continue
        region = members | {fi}
        start = set()
        for i in region:
            for r in nodes[i].results:
                for c in value_consumers.get(r, []):
                    if c not in region:
                        start.add(c)
        seen, stack, cyclic = set(), list(start), False
        while stack and not cyclic:
            x = stack.pop()
            if x in seen:
                continue
            seen.add(x)
            if nodes[x].op in _ITER_BOUNDARY:
                continue
            for r in nodes[x].results:
                for c in value_consumers.get(r, []):
                    if c in region:
                        cyclic = True
                        break
                    stack.append(c)
                if cyclic:
                    break
        if cyclic:
            continue
        rl = sorted(roots)
        ok = True
        for t in rl[1:]:
            if not uf.union_if(rl[0], t, cap):
                ok = False
        if ok:
            roots_out.add(uf.find(rl[0]))
    return {uf.find(r) for r in roots_out}


def _ring_merge(nodes, uf, value_producer, value_consumers, fork_owners, cap, chain=None):
    """BDC_RING_FUSE: merge a region with the fusable readers of a fork that splits its result, the fork's other
    outputs becoming results of the merged region.  `value_consumers` is the ORIGINAL map (every reader of every value,
    forks included).  Returns ({fork index: [its outputs that leave the merged region]}, {fork output read inside: the
    fork's operand}).  Fully absorbed forks (_absorb_forks, `fork_owners`) are not touched.

    A merge is refused unless (1) every member of the merged region and the fork sit in one basic block, (2) it has at
    most `cap` members, and (3) no path leaves the merged region and comes back into it without crossing an
    iteration boundary (_ITER_BOUNDARY).  (3) is the deadlock condition: the merged region fires only when ALL its
    external inputs have arrived, so an input that waits for one of its own results in the same firing never comes.
    Through a mux / merge / control_merge the path continues in a later firing (the loop header's next iteration, or a
    branch join's), which is the loop the region is on, not a deadlock: inside one basic block a path can only reach a
    member again through the block's own header.  Checked over the whole graph, not assumed."""
    partial, alias = {}, {}
    succ = _same_firing_succ(nodes, value_consumers, chain) if TRIP_FUSE else None
    absorbed_by = {}                              # fork index -> uf node it belongs to (fully or partly absorbed)
    for i, t in fork_owners.items():
        absorbed_by[i] = t

    def root(i):
        if i in uf.parent:
            return uf.find(i)
        if i in absorbed_by:
            return uf.find(absorbed_by[i])
        return None

    for fi, f in enumerate(nodes):
        if f.op != "fork" or fi in fork_owners or fi in partial or len(f.operands) != 1 or not f.results:
            continue
        p = value_producer.get(f.operands[0])
        if p is None or p not in uf.parent or value_consumers.get(f.operands[0]) != [fi]:
            continue
        cons = [value_consumers.get(r, []) for r in f.results]
        if any(len(c) != 1 for c in cons) or any(c[0] in absorbed_by for c in cons):
            continue
        rp = uf.find(p)
        targets = {uf.find(c[0]) for c in cons if c[0] in uf.parent and uf.find(c[0]) != rp}
        if uf.cls is not None:            # the sink-class split: only readers of rp's class merge; (3) then checks exactly them
            targets = {t for t in targets if uf.cls[t] == uf.cls[rp]}
        # trip fusion: a fork whose readers are already in its producer's region (merged through another edge) is
        # split the same way -- left whole, the region would wait on its own result through it.
        if not targets and not (TRIP_FUSE and any(c[0] in uf.parent and uf.find(c[0]) == rp for c in cons)):
            continue
        roots = targets | {rp}
        members = {i for i in uf.parent if uf.find(i) in roots}
        if len(members) > cap:      # by COUNT, while union_if caps by weight (a fused cast weighs 0): a region the
            continue                # union-find grew past cap members is not split here, and if it then waits on
                                    # itself compute_fusion falls back to base fusion (audit T262 tfh_cast / tf68).
                                    # Capping by weight here too changes video_filter's regions: its own A/B.
        if len({_ring_bb(nodes[i]) for i in members} | {_ring_bb(f)}) != 1 or _ring_bb(f) is None:
            continue
        inside_forks = {i for i, t in absorbed_by.items() if uf.find(t) in roots} | {fi}
        region = members | inside_forks
        if TRIP_FUSE:
            # The region's other forks that feed it back (pending, later in this loop) are split too, or
            # _fusion_deadlocks refuses the build; left outside, two such forks each block the other's split.
            grow = True
            while grow:
                grow = False
                for j, g in enumerate(nodes):
                    if (g.op == "fork" and j not in region and j not in absorbed_by and len(g.operands) == 1
                            and value_producer.get(g.operands[0]) in region
                            and any(c in members for r in g.results for c in value_consumers.get(r, []))):
                        region.add(j)
                        grow = True
        # (3): every reader outside the merged region of a value made inside it, then forward through readers,
        # stopping at iteration boundaries; reaching the region again is a same-firing cycle.
        start = set()
        for i in region:
            for r in nodes[i].results:
                for c in value_consumers.get(r, []):
                    if c not in region:
                        start.add(c)
        seen, stack, cyclic = set(), list(start), False
        while stack and not cyclic:
            x = stack.pop()
            if x in seen:
                continue
            seen.add(x)
            if nodes[x].op in _ITER_BOUNDARY:
                continue
            readers = (succ[x] if succ is not None else
                       [c for r in nodes[x].results for c in value_consumers.get(r, [])])
            for c in readers:
                if c in region:
                    cyclic = True
                    break
                stack.append(c)
        if cyclic:
            continue
        for t in targets:
            uf.union_if(rp, t, cap)
        partial[fi] = [r for r, c in zip(f.results, cons) if root(c[0]) != uf.find(rp)]
        for r, c in zip(f.results, cons):
            if root(c[0]) == uf.find(rp):
                alias[r] = f.operands[0]
        absorbed_by[fi] = p
    return partial, alias


_BASE_KNOBS = ("TRIP_FUSE", "CAST_FUSE", "FUSABLE_OPS", "MAX_FUSE_NODES", "RING_FUSE_MAX", "SIBLING_FUSE")


def _base_fusion(func, forks, mem_chain=None):
    """Trip fusion's fallback for a function whose trip fusion would wait on itself (compute_fusion): the function's
    fusion as before flow v29 -- every setting trip fusion changes at its old default (an explicit BDC_* setting still
    wins), for this one call; the module's values are restored after it.  What the base flow builds for this function,
    the arm builds too."""
    g = globals()
    keep = {k: g[k] for k in _BASE_KNOBS}
    cast = os.environ.get("BDC_CAST_FUSE", "0") == "1"
    try:
        g.update(TRIP_FUSE=False, CAST_FUSE=cast,
                 FUSABLE_OPS=keep["FUSABLE_OPS"] if cast else keep["FUSABLE_OPS"] - set(CAST_OPS),
                 MAX_FUSE_NODES=int(os.environ.get("BDC_MAX_FUSE_NODES", "4")),
                 RING_FUSE_MAX=int(os.environ.get("BDC_RING_FUSE_MAX", "8")),
                 SIBLING_FUSE=os.environ.get("BDC_SIBLING_FUSE", "0") == "1")
        return compute_fusion(func, forks=forks, mem_chain=mem_chain)
    finally:
        g.update(keep)


def compute_fusion(func, *, forks=None, max_nodes=None, mem_chain=None):
    """BDC_OP_FUSION's whole analysis: which nodes fuse, which constants
    fold.  Pure graph analysis -- no widths needed, so this can run before
    Emitter._resolve_widths, and does not depend on the Emitter at all.
    `mem_chain` (trip fusion's walks): the Emitter's program-order chains, access -> [the access it releases]
    (Emitter.mem_chain); None: _mem_chain_succ's superset.
    """
    forks = BDC_FORK_FUSION if forks is None else forks
    max_nodes = MAX_FUSE_NODES if max_nodes is None else max_nodes
    if max_nodes < 1:
        raise EmitError("BDC_MAX_FUSE_NODES must be at least 1")
    nodes = func.nodes
    value_producer = {}
    for i, n in enumerate(nodes):
        for r in n.results:
            value_producer[r] = i
    # EVERY consumer, not just the first one seen.  This used to be a
    # setdefault into a value->consumer map, which silently kept whichever
    # consumer happened to come first in node order and threw the rest away.
    # Both places that read it are load-bearing, and both break quietly:
    #
    #   the sink test in _build_region asks whether a member's result leaves
    #   the region.  With a first-consumer map, a value read by one node
    #   INSIDE the region and one OUTSIDE looks purely internal whenever the
    #   inside reader sorts first -- so the region emits without that output
    #   and the outside reader's channel is dropped;
    #
    #   constant absorption asks who eats a constant.  A constant feeding two
    #   nodes gets absorbed into the first and deleted, stranding the second.
    #
    # The premise both rely on is that --handshake-materialize gives every
    # value exactly one consumer, inserting a `fork` wherever a value is read
    # twice.  That premise was never checked; it was spelled out in a comment
    # and then assumed.  Check it, because fusion is only sound while it holds
    # and because BDC_OP_FUSION is now something a default build can turn on.
    value_consumers = {}
    for i, n in enumerate(nodes):
        for o in n.operands:
            value_consumers.setdefault(o, []).append(i)

    fusable = {i for i, n in enumerate(nodes) if n.op in FUSABLE_OPS}
    weight = None
    if CAST_FUSE:
        # BDC_CAST_FUSE: a cast is fused only where it touches a fused op (its producer, or its consumer), directly or
        # through other such casts -- a cast between two non-fusable nodes stays the pass-through it was, since a
        # region of its own would ADD a join and a matched delay.  A cast weighs 0 against the size caps: it is no
        # logic, so it never decides whether two regions may merge.
        core = {i for i in fusable if nodes[i].op not in CAST_OPS}
        casts = {i for i in fusable if nodes[i].op in CAST_OPS}
        grown = True
        while grown:
            grown = False
            for i in sorted(casts - core):
                n = nodes[i]
                near = [value_producer.get(o) for o in n.operands] + [c for r in n.results
                                                                      for c in value_consumers.get(r, [])]
                if any(j in core for j in near):
                    core.add(i); grown = True
        fusable = core
        weight = {i: (0 if nodes[i].op in CAST_OPS else 1) for i in fusable}

    # -- constant absorption ------------------------------------------------
    # A constant folds into whichever fusable node it feeds ONLY when its own
    # control token comes from a bare `source` -- i.e. only when eliding the
    # constant's live channel cannot strand anything else waiting on it.
    # Dynamatic emits exactly this shape for every literal operand (one
    # `source` per `constant`, feeding nothing else -- checked, not assumed,
    # against build/frontend/xorshift's handshake_transformed.mlir); a
    # constant fed by anything else is left as an ordinary live channel.
    absorbed = set()
    const_of = {}
    for i, n in enumerate(nodes):
        if n.op != "constant":
            continue
        eaters = value_consumers.get(n.results[0], [])
        # Exactly one.  Absorbing a constant deletes its channel, so a second
        # reader would be left waiting on a wire nobody drives.
        if len(eaters) != 1:
            continue
        consumer = eaters[0]
        if consumer not in fusable:
            continue
        ctl_producer = value_producer.get(n.operands[0])
        if ctl_producer is None or nodes[ctl_producer].op != "source":
            continue
        if value_consumers.get(n.operands[0]) != [i]:
            continue
        value = n.attrs.get("value")
        raw = getattr(value, "value", value)
        if not isinstance(raw, int):
            continue
        chans = _FUSABLE_CHANS[nodes[consumer].op]
        port = next((p for p, pos in chans.items()
                     if nodes[consumer].operands[pos] == n.results[0]), None)
        if port is None:
            continue
        const_of[(consumer, port)] = raw
        absorbed.add(i)
        absorbed.add(ctl_producer)

    # -- region grouping ------------------------------------------------------
    # Union nodes across every direct fusable-to-fusable edge, in a
    # deterministic order, capped so no component exceeds MAX_FUSE_NODES.
    uf = _UnionFind(fusable, weight,
                    _sink_classes(nodes, fusable, value_consumers) if TRIP_FUSE else None)
    edges = []
    for i in fusable:
        for opnd in nodes[i].operands:
            p = value_producer.get(opnd)
            if p is not None and p in fusable:
                edges.append((opnd, p, i))
    edges.sort(key=lambda e: e[0])
    for _, p, c in edges:
        uf.union_if(p, c, max_nodes)

    orig_consumers = value_consumers
    sibling_roots = set()
    if SIBLING_FUSE and RING_FUSE:
        sibling_roots = _sibling_merge(nodes, uf, value_producer, value_consumers, RING_FUSE_MAX)
    fork_owners, aliases = {}, {}
    if forks:
        fork_owners, aliases = _absorb_forks(
            nodes, uf, value_producer, value_consumers, max_nodes)
        value_consumers = {}
        for i, n in enumerate(nodes):
            if i in fork_owners:
                continue
            for opnd in n.operands:
                value = aliases.get(opnd, opnd)
                value_consumers.setdefault(value, []).append(i)

    partial = {}
    if RING_FUSE:
        partial, palias = _ring_merge(nodes, uf, value_producer, orig_consumers, fork_owners, RING_FUSE_MAX,
                                      mem_chain)
        if partial:
            aliases = dict(aliases)
            aliases.update(palias)
            value_consumers = {}
            for i, n in enumerate(nodes):
                if i in fork_owners or i in partial:
                    continue
                for opnd in n.operands:
                    value = aliases.get(opnd, opnd)
                    value_consumers.setdefault(value, []).append(i)

    if FORK_DEDUP and forks:
        # BDC_FORK_DEDUP: a fork fed from outside every region whose whole fanout reads members of ONE region that
        # only _ring_merge made one (quadrec's fork11 into addi4's region; fold64 x4's fork19, region xori1's result
        # into region xori7) -- _absorb_forks ran before that.  Absorbed here the same way (its outputs alias its
        # operand), never unioning regions; not when the operand comes from that same region.
        late = {}
        for i, n in enumerate(nodes):
            if n.op != "fork" or i in fork_owners or i in partial or len(n.operands) != 1 or not n.results:
                continue
            p = value_producer.get(n.operands[0])
            if p is None or p in fork_owners or p in partial:
                continue
            if orig_consumers.get(n.operands[0]) != [i]:
                continue
            cs = [orig_consumers.get(r, []) for r in n.results]
            if any(len(c) != 1 or c[0] not in uf.parent for c in cs):
                continue
            target = {uf.find(c[0]) for c in cs}
            if len(target) == 1 and not (p in uf.parent and uf.find(p) in target):
                late[i] = target.pop()
        if late:
            fork_owners = dict(fork_owners)
            fork_owners.update(late)
            aliases = dict(aliases)
            aliases.update({r: nodes[i].operands[0] for i in late for r in nodes[i].results})
            value_consumers = {}
            for i, n in enumerate(nodes):
                if i in fork_owners or i in partial:
                    continue
                for opnd in n.operands:
                    value = aliases.get(opnd, opnd)
                    value_consumers.setdefault(value, []).append(i)

    if TRIP_FUSE:
        bad = _fusion_deadlocks(nodes, uf, value_producer, orig_consumers, fork_owners, partial, mem_chain)
        if bad:
            # A region that would wait on its own result is never built.  This function is fused as WITHOUT the knob
            # instead (audit T262: refusing, as before, left kernels the base flow builds and runs unbuildable).
            u, path = bad[0]
            why = "fused region at %s would wait on its own result: %s" % (
                nodes[u].results[0] if nodes[u].results else u,
                " -> ".join("%s:%s" % (nodes[i].op, nodes[i].results[0] if nodes[i].results else i) for i in path))
            print("emit: trip fusion: @%s: %s; this function is fused as the base fusion (_base_fusion)"
                  % (getattr(func, "name", "?"), why), file=sys.stderr)
            return _base_fusion(func, forks, mem_chain)

    groups = {}
    for i in fusable:
        groups.setdefault(uf.find(i), []).append(i)

    known = {}
    if BDC_CONST_DATA:
        changed = True
        while changed:
            changed = False
            for n in nodes:
                if n.op == "constant" and n.results[0] not in known:
                    value = n.attrs.get("value")
                    raw = getattr(value, "value", value)
                    if isinstance(raw, int) and not isinstance(raw, bool):
                        known[n.results[0]] = raw; changed = True
                elif n.op == "fork" and n.operands and n.operands[0] in known:
                    for r in n.results:
                        if r not in known:
                            known[r] = known[n.operands[0]]; changed = True
    plan = FusionPlan()
    plan.skip |= absorbed | fork_owners.keys()
    leaving_of = {}                       # BDC_RING_FUSE: region root -> {member: [fork outputs leaving with its result]}
    for fi, leave in partial.items():
        p = value_producer[nodes[fi].operands[0]]
        leaving_of.setdefault(uf.find(p), {}).setdefault(p, []).extend(leave)
    for r in sibling_roots:                # BDC_SIBLING_FUSE: several members' own results leave the merged region
        leaving_of.setdefault(uf.find(r), {})
    for members in groups.values():
        leaving = leaving_of.get(uf.find(members[0]))
        if leaving is None:
            region = _build_region(func, members, value_producer, value_consumers,
                                    const_of, aliases, known)
        else:
            region = _build_region(func, members, value_producer, value_consumers,
                                    const_of, aliases, known, leaving=leaving)
        if region.outputs is not None:
            outv = {v for v, _ in region.outputs}
            for i in region.node_ids:
                plan.region_of[i] = region
                if i != region.anchor:
                    plan.skip.add(i)
                if nodes[i].results[0] not in outv:
                    plan.dead_values.add(nodes[i].results[0])
            plan.anchor_region[region.anchor] = region
            continue
        for i in region.node_ids:
            plan.region_of[i] = region
            if i != region.anchor:
                plan.skip.add(i)
                plan.dead_values.add(nodes[i].results[0])
        plan.anchor_region[region.anchor] = region
    for fi, leave in partial.items():
        plan.region_of[fi] = plan.region_of[value_producer[nodes[fi].operands[0]]]
        plan.skip.add(fi)
        plan.dead_values.update(r for r in nodes[fi].results if r not in leave)
    # _build_region's safety net un-folded a literal into a live channel: emit its constant and source again, or the
    # channel has no driver (audit T262's undriven request).  Nothing else is absorbed twice, so nothing else moves.
    for region in plan.anchor_region.values():
        if region.unfolded is not None:
            c = value_producer.get(region.unfolded)
            if c in absorbed:
                src = value_producer.get(nodes[c].operands[0])
                for k in (c, src):
                    absorbed.discard(k)
                    plan.skip.discard(k)
    for i in absorbed:
        plan.dead_values.add(nodes[i].results[0])
    for i, target in fork_owners.items():
        plan.region_of[i] = plan.region_of[uf.find(target)]
        plan.dead_values.update(nodes[i].results)
    return plan


def _fused_node_expr(op, width, pred, ports, uniq, out_width=None):
    """One interior node's RHS expression inside a fused region.

    The same per-op logic bdc/compute.py's emit_unit uses for a standalone
    cell -- deliberately kept as a separate copy rather than shared with it,
    so that touching this (BDC_OP_FUSION-only) path can never change what
    emit_unit produces on the default, flag-off path.  `ports` maps
    'a'/'b'/'s' to already-resolved Verilog text (a literal, an external
    port net, or another node's interior wire); `uniq` disambiguates
    internal wire names between nodes sharing one fused module.
    """
    extra = []
    if op == "cmpi":
        if pred not in compute.CMPI:
            raise EmitError(f"unknown cmpi predicate {pred!r}")
        flip = None
        if pred in compute.SIGNED_CMPI:
            flip = "1'b1" if width == 1 else f"{{1'b1, {width - 1}'b0}}"
        xa, xb = f"xa_{uniq}", f"xb_{uniq}"
        extra.append(f"    wire [{width - 1}:0] {xa} = {ports['a']}"
                     + (f" ^ {flip};" if flip else ";"))
        extra.append(f"    wire [{width - 1}:0] {xb} = {ports['b']}"
                     + (f" ^ {flip};" if flip else ";"))
        tmpl = compute.CMPI[pred]
        g = e = None
        if "{g}" in tmpl:
            g = f"cmp_g_{uniq}"
            extra.append(f"    wire {g} = {xa} > {xb};")
        if "{e}" in tmpl:
            e = f"cmp_e_{uniq}"
            extra.append(f"    wire {e} = {xa} == {xb};")
        expr = tmpl.format(g=g, e=e)
        out_w = 1
    elif op == "select":
        # No `[0]` bit-select here, unlike compute.emit_unit's `s_data[0]` --
        # that indexes into a port declared `[0:0]` on purpose so a width-1
        # channel can still be handed to a cell needing a range.  A fused
        # region's `s` may instead be a bare literal or another node's
        # unranged 1-bit wire (see the cmpi branch above), and iverilog
        # rejects a bit-select on either.  `s` is already exactly 1 bit
        # everywhere it can come from, so using it whole is both simpler and
        # correct.
        expr = f"{ports['s']} ? {ports['a']} : {ports['b']}"
        out_w = width
    elif op in compute.BINARY:
        expr = compute.binary_expr(op, ports["a"], ports["b"], width)
        out_w = width
    elif op in CAST_OPS:
        # BDC_CAST_FUSE: the operand through a wire of its own width (so a folded literal can be sliced too), then
        # its low bits (trunci) or its zero / sign extension (extui / extsi).  No logic: wiring only.
        if out_width is None or out_width < 1:
            raise EmitError(f"BDC_CAST_FUSE: {op} needs its result width")
        if (op == "trunci") != (out_width < width) or out_width == width:
            raise EmitError(f"BDC_CAST_FUSE: {op} from {width} to {out_width} bits")
        src = f"ca_{uniq}"
        extra.append(f"    wire [{width - 1}:0] {src} = {ports['a']};")
        if op == "trunci" and TRIP_FUSE_NEGCTL:
            expr = f"{src}[{out_width}:1]"        # the negative control: the bits one above the right ones
        elif op == "trunci":
            expr = f"{src}[{out_width - 1}:0]"
        elif op == "extui":
            expr = f"{{{{{out_width - width}{{1'b0}}}}, {src}}}"
        else:
            expr = f"{{{{{out_width - width}{{{src}[{width - 1}]}}}}, {src}}}"
        out_w = out_width
    else:
        raise EmitError(f"BDC_OP_FUSION has no fused lowering for {op!r}")
    return extra, expr, out_w


# Where a cycle-breaking link goes, when the cycle offers a choice.  A loop
# header is the natural rest position for a loop-carried token: it is the one
# node in the cycle that already has an input from OUTSIDE the loop, so the
# link starts empty, takes the entry token on the first iteration, and holds
# each subsequent one exactly where the next iteration expects to find it.
HEADER_OPS = ("control_merge", "merge", "mux")


def measurability_sites(func, channels):
    """Rule 1: storage in front of every cell that carries a matched delay.

    See the block comment above.  This rule exists so verify/tighten.py can
    measure a delay against a known start point, and it deliberately skips
    control channels -- a channel with no data has no data to arrive early,
    so re-timing it buys nothing rule A can use.
    """
    sites = set()
    const = {r for n in func.nodes if n.op == "constant" for r in n.results}
    for node in func.nodes:
        multi = node.op in ("merge", "control_merge") and len(node.operands) >= 2
        if node.op not in DELAY_BEARING and not multi:
            continue
        for o in node.operands:
            width, _is_control = channels[o]
            if width == 0:
                continue        # no data, so nothing can be early
            if o in const:
                # A constant's data is a literal.  It is valid before the
                # circuit powers on, never mind before the request arrives,
                # so re-timing it buys nothing and costs a latch per bit.
                continue
            sites.add(o)
    return sites


def measurability_sites_fused(func, channels, fusion):
    """Rule 1 under BDC_OP_FUSION: storage in front of a fused region's
    EXTERNAL inputs, instead of in front of every arithmetic op's own
    operands.

    Interior edges of a region are no longer channels at all -- they are
    plain Verilog wires inside one cell -- so putting rule 1's storage on
    them would be wrong twice over: there is no port left to put a bd_link
    on, and there is nothing left for tighten.py to measure a matched delay
    against (the interior logic has no delay of its own; the region's one
    matched delay already covers it).  Any op fusion leaves untouched --
    today just `mux` -- keeps rule 1 exactly as measurability_sites() has it.
    """
    sites = set()
    const = {r for n in func.nodes if n.op == "constant" for r in n.results}
    for node in func.nodes:
        multi = node.op in ("merge", "control_merge") and len(node.operands) >= 2
        bearing = (node.op in DELAY_BEARING and node.op not in FUSABLE_OPS) or multi
        if not bearing:
            continue
        for o in node.operands:
            width, _is_control = channels[o]
            if width == 0 or o in const:
                continue
            sites.add(o)
    for region in fusion.anchor_region.values():
        for o in region.ext_inputs:
            width, _is_control = channels[o]
            if width == 0 or o in const:
                continue
            sites.add(o)
    return sites


def cycle_sites(func, already, exclude=frozenset()):
    """Rule 2: enough further links that no cycle is left without storage.

    `exclude` names channels this graph edge exists for on paper but that
    have no net in the emitted design -- a load/store's address round trip
    with its owning mem_controller, absorbed entirely inside one station (see
    Emitter._resolve_mem_accessors).  slack.build_node_graph is unaware of
    that absorption; without filtering, this function could pick one of those
    edges as a cycle-breaking site and ask emit_links() to wrap a net that
    _op_load/_op_store never declares.

    This is COMPILER-PLAN Stage 5 obligation 3, the one bdc/slack.py reports
    and nothing acted on.  It is a SEPARATE rule from rule 1 above and it has
    to be, because the two disagree exactly where it matters:

    Rule 1 skips width-0 channels, correctly, for its own purpose.  gcd's loop
    headers are sequenced by pure CONTROL rings -- control_merge2 -> cond_br22
    -> straight back into control_merge2, every edge width 0 -- so rule 1 puts
    nothing in them at all.  On gcd rule 1 links 123 channels and leaves four
    such rings, and a handshake ring with no storage cannot advance: every
    cell in it routes its request combinationally, so the ring's request is a
    function of itself and there is nowhere for the loop-carried token to
    rest.  That is what made gcd time out on any vector needing a real
    iteration, while the two early-exit vectors -- which never close a loop --
    passed.

    Rather than trust one pass, cut and re-run: link one edge, rebuild the
    residual graph, ask Tarjan's again, and stop when no cycle survives.  A
    single sweep would be wrong because one link can break several overlapping
    cycles at once, and re-running is how you find out that it did instead of
    paying for a link per cycle.
    """
    # bdc is imported both as a package (bdc.emit) and as loose modules on
    # sys.path (simcheck.py does the latter), so take whichever works.
    try:
        from . import slack
    except ImportError:
        import slack

    edges, _adj = slack.build_node_graph(func)
    edges = [e for e in edges if e.value not in exclude]
    ids = list(range(len(func.nodes)))
    linked = set(already)
    sites = set()

    while True:
        radj = {v: [] for v in ids}
        for e in edges:
            if e.value not in linked:
                radj[e.producer].append(e.consumer)
        live = [c for c in slack.tarjan_scc(ids, radj) if slack._is_cycle(c, radj)]
        if not live:
            return sites
        for comp in live:
            members = set(comp)
            cand = [e for e in edges
                    if e.producer in members and e.consumer in members
                    and e.value not in linked]
            if not cand:
                raise EmitError(
                    f"{func.name}: cycle through "
                    f"{[slack.node_label(func, v) for v in comp]} has no "
                    f"unlinked edge left to break -- storage cannot fix it")
            # Deterministic, and biased to the loop header.  Sorting by SSA
            # name makes the choice independent of dict/set iteration order,
            # so the same .mlir always emits the same Verilog.
            cand.sort(key=lambda e: (
                func.nodes[e.consumer].op not in HEADER_OPS, str(e.value)))
            pick = cand[0]
            linked.add(pick.value)
            sites.add(pick.value)


# How many storage stages a cycle needs before a token can actually go round
# it.  THREE, and the number is measured, not argued -- cells/tb/tb_ring.v
# sweeps it on the frozen cells and gcd's own loop shape confirms it.
#
# Two stages are not enough and the reason is structural.  Close a ring of the
# simple Muller controller, c_i = C(c_i-1, ~c_i+1), on two stages and each
# controller's two inputs become x and ~x -- permanently disagreeing, so a
# C-element holds, from every state, forever.  Said the other way round:
# occupancy is half a token per stage (rtl/bd_link.v), so one token already
# fills two stages and needs a third to move into.
#
# Nothing else in a cycle counts toward this.  A mux, a steer, a fork, a join
# is a per-transaction rendezvous that returns to zero every cycle -- it can
# pass a token through but cannot hold one, so it adds no stages.  Measured
# directly on the mux -> steer -> storage -> mux ring: one and two stages dead,
# three and up live, with the mux and steer contributing nothing.
#
# That is the ONE-token case.  A cycle that threads T back edges carries T tokens and needs 2T + 1, and two paths
# between one fork and one join that carry different numbers of tokens need storage too: token_floor() below, which
# runs after ring_depths() and adds only where this floor of three is not enough.
RING_MIN_STAGES = 3

_INF = float("inf")


def ring_depths(func, linked, exclude=frozenset()):
    """How deep each link has to be, so that every cycle clears RING_MIN_STAGES.

    `exclude` -- see cycle_sites(): a mem-accessor round trip absorbed inside
    one station has no net, so it must not be considered a cycle edge here
    either, or the "no linked edge to deepen" check below could fire on a
    2-node mem-only cycle that is not a real wire loop at all.

    Returns {ssa: n_stages}, defaulting to 1 -- a plain bd_link -- and deeper
    only where some cycle through that channel would otherwise be under the
    floor.  Depth is added at ONE point per short cycle rather than spread
    around it: three stages in a single bd_pipe circulate exactly as well as
    three scattered ones, and cost the same, so there is no reason to prefer
    the fiddlier placement.

    The floor has to hold on every SIMPLE CYCLE, which is why this works on
    shortest paths rather than on SCCs.  Counting stages per SCC is the
    tempting cheap version and it is wrong in exactly the way that matters: on
    gcd, the SCC holding the main loop carries 34 stages and still contains
    control_merge2 -> cond_br22 -> control_merge2 with ONE.  Summing over a
    component says that ring is fine; it deadlocks anyway.

    So: weight each edge by the stages on it, find the lightest cycle in the
    whole graph, and if it is under the floor, deepen a link on it.  Repeat.
    The lightest cycle is `min over edges (u,v) of w(u,v) + dist(v -> u)`,
    which is all-pairs shortest paths -- cheap here because the weights are
    small non-negative ints and the graphs are a few hundred nodes.
    """
    try:
        from . import slack
    except ImportError:
        import slack

    edges, _adj = slack.build_node_graph(func)
    edges = [e for e in edges if e.value not in exclude]
    n = len(func.nodes)
    depth = {ssa: 1 for ssa in linked}
    extra = collections.defaultdict(int)          # storage that is not a link site (BDC_RING_COUNT_OLINKS)
    if RING_COUNT_OLINKS:
        for i, node in enumerate(func.nodes):
            nm = instname(node, i)
            if len(node.results) == 2 and nm in MERGE_OUT_LINK:
                for r in node.results: extra[r] += 1
            if len(node.results) == 2 and nm in MERGE_RES_LINK:
                extra[node.results[0]] += MERGE_RES_DEPTH

    def lightest_cycle():
        """(weight, [edges round it]) for the lightest cycle, or None."""
        out = {v: [] for v in range(n)}
        for e in edges:
            out[e.producer].append((e.consumer, depth.get(e.value, 0) + extra.get(e.value, 0), e))

        def dijkstra(src):
            dist = {src: 0}
            pred = {}
            pq = [(0, src)]
            while pq:
                c, u = heapq.heappop(pq)
                if c > dist.get(u, _INF):
                    continue
                for v, w, e in out[u]:
                    if c + w < dist.get(v, _INF):
                        dist[v], pred[v] = c + w, e
                        heapq.heappush(pq, (c + w, v))
            return dist, pred

        best = None
        for u in range(n):
            dist, pred = dijkstra(u)
            for v, w, e in out[u]:
                # A cycle: the edge u->v, then the shortest way back v -> u.
                back = dist.get(u) if v == u else None
                if v != u:
                    d2, p2 = dijkstra(v)
                    back = d2.get(u)
                    if back is None:
                        continue
                    path, at = [], u
                    while at != v:
                        pe = p2[at]
                        path.append(pe)
                        at = pe.producer
                    ring = [e] + path
                else:
                    ring = [e]
                    back = 0
                key = (w + back, sorted(str(x.value) for x in ring))
                if best is None or key < best[0]:
                    best = (key, w + back, ring)
        return None if best is None else (best[1], best[2])

    for _ in range(len(edges) + 1):
        found = lightest_cycle()
        if found is None or found[0] >= RING_MIN_STAGES:
            return depth
        weight, ring = found
        cand = [e for e in ring if e.value in depth]
        if not cand:
            # cycle_sites() runs first and links every cycle, so a cycle with
            # no linked edge at all means the two rules disagree about what a
            # cycle is -- report it rather than paper over it.
            raise EmitError(
                f"{func.name}: cycle through "
                f"{[slack.node_label(func, e.producer) for e in ring]} has no "
                f"linked edge to deepen")
        cand.sort(key=lambda e: (
            func.nodes[e.consumer].op not in HEADER_OPS, str(e.value)))
        depth[cand[0].value] += RING_MIN_STAGES - weight
    raise EmitError(f"{func.name}: ring depth did not converge")


# ---------------------------------------------------------------------------
# The token floor: RING_MIN_STAGES for a cycle that carries more than one token, and for two paths that carry
# different numbers of tokens between one fork and one join.  A correctness rule, on by default (BDC_TOKEN_FLOOR=0
# turns it off, for negative controls only).  research/data/suite/ringfloor.md has the measurements.
#
# THE MODEL.  A storage stage (bd_link, each stage of a bd_pipe, a merge's olink / rlink, a fork output link) is a
# Muller half buffer, c = C(req_in, ~c_next).  Everything else on a ring is a rendezvous with no storage: a join
# (bd_join, a mux's select with its data, a cond_br's condition with its data, a compute cell's operands) is a
# C-element on the requests; a fork is a C-element on the acknowledges; a steer is two AND gates.  So stage t rises
# when every stage feeding it has risen and every stage it feeds has fallen, and falls in the dual case.  While a loop
# iterates (each mux taking its back edge, each loop steer continuing) that is a marked graph on the stage
# transitions: per stage edge s -> t, the arcs s+ -> t+ and s- -> t- (data forward) and t+ -> s-, t- -> s+ (the
# acknowledge back).  A marked graph is live iff every one of its cycles holds a token, and a cycle's token count never
# changes, so it can be read off one state.
#
# TOKENS.  Take the state at an iteration boundary: one loop-carried value resting on each back edge (a data input of a
# mux / merge / control_merge fed from the same or a later basic block), that stage high and its neighbours low, every
# other stage low.  Per stage edge s -> t exactly one arc holds a token: an acknowledge arc when c_s == c_t, a data arc
# when they differ, and a resting value makes exactly the two stage edges around it differ.  A marked-graph cycle is a
# closed walk over stage edges, each taken with the data (it uses the acknowledge arcs: one token per stage, minus two
# per value resting there) or against it (the data arcs: two per resting value).  With d = the back edges a stage edge
# crosses (0 or 1), its token count is
#     sum over edges walked with the data of (1 - 2d)  +  sum over edges walked against it of 2d,
# which has to be >= 1.
#
# WHAT THAT SAYS.  (1) A directed cycle with S stages that threads T back edges (T tokens) needs S >= 2T + 1: two
# stages per token, plus one to move into.  T = 1 is RING_MIN_STAGES = 3.  kernels/quadrec's a <- b <- c <- d <-
# t(a, b, c, d) ring threads four back edges and had 6 stages; it needs 9.  (2) Two paths from one fork to one join,
# Q crossing K more back edges than P, need 2K stages on Q between the fork and the join (the stage after the join is
# shared by both and is the slot the tokens move into; that is the +1 at a join turnaround below).  This one no cycle
# count sees.  quadrec's loop-condition fork feeds every loop steer, so d -> c (cond_br13 -> a link -> mux4 -> fork5 ->
# cond_br12) and the condition's direct wire to cond_br12 are such a pair with K = 1: with ONE stage on that back
# edge the condition fork cannot return to zero until the next condition token has arrived, and it deadlocks with
# every cycle at 2T + 1 (measured: ring_tokens.py reads +1 and simcheck still hangs).  The fix is two stages on each
# rotation back edge, which is also enough for the ring (4 x 2 + 1 = 9 with the link in front of the adder).
#
# THE WALK, on the node graph (the stage-level walk turns at the stage after a join and the stage before a fork; the
# shared piece in between cancels, except the stage after a join, which counts once: +1).  A state is (channel,
# direction).  Forward along a channel costs stages - 2 x tokens; backward costs 2 x tokens.  Through a node: forward
# from an input to an output, backward from an output to an input; a JOIN turnaround (forward in on one input, back out
# on another) only between inputs that are joined -- not two data inputs of a mux, not two inputs of a merge or
# control_merge (one of them fires); a FORK turnaround (back in on one output, forward out on another) only between
# outputs that leave together -- a fork's, a control_merge's result and index -- not a cond_br's two branches.
# Memory ops are passed through and never turned at (not modelled).  A back edge counts only on a cycle (a mux fed from
# its own basic block in loop-free code is not one).  A loop's ENTRY channels (the inputs of its header muxes / merges /
# control_merges that are not back edges) and EXIT channels (the other branch of every steer on the loop's condition --
# the condition whose steer feeds a back edge, traced back through forks) are not walked, for every loop at once: they
# belong to other modes of the circuit than the iterating one, and a walk that mixes modes is no cycle of any one
# marked graph.  Everything else is walked, across strongly connected components: a loop's body is often several
# (quadrec's rotation is one, its loop-control ring another; the condition fork that feeds every steer joins them in
# one direction only), and the walk that deadlocked quadrec runs through both.  So an inner loop is seen iterating, or
# skipped (its guard's other branch), never passed through in one trip.
#
# THE FLOOR.  Find a walk with token count <= 0 (Bellman-Ford on weights scaled so that "<= 0" is "< 0"), add one
# stage to a link it walks forward -- a back edge first (the token's own channel, and the only link some of these
# walks have), then the link with the fewest stages, then by name -- and repeat.  It runs after ring_depths() and
# only ever adds, so a function where every walk already holds a token emits exactly what it did before.
TOKEN_FLOOR = os.environ.get("BDC_TOKEN_FLOOR", "1") != "0"
# THE PASS-THROUGH MODES (research/data/suite/hangs.md).  The walks above see each loop iterating; an inner loop is never
# walked through its entry and exit, so the circuit between an inner loop's last trip and its next entry -- the outer
# loop's own ring -- was never checked.  For every loop P with a loop nested in it, the floor also walks the graph with
# P iterating and every loop nested in P passed through in one trip (token_graph's `mode`).  A back edge is read from
# where its value comes from, through casts (Dynamatic puts the extui of a loop's initial value in the loop's own header
# block, which made matrix's entry channels look like back edges).  BDC_TOKEN_FLOOR_PASS=0 drops the modes (negative
# controls only).
TOKEN_FLOOR_PASS = os.environ.get("BDC_TOKEN_FLOOR_PASS", "1") != "0"
_TF_PASS_ONLY = ("load", "store", "mem_controller", "lsq")
_TF_CAST = ("extui", "extsi", "trunci")


def _bb(node):
    v = node.attrs.get("handshake.bb")
    try:
        return int(v.value) if v is not None else -1
    except (AttributeError, ValueError):
        return -1


def _tf_structure(func, exclude=frozenset()):
    """The loop structure the token floor's walks read: (every, base_skip, loops).

    every = [(value, producer, consumer, operand, tokens)] for every channel not in `exclude`; base_skip = the entry and
    exit channels of every loop, as (value, consumer, operand) -- the original walk graph walks everything else;
    loops = {header block: {"back", "entry", "exit": sets of (value, consumer, operand), "latch": block}}, one per loop
    (Dynamatic gives each loop one header block and numbers a loop's blocks contiguously, so loop L is nested in loop P
    when P's header block < L's and L's latch block <= P's)."""
    try:
        from . import slack
    except ImportError:
        import slack
    nodes = func.nodes
    edges, _adj = slack.build_node_graph(func)
    adj = collections.defaultdict(set)
    for e in edges:
        if e.value not in exclude:
            adj[e.producer].add(e.consumer)
    comp = {}
    for k, scc in enumerate(slack.tarjan_scc(list(range(len(nodes))), adj)):
        if slack._is_cycle(scc, adj):
            for v in scc:
                comp[v] = k
    producer = {r: i for i, n in enumerate(nodes) for r in n.results}
    passthru = ("extui", "extsi", "trunci", "br")

    def root(v):                                  # a steer's condition, back through forks and pass-throughs
        while v in producer and nodes[producer[v]].op in ("fork", "lazy_fork") + passthru \
                and nodes[producer[v]].operands:
            v = nodes[producer[v]].operands[0]
        return v

    def obb(n):                                   # the block a value comes from: a cast's is its operand's
        while n.op in _TF_CAST and n.operands and n.operands[0] in producer:
            n = nodes[producer[n.operands[0]]]
        return _bb(n)

    every = []                                    # (value, producer, consumer, operand, tokens)
    for i, node in enumerate(nodes):
        for r in node.results:
            if r in exclude:
                continue
            for (c, k) in func.consumers.get(r, []):
                cn = nodes[c]
                tok = int(((cn.op == "mux" and k >= 1) or cn.op in ("merge", "control_merge"))
                          and 0 <= _bb(cn) <= obb(node) and i in comp and comp.get(c) == comp[i])
                every.append((r, i, c, k, tok))
    headers = {c for (_r, _i, c, _k, t) in every if t}
    skip = set()                                  # the loops' entry and exit channels, as (value, consumer, operand)
    cont = collections.defaultdict(set)           # loop condition (root) -> the steer result index that continues
    loops = {}
    cond_loop = {}                                # loop condition (root) -> the loop's header block
    for (r, i, c, k, t) in every:
        cn = nodes[c]
        if not t and c in headers and ((cn.op == "mux" and k >= 1) or cn.op in ("merge", "control_merge")):
            skip.add((r, c, k))                   # entry
        if t:                                     # the steer this back edge leaves, through pass-throughs
            lp = loops.setdefault(_bb(cn), {"back": set(), "entry": set(), "exit": set(), "hdr": set(), "latch": -1})
            lp["back"].add((r, c, k))
            lp["hdr"].add(c)
            v, p = r, i
            while nodes[p].op in passthru and nodes[p].operands and nodes[p].operands[0] in producer:
                v = nodes[p].operands[0]
                p = producer[v]
            lp["latch"] = max(lp["latch"], _bb(nodes[p]))
            if nodes[p].op == "cond_br":
                cont[root(nodes[p].operands[0])].add(nodes[p].results.index(v))
                cond_loop.setdefault(root(nodes[p].operands[0]), _bb(cn))
    for (r, i, c, k, t) in every:
        cn = nodes[c]
        if not t and ((cn.op == "mux" and k >= 1) or cn.op in ("merge", "control_merge")):
            for lp in loops.values():
                if c in lp["hdr"]:
                    lp["entry"].add((r, c, k))
    for i, node in enumerate(nodes):              # exit: every steer on a loop's condition, its other branch
        if node.op != "cond_br":
            continue
        d = cont.get(root(node.operands[0]))
        if d is None or len(d) != 1:
            continue
        other = node.results[1 - next(iter(d))]
        for (c2, k2) in func.consumers.get(other, []):
            skip.add((other, c2, k2))
            hb = cond_loop.get(root(node.operands[0]))
            if hb in loops:
                loops[hb]["exit"].add((other, c2, k2))
    return every, skip, loops


def _tf_nested(loops, p):
    """The header blocks of the loops nested (at any depth) in loop p."""
    return {h for h, lp in loops.items()
            if h != p and h > p and lp["latch"] >= 0 and lp["latch"] <= loops[p]["latch"]}


def tf_pass_modes(func, exclude=frozenset()):
    """The token floor's pass-through modes: the header block of every loop that has a loop nested in it."""
    _every, _skip, loops = _tf_structure(func, exclude)
    return sorted(h for h in loops if _tf_nested(loops, h))


def token_graph(func, linked, depth, exclude=frozenset(), mode=None):
    """The walk graph of the token floor (see the block above).

    Returns (chans, out): chans[i] = (value, producer, consumer, operand, stages, tokens) for every channel walked
    (all but memory-absorbed ones and the loops' entry and exit channels); out[s] = [(s2, weight)] for states
    s = 2 * i (channel i walked forward) and 2 * i + 1 (backward).

    mode = None: every loop iterating (the walks above).  mode = the header block of a loop P: P iterates and every
    loop nested in P passes through in one trip -- its entry and exit channels are walked (no tokens: no value rests
    on them at P's iteration boundary) and its back edges are not -- while every other loop is walked as in mode None.
    That is the circuit between an inner loop's last trip and its next entry, which mode None never walks: matrix's
    inner loop exits, the middle loop's back edge returns to its header, and the inner loop's next entry (its initial
    values, through the header muxes, whose selects come from the inner header's control_merge) has to wait for the
    inner header's previous output to return to zero (research/data/suite/hangs.md)."""
    nodes = func.nodes
    every, skip, loops = _tf_structure(func, exclude)
    if mode is not None:
        inner = _tf_nested(loops, mode)
        skip = set()
        for h, lp in loops.items():
            if h in inner:
                skip |= lp["back"]
            else:
                skip |= lp["entry"] | lp["exit"]
    two_in = {i for i, n in enumerate(nodes) if n.op == "control_merge" and len(n.operands) >= 2}
    olink = {i: 1 for i in two_in if instname(nodes[i], i) in MERGE_OUT_LINK}
    chans, ins, outs = [], collections.defaultdict(list), collections.defaultdict(list)
    for (r, i, c, k, tok) in every:
        if (r, c, k) in skip:
            continue
        node = nodes[i]
        st = depth.get(r, 1) if r in linked else 0
        if node.op in ("fork", "lazy_fork") and vname(r) in FORK_OUT_LINK:
            st += 1
        if i in two_in and r == node.results[0] and instname(node, i) in MERGE_RES_LINK:
            st += MERGE_RES_DEPTH
        j = len(chans)
        chans.append((r, i, c, k, st, tok))
        outs[i].append(j)
        ins[c].append(j)

    def joined(node, k1, k2):
        if node.attrs.get("bdc.xtok") is True:
            return True        # BDC_MEM_XBLOCK: a station joins its token with its operands (bdc/mem.py ujoin)
        if node.op in _TF_PASS_ONLY or node.op in ("merge", "control_merge"):
            return False
        if node.op == "mux":
            return (k1 == 0) != (k2 == 0)
        return True

    def together(node):
        if node.attrs.get("bdc.xtok") is True:
            return node.op == "load"     # BDC_MEM_XBLOCK: a load's data and its token leave through one bd_fork
        return node.op in ("fork", "lazy_fork", "control_merge")

    out = [[] for _ in range(2 * len(chans))]
    for j, (r, p, c, k, st, tok) in enumerate(chans):
        cn, pn = func.nodes[c], func.nodes[p]
        # forward on j, arriving at c through operand k
        for j2 in outs[c]:
            out[2 * j].append((2 * j2, chans[j2][4] - 2 * chans[j2][5] + olink.get(c, 0)))
        for j2 in ins[c]:
            if j2 != j and joined(cn, k, chans[j2][3]):
                out[2 * j].append((2 * j2 + 1, 1 + 2 * chans[j2][5]))
        # backward on j, arriving at p through its result r
        for j2 in ins[p]:
            out[2 * j + 1].append((2 * j2 + 1, 2 * chans[j2][5]))
        if together(pn) and (pn.op not in _TF_PASS_ONLY or pn.attrs.get("bdc.xtok") is True):
            for j2 in outs[p]:
                if j2 != j:
                    out[2 * j + 1].append((2 * j2, chans[j2][4] - 2 * chans[j2][5]))
    return chans, out


def short_walk(chans, out):
    """A closed walk whose token count is <= 0, as (count, [states]), or None.  Bellman-Ford (queue form) on
    weight * M - 1, M = states + 1: a simple cycle of n <= states steps is negative there iff its count is <= 0."""
    n = len(out)
    if n == 0:
        return None
    m = n + 1
    dist, pred, steps = [0] * n, [-1] * n, [0] * n
    queue, inq = collections.deque(range(n)), [True] * n
    hit = None
    while queue and hit is None:
        u = queue.popleft()
        inq[u] = False
        du = dist[u]
        for v, w in out[u]:
            nd = du + w * m - 1
            if nd < dist[v]:
                dist[v], pred[v], steps[v] = nd, u, steps[u] + 1
                if steps[v] >= n:
                    hit = v
                    break
                if not inq[v]:
                    inq[v] = True
                    queue.append(v)
    if hit is None:
        return None
    for _ in range(n):            # walk back onto the cycle itself
        hit = pred[hit]
    cyc, at = [hit], pred[hit]
    while at != hit:
        cyc.append(at)
        at = pred[at]
    cyc.reverse()
    total = 0
    for i, u in enumerate(cyc):
        v = cyc[(i + 1) % len(cyc)]
        total += min(w for v2, w in out[u] if v2 == v)
    return total, cyc


def token_floor(func, linked, depth, exclude=frozenset(), forbid=frozenset()):
    """Deepen links until every walk holds a token (the block above).  A short walk that walks no linked channel
    forward gets a new link (one stage) on one of its forward channels, chosen the same way (a back edge first, then by
    name), never on a channel in `forbid` (no net there: fused away, absorbed into a memory station, BDC_NO_LINK).
    Returns [(value, new depth)] in the order the stages were added; changes `linked` and `depth` in place.  Nothing
    to add, nothing changes."""
    added = []
    modes = [None] + (tf_pass_modes(func, exclude) if TOKEN_FLOOR_PASS else [])
    for _ in range(4 * len(func.nodes) + 16):
        for mode in modes:
            chans, out = token_graph(func, linked, depth, exclude, mode=mode)
            found = short_walk(chans, out)
            if found is not None:
                break
        if found is None:
            return added
        count, cyc = found
        fwd = {chans[s // 2][0] for s in cyc if s % 2 == 0}
        tok = {}
        for (r, _p, _c, _k, _s, t) in chans:
            tok[r] = max(tok.get(r, 0), t)
        cand = sorted((v for v in fwd if v in linked), key=lambda v: (-tok[v], depth.get(v, 1), str(v)))
        if not cand:
            new = sorted((v for v in fwd if v not in forbid and v not in exclude), key=lambda v: (-tok[v], str(v)))
            if not new:
                raise EmitError(
                    f"{func.name}: a walk through "
                    f"{sorted({instname(func.nodes[chans[s // 2][2]], chans[s // 2][2]) for s in cyc})} holds "
                    f"{count} token(s) and has no channel walked forward that can take storage")
            linked.add(new[0])
            depth[new[0]] = 1
            added.append((new[0], 1))
            continue
        depth[cand[0]] = depth.get(cand[0], 1) + 1
        added.append((cand[0], depth[cand[0]]))
    raise EmitError(f"{func.name}: the token floor did not converge")


def select_channels(func):
    """Channels whose data is read as a SELECT, not as ordinary data.

    The distinction is a timing one and it comes straight from bd_link.v's
    header: a link's `req_out` LEADS its `data_out`, by one latch arc per
    stage, and the header is explicit that this is harmless for a consumer
    that closes on ack-fall and bites only "at a boundary that SAMPLES the
    request edge".

    A select is exactly such a boundary.  bd_mux's join is
    C(x_req, ctl_req . ~s) and bd_steer's branch is req . s -- both read the
    value combinationally, gated by the request that arrived ahead of it.  Feed
    one from a DELAY(0) link and the gate evaluates for one arc on a value that
    has not landed, which shows up in simulation as an X on the branch request.

    So these channels, and only these, need their link's outgoing request
    padded.  Everywhere else DELAY stays 0, which is the cell the design review
    costed.
    """
    sel = set()
    for node in func.nodes:
        # operand 0 is the condition of a cond_br/select and the select of a
        # mux -- see result_channels(), which reads the data width off the
        # OTHER operands for exactly these three ops.
        if node.op in ("cond_br", "mux", "select") and node.operands:
            sel.add(node.operands[0])
    return sel


def link_sites(func, channels, fusion=None, exclude=frozenset()):
    """Which channels get a bd_link, as a set of SSA names.

    Two rules, in order, for two unrelated reasons -- measurability, then
    cycle-breaking.  Rule 2 runs second and is told what rule 1 already
    covered, so it only pays for the cycles rule 1 missed: on gcd that is 4
    extra links on top of 123.

    Swap these functions to change the storage policy.  Three alternatives
    were on the table for rule 1 and this is the cheap end of them: storage on
    every data channel (simplest, most area), storage where the uncut
    combinational depth exceeds a threshold (needs a route to decide, so it
    becomes an iterate-until-it-passes loop), or storage at basic-block
    boundaries (cheap, but nothing bounds the within-block path).

    Expect to revisit rule 1 against measurements rather than argument.  Rule
    2 is not a policy in the same sense and is not negotiable against
    measurements: below RING_MIN_STAGES storage stages per cycle the design
    does not work at all.  This function decides WHERE the links go; how deep
    each one has to be is ring_depths(), and both have to hold.  Nothing
    downstream depends on which rule put a link where -- the emitter asks these
    two functions and wires up whatever they say.

    `fusion`, when given, switches rule 1 to measurability_sites_fused() --
    BDC_OP_FUSION's variant, storage on a fused region's external inputs
    rather than on every arithmetic op's own operands.  Rule 2 (cycle_sites)
    is unchanged either way: it operates on the full, fusion-oblivious
    handshake graph, which is safe because a fusable region can never itself
    close a cycle (that always needs a mux/control_merge), so it can never be
    asked to link an edge that fusion has already turned into a bare wire.
    Emitter.__init__ checks that this holds rather than trusting the
    argument.
    """
    if fusion is not None:
        sites = measurability_sites_fused(func, channels, fusion)
    else:
        sites = measurability_sites(func, channels)
    return sites | cycle_sites(func, sites, exclude=exclude)


# ---------------------------------------------------------------------------
# A measurement knob, OFF by default and not part of any correctness rule.
#
# On silicon each kernel costs a startlingly flat amount per loop iteration
# (xorshift 104 ns, collatz 166, collatz64 190) almost independently of what
# the loop computes, and dividing by the stages on the ring gives 15-21 ns per
# stage.  Whether that is the MARGINAL cost of a stage is a separate claim
# from the average, and the two differ if there is fixed overhead per
# iteration -- so it has to be measured as a slope, not inferred from one
# point.
#
# BDC_RING_PAD=N deepens exactly ONE link per loop: the one feeding the loop
# header, which is where ring_depths() already prefers to put depth (a header
# is the natural rest position for a loop-carried token).  Adding it in one
# place rather than spreading it keeps the sweep a clean single variable, and
# a bd_pipe at N+k circulates the same as k extra scattered stages.
#
# It changes latency and nothing else -- more storage on a ring is always
# safe, the floor is a MINIMUM.  Default 0, so the shipped build path is
# byte-identical to what it was.
RING_PAD = int(os.environ.get("BDC_RING_PAD", "0"))


def _apply_ring_pad(func, linked, depth):
    """Add RING_PAD stages to each loop's header link.  Returns what it did."""
    if RING_PAD <= 0:
        return []
    try:
        from . import slack
    except ImportError:
        import slack
    edges, adj = slack.build_node_graph(func)
    ids = list(range(len(func.nodes)))
    in_cycle = set()
    for scc in slack.tarjan_scc(ids, adj):
        if slack._is_cycle(scc, adj):
            in_cycle |= set(scc)
    padded = []
    for e in edges:
        if e.consumer not in in_cycle or e.producer not in in_cycle:
            continue
        if func.nodes[e.consumer].op not in HEADER_OPS:
            continue
        if e.value not in linked:
            continue
        depth[e.value] = depth.get(e.value, 1) + RING_PAD
        padded.append((e.value, slack.node_label(func, e.consumer), depth[e.value]))
    if not padded:
        # Say so rather than silently sweeping a variable that never moved --
        # a flat line would otherwise read as "stages are free".
        print(f"emit: BDC_RING_PAD={RING_PAD} but {func.name} has no linked "
              f"channel into a loop header; NOTHING WAS PADDED", file=sys.stderr)
    else:
        for val, who, now in padded:
            print(f"emit: BDC_RING_PAD={RING_PAD}: %{val} -> {who} now "
                  f"{now} stage(s)", file=sys.stderr)
    return padded


# ---------------------------------------------------------------------------
# Slack stages: an EMPTY stage behind every feed-forward link.
#
# A bd_link is a half buffer.  Its C node cannot rise again until the stage
# after it has taken the token AND its own request has returned to zero, so
# the cycle it sits on runs through the logic on BOTH sides of it: with cone A
# feeding link L feeding cone B, L's period is about fwd(A) + fwd(B) + the
# handshake.  Fusion made that the bottleneck.  It shrank xorshift to two
# cones and two links, and the routed fast-source interval (7.4 ns) came out
# ABOVE the routed latency (6.8 ns): the pipe was slower than the same logic
# with no storage in it at all, because every token has to clear both cones
# before the next may enter the first.
#
# One empty stage between the cones splits that cycle in two -- fwd(A) + eps
# and eps + fwd(B) -- so the interval drops toward the slower cone alone.  The
# stage costs W/2 latch LUTs, one control LUT and one forward hop of latency,
# and needs no logic of its own; the SDELAY rule-I check covers its request.
#
# Only where there IS logic on both sides.  A link fed straight from a port
# (or by nothing but forks and buffers from one) has fwd(A) = whatever the
# environment takes to answer an ack, which the design cannot shorten and
# which a stage cannot overlap with anything; routed, xorshift cap 8 (one
# cone, one link on the input) with a stage there went 6.3 -> 7.7 ns interval
# and 4.1 -> 5.5 ns latency.  Same for a link that feeds a port with no logic
# after it.  And only on links that are NOT on a cycle: a loop's ring carries
# one token per iteration round its loop-carried dependency, so its
# throughput IS its latency and an extra stage on it is pure cost;
# ring_depths() already puts exactly the depth a ring needs and no more.
#
# BDC_SLACK_STAGES=N is how many stages to add (default 1; 0 turns it off).
SLACK_STAGES = int(os.environ.get("BDC_SLACK_STAGES", "1"))


def _logic_before(func, value, linked, producer):
    """Is a matched-delay cell upstream of `value` with no link in between?"""
    seen, stack = set(), [value]
    while stack:
        v = stack.pop()
        if v in seen or v not in producer:
            continue
        seen.add(v)
        node = func.nodes[producer[v]]
        if node.op in DELAY_BEARING:
            return True
        stack.extend(o for o in node.operands if o not in linked)
    return False


def _logic_after(func, value, linked):
    """Is a matched-delay cell downstream of `value` with no link in between?"""
    seen, stack = set(), [value]
    while stack:
        v = stack.pop()
        if v in seen:
            continue
        seen.add(v)
        for ci, _operand in func.consumers.get(v, []):
            node = func.nodes[ci]
            if node.op in DELAY_BEARING:
                return True
            stack.extend(r for r in node.results if r not in linked)
    return False


def slack_sites(func, linked, exclude=frozenset()):
    """The linked channels that sit between two pieces of logic and on no
    cycle, as a set of SSA names."""
    try:
        from . import slack
    except ImportError:
        import slack
    edges, adj = slack.build_node_graph(func)
    ids = list(range(len(func.nodes)))
    comp = {}
    for k, scc in enumerate(slack.tarjan_scc(ids, adj)):
        if slack._is_cycle(scc, adj):
            for v in scc:
                comp[v] = k
    cyclic = {e.value for e in edges
              if e.producer in comp and comp[e.producer] == comp.get(e.consumer)}
    producer = {r: i for i, n in enumerate(func.nodes) for r in n.results}
    return {v for v in linked
            if v not in cyclic and v not in exclude
            and _logic_before(func, v, linked, producer)
            and _logic_after(func, v, linked)}


def _apply_slack_stages(func, linked, depth, exclude=frozenset()):
    if SLACK_STAGES <= 0:
        return set()
    sites = slack_sites(func, linked, exclude)
    for ssa in sites:
        depth[ssa] = depth.get(ssa, 1) + SLACK_STAGES
    return sites


# Per-link stage counts, for slack-matching experiments: BDC_LINK_DEPTHS=
# "ulink_n_v9=2,ulink_n_x=3".  A depth may only be raised -- ring_depths()'s
# answer is a floor the design does not work under.
LINK_DEPTHS = {}
for _item in filter(None, os.environ.get("BDC_LINK_DEPTHS", "").split(",")):
    _k, _, _v = _item.partition("=")
    LINK_DEPTHS[_k.strip()] = int(_v)


def _apply_link_depths(func, linked, depth, floor):
    for ssa in linked:
        want = LINK_DEPTHS.get(f"ulink_{vname(ssa)}")
        if want is None:
            continue
        if want < floor.get(ssa, 1):
            raise EmitError(f"{func.name}: BDC_LINK_DEPTHS asks for {want} "
                            f"stage(s) on ulink_{vname(ssa)}, under the "
                            f"{floor[ssa]} its rings need")
        depth[ssa] = want


# ---------------------------------------------------------------------------
# Results no call bounds: joined with the control results the call does bound
#
# A `source` offers a token forever (cells/rtl/bd_end.v: req = ~ack).  Inside a function that is harmless wherever an
# op joins the source's token with one that came from an argument -- the literal operand of an addi waits for the
# other operand, so it fires once per call.  It is not harmless where a source's tokens reach a function RESULT
# without any such join: bdc lowered `end` to wires, so that port produced tokens with no call at all.  Two of
# Dynamatic's tests do it (kernels/SUITE.md, suitew item 2): test_int16 (`return -1`: out0 = constant(source), 94162
# tokens in 400 us for one start) and unused_arg (the frontend drops the unread memref `a` and drives its memEnd,
# a_end, from a source: with the bench's acknowledge delay that is a ring oscillator, which the rule refuses as a
# combinational cycle with no storage).
#
# What Dynamatic means.  Its `end` is the function's terminator, its operands ARE the results, and it has no RTL (wires
# in its export); a source-fed result is simply valid on every clock.  Its testbench (tools/hls-verifier, HlsTb.cpp)
# sends start once and takes the call's outputs TOGETHER: one tb_join over the valid of every result and every control
# output (memory ends, end), whose ready goes back to all of them.  So a source-fed result is consumed exactly once per
# call, when the call's other outputs are there.  bdc's bench takes each output alone (out0 is captured as the call's
# completion, `end` and every <m>_end go to their own sinks), so the join has to be in the circuit: a result no call
# bounds is joined (bd_join, a C-element with reset) with a copy (bd_fork) of every CONTROL result the call does bound
# -- `end` and each memory's end.  Not start alone: Dynamatic's `end` IS start (in all 104 fixtures that parse it is the
# start argument through forks only), so joined with it alone a source-fed out0 would tell the bench "done" at the
# call's start, while its loops may still be running (gaussian's out0, a folded constant, is that shape); a memory's end
# comes after the exit block's control token (its ctrlEnd).  Not the data result: the bench takes it on its own, and a
# control result's timing beyond once per call does not matter to the bench.  Data, if any, is wired through: it is
# valid from the result's own request until its acknowledge, which is the joined channel's acknowledge, so the bundling
# holds with no delay (a constant is valid forever).  The bd_src now sits behind a consumer that resets
# (COMPILER-PLAN.md asks that of it).
#
# "No call bounds" is decided on tokens, not on reachability: a source reaches a result in 103 of the 104 fixtures
# that parse (every literal operand of every kernel), and nearly all of those are bounded by the op the literal
# feeds.  free_running() is the least fixpoint of: a source is free; a fork / constant / br / reshape / load is free
# when its (first) operand is (a load fires once per address); a join of channels (every compute op, the dividers bdc
# does not lower yet included, cmpi, select, cond_br, join, store, mem_controller) when ALL its operands are; a merge /
# control_merge when ANY is (one free input floods it); a mux when its select and any data input are.  Function
# arguments are never free.  An op not in that table with a free operand stops the emitter (do not assume).
#
# BDC_CALL_JOIN=0 restores the old wiring, byte for byte (the negative control).  A kernel with no free result emits
# exactly what it did before either way.
CALL_JOIN = os.environ.get("BDC_CALL_JOIN", "1") != "0"
_CJ_FIRST = ("constant", "fork", "lazy_fork", "br", "buffer", "trunci", "extui", "extsi", "load")
_CJ_ALL = ("join", "cond_br", "select", "cmpi", "addi", "subi", "muli", "andi", "ori", "xori", "shli", "shrsi",
           "shrui", "divsi", "divui", "remsi", "remui", "minui", "maxui", "minsi", "maxsi", "store", "mem_controller")
_CJ_ANY = ("merge", "control_merge")


def free_running(func):
    """The SSA values whose tokens no call bounds (see the block comment above)."""
    free = set()
    changed = True
    while changed:
        changed = False
        for node in func.nodes:
            if not node.results or node.results[0] in free:
                continue
            f = [o in free for o in node.operands]
            if node.op == "source":
                hit = True
            elif node.op in _CJ_FIRST:
                hit = bool(f) and f[0]
            elif node.op in _CJ_ALL:
                hit = bool(f) and all(f)
            elif node.op in _CJ_ANY:
                hit = any(f)
            elif node.op == "mux":
                hit = bool(f) and f[0] and any(f[1:])
            elif any(f):
                raise EmitError(f"line {node.src_line}: {node.op!r} reads a channel no call bounds (a source's) and "
                                f"free_running() has no rule for it -- add one, do not assume")
            else:
                hit = False
            if hit:
                free.update(node.results)
                changed = True
    return free


def call_join_plan(func, end_node):
    """([indices of the control results the call bounds], [indices of the results no call bounds]), or None when
    every result is bounded."""
    free = free_running(func)
    joined = [i for i, v in enumerate(end_node.operands) if v in free]
    if not joined:
        return None
    tied = [i for i, (r, v) in enumerate(zip(func.results, end_node.operands)) if r.is_control and v not in free]
    if not tied:
        raise EmitError(f"@{func.name}: result(s) {[func.results[i].name for i in joined]} take tokens from a source "
                        f"with no call bounding them, and no control result is bounded by the call to join them with")
    return tied, joined


# Stores: the completion obligation (research/data/suite/stores.md)
#
# WHAT DYNAMATIC PROMISES.  A controller that owns a store (dynamatic's
# mem_controller_loadless.v + mc_control in data/verilog/support/mc_support.v)
# raises memEnd only when (1) ctrlEnd has arrived -- no more accesses will
# come, (2) remainingStores == 0 and (3) no count token is being presented
# this cycle.  remainingStores is a clocked up/down counter: every basic block
# that holds stores sends the controller one COUNT token per execution,
# carrying how many stores that execution will make (the `constant` operands
# in the accessor list), and every store the controller performs subtracts
# one.  The function's `end` then waits for every memEnd.  So: the call
# returns only after every store it made has reached the RAM.
#
# WHY NOT A COUNTER HERE.  There is no clock to run one on.  An asynchronous
# up/down counter needs an arbitrated merge of the +k and -1 streams (they
# arrive concurrently), an accumulator ring and a steer -- and it would still
# be wrong: the count token of a block's LAST execution and ctrlEnd leave the
# same control fork on different paths, so nothing makes the count arrive
# first, and a count still in flight when ctrlEnd finds the counter at 0 lets
# memEnd fire early.  Dynamatic carries that race in clocked form (ctrl_ready
# is tied to 1; nothing orders count tokens against ctrlEnd).
#
# WHAT IS BUILT INSTEAD: THE STORE'S COMPLETION JOINS THE CONTROL FLOW.  A
# basic block executes every op in it exactly once per execution, so each
# execution of block B makes exactly one completion (the station's z: the RAM
# answered) per store in B.  Join those completions into B's OUTGOING control
# token -- the control-typed operand of B's terminator (br / cond_br) -- and
# the successor block cannot start until B's stores have landed.  Control is
# a single token passing from block to block, so every block execution lies
# on the causal chain that ends at the exit block, whose control is ctrlEnd:
# ctrlEnd is therefore after every store of the call, by construction and not
# by a race, and memEnd = join(memStart held, ctrlEnd) -- the load-only
# lowering, unchanged -- is correct.  The exit block has no terminator; a
# store there is joined into its own controller's ctrlEnd instead.
#
# The count tokens carry nothing this does not already know: checked here,
# each is a compile-time constant equal to its block's number of stores on
# that controller (one count per block, none for a block without stores), and
# then sunk at the controller (bd_snk), so their producers are not stalled.
#
# The rewrite is done on the graph (a `join` node, a third result on each
# store), BEFORE every analysis, so link_sites / ring_depths / token_floor see
# the new edges and the new cycles through the stores.
#
# Its cost: a block's successor waits for the block's stores, so control can
# no longer run ahead of them.  Its by-product: every access of the next block
# execution whose operands depend on that execution's control token (its
# control_merge / merge firing) is after this execution's stores.  Neither is
# Dynamatic's behaviour (Dynamatic lets control run ahead and needs an LSQ
# where accesses may alias across iterations); stores.md says what is shown.
#
# And the function's results: bdc's `end` drives each result port straight
# from its operand, so a kernel's out0 could leave before its memEnd.  For a
# function with a store, _op_end joins every operand first (Dynamatic's end:
# the call returns when all of them have arrived).
#
# Nothing here runs for a function without a store: its graph and its Verilog
# are what they were.

STORE_DONE_SFX = "_stdone"

# BDC_STORE_NOJOIN=1 -- THE ORDERING NEGATIVE CONTROL (research/data/suite/stores.md): the plan is made and checked,
# the count tokens are sunk and the end join is built, but no completion join is inserted and every store's z is tied
# off as before: memEnd = join(memStart held, ctrlEnd) with nothing ordering ctrlEnd after the stores.  Exists so the
# ordering check (tb_store1.v's store count at out0) can be seen to fail.  Never set it for anything that will be
# believed.
STORE_NOJOIN = os.environ.get("BDC_STORE_NOJOIN", "0") == "1"
# BDC_STORE_LOOPTOKEN=1 (opt-in, 2026-11-29; unset: the per-block join below, byte-identical): for a memory controller
# that owns stores and no load (its array is written, never read, in the kernel) whose stores all sit in one single-block
# loop, the stores' completions are NOT joined into the loop's control token. They feed a loop-carried control token c
# instead: c enters with the loop's entry control (a fork of it), the header muxes it like any loop-carried value
# (control_merge's index), c' = join(c, every completion of the iteration), the loop test steers c' back or out, and the
# controller's ctrlEnd waits for the c that leaves (beside the exit block's merge, or the loop's exit token itself). So
# the call still returns only after every store has landed -- memEnd is causally after every completion, by
# construction -- while the loop's control runs ahead of its stores by as much as the new channels buffer. Why: on fill
# the completion join put the memory port (8.5 ns at the measured band) on the loop's critical cycle; without it the
# timed graph's period falls 29950 -> 21935 ps and the port's own store loop binds (research/JOURNAL.md 2026-11-29). The
# ordering the join gave is not needed there: no access of that controller reads after the store. Anything that does
# not have this shape keeps the per-block join.
# BDC_STORE_LOOPTOKEN=2 (opt-in, 2026-11-29; =1 above is unchanged by it): =1 plus two shapes. (a) An in-place controller
# (a load and a store, LS: bdc's token chain orders the store after the load within an iteration) whose every accessor
# Dynamatic's dependence analysis marked `#handshake.mem_interface<MC>` with no `deps` attribute (bdc/frontend.sh step 5,
# mem-dep-analysis, then --mark-memory-interfaces: an access with a dependence it cannot rule out gets an LSQ and a deps
# list, and bdc lowers no LSQ), all of them in the loop's block. What the token gives up is the order of a store of
# iteration k before a load of a later iteration (the per-block join made every access of iteration k+1 wait for every
# store of iteration k): a read-after-write across iterations, which that analysis reports whenever it cannot rule it
# out. Every other order stays structural: one station per access serves its iterations in order (store after store,
# load after load), and within an iteration the load's completion is the store's token, so every load of iteration k
# precedes every store of iteration k' >= k (no write-after-read is lost). (b) A loop whose exit does not lead to the
# controller's ctrlEnd (the inner loop of a nest): the loop's exit token waits for the completion token (a join), so
# everything after the loop is after the loop's stores, as with the per-block join, and the stores leave the loop's
# own cycle. Rests on the MLIR coming from bdc/frontend.sh (its analysis decides MC); a fixture made with Dynamatic's
# force-mc would carry MC markings the analysis did not give -- never feed one to =2.
STORE_LOOPTOKEN = os.environ.get("BDC_STORE_LOOPTOKEN", "0") in ("1", "2")
STORE_LOOPTOKEN_EXT = os.environ.get("BDC_STORE_LOOPTOKEN", "0") == "2"
# BDC_STORE_LOOPTOKEN_FIFO=N (opt-in, 2026-11-29; unset or 0: nothing below runs, the output is byte-identical): with
# BDC_STORE_LOOPTOKEN, N link stages on each channel by which the completion token's ring reads the loop -- its tap of
# the loop merge's index (the ring mux's select), its tap of the loop's condition (the ring steer's) -- and on each
# store's completion channel into the ring's join. Without them every one of those is a four-phase handshake the loop
# waits on: the loop's index fork completes only when the ring mux takes the select, and a store station releases its
# operands (the load's data, the index) only when the ring's join takes its completion -- so the loop runs in step
# with its stores. Graph surgery on test_stdint s1 (=2 + MEM_TOKLINK, research/data/storetoken/README.md): the ring off
# the loop is worth up to -16 %, -37 % with a second RAM port. N stages let the loop run up to N iterations ahead.
STORE_LOOPTOKEN_FIFO = int(os.environ.get("BDC_STORE_LOOPTOKEN_FIFO", "0") or 0)
# BDC_STORE_LOOPTOKEN_MC=1 (opt-in, 2026-12-07; unset: byte-identical): with BDC_STORE_LOOPTOKEN, a block that holds the
# stores of more than one controller no longer refuses them all. Each controller is judged on its own shape as before
# and every eligible one gets its own completion token. The per-block join keeps only the stores of the controllers that
# are not eligible, if any. Why this is the same construction: a controller's token orders only its own stores, so
# that its ctrlEnd (and so memEnd and the call's results) or its loop's exit comes after every one of them. Its accesses
# all sit in this block (=2 refuses a load outside it). So no access to another controller's array needs an order
# against these stores: different controllers are different arrays (different RAMs). The taps of the loop's entry, index
# and condition chain one fork per controller. video_filter (three arrays read and written in one block) is the suite's
# case.
STORE_LOOPTOKEN_MC = os.environ.get("BDC_STORE_LOOPTOKEN_MC", "0") == "1"
SLT_FIFO_VALS = {}      # func name -> the channels above, filled by _store_looptoken, linked in Emitter.__init__
# BDC_MEM_XBLOCK (ON by default since 2026-12-08; it was opt-in from 2026-12-07): ONE
# PROGRAM-ORDER TOKEN PER CONTROLLER, THREADED ALONG THE CONTROL FLOW (mem_xblock_rewrite). Only for a controller whose
# deps lists name two of its accessors in different blocks -- what _check_deps_on_chain refuses without it ("a token
# across blocks pairs executions that need not alternate": binary_search's deadlock). The token goes where the control
# token goes: it enters with a copy of start, at each block's entry a mux on the block's control_merge index picks it
# from the predecessor that the control came from, inside the block it passes through the block's accessors of that
# controller in program order (each station's `c` is the current token; its completion -- a load's z, forked; a
# store's completion channel, forked beside its per-block join -- is the next), at the block's exit a steer on the
# block's own branch condition sends it where the control goes (straight through on a br), and at the exit block it
# is joined into the controller's ctrlEnd. So the controller serves its accesses in program order across blocks and
# loops, and memEnd waits for the token. A station acknowledges its `c` only when its own access has landed
# (bdc/mem.py `hold`), so the ring a loop closes through a station needs storage like any other: the stations and the
# token's channels are ordinary graph edges (the load/store nodes get the token as one more operand, a load one more
# result), so link_sites / ring_depths / token_floor place it, and xblock_ring_check() refuses an emission where a
# simple cycle of the token's channels has fewer than RING_MIN_STAGES stages.
# BDC_MEM_XBLOCK_NEG=1: THE NEGATIVE CONTROL, WRONG ON PURPOSE -- the same graph, but each block's FIRST accessor of the
# controller takes no token (a plain station: per-block chains only) and the incoming token is joined with the block's
# last completion instead, so nothing orders a block's first access after the previous block's accesses; the deps
# check is bypassed as with the knob. BDC_MEM_XBLOCK_NOJOIN=1 (an arm, with either): the stores of a threaded
# controller complete into the token only -- no per-block completion join -- so the token is the only thing that
# orders them against later accesses (memEnd still waits for every one of them: they are on the token's path to
# ctrlEnd).
# Default ON (2026-12-08, "a fix is just fixed"): the routed check xblock_cov passed 32 / 32 (8 tests x 4 seeds, every
# array right after every call; research/data/memorder/xblock/README.md), and with it on, every flow fixture
# (cloud/fixtures/frontend and frontend_u4, 123) emits the same Verilog in both the plain and the flow's exact form, or
# is refused for the same reason (research/data/memorder/xblock/default_census.txt): it changes only what bdc refused.
# BDC_MEM_XBLOCK=0 turns it off -- for that identity check and the negative controls' baselines, not for a build.
MEM_XBLOCK = os.environ.get("BDC_MEM_XBLOCK", "1") == "1"
MEM_XBLOCK_NEG = os.environ.get("BDC_MEM_XBLOCK_NEG", "0") == "1"
MEM_XBLOCK_NOJOIN = os.environ.get("BDC_MEM_XBLOCK_NOJOIN", "0") == "1"
# BDC_MEM_XBLOCK_DECOUPLE=N (an arm, with either; with NOJOIN it takes every other order away): N link stages on the
# address and data operands of every store of a threaded controller (BDC_STORE_OPLINK's mechanism), on each of the
# token's reads of the control (its taps of the control_merge indexes and of the branch conditions, as
# BDC_STORE_LOOPTOKEN_FIFO does for its ring) and on every channel of the token itself (BDC_MEM_TOKLINK's latch, on
# every hop: a four-phase token holds every fork it passed until storage takes it). Without
# them a station, which acknowledges its operands (the token among them) only when its access has landed and its
# completion has been taken, holds the loop rings that feed it (a fork of i into its address) until the next station
# on the token's path has finished too, and the token's mux and steer hold the control's index and condition forks
# until the token arrives -- so the control and every value ring wait for the accesses, and that, not the token, keeps
# a later block's access behind an earlier one. With them and NOJOIN the control may run N iterations ahead of the
# token, which is then the only order between the controller's accesses: the arm that shows the token carries the
# order (it must pass), and with BDC_MEM_XBLOCK_NEG the arm that shows the vectors exercise it (it must fail).
MEM_XBLOCK_DECOUPLE = int(os.environ.get("BDC_MEM_XBLOCK_DECOUPLE", "0") or 0)


def _rebuild_index(func):
    """func.producer / func.consumers after func.nodes changed: the parser's
    own two passes (hs/parse.py _Parser._resolve), so a rewritten function
    looks exactly like one that was parsed that way."""
    producer = {k: v for k, v in func.producer.items()
                if isinstance(v, parse.ArgSource)}
    for ni, n in enumerate(func.nodes):
        for ri, name in enumerate(n.results):
            producer[name] = parse.ResultSource(ni, ri)
    for name in list(producer.keys()):
        if "#" not in name:
            producer.setdefault(f"{name}#0", producer[name])
    consumers = {}
    for ni, n in enumerate(func.nodes):
        for oi, ref in enumerate(n.operands):
            if ref not in producer:
                raise EmitError(f"{func.name}: operand %{ref} of {n.op!r} "
                                f"(line {n.src_line}) has no producer after "
                                f"the store-completion rewrite")
            consumers.setdefault(ref, []).append((ni, oi))
    func.producer, func.consumers = producer, consumers


def _replace_operand(node, old, new):
    hits = 0
    for item in node.arg_items:
        if isinstance(item, parse.OperandSegment):
            for sub in item.items:
                if isinstance(sub, parse.OperandItem) and sub.value == old:
                    sub.value = new
                    hits += 1
    if hits != 1:
        raise EmitError(f"{node.op} at line {node.src_line}: operand %{old} "
                        f"appears {hits} times, expected once")


def _const_value(node):
    v = node.attrs.get("value")
    return getattr(v, "value", v)


def source_literals(func):
    """The SSA values that carry a literal fired by a bare source: a `constant` whose trigger is a source's token (or a
    fork of it), and the forks of its value.  Each holds the same value forever, so a link on one has nothing to latch
    (emit_links)."""
    nodes = func.nodes
    cons = collections.defaultdict(list)
    for i, n in enumerate(nodes):
        for o in n.operands:
            cons[o].append(i)

    def forks_of(starts):
        seen, todo = set(), list(starts)
        while todo:
            v = todo.pop()
            if v in seen:
                continue
            seen.add(v)
            todo += [r for ci in cons.get(v, []) if nodes[ci].op == "fork" for r in nodes[ci].results]
        return seen
    tok = forks_of(n.results[0] for n in nodes if n.op == "source" and n.results)
    return forks_of(n.results[0] for n in nodes if n.op == "constant" and n.results and n.operands
                    and n.operands[0] in tok)


def split_shared_sources(func):
    """BDC_SPLIT_SOURCES (see the knob): every source tree (a source, the forks of its token, the constants it fires, the
    forks of their values) with more than one reader becomes one source + constant per reader.  Returns
    [(source name, [reader names])] for the trees rewritten; [] (graph untouched) when there is none.  Idempotent."""
    plan = getattr(func, "_bdc_split_plan", None)
    if plan is not None:
        return plan
    nodes = func.nodes
    cons = collections.defaultdict(list)
    for i, n in enumerate(nodes):
        for k, o in enumerate(n.operands):
            cons[o].append((i, k))
    # every value a source tree carries (a source's token, a fork of it, a constant it fires, a fork of that)
    lit = set()
    for i, n in enumerate(nodes):
        if n.op == "source":
            todo = [n.results[0]]
            while todo:
                v = todo.pop()
                if v in lit:
                    continue
                lit.add(v)
                for (ci, _k) in cons.get(v, []):
                    if nodes[ci].op in ("fork", "constant"):
                        todo += nodes[ci].results
    taken = {r for n in nodes for r in n.results} | {a.ssa_name for a in func.args}
    hnames = {n.attrs.get("handshake.name") for n in nodes}
    drop, new_nodes, plan = set(), [], []
    for si, src in enumerate(nodes):
        if src.op != "source":
            continue
        tree, leaves, ok = {si}, [], True
        todo = [(src.results[0], None)]          # (value, the constant node it carries, or None for the bare token)
        while todo and ok:
            v, c = todo.pop()
            for (ci, k) in cons.get(v, []):
                n = nodes[ci]
                if n.op == "fork":
                    tree.add(ci); todo += [(r, c) for r in n.results]
                elif n.op == "constant" and c is None:
                    tree.add(ci); todo.append((n.results[0], ci))
                elif n.op == "sink":
                    tree.add(ci)
                elif (c is not None and n.op in FUSABLE_OPS and n.operands.count(v) == 1
                      and any(o not in lit for o in n.operands)):
                    leaves.append((ci, v, c))
                else:
                    ok = False
                    break
        if not ok or not any(nodes[t].op == "fork" for t in tree) or not leaves:
            continue
        for j, (ci, v, c) in enumerate(leaves):
            cn = nodes[c]
            sres, cres = f"{src.results[0]}_ss{j}", f"{cn.results[0]}_ss{j}"
            sname = f"{src.attrs.get('handshake.name', 'source')}_ss{j}"
            cname = f"{cn.attrs.get('handshake.name', 'constant')}_ss{j}"
            if {sres, cres} & taken or {sname, cname} & hnames:
                raise EmitError(f"{func.name}: BDC_SPLIT_SOURCES: name {sres} / {cres} / {sname} / {cname} is taken")
            taken |= {sres, cres}; hnames |= {sname, cname}
            sattrs = dict(src.attrs); sattrs["handshake.name"] = sname
            if "handshake.bb" in nodes[ci].attrs:
                sattrs["handshake.bb"] = nodes[ci].attrs["handshake.bb"]
            cattrs = dict(cn.attrs); cattrs["handshake.name"] = cname
            if "handshake.bb" in nodes[ci].attrs:
                cattrs["handshake.bb"] = nodes[ci].attrs["handshake.bb"]
            new_nodes.append(parse.Node(op="source", arg_items=[], results=[sres], attrs=sattrs,
                                        src_line=src.src_line, type_sig=src.type_sig))
            new_nodes.append(parse.Node(
                op="constant", arg_items=[parse.OperandSegment(wrap="", items=[parse.OperandItem(value=sres)])],
                results=[cres], attrs=cattrs, src_line=cn.src_line, type_sig=cn.type_sig))
            _replace_operand(nodes[ci], v, cres)
        drop |= tree
        plan.append((src.attrs.get("handshake.name"), [nodes[ci].attrs.get("handshake.name") for ci, _v, _c in leaves]))
    if plan:
        func.nodes[:] = [n for i, n in enumerate(nodes) if i not in drop] + new_nodes
        _rebuild_index(func)
    func._bdc_split_plan = plan
    return plan


def fork_dedup_rewrite(func, plan):
    """BDC_FORK_DEDUP (see the knob): rewrite every fork that is outside all regions of `plan` (a FusionPlan of this
    func) and has k >= 2, but not all, of its outputs read directly by members of one region into F -> [..., v] plus
    a new F' = fork [k] v appended at the end of func.nodes (existing node indices do not move).  Returns
    (rewrites, undo): rewrites [(F's name, region anchor's name, [the k outputs], v, F's index)], undo() restores the
    graph."""
    nodes = func.nodes
    n0 = len(nodes)
    taken = {r for n in nodes for r in n.results} | {a.ssa_name for a in func.args}
    hnames = {n.attrs.get("handshake.name") for n in nodes}
    saved, new_nodes, rewrites = [], [], []
    for fi in range(n0):
        f = nodes[fi]
        if f.op != "fork" or fi in plan.region_of or len(f.operands) != 1 or len(f.results) < 3:
            continue
        by_region = {}
        for r in f.results:
            cs = func.consumers.get(r, [])
            if len(cs) != 1 or r in FORK_OUT_LINK:
                continue
            ci = cs[0][0]
            reg = plan.region_of.get(ci)
            if reg is not None and ci in reg.node_ids:
                by_region.setdefault(reg.anchor, []).append(r)
        groups = [(a, rs) for a, rs in sorted(by_region.items()) if 2 <= len(rs) < len(f.results)]
        if not groups:
            continue
        saved.append((f, list(f.results), [(it, list(it.items)) for it in f.arg_items
                                           if isinstance(it, parse.OperandSegment)]))
        res = list(f.results)
        base = f.results[0].split("#")[0]
        for j, (anchor, rs) in enumerate(groups):
            v, fname = f"{base}_fd{j}", f"{f.attrs.get('handshake.name', 'fork')}_fd{j}"
            if v in taken or fname in hnames:
                raise EmitError(f"{func.name}: BDC_FORK_DEDUP: name {v} / {fname} is taken")
            taken.add(v); hnames.add(fname)
            res[res.index(rs[0])] = v
            res = [r for r in res if r not in rs[1:]]
            attrs = dict(f.attrs); attrs["handshake.name"] = fname
            new_nodes.append(parse.Node(
                op="fork", arg_items=[parse.OperandSegment(wrap="[]", items=[parse.LiteralArg(text=str(len(rs)))]),
                                      parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)])],
                results=list(rs), attrs=attrs, src_line=f.src_line, type_sig=f.type_sig))
            rewrites.append((f.attrs.get("handshake.name"), nodes[anchor].attrs.get("handshake.name"), list(rs), v,
                             n0 + len(new_nodes) - 1))
        f.results[:] = res
        for it in f.arg_items:
            if isinstance(it, parse.OperandSegment) and it.wrap == "[]":
                it.items[:] = [parse.LiteralArg(text=str(len(res)))]
    if not rewrites:
        return [], lambda: None
    func.nodes[:] = nodes[:n0] + new_nodes
    _rebuild_index(func)

    def undo():
        for f, res, segs in saved:
            f.results[:] = res
            for it, items in segs:
                it.items[:] = items
        del func.nodes[n0:]
        _rebuild_index(func)
    return rewrites, undo


def pstore_rewrite(func):
    """BDC_PSTORE (see its comment): rewrite each matching store pair's second store into a predicated store -- operands
    (the address select's true arm, the data select's true arm, the address select's condition), attr bdc.pstore --
    drop both stores' handshake.deps, and sink the selects' false arms and the data select's condition. Returns the
    list of (store0, store1) names rewritten; [] leaves the graph untouched."""
    nodes = func.nodes
    prod = {r: i for i, n in enumerate(nodes) for r in n.results}

    def root(v):
        p = prod.get(v)
        while p is not None and nodes[p].op in ("fork", "lazy_fork"):
            v = nodes[p].operands[0]
            p = prod.get(v)
        return v

    def deps(n):
        a = n.attrs.get("handshake.deps")
        raw = getattr(a, "raw", None) if a is not None else None
        if raw is None:
            return None
        return re.findall(r'dstAccess\s*:\s*"([^"]+)"[^}]*?distance\s*:\s*(-?\d+)', raw)

    done, dead, sinks, refused, bits = [], set(), [], [], None
    func._bdc_pstore_refused = refused
    taken = set(prod) | {a.ssa_name for a in func.args}
    hnames = {n.attrs.get("handshake.name") for n in nodes}
    for mc in nodes:
        if mc.op != "mem_controller":
            continue
        accs = [prod[v] for v in mc.operands[2:-1] if v in prod and nodes[prod[v]].op in ("load", "store")]
        accs = list(dict.fromkeys(accs))
        if len(accs) != 2 or any(nodes[i].op != "store" for i in accs):
            continue
        s0, s1 = (nodes[i] for i in accs)
        n0, n1 = s0.attrs.get("handshake.name"), s1.attrs.get("handshake.name")
        if _bb(s0) != _bb(s1) or len(s0.operands) != 2 or len(s1.operands) != 2:
            continue
        if deps(s0) != [(n1, "0")] or deps(s1) != [(n0, "0")]:
            continue
        pa, pd = prod.get(s1.operands[0]), prod.get(s1.operands[1])
        if pa is None or pd is None or nodes[pa].op != "select" or nodes[pd].op != "select" or pa == pd:
            continue
        sa, sd = nodes[pa], nodes[pd]
        if not (root(sa.operands[2]) == root(s0.operands[0]) and root(sd.operands[2]) == root(s0.operands[1])
                and root(sa.operands[0]) == root(sd.operands[0])):
            continue
        # The proof (2026-12-06, research/data/storegen; it was an assertion): the two RAM ports never touch one word.
        # store0's address and store1's OWN address (the true arm: with the guard off the access still runs, as a read
        # there) each have a constant bit 0 in every token they ever carry (addr_bit0, BDC_MEM_BANK's analysis), and
        # the two differ. Then port A (store0, and the host between calls) and port B (store1) serve disjoint words,
        # and each port serves its own store in program order. Not proven: the pair is left as it is (chained).
        if bits is None:
            bits = addr_bit0(func)
        b0, b1 = bits.get(s0.operands[0]), bits.get(sa.operands[1])
        if b0 is None or b1 is None or b0 == b1:
            refused.append((n0, n1, b0, b1))
            print(f"emit: BDC_PSTORE: {func.name}: {n0} / {n1} left as they are: not proven on disjoint words "
                  f"(address bit 0: {n0} {'varies' if b0 is None else b0}, {n1} "
                  f"{'varies' if b1 is None else b1})", file=sys.stderr)
            continue
        # store1 := pstore(address true arm, data true arm, guard = the address select's condition)
        a_keep, a_sink = (sa.operands[2], sa.operands[1]) if PSTORE_NEG == "addr" else (sa.operands[1], sa.operands[2])
        _replace_operand(s1, s1.operands[0], a_keep)
        _replace_operand(s1, s1.operands[1], sd.operands[1])
        s1.arg_items.append(parse.OperandSegment(wrap="", items=[parse.OperandItem(value=sa.operands[0])],
                                                 trailing_comma=False))
        s1.attrs["bdc.pstore"] = True
        for st in (s0, s1):
            st.attrs.pop("handshake.deps", None)
        for v in (a_sink, sd.operands[2], sd.operands[0]):
            k, nm = 0, f"pstore_sink_{n1}"
            while nm in hnames:
                k += 1
                nm = f"pstore_sink_{n1}_{k}"
            hnames.add(nm)
            sinks.append(parse.Node(op="sink", arg_items=[parse.OperandSegment(
                wrap="", items=[parse.OperandItem(value=v)], trailing_comma=False)], results=[],
                attrs={"handshake.name": nm}, src_line=s1.src_line, type_sig=""))
        dead.update((pa, pd))
        done.append((n0, n1))
    if done:
        func.nodes[:] = [n for i, n in enumerate(nodes) if i not in dead] + sinks
        _rebuild_index(func)
    return done


def addr_bit0(func):
    """BDC_MEM_BANK's proof: {ssa: 0 | 1} for every value whose bit 0 is the same constant in EVERY token it ever
    carries; values whose bit 0 varies (or that no analysed op defines) are absent.  An optimistic (greatest) fixpoint
    over a 4-point lattice per value -- TOP (no token seen yet), 0, 1, BOT (varies) -- as sparse conditional constant
    propagation does for whole values: start every value at TOP, apply each op's transfer until nothing changes.  Sound
    because every token is computed from tokens produced before it: by induction over a run, each token's bit 0 lies in
    its value's fixpoint element (TOP at the fixpoint means no token ever flows there).  A loop's induction variable
    (mux(init 0, back edge j + 2)) settles at 0 this way, where a pessimistic analysis would stop at BOT.
    Transfers: a constant its value; fork / lazy_fork / br / buffer / extui / extsi / trunci / cond_br the bit 0 of
    their data operand (truncation keeps bit 0, an extension too); mux and merge the meet of their data operands,
    select of its two arms; addi / subi / xori the xor, andi the and, ori the or, muli the and (bit 0 of a product is
    the product of bit 0s); shli by a constant >= 1 is 0 (a constant shift amount: a constant through forks /
    extensions).  Everything else -- a function argument, a load's data, a shift by a non-constant -- is BOT."""
    TOP, BOT = "T", "B"
    nodes = func.nodes
    prod = {r: i for i, n in enumerate(nodes) for r in n.results}

    def cval(v, seen=0):
        p = prod.get(v)
        while p is not None and nodes[p].op in ("fork", "lazy_fork", "br", "buffer", "extui", "extsi", "trunci") \
                and seen < 64:
            v, p, seen = nodes[p].operands[0], prod.get(nodes[p].operands[0]), seen + 1
        if p is None or nodes[p].op != "constant":
            return None
        c = _const_value(nodes[p])
        return int(c) if isinstance(c, (bool, int)) else None

    val = {r: TOP for n in nodes for r in n.results}
    for a in func.args:
        val[a.ssa_name] = BOT

    def get(v):
        return val.get(v, BOT)

    def meet(xs):
        out = TOP
        for x in xs:
            if x == TOP:
                continue
            if out == TOP:
                out = x
            elif out != x:
                return BOT
        return out

    def binop(op, a, b):
        if op == "andi" and (a == 0 or b == 0):
            return 0
        if op == "ori" and (a == 1 or b == 1):
            return 1
        if op == "muli" and (a == 0 or b == 0):
            return 0
        if a == TOP or b == TOP:
            return TOP
        if a == BOT or b == BOT:
            return BOT
        return {"addi": a ^ b, "subi": a ^ b, "xori": a ^ b, "andi": a & b, "ori": a | b, "muli": a & b}[op]

    def transfer(n):
        op, o = n.op, n.operands
        if op == "constant":
            c = _const_value(n)
            return [int(c) & 1 if isinstance(c, (bool, int)) else BOT]
        if op in ("fork", "lazy_fork", "br", "buffer", "extui", "extsi", "trunci"):
            return [get(o[0])] * len(n.results)
        if op == "cond_br":
            return [get(o[1])] * len(n.results)
        if op == "mux":
            return [meet(get(v) for v in o[1:])]
        if op == "merge":
            return [meet(get(v) for v in o)]
        if op == "select":
            return [meet([get(o[1]), get(o[2])])]
        if op in ("addi", "subi", "xori", "andi", "ori", "muli") and len(o) == 2:
            return [binop(op, get(o[0]), get(o[1]))]
        if op == "shli" and len(o) == 2:
            s = cval(o[1])
            return [0 if s is not None and s >= 1 else (get(o[0]) if s == 0 else BOT)]
        return [BOT] * len(n.results)

    changed = True
    while changed:
        changed = False
        for n in nodes:
            outs = transfer(n)
            for r, x in zip(n.results, outs):
                if val[r] != x:
                    # monotone descent TOP -> {0,1} -> BOT: a value never climbs back
                    if val[r] == BOT or (val[r] in (0, 1) and x == TOP):
                        continue
                    val[r] = x if val[r] == TOP or x == BOT else BOT
                    changed = True
    return {v: x for v, x in val.items() if x in (0, 1)}


def store_completion_rewrite(func):
    """Join every store's completion into its block's outgoing control token
    (see the block comment above).  Returns the plan, a list of
    (bb, join SSA, host node op, [store names]); [] for a function without a
    store, whose graph is left untouched.  Idempotent per Func object."""
    plan = getattr(func, "_bdc_store_plan", None)
    if plan is not None:
        return plan
    nodes = func.nodes
    producer = {}
    for i, n in enumerate(nodes):
        for r in n.results:
            producer[r] = i

    per_mc = []
    for mi, mc in enumerate(nodes):
        if mc.op != "mem_controller" or len(mc.operands) < 3:
            continue
        stores, counts = [], collections.defaultdict(list)
        for v in mc.operands[2:-1]:
            p = producer.get(v)
            if p is None:
                continue                  # _resolve_mem_accessors names it
            if nodes[p].op == "store" and p not in stores:
                stores.append(p)
            elif nodes[p].op == "constant":
                counts[_bb(nodes[p])].append(nodes[p])
        if not stores:
            continue
        want = collections.Counter(_bb(nodes[s]) for s in stores)
        got = {}
        for bb, cs in counts.items():
            if len(cs) != 1:
                raise EmitError(
                    f"mem_controller at line {mc.src_line}: {len(cs)} store-"
                    f"count constants for block {bb}, expected one")
            got[bb] = _const_value(cs[0])
        if got != dict(want):
            raise EmitError(
                f"mem_controller at line {mc.src_line}: its store-count "
                f"tokens {dict(sorted(got.items()))} (block: value) are not "
                f"one per block equal to that block's stores on it "
                f"{dict(sorted(want.items()))}. The completion join counts "
                f"one store per store op per block execution; a count that "
                f"says otherwise is a shape it does not know")
        per_mc.append((mi, stores))
    if not per_mc:
        func._bdc_store_plan = []
        return []
    if STORE_NOJOIN:
        plan = [(-1, None, "nojoin", [nodes[s].attrs.get("handshake.name") for _, ss in per_mc for s in ss])]
        func._bdc_store_plan = plan
        return plan

    taken = set(producer) | {a.ssa_name for a in func.args}
    hnames = {n.attrs.get("handshake.name") for n in nodes}
    done_of = {}
    by_bb = collections.defaultdict(list)          # bb -> [(mc, store)]
    for mi, stores in per_mc:
        for s in stores:
            st = nodes[s]
            if len(st.results) != 2:
                raise EmitError(f"store at line {st.src_line} has "
                                f"{len(st.results)} result(s), expected 2 "
                                f"(addressResult, dataResult)")
            d = st.results[0] + STORE_DONE_SFX
            if d in taken:
                raise EmitError(f"store at line {st.src_line}: completion "
                                f"name %{d} is already taken")
            st.results.append(d)
            taken.add(d)
            done_of[s] = d
            bb = _bb(st)
            if bb < 0:
                raise EmitError(f"store at line {st.src_line} has no "
                                f"handshake.bb: its block is unknown")
            by_bb[bb].append((mi, s))

    new_nodes, plan = [], []
    if STORE_LOOPTOKEN:
        _store_looptoken(func, nodes, per_mc, done_of, by_bb, producer, taken, hnames, new_nodes, plan)
    for bb in sorted(by_bb):
        terms = [i for i, n in enumerate(nodes)
                 if n.op in ("br", "cond_br") and _bb(n) == bb
                 and _atoms(n.type_sig)[-1] == CONTROL]
        sites = []
        if len(terms) == 1:
            t = nodes[terms[0]]
            sites.append((t, t.operands[-1], sorted(s for _, s in by_bb[bb]),
                          f"stdone_join_bb{bb}"))
        elif not terms:
            # The exit block: nothing follows it but `end`.  Its stores join
            # their own controller's ctrlEnd, which must come from this block.
            for mi in sorted({m for m, _ in by_bb[bb]}):
                mc = nodes[mi]
                old = mc.operands[-1]
                p = producer.get(old)
                if p is None or _bb(nodes[p]) != bb:
                    raise EmitError(
                        f"mem_controller at line {mc.src_line}: block {bb} "
                        f"holds a store and has no control terminator, but "
                        f"the controller's ctrlEnd %{old} does not come from "
                        f"block {bb} -- no edge to order the store before")
                mname = re.sub(r"[^A-Za-z0-9_]", "_",
                               str(mc.attrs.get("handshake.name") or f"mc{mi}"))
                sites.append((mc, old, sorted(s for m, s in by_bb[bb] if m == mi),
                              f"stdone_join_{mname}"))
        else:
            raise EmitError(
                f"block {bb} holds a store and has {len(terms)} control "
                f"terminators ({[nodes[i].attrs.get('handshake.name') for i in terms]}); "
                f"the completion join needs exactly one outgoing control token")
        for host, old, ss, hname in sites:
            if hname in taken or hname in hnames:
                raise EmitError(f"{func.name}: name {hname!r} is already taken")
            ops = [old] + [done_of[s] for s in ss]
            items = [parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)],
                                          trailing_comma=k < len(ops) - 1)
                     for k, v in enumerate(ops)]
            new_nodes.append(parse.Node(
                op="join", arg_items=items, results=[hname],
                attrs={"handshake.bb": nodes[ss[0]].attrs.get("handshake.bb"),
                       "handshake.name": hname},
                src_line=nodes[ss[0]].src_line,
                type_sig=", ".join(["<>"] * len(ops))))
            _replace_operand(host, old, hname)
            taken.add(hname)
            plan.append((bb, hname, host.op,
                         [nodes[s].attrs.get("handshake.name") for s in ss]))
    func.nodes.extend(new_nodes)
    _rebuild_index(func)
    func._bdc_store_plan = plan
    return plan


def _store_looptoken(func, nodes, per_mc, done_of, by_bb, producer, taken, hnames, new_nodes, plan):
    """BDC_STORE_LOOPTOKEN (see the knob): for every eligible controller, build the loop-carried completion token and
    take its stores out of by_bb (so the per-block join below does not see them). Eligible: no load accessor; every
    store in one block B; B holds exactly one control_merge H with two operands and exactly one control-typed cond_br T
    (B's terminator), one of T's results is an operand of H (the back edge), the other (x) is the controller's ctrlEnd
    or an operand of a two-operand control_merge M whose control result is the controller's ctrlEnd; no other
    controller's store in B (BDC_STORE_LOOPTOKEN_MC=1 drops this one). Anything else is left to the per-block join (and
    said so on stderr)."""
    allnodes = lambda: nodes + new_nodes

    def bbattr(n):
        return n.attrs.get("handshake.bb")

    def fresh(base):
        k, nm = 0, base
        while nm in taken or nm in hnames:
            k += 1
            nm = f"{base}_{k}"
        taken.add(nm); hnames.add(nm)
        return nm

    def seg(vals):
        return [parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)], trailing_comma=k < len(vals) - 1)
                for k, v in enumerate(vals)]

    def consumer(v):
        hit = [n for n in allnodes() if v in n.operands]
        if len(hit) != 1:
            raise EmitError(f"{func.name}: BDC_STORE_LOOPTOKEN: %{v} has {len(hit)} consumers, expected one")
        return hit[0]

    def tap(v, sig, bbv, tag):
        """a 2-way fork on v: v's consumer reads output 0; returns output 1 (the new copy)."""
        user = consumer(v)
        f = fresh(tag)
        outs = [f"{f}#0", f"{f}#1"]
        new_nodes.append(parse.Node(op="fork", arg_items=[parse.OperandSegment(wrap="[]", items=[parse.LiteralArg("2")]),
                                                          parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)])],
                                    results=outs, attrs={"handshake.bb": bbv, "handshake.name": f}, type_sig=sig))
        _replace_operand(user, v, outs[0])
        return outs[1]

    def mux(sel, ins, bbv, tag):
        r = fresh(tag)
        new_nodes.append(parse.Node(op="mux", arg_items=[parse.OperandSegment(wrap="", items=[parse.OperandItem(value=sel)]),
                                                         parse.OperandSegment(wrap="[]", items=[parse.OperandItem(value=v) for v in ins])],
                                    results=[r], attrs={"handshake.bb": bbv, "handshake.name": r},
                                    type_sig="<i%d>, [%s] to <>" % (max(1, (len(ins) - 1).bit_length()), ", ".join(["<>"] * len(ins)))))
        return r

    def join(ins, bbv, tag):
        r = fresh(tag)
        new_nodes.append(parse.Node(op="join", arg_items=seg(ins), results=[r], attrs={"handshake.bb": bbv, "handshake.name": r},
                                    type_sig=", ".join(["<>"] * len(ins))))
        return r

    def steer(cond, v, bbv, tag):
        r = fresh(tag)
        t, f = f"{r}_t", f"{r}_f"
        taken.update((t, f))
        new_nodes.append(parse.Node(op="cond_br", arg_items=seg([cond, v]), results=[t, f],
                                    attrs={"handshake.bb": bbv, "handshake.name": r}, type_sig="<i1>, <>"))
        return t, f

    def why(mc, msg):
        print(f"emit: BDC_STORE_LOOPTOKEN: {func.name}: {mc.attrs.get('handshake.name')}: per-block join kept ({msg})",
              file=sys.stderr)

    bb_stores = collections.Counter(_bb(nodes[s]) for _, ss in per_mc for s in ss)

    def mc_marked(p):
        # the dependence list is `handshake.deps` (Dynamatic's MemDependenceArrayAttr); a force-mc fixture keeps it
        # beside an MC marking (kernels/rawdep under research/tools/suite/dyn_forcemc.sh), so it refuses on its own
        return _mc_marked(nodes[p])

    for mi, stores in per_mc:
        mc = nodes[mi]
        accs = [producer.get(v) for v in mc.operands[2:-1]]
        loads = [p for p in accs if p is not None and nodes[p].op == "load"]
        if loads and not STORE_LOOPTOKEN_EXT:
            why(mc, "it has a load accessor"); continue
        bbs = {_bb(nodes[s]) for s in stores}
        if len(bbs) != 1:
            why(mc, f"its stores sit in blocks {sorted(bbs)}"); continue
        b = bbs.pop()
        if loads:
            bad = [nodes[p].attrs.get("handshake.name") for p in loads + list(stores) if not mc_marked(p)]
            if bad:
                why(mc, f"accessors {bad} are not marked MC with no deps by Dynamatic's dependence analysis"); continue
            if any(_bb(nodes[p]) != b for p in loads):
                why(mc, f"a load of it sits outside block {b}"); continue
        if bb_stores[b] != len(stores) and not STORE_LOOPTOKEN_MC:
            why(mc, f"block {b} also holds another controller's store"); continue
        hs = [n for n in nodes if n.op == "control_merge" and _bb(n) == b]
        ts = [n for n in nodes if n.op == "cond_br" and _bb(n) == b and _atoms(n.type_sig)[-1] == CONTROL]
        if len(hs) != 1 or len(ts) != 1 or len(hs[0].operands) != 2:
            why(mc, f"block {b}: {len(hs)} control_merge (operands {[len(h.operands) for h in hs]}) / {len(ts)} control cond_br"); continue
        H, T = hs[0], ts[0]
        back = [r for r in T.results if r in H.operands]
        if len(back) != 1:
            why(mc, f"block {b} is not a single-block loop (its control steer does not feed its own merge)"); continue
        back = back[0]
        x = T.results[1] if back == T.results[0] else T.results[0]
        ctrl_end = mc.operands[-1]
        M = None
        if x != ctrl_end:
            # the exit token reaches a control_merge M (any number of operands); the controller's ctrlEnd is M's control
            # result or a copy of it through forks only (single_loop: M -> fork -> three controllers' ctrlEnds)
            def from_fork_of(v, root, depth=0):
                if v == root:
                    return True
                p = producer.get(v)
                return (p is not None and depth < 8 and nodes[p].op == "fork"
                        and from_fork_of(nodes[p].operands[0], root, depth + 1))
            ms = [n for n in nodes if n.op == "control_merge" and x in n.operands and from_fork_of(ctrl_end, n.results[0])]
            if len(ms) != 1 and not STORE_LOOPTOKEN_EXT:
                why(mc, "the loop's exit token is not the controller's ctrlEnd nor an input of the merge that makes it"); continue
            M = ms[0] if len(ms) == 1 else "exit"   # "exit" (=2 only): the loop's exit token waits for the token
        x_user = consumer(x) if M == "exit" else None   # read before any new node consumes x
        name = re.sub(r"[^A-Za-z0-9_]", "_", str(mc.attrs.get("handshake.name") or f"mc{mi}"))
        bbB = bbattr(T)
        # the token's start: a copy of the loop's entry control (H's operand that is not the back edge)
        entry = [v for v in H.operands if v != back][0]
        pos_back = H.operands.index(back)          # before the taps below rewrite H's operands
        c_in = tap(entry, "<>", bbattr(H), f"slt_entry_{name}")
        idx = tap(H.results[1], "<i1>", bbB, f"slt_idx_{name}")
        cond = tap(T.operands[0], "<i1>", bbB, f"slt_cond_{name}")
        c_back = fresh(f"slt_back_{name}")        # the steer's back-edge result, named before the mux reads it
        ins = [c_back if k == pos_back else c_in for k in range(2)]
        c_cur = mux(idx, ins, bbB, f"slt_mux_{name}")
        c_next = join([c_cur] + [done_of[s] for s in sorted(stores)], bbB, f"slt_join_{name}")
        if STORE_LOOPTOKEN_FIFO:
            SLT_FIFO_VALS.setdefault(func.name, set()).update([idx, cond] + [done_of[s] for s in sorted(stores)])
        st_t, st_f = steer(cond, c_next, bbB, f"slt_steer_{name}")
        c_exit = st_f if back == T.results[0] else st_t
        loop_res = st_t if back == T.results[0] else st_f
        # rename the steer's back-edge output to the name the mux already reads
        new_nodes[-1].results[new_nodes[-1].results.index(loop_res)] = c_back
        if M == "exit":
            # =2, a loop that exits into an enclosing loop (or anything else that is not ctrlEnd's merge): its exit
            # token waits for the completion token, so the block that follows -- and with it ctrlEnd, down the single
            # control token's chain -- is after every store of this loop, as with the per-block join
            x_join = join([x, c_exit], bbB, f"slt_exit_{name}")
            _replace_operand(x_user, x, x_join)
            end_tok = None
        elif M is None:
            end_tok = join([ctrl_end, c_exit], bbB, f"slt_end_{name}")
        else:
            bbM = bbattr(M)
            if len(M.operands) == 1:
                c_fin = c_exit                    # the merge's only way in is the loop's exit: no mux
            else:
                zins = []
                for v in list(M.operands):
                    zins.append(c_exit if v == x else tap(v, "<>", bbM, f"slt_zero_{name}"))
                isig = "<i%d>" % max(1, (len(zins) - 1).bit_length())
                idxM = tap(M.results[1], isig, bbM, f"slt_idxm_{name}")
                c_fin = mux(idxM, zins, bbM, f"slt_muxm_{name}")
            end_tok = join([ctrl_end, c_fin], bbM, f"slt_end_{name}")
        if end_tok is not None:
            _replace_operand(mc, ctrl_end, end_tok)
        by_bb[b] = [(m, s) for m, s in by_bb[b] if m != mi]
        if not by_bb[b]:
            del by_bb[b]
        plan.append((b, c_next, "looptoken", [nodes[s].attrs.get("handshake.name") for s in stores]))
        via = ("ctrlEnd" if M is None else "the loop's exit token (a join)" if M == "exit"
               else M.attrs.get("handshake.name"))
        print(f"emit: BDC_STORE_LOOPTOKEN: {func.name}: {name}: stores {[nodes[s].attrs.get('handshake.name') for s in stores]} "
              f"of block {b} complete into a loop-carried token (exit via {via}"
              f"{'; in-place, loads ' + str([nodes[p].attrs.get('handshake.name') for p in loads]) if loads else ''})",
              file=sys.stderr)


def _xb_deps(node):
    """The accesses a deps list (handshake.deps) names, [] when there is none."""
    a = next((v for k, v in node.attrs.items() if k.split(".")[-1] == "deps"), None)
    return [] if a is None else re.findall(r'dstAccess\s*:\s*"([^"]+)"', str(getattr(a, "raw", a)))


def mem_xblock_rewrite(func):
    """BDC_MEM_XBLOCK (see the knob): thread one program-order token per controller whose deps name accessors in two
    blocks along the control flow. Returns [(controller name, [accessor names in token order], [blocks passed])]; []
    with the knob unset or no such controller (the graph untouched). Idempotent per Func object. Refuses (EmitError)
    any control-flow shape it does not know, naming it."""
    plan = getattr(func, "_bdc_xblock_plan", None)
    if plan is not None:
        return plan
    func._bdc_xblock_plan = plan = []
    if not (MEM_XBLOCK or MEM_XBLOCK_NEG):
        return plan
    nodes = func.nodes
    P = func.producer

    def prod(v):
        r = P.get(v)
        return r.node_index if isinstance(r, parse.ResultSource) else None

    sel = []
    for mi, mc in enumerate(nodes):
        if mc.op != "mem_controller" or len(mc.operands) < 3:
            continue
        ordered = []
        for v in mc.operands[2:-1]:
            p = prod(v)
            if p is not None and nodes[p].op in ("load", "store") and p not in ordered:
                ordered.append(p)
        names = {_acc_name(nodes[p]): p for p in ordered}
        cross = sorted({tuple(sorted((_acc_name(nodes[p]), d))) for p in ordered for d in _xb_deps(nodes[p])
                        if d in names and _bb(nodes[names[d]]) != _bb(nodes[p])})
        if cross:
            sel.append((mi, ordered, cross))
    if not sel:
        return plan
    if STORE_NOJOIN:
        raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK with BDC_STORE_NOJOIN: a store's completion is the next token")

    # ---- the control flow: each block's control_merge, where each of its operands comes from, each block's exit
    cms = collections.defaultdict(list)
    for i, n in enumerate(nodes):
        if n.op == "control_merge":
            cms[_bb(n)].append(i)
    bad = {b: len(v) for b, v in cms.items() if len(v) != 1 or b < 1}
    if bad:
        raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: control_merges per block {bad}: expected one in every block "
                        f"but the entry block 0, which has none")
    start = func.args[-1].ssa_name if func.args and func.args[-1].is_control else None

    def trace(v):
        """Where a control token comes from: ("b", p) -- block p's own control (its control_merge's result, or start
        for block 0) through forks / br / one-input merges -- or ("c", i, r): result r of the control cond_br i."""
        for _ in range(10000):
            r = P.get(v)
            if isinstance(r, parse.ArgSource):
                if v != start:
                    raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: control traced to argument %{v}, not start")
                return ("b", 0)
            if r is None:
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: %{v} has no producer")
            n = nodes[r.node_index]
            if n.op in ("fork", "lazy_fork", "br", "buffer") or (n.op == "merge" and len(n.operands) == 1):
                v = n.operands[0]
            elif n.op == "join" and str(n.attrs.get("handshake.name", "")).startswith(("stdone_join_", "slt_")):
                v = n.operands[0]          # bdc's own completion joins: the control is their first operand
            elif n.op == "cond_br" and _atoms(n.type_sig)[-1] == CONTROL:
                return ("c", r.node_index, r.result_index)
            elif n.op == "control_merge" and r.result_index == 0:
                return ("b", _bb(n))
            else:
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: control value %{v} comes from a {n.op} "
                                f"({_acc_name(n)}), a shape the token does not follow")
        raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: a control trace that does not end")

    ins = {b: [trace(o) for o in nodes[v[0]].operands] for b, v in cms.items()}
    exit_of, uses = {}, collections.Counter()
    for b, es in ins.items():
        for e in es:
            p, key = (_bb(nodes[e[1]]), ("c", e[1])) if e[0] == "c" else (e[1], ("b",))
            if exit_of.setdefault(p, key) != key:
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: block {p} leaves its control two ways")
            uses[e] += 1
    for p, key in exit_of.items():
        if key[0] == "c" and trace(nodes[key[1]].operands[1]) != ("b", p):
            raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {_acc_name(nodes[key[1]])} (block {p}) does not steer "
                            f"block {p}'s own control")
        if key[0] == "b" and uses[("b", p)] != 1:
            raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: block {p}'s unconditional exit feeds {uses[('b', p)]} merges")
    succ = collections.defaultdict(set)
    for b, es in ins.items():
        for e in es:
            succ[_bb(nodes[e[1]]) if e[0] == "c" else e[1]].add(b)
    reach, todo = {0}, [0]
    while todo:
        for s in succ[todo.pop()]:
            if s not in reach:
                reach.add(s)
                todo.append(s)
    ends = sorted(b for b in reach if b not in exit_of)
    if len(ends) != 1:
        raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: blocks {ends} reached with no exit: expected one exit block")
    E = ends[0]

    # ---- the rewrite (the helpers are _store_looptoken's)
    taken = set(P) | {a.ssa_name for a in func.args}
    hnames = {str(n.attrs.get("handshake.name")) for n in nodes}
    new_nodes, dropped = [], []
    allnodes = lambda: [n for n in nodes + new_nodes if not any(n is d for d in dropped)]
    tokvals = set()                       # every channel the token travels on (xblock_ring_check reads them)
    ctlreads = set()                      # the token's taps of the control's indexes and conditions (DECOUPLE)
    handoff = set()                       # the token's way into each station and into the end join (Emitter.__init__)

    def fresh(base):
        k, nm = 0, base
        while nm in taken or nm in hnames:
            k += 1
            nm = f"{base}_{k}"
        taken.add(nm); hnames.add(nm)
        return nm

    def seg(vals):
        return [parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)], trailing_comma=k < len(vals) - 1)
                for k, v in enumerate(vals)]

    def tap(v, sig, bbv, tag):
        """a 2-way fork on v: v's one consumer reads output 0; returns output 1."""
        hit = [n for n in allnodes() if v in n.operands]
        if len(hit) != 1:
            raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: %{v} has {len(hit)} consumers, expected one")
        f = fresh(tag)
        outs = [f"{f}#0", f"{f}#1"]
        taken.update(outs)
        new_nodes.append(parse.Node(op="fork", arg_items=[parse.OperandSegment(wrap="[]", items=[parse.LiteralArg("2")]),
                                                          parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)])],
                                    results=outs, attrs={"handshake.bb": bbv, "handshake.name": f}, type_sig=sig))
        _replace_operand(hit[0], v, outs[0])
        return outs[1]

    def mux(sel_, vals, bbv, tag):
        r = fresh(tag)
        new_nodes.append(parse.Node(op="mux", arg_items=[parse.OperandSegment(wrap="", items=[parse.OperandItem(value=sel_)]),
                                                         parse.OperandSegment(wrap="[]", items=[parse.OperandItem(value=v) for v in vals])],
                                    results=[r], attrs={"handshake.bb": bbv, "handshake.name": r},
                                    type_sig="<i%d>, [%s] to <>" % (max(1, (len(vals) - 1).bit_length()), ", ".join(["<>"] * len(vals)))))
        return r

    def join(vals, bbv, tag):
        r = fresh(tag)
        new_nodes.append(parse.Node(op="join", arg_items=seg(vals), results=[r],
                                    attrs={"handshake.bb": bbv, "handshake.name": r}, type_sig=", ".join(["<>"] * len(vals))))
        return r

    def steer(cond, v, bbv, tag):
        r = fresh(tag)
        t, f = fresh(f"{r}_t"), fresh(f"{r}_f")
        new_nodes.append(parse.Node(op="cond_br", arg_items=seg([cond, v]), results=[t, f],
                                    attrs={"handshake.bb": bbv, "handshake.name": r}, type_sig="<i1>, <>"))
        return t, f

    def sink(v, tag):
        r = fresh(tag)
        new_nodes.append(parse.Node(op="sink", arg_items=seg([v]), results=[], attrs={"handshake.name": r},
                                    type_sig="<>"))

    def bbattr(b):
        for n in nodes:
            if _bb(n) == b and n.attrs.get("handshake.bb") is not None:
                return n.attrs.get("handshake.bb")
        raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: no node of block {b}")

    def unjoin(done):
        """BDC_MEM_XBLOCK_NOJOIN: take a store's completion out of bdc's per-block completion join."""
        hit = [n for n in allnodes() if done in n.operands]
        if len(hit) != 1 or hit[0].op != "join" or not str(hit[0].attrs.get("handshake.name", "")).startswith("stdone_join_"):
            raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK_NOJOIN: %{done} does not feed one completion join")
        j = hit[0]
        rest = [o for o in j.operands if o != done]
        if len(rest) > 1:
            j.arg_items = seg(rest)
            j.type_sig = ", ".join(["<>"] * len(rest))
            return
        # the join kept only its control: its readers read the control again, and the join goes
        users = [n for n in allnodes() if j.results[0] in n.operands]
        for u in users:
            _replace_operand(u, j.results[0], rest[0])
        dropped.append(j)                 # removed at the end: node indices held above stay valid until then

    for mi, ordered, cross in sel:
        mc = nodes[mi]
        mname = re.sub(r"[^A-Za-z0-9_]", "_", str(mc.attrs.get("handshake.name") or f"mc{mi}"))
        by_blk = collections.defaultdict(list)
        for p in ordered:
            by_blk[_bb(nodes[p])].append(p)
        for b, ps in by_blk.items():
            # program order within a block: the controller's operand order, which must be the source order
            if b not in reach:
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {mname}: block {b} holds an accessor and the control "
                                f"flow from block 0 does not reach it")
            if [nodes[p].src_line for p in ps] != sorted(nodes[p].src_line for p in ps):
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {mname}: block {b}'s accessors "
                                f"{[_acc_name(nodes[p]) for p in ps]} are not in source order on the controller")
            for p in ps:
                a = nodes[p]
                if a.attrs.get("bdc.pstore") or (a.op == "store" and len(a.results) != 3) or \
                        (a.op == "load" and len(a.operands) != 2):
                    raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {_acc_name(a)} is not a plain load / a store "
                                    f"with its completion channel")
        ph = lambda e: "\x00xb_" + "_".join(map(str, e))          # a placeholder, resolved below
        tin, tout = {}, {}
        for b in sorted(reach):
            if b == 0:
                if start is None:
                    raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: no start argument")
                tin[b] = tap(start, "<>", bbattr(0), f"xb_start_{mname}")
            else:
                H = nodes[cms[b][0]]
                toks = [ph(e) for e in ins[b]]
                if len(toks) == 1:
                    tin[b] = toks[0]
                else:
                    isig = "<i%d>" % max(1, (len(toks) - 1).bit_length())
                    sel_ = tap(H.results[1], isig, H.attrs.get("handshake.bb"), f"xb_idx_{mname}")
                    ctlreads.add(sel_)
                    tin[b] = mux(sel_, toks, H.attrs.get("handshake.bb"), f"xb_mux_{mname}")
            cur, neg_in = tin[b], None
            tokvals.add(cur)
            for q, p in enumerate(by_blk.get(b, [])):
                a = nodes[p]
                if MEM_XBLOCK_NEG and q == 0:
                    neg_in = cur                                   # the negative control: no token for this one
                else:
                    a.arg_items.append(parse.OperandSegment(wrap="", items=[parse.OperandItem(value=cur)]))
                a.attrs["bdc.xtok"] = True
                if a.op == "load":
                    t = fresh(f"{a.results[0]}_xbtok")
                    a.results.append(t)
                    cur = t
                else:
                    tokvals.add(a.results[2])
                    if MEM_XBLOCK_NOJOIN:
                        unjoin(a.results[2])
                        cur = a.results[2]
                    else:
                        cur = tap(a.results[2], "<>", a.attrs.get("handshake.bb"), f"xb_st_{mname}")
                tokvals.add(cur)
                ctlreads.add(cur)                 # DECOUPLE: the token out of a station (TOKLINK's latch)
            if neg_in is not None:
                cur = join([neg_in, cur], bbattr(b), f"xb_negj_{mname}")
            tout[b] = cur
            tokvals.add(cur)
        res = {}
        for p in sorted(reach):
            key = exit_of.get(p)
            if key is None:
                continue
            if key[0] == "b":
                res[ph(("b", p))] = tout[p]
                continue
            C = nodes[key[1]]
            cnd = tap(C.operands[0], "<i1>", C.attrs.get("handshake.bb"), f"xb_cond_{mname}")
            ctlreads.add(cnd)
            t, f = steer(cnd, tout[p], C.attrs.get("handshake.bb"), f"xb_steer_{mname}")
            tokvals.update((t, f))
            for r, v in ((0, t), (1, f)):
                if uses[("c", key[1], r)]:
                    res[ph(("c", key[1], r))] = v
                else:
                    sink(v, f"xb_sink_{mname}")            # the control goes nowhere from here either
        ctrl_end = mc.operands[-1]
        if trace(ctrl_end) != ("b", E):
            raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {mname}'s ctrlEnd does not come from the exit block {E}")
        end_tok = join([ctrl_end, tout[E]], bbattr(E), f"xb_end_{mname}")
        _replace_operand(mc, ctrl_end, end_tok)
        mc.attrs["bdc.xblock"] = True
        # resolve the placeholders (a block with one predecessor and no accessor passes a placeholder on)
        for n in allnodes():
            for item in n.arg_items:
                if isinstance(item, parse.OperandSegment):
                    for sub in item.items:
                        if isinstance(sub, parse.OperandItem):
                            for _ in range(len(res) + 1):
                                if sub.value not in res:
                                    break
                                sub.value = res[sub.value]
                            if sub.value.startswith("\x00"):
                                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: {mname}: unresolved token {sub.value[1:]}")
        # the channels by which the token reaches each station (its `c`) and the end join: a link on each (see there)
        for b in sorted(reach):
            for p in by_blk.get(b, []):
                if len(nodes[p].operands) == 3:
                    handoff.add(nodes[p].operands[2])
        handoff.add(next(n for n in new_nodes if n.results == [end_tok]).operands[1])
        plan.append((mname, [_acc_name(nodes[p]) for b in sorted(reach) for p in by_blk.get(b, [])], sorted(reach)))
        print(f"emit: BDC_MEM_XBLOCK{'_NEG' if MEM_XBLOCK_NEG else ''}{' NOJOIN' if MEM_XBLOCK_NOJOIN else ''}: "
              f"{func.name}: {mname}: one program-order token through blocks {sorted(reach)}, accessors "
              f"{[_acc_name(nodes[p]) for b in sorted(reach) for p in by_blk.get(b, [])]} (cross-block deps "
              f"{['%s<->%s' % c for c in cross]}), joined into ctrlEnd at block {E}", file=sys.stderr)
    func.nodes[:] = [n for n in func.nodes if not any(n is d for d in dropped)] + new_nodes
    _rebuild_index(func)
    func._bdc_xblock_tokvals = {v for v in tokvals if not v.startswith("\x00")}
    func._bdc_xblock_ctlreads = ctlreads
    func._bdc_xblock_handoff = handoff
    return plan


def xblock_ring_check(func, linked, depth, exclude=frozenset()):
    """BDC_MEM_XBLOCK: every simple cycle of the node graph that uses one of the threaded token's channels (a loop's mux
    -> its stations -> its steer -> the mux, and every cycle that leaves the token's path through a station's other
    operands or results) must hold RING_MIN_STAGES storage stages: a station acknowledges its token only when its own
    access has landed, so a ring through it is a four-phase ring like any other. link_sites / ring_depths are what put
    the stages there; this checks that they did, on the emitted depths, and refuses the emission otherwise. The fewest
    stages on a simple cycle through an edge u -> v is the edge's own plus the fewest on a path v -> u (stages are >= 0,
    so a shortest path is simple and closes a simple cycle). Returns (token edges on a cycle, the fewest stages on a
    cycle through one of them, simple cycles of the token's channels alone) for the stderr line."""
    tv = getattr(func, "_bdc_xblock_tokvals", set()) - set(exclude)
    if not tv:
        return 0, None, 0
    import heapq
    prod = {r: i for i, n in enumerate(func.nodes) for r in n.results}
    # the storage ring_depths() counts besides the link sites (BDC_RING_COUNT_OLINKS, on under BDC_AUTO): the bd_link
    # BDC_MERGE_OUT_LINK puts on both of a merge's outputs and BDC_MERGE_RES_LINK's on its result. Counted the same way
    # here (fix 2026-12-07): without it, under the flow's BDC_AUTO=1, ring_depths placed fewer links because it counted
    # these, this check did not, and it refused 23 of the 24 force-mc tests (research/data/memorder/xblock/README.md).
    extra = collections.defaultdict(int)
    if RING_COUNT_OLINKS:
        for i, node in enumerate(func.nodes):
            nm = instname(node, i)
            if len(node.results) == 2 and nm in MERGE_OUT_LINK:
                for r in node.results: extra[r] += 1
            if len(node.results) == 2 and nm in MERGE_RES_LINK:
                extra[node.results[0]] += MERGE_RES_DEPTH
    st = lambda v: (depth.get(v, 1) if v in linked else 0) + extra.get(v, 0)
    adj = collections.defaultdict(list)
    for v, i in prod.items():
        if v in exclude:
            continue
        for (c, _k) in func.consumers.get(v, []):
            adj[i].append((c, st(v)))

    def dist(src, dst):
        best, heap = {src: 0}, [(0, src)]
        while heap:
            d, u = heapq.heappop(heap)
            if u == dst:
                return d
            if d > best.get(u, d):
                continue
            for w, c in adj[u]:
                if d + c < best.get(w, float("inf")):
                    best[w] = d + c
                    heapq.heappush(heap, (d + c, w))
        return None

    on_cycle, worst = 0, None
    for v in sorted(tv):
        if v not in prod:
            continue
        u = prod[v]
        for (c, _k) in func.consumers.get(v, []):
            back = dist(c, u)
            if back is None:
                continue                      # this channel is on no cycle (the start's copy, the end join's input)
            on_cycle += 1
            tot = st(v) + back
            worst = tot if worst is None else min(worst, tot)
            if tot < RING_MIN_STAGES:
                raise EmitError(f"@{func.name}: BDC_MEM_XBLOCK: a cycle through the program-order token's channel %{v} "
                                f"({instname(func.nodes[u], u)} -> {instname(func.nodes[c], c)}) holds {tot} storage "
                                f"stage(s), under the {RING_MIN_STAGES} a ring needs")
    # the token's own rings (its channels only), counted for the report
    tadj = collections.defaultdict(list)
    for v in tv:
        if v in prod:
            for (c, _k) in func.consumers.get(v, []):
                tadj[prod[v]].append(c)
    count = 0
    for s0 in sorted(tadj):
        stack, onpath = [(s0, iter(tadj[s0]))], {s0}
        while stack and count <= 100000:
            u, it = stack[-1]
            w = next(it, None)
            if w is None:
                stack.pop()
                onpath.discard(u)
            elif w == s0:
                count += 1
            elif w > s0 and w not in onpath:
                onpath.add(w)
                stack.append((w, iter(tadj[w])))
    return on_cycle, worst, count


def _so_completion_feedback(nodes, si, producer, consumers, mc_name=None):
    """The structural assert for a store-only controller's operand links (so_link in Emitter._resolve_mem_accessors;
    formal A108 Q5 (iv), research/data/storeonly/README.md): the names of the nodes on a path from store `si`'s
    completion (its third result, `_stdone`) to the producers of its address or data operand that passes no `slt_exit`
    join; [] = no such path.

    A108's liveness theorem (Q4) holds for links of any depth on the store's operands under condition (d), "the loop
    waits for nothing of the store's". A path from the completion back to the operands' producers is the loop waiting for
    the store. The one such path a link may sit on is through BDC_STORE_LOOPTOKEN's exit join (`slt_exit_<mc>`: the
    inner loop's exit token joined with the ring's, which the enclosing loop's control waits for: a nest, one outer token
    per inner run, A108's soG shape per outer trip); every other one refuses the links. This is formal's socheck.py
    `cycle` on bdc's own graph: forward from the completion and backward from the operands, neither crossing a slt_exit
    join; a node in both is on such a path. `producer`: SSA name -> node index; `consumers`: SSA name -> [node index].

    Formal A111's two tightenings (both refuse more, neither changes any fixture's emission):
    - only the store's OWN controller's exit join is cut (`slt_exit_<mc>`, `mc_name` = the controller's handshake.name,
      sanitized as the join's name is built); A108's nest argument covers that join, not another controller's;
      no `mc_name`: nothing is cut;
    - the walk runs before compute_fusion, which may fuse a fusable op with an op that feeds the operands into one
      multi-result cell (a dependency the graph does not have): if the completion's forward walk holds any op in
      FUSABLE_OPS, the links are refused too (returned as "fusable:<inst>" entries)."""
    own_exit = ("slt_exit_" + re.sub(r"[^A-Za-z0-9_]", "_", str(mc_name))) if mc_name else None

    def cut(i):
        n = nodes[i]
        return own_exit is not None and n.op == "join" and str(n.attrs.get("handshake.name") or "") == own_exit

    fwd, todo = set(), list(consumers.get(nodes[si].results[2], []))
    while todo:
        i = todo.pop()
        if i in fwd or cut(i):
            continue
        fwd.add(i)
        for r in nodes[i].results:
            todo.extend(consumers.get(r, []))
    back, todo = set(), [producer[o] for o in nodes[si].operands[:2] if o in producer]
    while todo:
        i = todo.pop()
        if i in back or cut(i):
            continue
        back.add(i)
        todo.extend(producer[o] for o in nodes[i].operands if o in producer)
    fus = sorted("fusable:" + instname(nodes[i], i) for i in fwd if nodes[i].op in FUSABLE_OPS)
    return sorted(instname(nodes[i], i) for i in fwd & back) + fus


# ---------------------------------------------------------------------------
# The emitter

class Emitter:
    def __init__(self, func, table=None):
        self.func = func
        self.table = table or Table()
        self.ch = {}        # ssa name -> (width, is_control)
        self.memrefs = {}   # ssa name -> (aw, dw), disjoint from self.ch --
                             # a memref never gets _req/_ack/_data nets
        self.host_wired = set()   # memrefs whose host port a controller drives (HOST_MEM)
        self.lines = []
        self.delays = []    # (instance, default) in emission order
        self.units = {}     # module name -> source text, for generated cells
        # Stores: each block's outgoing control waits for its stores (see
        # store_completion_rewrite).  First, so that every analysis below --
        # AUTO's rules included -- sees the graph that is built.  [] and no
        # change at all for a function without a store.
        if MEM_2PORT:
            for s0, s1 in pstore_rewrite(func):
                print(f"emit: BDC_PSTORE: {func.name}: {s1} predicated on its select's condition (the off-path repeat "
                      f"of {s0} dropped); deps of {s0} / {s1} dropped", file=sys.stderr)
        self.store_plan = store_completion_rewrite(func)
        # BDC_MEM_XBLOCK (see the knob): [] and the graph untouched unless a controller's deps cross blocks
        self.xblock_plan = mem_xblock_rewrite(func)
        if SPLIT_SOURCES:
            for sname, readers in split_shared_sources(func):
                print(f"emit: split sources: {func.name}: {sname} -> one source per literal of {readers}",
                      file=sys.stderr)
        if _auto.AUTO:
            _auto_apply(func)
        self._resolve_widths()
        # Which load/store/mem_controller SSA results round-trip entirely
        # inside a station -- no net -- and how each accessor and controller
        # wires to its shared port.  Must run before link_sites/ring_depths
        # below, which need to know which graph edges to ignore.
        self._resolve_mem_accessors()
        # BDC_OP_FUSION's analysis: which nodes fuse into one cell, which
        # constants fold into a literal.  None when the flag is off, so every
        # site below that checks `self.fusion` takes its original branch and
        # the emitted Verilog is byte-identical to before this existed.
        self.fusion = compute_fusion(func, mem_chain=self.mem_chain) if BDC_OP_FUSION else None
        if FORK_DEDUP and self.fusion is not None:
            regions = lambda p: sorted(sorted(r.node_ids) for r in p.anchor_region.values())
            rewrites, undo = fork_dedup_rewrite(func, self.fusion)
            if rewrites:
                fusion = compute_fusion(func, mem_chain=self.mem_chain)
                lost = [r[0] for r in rewrites if r[4] not in fusion.region_of]
                if lost:
                    undo()
                    print(f"emit: BDC_FORK_DEDUP: {func.name}: a new fork is not absorbed, not applied ({lost})",
                          file=sys.stderr)
                elif regions(fusion) == regions(self.fusion):
                    for fname, aname, rs, v, _fi in rewrites:
                        x = func.nodes[func.producer[v].node_index].operands[0]
                        self.ch[v] = self.ch[x]
                        print(f"emit: BDC_FORK_DEDUP: {func.name}: {fname}: {len(rs)} outputs into the region of "
                              f"{aname} -> one ({vname(v)})", file=sys.stderr)
                    self.fusion = fusion
                else:
                    undo()
                    print(f"emit: BDC_FORK_DEDUP: {func.name}: the regions change, not applied "
                          f"({[r[0] for r in rewrites]})", file=sys.stderr)
        # Channels with storage on them.  A linked channel has TWO net
        # bundles: the producer drives `<v>_u_*` and the link drives `<v>_*`,
        # so consumers need no idea whether a link is there.
        self.linked = link_sites(func, self.ch, fusion=self.fusion,
                                  exclude=self.mem_absorbed)
        leaked_mem = self.linked & self.mem_absorbed
        if leaked_mem:
            raise EmitError(
                f"{func.name}: cycle-breaking or rule 1 wants storage on "
                f"{sorted(leaked_mem)}, which is absorbed into a memory "
                f"station's internal address/data round trip with no "
                f"channel left there")
        if self.fusion is not None:
            # See link_sites()'s BDC_OP_FUSION note: rule 2 cannot legally
            # ask for storage on a value fusion has already folded into a
            # cell with no channel left to put it on.  This has to hold for
            # the emitted Verilog to reference only nets that exist; check it
            # rather than trust the argument that it does.
            leaked = self.linked & self.fusion.dead_values
            if leaked:
                raise EmitError(
                    f"{func.name}: cycle-breaking wants storage on "
                    f"{sorted(leaked)}, which BDC_OP_FUSION folded into a "
                    f"fused cell with no channel left there -- this loop "
                    f"shape is not safe to fuse this way")
        if NO_LINK:
            gone = {v for v in self.linked if f"ulink_{vname(v)}" in NO_LINK}
            if len(gone) != len(NO_LINK):
                raise EmitError(f"{func.name}: BDC_NO_LINK names links that do not exist: "
                                f"{sorted(NO_LINK - {f'ulink_{vname(v)}' for v in gone})}")
            self.linked = set(self.linked) - gone
        if STORE_LOOPTOKEN_FIFO and SLT_FIFO_VALS.get(func.name):
            # BDC_STORE_LOOPTOKEN_FIFO (see the knob): the ring's reads of the loop and the stores' completions become
            # links of N stages; a channel absorbed into a memory station (no net) cannot carry one and is said so
            add = {v for v in SLT_FIFO_VALS[func.name] if v in self.ch and v not in self.mem_absorbed}
            for v in sorted(SLT_FIFO_VALS[func.name] - add):
                print(f"emit: BDC_STORE_LOOPTOKEN_FIFO: {func.name}: no link on %{v} (no channel)", file=sys.stderr)
            self.linked = set(self.linked) | add
            for v in add:
                LINK_DEPTHS[f"ulink_{vname(v)}"] = max(LINK_DEPTHS.get(f"ulink_{vname(v)}", 0), STORE_LOOPTOKEN_FIFO)
            print(f"emit: BDC_STORE_LOOPTOKEN_FIFO: {func.name}: {STORE_LOOPTOKEN_FIFO} stage(s) on "
                  f"{sorted('ulink_' + vname(v) for v in add)}", file=sys.stderr)
        if STORE_OPLINK and self.store_oplink:
            # BDC_STORE_OPLINK (see the knob): the in-place store's operands become links of N stages
            add = {v for v in self.store_oplink if v in self.ch and v not in self.mem_absorbed}
            self.linked = set(self.linked) | add
            for v in add:
                LINK_DEPTHS[f"ulink_{vname(v)}"] = max(LINK_DEPTHS.get(f"ulink_{vname(v)}", 0), STORE_OPLINK)
            print(f"emit: BDC_STORE_OPLINK: {func.name}: {STORE_OPLINK} stage(s) on "
                  f"{sorted('ulink_' + vname(v) for v in add)}", file=sys.stderr)
        if self.sl_oplink:
            # A STORE WITH A LOAD AFTER IT ON ITS CHAIN (the 2-way port's store-before-load fork, ss_fork with a load
            # second, and the arbiter tree's chains; 2026-12-08): the store's station releases its operands only when
            # the next accessor has taken its token, and a load gives the token back only when its word has been taken.
            # Where that word feeds the next trip's store (test_memory_4: a[i] = x; x = a[i + 1]; kernels/sl_tree on the
            # tree), the ring through it has to hold two values at once -- the one the store still holds and the load's
            # new one -- and the links the ring analysis places for one value deadlock it (RTL: TIMEOUT at call 0, plain
            # and flow emit, on both). Links on the store's address and data (BDC_STORE_OPLINK's mechanism, at least 2
            # stages) give the next trip's operands a place to wait; the order S(k) L(k) S(k+1) is the station's.
            add = {v for v in self.sl_oplink if v in self.ch and v not in self.mem_absorbed}
            self.linked = set(self.linked) | add
            for v in add:
                LINK_DEPTHS[f"ulink_{vname(v)}"] = max(LINK_DEPTHS.get(f"ulink_{vname(v)}", 0), max(2, STORE_OPLINK))
            print(f"emit: store-before-load fork: {func.name}: {max(2, STORE_OPLINK)} stage(s) on "
                  f"{sorted('ulink_' + vname(v) for v in add)}", file=sys.stderr)
        if self.so_oplink:
            # A STORE-ONLY CONTROLLER'S ONE STORE (see so_link in _resolve_mem_accessors): links on its address and
            # data (BDC_STORE_OPLINK's mechanism, at least 2 stages), so the loop's forks into them are released when a
            # link takes the value, not at the store's port-quiet; its completion still feeds the loop token unchanged
            add = {v for v in self.so_oplink if v in self.ch and v not in self.mem_absorbed}
            self.linked = set(self.linked) | add
            for v in add:
                LINK_DEPTHS[f"ulink_{vname(v)}"] = max(LINK_DEPTHS.get(f"ulink_{vname(v)}", 0), max(2, STORE_OPLINK))
            print(f"emit: store-only controller: {func.name}: {max(2, STORE_OPLINK)} stage(s) on "
                  f"{sorted('ulink_' + vname(v) for v in add)}", file=sys.stderr)
        if MEM_XBLOCK_DECOUPLE and self.xblock_plan:
            # BDC_MEM_XBLOCK_DECOUPLE (see the knob): the threaded controllers' stores' operands and the token's taps of
            # the control become links of N stages
            want = (set(self.xblock_oplink) | set(getattr(func, "_bdc_xblock_ctlreads", ()))
                    | set(getattr(func, "_bdc_xblock_tokvals", ())))
            add = {v for v in want if v in self.ch and v not in self.mem_absorbed}
            self.linked = set(self.linked) | add
            for v in add:
                LINK_DEPTHS[f"ulink_{vname(v)}"] = max(LINK_DEPTHS.get(f"ulink_{vname(v)}", 0), MEM_XBLOCK_DECOUPLE)
            print(f"emit: BDC_MEM_XBLOCK_DECOUPLE: {func.name}: {MEM_XBLOCK_DECOUPLE} stage(s) on "
                  f"{sorted('ulink_' + vname(v) for v in add)}", file=sys.stderr)
        if self.xblock_plan:
            # BDC_MEM_XBLOCK: storage on the channel by which the token reaches each station (its `c`) and the end join.
            # A station acknowledges its operands, the token among them, only when its completion is acknowledged
            # (bdc/mem.py `hold`), and a store's completion is also its block's store completion join, which the
            # block's branch and the loop's back edge wait on. The token's muxes and steers hold their inputs until
            # their own output is taken. With no storage on the token's way in, the station's hold therefore reaches
            # back along the token, through every mux and steer, to wherever the token came from -- start's fork, or
            # the previous station's completion and with it that station's operands -- and two paths from one fork
            # meet at the two inputs of a loop header's control_merge with no storage on either: the entry, which
            # cannot return to zero until the fork has every acknowledge, and the back edge, which waits for the
            # station. kmp under BDC_AUTO=1: fork0 -> store0 (operands) -> completion -> bb1 mux -> steer -> bb4 mux
            # -> store5 -> stdone_join_bb4 -> cond_br23 -> trueResult_46 -> control_merge0's back edge, against
            # fork0 -> stdone_join_bb0 -> br4 -> its entry; test_memory_16: start's fork -> bb1 mux -> steer -> bb4
            # mux -> store3 -> stdone_join_bb4 -> cond_br5 -> control_merge0's back edge, against start's fork ->
            # fork0 -> br4 -> its entry. Both deadlocked at their first trip once rule M's merge links, counted as the
            # control ring's storage, took away the links ring_depths had put on those back edges. Neither the ring
            # rule (simple cycles) nor token_floor (a merge's inputs are not joined) sees such a cycle. A link here
            # takes the token as soon as it arrives, so a station's hold ends at its own link; the order is unchanged:
            # a station still starts only on a token, which is made only when the previous access is done.
            want = set(getattr(func, "_bdc_xblock_handoff", ()))
            dead = set(self.fusion.dead_values) if self.fusion is not None else set()
            bad = sorted(v for v in want if v not in self.ch or v in self.mem_absorbed or v in dead)
            if bad:
                raise EmitError(f"{func.name}: BDC_MEM_XBLOCK: no channel for a link on the token's way into a station: "
                                f"{bad}")
            self.linked = set(self.linked) | want
            print(f"emit: BDC_MEM_XBLOCK: {func.name}: a link on the token's way into each station and the end join "
                  f"{sorted('ulink_' + vname(v) for v in want)}", file=sys.stderr)
        # ...and how many stages each of those links is, which is 1 everywhere
        # except on the short cycles that would otherwise sit under the floor.
        self.depth = ring_depths(func, self.linked, exclude=self.mem_absorbed)
        # ...and deeper where a cycle carries more than one token, or two paths between one fork and one join carry
        # different numbers (token_floor()).  Adds nothing where every walk already holds a token.
        self.token_floor = []
        if TOKEN_FLOOR:
            forbid = set(self.mem_absorbed) | {v for v in self.ch if f"ulink_{vname(v)}" in NO_LINK}
            if self.fusion is not None:
                forbid |= set(self.fusion.dead_values)
            self.linked = set(self.linked)
            self.token_floor = token_floor(func, self.linked, self.depth, exclude=self.mem_absorbed, forbid=forbid)
            for v, n in self.token_floor:
                print(f"emit: token floor: {func.name}: ulink_{vname(v)} -> {n} stage(s)", file=sys.stderr)
        floor = dict(self.depth)
        _apply_ring_pad(func, self.linked, self.depth)
        # ...plus one empty stage on every feed-forward link, for throughput.
        self.slack_stages = _apply_slack_stages(func, self.linked, self.depth,
                                                exclude=self.mem_absorbed)
        _apply_link_depths(func, self.linked, self.depth, floor)
        if self.xblock_plan:
            nedge, worst, ncyc = xblock_ring_check(func, self.linked, self.depth, exclude=self.mem_absorbed)
            tl = sorted(f"ulink_{vname(v)}:{self.depth.get(v, 1)}" for v in self.linked
                        if v in getattr(func, "_bdc_xblock_tokvals", ()))
            print(f"emit: BDC_MEM_XBLOCK: {func.name}: {nedge} token channel(s) on a cycle, the fewest stages on a simple "
                  f"cycle through one {worst} (floor {RING_MIN_STAGES}); {ncyc} ring(s) of the token's channels alone; "
                  f"token links {tl}", file=sys.stderr)
        # Channels read as a SELECT rather than as ordinary data.  These are
        # the boundaries where a link's request may not outrun its own value.
        self.selects = select_channels(func)
        # Per-instance matched-delay lengths measured off a routed SDF, keyed by
        # link instance name (e.g. "ulink_n120").  Whatever is in here wins over
        # SELECT_PAD, because a number taken from the route beats a number taken
        # from an argument.  Empty by default, so an unsized build is unchanged.
        self.select_pads = load_select_pads()

    # -- widths ------------------------------------------------------------

    def _resolve_widths(self):
        """Channel widths for every value, to a fixpoint.

        A fixpoint rather than one pass because the IR is not topologically
        ordered: test_loop_free's mux0 reads %index_11 from a control_merge
        written two lines BELOW it.  That is legal MLIR and legal Verilog --
        wires have no order -- but it means a single forward sweep can ask for
        a width that does not exist yet.
        """
        for i, arg in enumerate(self.func.args):
            if arg.ssa_name:
                # A memref argument parses to Channel(width=0, is_control=False)
                # -- see bdc/hs/parse.py's Channel docstring, where raw carries
                # the truth and width/is_control are just 0/False.  That pair is
                # INDISTINGUISHABLE here from a genuine zero-bit DATA channel,
                # so without this check a `memref<64xi32>` argument becomes a
                # 0-wide data bundle and every load and store hung off it emits
                # wires of width zero.  Nothing downstream complains; the design
                # simply has no memory in it.  Parse its real shape instead --
                # into self.memrefs, never self.ch, so it can never accidentally
                # get _req/_ack/_data nets: a memref is not a channel, it is the
                # address/data width pair its mem_controller and every load and
                # store hung off it need.
                if arg.raw.startswith("memref"):
                    m = re.fullmatch(r"memref<(\d+)x[iu](\d+)>", arg.raw)
                    if not m:
                        raise EmitError(
                            f"function argument %{arg.ssa_name} is "
                            f"{arg.raw!r}, which is not a memref<NxiW> this "
                            f"backend knows how to parse. Add a rule, do not "
                            f"guess a shape.")
                    n_elems, dw = int(m.group(1)), int(m.group(2))
                    aw = max(1, (n_elems - 1).bit_length())
                    mem.check(aw, dw)
                    self.memrefs[arg.ssa_name] = (aw, dw)
                    continue
                self.ch[arg.ssa_name] = (arg.width, arg.is_control)

        pending = list(enumerate(self.func.nodes))
        while pending:
            progress = []
            for i, node in pending:
                widths = result_channels(
                    node, [self.ch.get(o) for o in node.operands])
                if len(widths) != len(node.results):
                    raise EmitError(
                        f"{node.op} at line {node.src_line}: width rule gave "
                        f"{len(widths)} result type(s) for {len(node.results)} "
                        f"result(s)")
                if any(w is None for w in widths):
                    progress.append((i, node))
                    continue
                for name, w in zip(node.results, widths):
                    self.ch[name] = w
            if len(progress) == len(pending):
                stuck = sorted({n.op for _, n in progress})
                unknown = sorted({o for _, n in progress for o in n.operands
                                  if o not in self.ch})
                raise EmitError(
                    f"could not resolve channel widths; {len(progress)} op(s) "
                    f"left, kinds {stuck}. Unresolved operands: "
                    f"{unknown[:8]}{' ...' if len(unknown) > 8 else ''}. Either "
                    f"an operand has no producer, which materialize should have "
                    f"made impossible, or every op in a cycle is asking a rule "
                    f"that needs a width from inside that same cycle")
            pending = progress

    # -- memory --------------------------------------------------------

    def _resolve_mem_accessors(self):
        """Match each mem_controller to its load/store accessors, in program
        order, and work out the wiring the shared-port design in bdc/mem.py
        needs.

        A load's addressResult, and a store's addressResult/dataResult, are
        the owning station's own p_addr/p_rdata pair: internal to
        bdc_load_<AW>_<DW>/bdc_store_<AW>_<DW>, not a channel in the emitted
        netlist.  So is the mem_controller's own data-output result -- the
        SAME round trip, read from the controller's side, and it is what a
        load's second operand actually is (verified below by producer, not
        guessed by position).  self.mem_absorbed collects every SSA name on
        that round trip; nothing else in this file may declare a net for one.

        self.accessor_info[addr_result_ssa] and self.mc_info[memEnd_ssa] hold
        everything _op_load/_op_store/_op_mem_controller need, keyed by a
        result each op already has in hand -- lower() calls per-op methods as
        fn(node, inst) with no index, so lookups here cannot be keyed by node
        index or by the (unhashable) Node itself.
        """
        nodes = self.func.nodes
        producer, consumers = {}, {}
        for i, n in enumerate(nodes):
            for r in n.results:
                producer[r] = i
            for o in n.operands:
                consumers.setdefault(o, []).append(i)

        self.mem_absorbed = set()
        self.accessor_info = {}
        self.mem_chain = {}     # access node -> [the access whose program-order token its completion is] (compute_fusion)
        self.mc_info = {}
        self.store_oplink = set()
        self.sl_oplink = set()      # the store-before-load fork's store operands (always links: see ss_fork)
        self.so_oplink = set()      # a store-only controller's one store's operands (always links: see so_link)
        self.xblock_oplink = set()
        chain_of = {}     # accessor node index -> (mc_inst, accessors, one program-order chain?, why not): _check_deps_on_chain

        for mc_idx, node in enumerate(nodes):
            if node.op != "mem_controller":
                continue
            ops = node.operands
            if len(ops) < 3:
                raise EmitError(
                    f"mem_controller at line {node.src_line} has "
                    f"{len(ops)} operand(s); expected at least 3 (memref, "
                    f"memStart, ctrlEnd)")
            memref_ssa, memstart, ctrlend = ops[0], ops[1], ops[-1]
            if memref_ssa not in self.memrefs:
                raise EmitError(
                    f"mem_controller at line {node.src_line}: operand "
                    f"{memref_ssa!r} is not a memref this backend resolved "
                    f"a shape for")
            aw, dw = self.memrefs[memref_ssa]

            # ops[2:-1] is the paren-grouped accessor list -- program order,
            # per bdc/AUDIT.md's reading of the dialect.  It also carries a
            # per-basic-block store-count constant (mem_controller_loadless's
            # `remainingStores` increment in dynamatic's mc_support.v); skip
            # those, they name no accessor.
            ordered, seen, counts = [], set(), []
            for v in ops[2:-1]:
                p = producer.get(v)
                if p is None:
                    raise EmitError(
                        f"mem_controller at line {node.src_line}: operand "
                        f"{v!r} has no producer in this function")
                pop = nodes[p].op
                if pop == "constant":
                    # A block's store count: sunk at the controller (see
                    # store_completion_rewrite, which checked its value).
                    counts.append(v)
                    continue
                if pop not in ("load", "store"):
                    raise EmitError(
                        f"mem_controller at line {node.src_line}: operand "
                        f"{v!r} is produced by {pop!r}, which is neither an "
                        f"access (load/store) nor a per-block store count "
                        f"(constant) -- this design does not know what it is")
                if p not in seen:
                    seen.add(p)
                    ordered.append(p)

            n = len(ordered)
            if n == 0:
                raise EmitError(
                    f"mem_controller at line {node.src_line} has no "
                    f"load/store accessor")
            bank = None
            tree = False
            # BDC_MEM_XBLOCK: this controller's accessors take mem_xblock_rewrite's threaded token (each station's c is
            # its last operand), and none of the per-block chains below is built for it
            xb = node.attrs.get("bdc.xblock") is True
            if n == 4 and MEM_2PORT and not xb:
                bank = self._bank_plan(node, ordered)     # BDC_MEM_BANK: [bank of pair 0, bank of pair 1], or None
            if n > 2 and bank is None:
                # THE ARBITER TREE (owner 2026-12-06 03:50 UTC; bdc/mem.py _emit_port_arb_tree): N - 1 bd_arbiters give
                # exclusivity; program order is a token chain through each BLOCK's accessors, in program order, built
                # below from the same two links the two-station port uses (a load's z forked to its consumer and the
                # next token; a store's completion forked to the next token and its block's join).  Accessors of
                # different blocks are not chained (a token across blocks pairs executions that need not alternate:
                # binary_search's deadlock); _check_deps_on_chain refuses a dependence between them.
                tree = True
            arb = n == 2 or bank is not None or tree
            # LOAD FIRST (LS, LL; mc:load1st, research/data/suite/dyn/README.md).  The program-order token is the
            # first accessor's z, as for a store first -- but a load's z already feeds its consumer, so it is FORKED:
            # the consumer and the second accessor's c both get the request, and the load's z_ack is their
            # C-element (bd_fork), so the load's operands are not released before the second accessor has taken
            # its token.  And every load on this port CAPTURES its word (bdc/mem.py CAPTURE): the second accessor
            # may clock the RAM -- a store writes, WRITE_FIRST rewrites DOADO -- while the load's consumers still
            # read the data, which z_data = p_rdata alone would not survive.  BDC_MEM_NOCAP=1 (a negative control,
            # never for a build anyone believes) leaves the latch out.
            load_first = arb and nodes[ordered[0]].op == "load"
            # The token is one per execution of the first accessor, consumed by one execution of the second: that
            # is program order only when both run once per execution of ONE block.  Accessors in different blocks
            # (binary_search's two loops, iir's load before its loop) execute different numbers of times -- a
            # chain across them deadlocks on the first token the second never takes.  There, as in Dynamatic's own
            # mem_controller (an arbiter, no order), the dataflow orders them and nothing else: both stations are
            # plain, each load captures its word.
            # Two LOADS of one block are chained too, though nothing they read changes: unchained, both request the
            # port in the same instant on every execution, and every one of those ties is a runt at bd_arbiter's
            # decision node (bd_arb.v: metastability is NOT excluded there, at an unmeasured rate).  Measured:
            # test_bool_array unchained, routed seed 1, worst corner: FAIL 1/4 (a wrong result, runs disagreeing,
            # the host's later accesses disturbed) where RTL passed 4/4.  The chain makes the two requests
            # sequential by construction, as for LS.  (sobel's default-flow deadlock is the same with or without it.)
            # A STORE first is chained only within one block too (2026-12-08): before the store-before-load fork every
            # store-first pair with a completion channel was refused, so nothing showed it; kernels/sl_xb (store in the
            # loop body, its load in a then-block, no deps list) chained across blocks DEADLOCKED in RTL at the first trip
            # the load skipped. Across blocks with no dependence named, both stations are plain, as for a load first.
            chained = arb and not tree and not xb and _bb(nodes[ordered[0]]) == _bb(nodes[ordered[1]])
            # BDC_PSTORE's pair (pstore_rewrite) on the RAM's two ports: no chain and no fork between the stores --
            # they never write one word (the knob's assertion), each RAM port serves its own store in program order,
            # and both completions join the block's outgoing control (store_completion_rewrite).
            ps_pair = (arb and [nodes[i].op for i in ordered] == ["store", "store"]
                       and nodes[ordered[1]].attrs.get("bdc.pstore") is True)
            if any(nodes[i].attrs.get("bdc.pstore") for i in ordered) and not (
                    ps_pair and MEM_2PORT and all(_mc_marked(nodes[i]) for i in ordered)):
                raise EmitError(
                    f"mem_controller at line {node.src_line}: a predicated store (BDC_PSTORE) is built only as the "
                    f"second of two MC stores on the RAM's two ports (BDC_MEM_2PORT=1)")
            if ps_pair:
                chained = False

            # STORE, STORE with the first store's completion joined (store_completion_rewrite's third result):
            # its z is FORKED to the second store's program-order token and to its completion channel, as a
            # load-first port forks a load's z (_op_store, z_fork).  Program order holds by the station's release
            # rule: the first store releases its operands only when the fork's C-element sees both acknowledges,
            # and the second store acknowledges its token only when its own completion is acknowledged, so the
            # port serves S0(k) S1(k) S0(k+1) ...  A store before a LOAD takes the same fork (2026-12-08; the arbiter
            # tree's chains already fork a store's completion to a following load the same way): the load is the
            # chained station, so it requests the port only after the store's z, and the store releases its operands
            # only when the load has taken its token -- S(k) L(k) S(k+1) ... (test_memory_4; research/data/memorder/sl).
            ss_fork = (chained and nodes[ordered[0]].op == "store" and len(nodes[ordered[0]].results) == 3
                       and nodes[ordered[1]].op in ("store", "load") and not ps_pair)
            sl_neg = MEM_SL_NEG and ss_fork and nodes[ordered[1]].op == "load"
            if sl_neg:
                ss_fork = False                           # BDC_MEM_SL_NEG: the negative control (two plain stations;
                                                          # 'chained' stays, so the deps check trusts the chain as built)
                print(f"emit: BDC_MEM_SL_NEG: {node.attrs.get('handshake.name', '?')}: store / load unchained "
                      f"(NEGATIVE CONTROL)", file=sys.stderr)
            if (chained and nodes[ordered[0]].op == "store" and len(nodes[ordered[0]].results) == 3
                    and not ss_fork and not ps_pair and not sl_neg):
                raise EmitError(
                    f"mem_controller at line {node.src_line}: a store with a completion channel chained before "
                    f"a {nodes[ordered[1]].op} on an arbitrated port: no fork is built for that pair")

            mc_inst = instname(node, mc_idx)
            memend = node.results[-1]

            # The controller's own data-output result(s): the other half of
            # each load's address/data round trip.  Verify each load's
            # second operand really is produced by THIS controller -- not
            # guessed by position -- then absorb it, same as the accessor's
            # own addressResult.
            out_results = list(node.results[:-1])
            claimed = set()
            for acc_idx in ordered:
                acc = nodes[acc_idx]
                if acc.op != "load":
                    continue
                if len(acc.operands) != (3 if xb and acc.attrs.get("bdc.xtok") is True and len(acc.results) == 3 and
                                         len(acc.operands) == 3 else 2):
                    raise EmitError(
                        f"load at line {acc.src_line} has "
                        f"{len(acc.operands)} operand(s), expected 2 "
                        f"(address, mem_controller readback)")
                out_ssa = acc.operands[1]
                if producer.get(out_ssa) != mc_idx:
                    raise EmitError(
                        f"load at line {acc.src_line}: second operand "
                        f"{out_ssa!r} is not produced by its own "
                        f"mem_controller (line {node.src_line}) -- the "
                        f"address/data round trip this design absorbs does "
                        f"not hold")
                if out_ssa not in out_results:
                    raise EmitError(
                        f"load at line {acc.src_line}: its second operand "
                        f"{out_ssa!r} is not among mem_controller (line "
                        f"{node.src_line})'s own declared results "
                        f"{out_results}")
                claimed.add(out_ssa)
                self.mem_absorbed.add(out_ssa)
            unclaimed = [r for r in out_results if r not in claimed]
            if unclaimed:
                raise EmitError(
                    f"mem_controller at line {node.src_line} declares data "
                    f"result(s) {unclaimed} that no load accessor's second "
                    f"operand claims")

            # Slot wiring.  Only the SECOND station in a 2-way chain gets the
            # program-order token input (bdc/mem.py: "prev.z_req/z_ack ->
            # next.c_req/c_ack" -- the first station is the plain variant, it
            # has no c port to wire).
            tok_req, tok_ack = f"{mc_inst}_tok_req", f"{mc_inst}_tok_ack"
            # The tree's chains: link j joins two consecutive accessors of one block, {mc_inst}_tok{j} (not
            # {mc_inst}_tok: research/tools/suite/memtb.py reads that name as the two-slot port's chain).
            tlink_in, tlink_out, tchains = {}, {}, []
            if tree and not xb:
                groups = {}
                for k, i in enumerate(ordered):
                    groups.setdefault(_bb(nodes[i]), []).append(k)
                for bbk, ks in groups.items():
                    if len(ks) > 1:
                        tchains.append((bbk, ks))   # the order monitor's list: kept under the negative control too
                    if TREE_NEG == "nochain":
                        continue                    # the negative control: no token, every station plain
                    for a, b in zip(ks, ks[1:]):
                        t = (f"{mc_inst}_tok{len(tlink_in)}_req", f"{mc_inst}_tok{len(tlink_in)}_ack")
                        tlink_out[a], tlink_in[b] = t, t
            # the tree's stores with a load after them on their block's chain: their operands are links (sl_oplink;
            # sl_tree deadlocked in RTL without them, as test_memory_4 did on the 2-way port)
            tree_sl = set()
            if tree and not xb and TREE_NEG != "nochain":
                for _bbk, ks in tchains:
                    for j, k in enumerate(ks):
                        if nodes[ordered[k]].op == "store" and any(nodes[ordered[m]].op == "load" for m in ks[j + 1:]):
                            tree_sl.add(k)
            # The pair's decoupling on a tree (valslow M3, test_memory_10 / 18): ONE block chain L .. L S holding every
            # accessor, exactly one store and it last, every accessor MC with no deps (_mc_marked), one port (no xb, no
            # bank). Then the token from the last load into the store gets BDC_MEM_TOKLINK's latch and the store's
            # address and data BDC_STORE_OPLINK's links, as on the LS pair: the only order given up is a later
            # iteration's load reaching the port before an earlier iteration's store (the loads keep their own chain
            # order; the store of k still follows the last load of k through the token), which is A71's reorder and
            # rests on the same premise, no read-after-write across iterations. Formal A104 Q1 (Lean,
            # formal/lean/Formal/Rewrite/MemOrderChain.lean on claude/formal): only_reorder + storeLast_noSwapDep
            # (sound for L .. L S under Dynamatic's no-RAW / no-WAW marks). Dynamatic does not record write-after-read
            # (war_storeNotLast: an L S L chain), so "no load after the store in the block" is checked HERE, by the
            # op list below, and must stay so. Landed 2026-12-22 (research/data/memtree/README.md, mt_ab RESULT).
            tree_tl = None
            if (tree and not xb and bank is None and TREE_NEG != "nochain" and len(tchains) == 1
                    and tchains[0][1] == list(range(n)) and n >= 3
                    and [nodes[i].op for i in ordered] == ["load"] * (n - 1) + ["store"]
                    and all(_mc_marked(nodes[i]) for i in ordered)):
                tree_tl = n - 2                   # the last load: its z, forked to the store's token
            # A STORE-ONLY CONTROLLER'S ONE STORE (research/data/storeonly; trace37's loop_path, valslow's M3 on a
            # controller with no load): the controller's only kernel accessor is ONE store, MC with no deps
            # (_mc_marked), the memref has no other consumer (no load of it anywhere in the kernel: Dynamatic gives each
            # array one controller, so this is "nothing in the kernel reads it"), and the store's completion channel
            # (store_completion_rewrite's third result) completes into BDC_STORE_LOOPTOKEN's loop-carried token. Then
            # the store's address and data get BDC_STORE_OPLINK's links (at least 2 stages, as sl_oplink): without
            # them the station acknowledges its operands only at its own port-quiet (bdc/mem.py `hold`), so the loop
            # index fork that feeds its address (and the region that makes its data) waits for every store's whole
            # port access -- the store sat on the loop's cycle though no trip reads what it writes. Nothing else
            # changes: one station serves its executions in the order its operand FIFOs deliver them (each link a
            # FIFO, the station pairs the k-th address with the k-th data), and the kernel's end still waits for
            # every store LANDING, not for its operands being taken: the station's completion is z = done (the RAM
            # answered), the loop token's join takes one completion per trip (FIFO'd), and memEnd waits for the
            # token that leaves the loop (ctrlEnd's join or the loop exit's join) -- so a store still held in these
            # links holds back its own completion, the token's join, and the end. ONE store only: with two or more,
            # what orders them against each other is the port's arbiter and their token chain (one block) or the
            # dataflow and the completion joins (different blocks), a different argument; no load means no RAW / WAR
            # with any other access. The loop token is required because only there does the hold cost anything:
            # with the per-block join the loop's control waits for the store's completion anyway.
            so_link = False
            if n == 1 and not xb and bank is None and nodes[ordered[0]].op == "store":
                st0 = nodes[ordered[0]]
                slt = {str(getattr(x, "value", x)) for b_, _c, kind, names in (getattr(self.func, "_bdc_store_plan", None) or [])
                       if kind == "looptoken" for x in names}
                so_link = (len(st0.results) == 3 and st0.results[2].endswith(STORE_DONE_SFX) and _mc_marked(st0)
                           and not st0.attrs.get("bdc.pstore") and consumers.get(memref_ssa, []) == [mc_idx]
                           and _acc_name(st0) in slt)
                # formal A108 Q5 (iv): the links are built only where the loop waits for nothing of this store's, i.e. no
                # path from its completion to its operands' producers but through a slt_exit join (_so_completion_feedback);
                # otherwise the store keeps its old form (no links), said in one line
                fb = (_so_completion_feedback(nodes, ordered[0], producer, consumers, nodes[mc_idx].attrs.get("handshake.name"))
                      if so_link else [])
                if fb:
                    so_link = False
                    path = [x for x in fb if not x.startswith("fusable:")]
                    fus = [x[len("fusable:"):] for x in fb if x.startswith("fusable:")]
                    why = (f"its completion reaches its operands' producers not through its own slt_exit join, via "
                           f"{len(path)} node(s) {path[:6]}{' ...' if len(path) > 6 else ''}" if path else
                           f"its completion's forward walk holds {len(fus)} fusable op(s) {fus[:6]}{' ...' if len(fus) > 6 else ''}"
                           f" (formal A111: compute_fusion could join them with its operands' producers)")
                    print(f"emit: store-only controller: {self.func.name}: {_acc_name(st0)}: no operand links (refused: "
                          f"{why})", file=sys.stderr)
                if so_link:
                    self.so_oplink.update(st0.operands[:2])   # the store's address and data: links (see so_link)
            accessors_desc = []
            tsrc = {t: a for a, t in tlink_out.items()}
            for k, acc_idx in enumerate(ordered):
                acc = nodes[acc_idx]
                if xb:
                    # BDC_MEM_XBLOCK: a station with a token operand (all but a block's first under the negative
                    # control) is sequenced by it; the port is the two-slot arbiter or the tree, as without the knob
                    slot, seq, first = k, len(acc.operands) == 3, k == 0
                    tq, ta = (self.req(acc.operands[2]), self.ack(acc.operands[2])) if seq else (None, None)
                    rdata = f"{mc_inst}_rdata"
                elif bank is not None:
                    # BDC_MEM_BANK: pair k // 2 on bank bank[k // 2], its load (first) on the bank's port A slot 2b, its
                    # store on port B slot 2b + 1; each pair chained load-first with its own token and read data
                    b, first = bank[k // 2], k % 2 == 0
                    slot, seq, sfx = 2 * b + k % 2, not first, ("" if b == 0 else str(b))
                    tq, ta, rdata = f"{mc_inst}_tok{sfx}_req", f"{mc_inst}_tok{sfx}_ack", f"{mc_inst}_rdata{sfx}"
                elif tree:
                    # 'first' is read only by the two-station links below, none of which applies to a tree
                    slot, seq, first = k, k in tlink_in, k == 0
                    tq, ta = tlink_in.get(k, (None, None))
                    rdata = f"{mc_inst}_rdata"
                else:
                    slot, seq, first = k, chained and k > 0 and not sl_neg, k == 0
                    tq, ta, rdata = tok_req, tok_ack, f"{mc_inst}_rdata"
                addr_res = acc.results[0]
                info = {
                    "aw": aw, "dw": dw, "seq": seq, "slot": slot,
                    "mc_inst": mc_inst,
                    "p_req": f"{mc_inst}_s{slot}_req",
                    "p_ack": f"{mc_inst}_s{slot}_ack",
                    "p_addr": f"{mc_inst}_s{slot}_addr",
                    "p_wdata": f"{mc_inst}_s{slot}_wdata",
                    "p_we": f"{mc_inst}_s{slot}_we",
                    "p_rdata": rdata,
                }
                if (STORE_OPLINK and chained and load_first and not first and acc.op == "store"
                        and all(_mc_marked(nodes[i]) for i in ordered)):
                    self.store_oplink.update(acc.operands[:2])   # BDC_STORE_OPLINK: the store's address and data
                if STORE_OPLINK and ps_pair and acc.op == "store" and all(_mc_marked(nodes[i]) for i in ordered):
                    # BDC_STORE_OPLINK on BDC_PSTORE's pair: both stores' operands (the guard too) -- each RAM port
                    # keeps its own order and the pair never writes one word, so the loop may run N stages ahead
                    self.store_oplink.update(acc.operands)
                if chained and first and load_first:
                    info["z_fork"] = (tq, ta)             # _op_load: z -> {its consumer, the token}
                    if MEM_TOKLINK and all(_mc_marked(nodes[i]) for i in ordered):
                        info["z_fork_link"] = True        # BDC_MEM_TOKLINK: a latch on that token
                    elif MEM_TOKLINK:
                        print(f"emit: BDC_MEM_TOKLINK: {mc_inst}: no latch (an accessor is not MC with no deps)",
                              file=sys.stderr)
                elif arb and first and ss_fork:
                    info["z_fork"] = (tok_req, tok_ack)   # _op_store: z -> {the second accessor's token, its completion}
                    if nodes[ordered[1]].op == "load":
                        self.sl_oplink.update(acc.operands[:2])   # the store's address and data: links (see sl_oplink)
                elif arb and first and not load_first and chained and not sl_neg:
                    info["z_req_net"] = tok_req
                    info["z_ack_net"] = tok_ack
                if k in tree_sl:
                    self.sl_oplink.update(acc.operands[:2])   # the store's address and data: links (see sl_oplink)
                if tree and k in tlink_out:
                    # the tree's chain link out of this accessor: a load's z, or a store's completion, forked to the
                    # next accessor's token (_op_load / _op_store z_fork); a store without a completion channel hands
                    # its z over as the token itself, as the two-station store-first chain does
                    if acc.op == "load" or len(acc.results) == 3:
                        info["z_fork"] = tlink_out[k]
                        if k == tree_tl and MEM_TOKLINK:
                            info["z_fork_link"] = True    # BDC_MEM_TOKLINK on the tree's chain (see tree_tl)
                    else:
                        info["z_req_net"], info["z_ack_net"] = tlink_out[k]
                if tree_tl is not None and k == n - 1 and STORE_OPLINK:
                    self.store_oplink.update(acc.operands[:2])   # BDC_STORE_OPLINK on the tree's store (see tree_tl)
                if arb and acc.op == "load":
                    info["cap"] = not MEM_NOCAP
                if xb:
                    info["xtok"] = True                   # _op_load: z forked to the next token (its third result)
                    if MEM_XBLOCK_DECOUPLE and acc.op == "store":
                        self.xblock_oplink.update(acc.operands[:2])   # BDC_MEM_XBLOCK_DECOUPLE: address and data
                if seq:
                    info["c_req"] = tq
                    info["c_ack"] = ta
                    if not xb:                    # (BDC_MEM_XBLOCK's token is an MLIR operand: the walks follow it)
                        pk = k - 1 if bank is not None else tsrc[(tq, ta)] if tree else 0
                        self.mem_chain.setdefault(ordered[pk], []).append(acc_idx)
                self.accessor_info[addr_res] = info
                self.mem_absorbed.add(acc.results[0])
                if acc.op == "store":
                    # A third result is store_completion_rewrite's completion
                    # channel: a real channel, not absorbed.
                    if not (len(acc.results) == 2 or (
                            len(acc.results) == 3
                            and acc.results[2].endswith(STORE_DONE_SFX))):
                        raise EmitError(
                            f"store at line {acc.src_line} has "
                            f"{len(acc.results)} result(s), expected 2 "
                            f"(addressResult, dataResult)")
                    self.mem_absorbed.add(acc.results[1])
                accessors_desc.append((acc.op, addr_res))

            self.mc_info[memend] = {
                "aw": aw, "dw": dw, "slots": n, "arb": arb, "chained": chained and not sl_neg,
                "inst": mc_inst, "accessors": accessors_desc,
                "memstart": memstart, "ctrlend": ctrlend,
                "memref": memref_ssa, "counts": counts,
                "mc_marked": all(_mc_marked(nodes[i]) for i in ordered),
                "pstore": ps_pair,
                "bank": bank,
                "tree_links": len(tlink_in), "tree_chains": tchains, "tree_tl": tree_tl,
            }
            if xb:
                self.mc_info[memend]["xblock"] = True
            one_bb = len({_bb(nodes[i]) for i in ordered}) == 1
            why_not = ("" if n == 1 or (chained and one_bb) else
                       f"{' and '.join(f'{_acc_name(nodes[i])} (block {_bb(nodes[i])})' for i in ordered)} of {mc_inst} "
                       f"sit in different blocks: " + ("two plain stations, no token between them (the load-first chain "
                       "is built within one block only)" if not chained else "a token across blocks pairs executions "
                       "that need not alternate"))
            for i in ordered:
                # the tree's chains are per block: the fifth field names the accessor's block, and _check_deps_on_chain
                # accepts a dependence only between accessors of one block (one chain)
                chain_of[i] = ((mc_inst, tuple(ordered), True, "", _bb(nodes[i])) if tree and not xb else
                               (mc_inst, tuple(ordered), True, "") if xb else
                               (mc_inst, tuple(ordered), not why_not, why_not))

        self._check_deps_on_chain(nodes, chain_of)

    def _bank_plan(self, node, ordered):
        """BDC_MEM_BANK (see its comment): [bank of accessors 0-1, bank of accessors 2-3] for a four-accessor controller
        that is load, store, load, store in one block, all MC with no deps, with BDC_MEM_2PORT, and whose addresses
        addr_bit0 proves one parity per pair and the other parity for the other pair.  Anything else returns None (the
        arbiter tree takes it), naming every reason on stderr."""
        nodes = self.func.nodes
        accs = [nodes[i] for i in ordered]
        kinds = [a.op for a in accs]
        why = []
        if kinds != ["load", "store", "load", "store"]:
            why.append(f"its accessors are {kinds} in program order, not load, store, load, store")
        if len({_bb(a) for a in accs}) != 1:
            why.append("its accessors are in more than one block")
        if not all(_mc_marked(a) for a in accs):
            why.append("an accessor is not MC with no deps")
        if not MEM_2PORT:
            why.append("BDC_MEM_2PORT is not set")
        bit0 = getattr(self.func, "_bdc_addr_bit0", None)
        if bit0 is None:
            bit0 = self.func._bdc_addr_bit0 = addr_bit0(self.func)
        bits = [bit0.get(a.operands[0]) if a.operands else None for a in accs]
        if None in bits or bits[0] != bits[1] or bits[2] != bits[3] or bits[0] == bits[2]:
            why.append(f"address bit 0 per accessor {['varies' if b is None else b for b in bits]}: not one proved "
                       f"parity per pair, the other parity for the other pair")
        if why:
            # not bankable: the controller takes the arbiter tree, as without the knob
            print(f"emit: BDC_MEM_BANK: mem_controller at line {node.src_line} (4 accessors) not banked: "
                  + "; ".join(why) + " -- the arbiter tree instead", file=sys.stderr)
            return None
        bank = [bits[0], bits[2]]
        print(f"emit: BDC_MEM_BANK: {', '.join(f'{_acc_name(a)} (address bit 0 = {b})' for a, b in zip(accs, bits))}"
              f": {_acc_name(accs[0])} / {_acc_name(accs[1])} on bank {bank[0]}, {_acc_name(accs[2])} / "
              f"{_acc_name(accs[3])} on bank {bank[1]}" + (" -- BDC_MEM_BANK_NEG=swap, WRONG ON PURPOSE"
                                                            if MEM_BANK_NEG else ""), file=sys.stderr)
        return bank

    def _check_deps_on_chain(self, nodes, chain_of):
        """A `handshake.deps` list (Dynamatic's MemDependenceArrayAttr: on a force-mc fixture it sits beside the MC
        marking, research/tools/suite/dyn_forcemc.sh) is accepted only when every access it names -- the access that
        carries it and each dstAccess, active or not -- is on ONE program-order chain: the accessors of one
        mem_controller that are a single station, or the two stations bdc chains within one basic block.  On such a
        chain the controller serves its accesses in program order, every iteration distance and every kind (RAW, WAR,
        WAW): the second station's token is the first's completion, and a station acknowledges its operands -- the
        token included -- only at its own port-quiet (bdc/mem.py `hold`), so neither station takes its next operands
        before the other's access has landed (research/data/memorder/README.md; negative control there: loop_array and
        test_memory_9 with the list stripped and the chain broken by BDC_MEM_TOKLINK read stale words, FAIL 4 / 7).  The opt-in decouplings (TOKLINK,
        OPLINK, 2PORT, STORE_LOOPTOKEN=2) give that order up and refuse any controller with a deps list
        (_mc_marked).  Anything else -- accesses in two blocks (two plain stations), on two controllers, or named but
        not found -- is refused here, naming the accesses: bdc lowers no LSQ, and nothing else in it orders them."""
        by_name = {_acc_name(nodes[i]): i for i in chain_of}
        bad, seen = [], set()
        for i in sorted(chain_of):
            a = next((v for k, v in nodes[i].attrs.items() if k.split(".")[-1] == "deps"), None)
            if a is None:
                continue
            src = _acc_name(nodes[i])
            raw = str(getattr(a, "raw", a))
            dsts = re.findall(r'dstAccess\s*:\s*"([^"]+)"', raw)
            if not dsts and raw.strip() not in ("#handshake<deps[]>",):
                bad.append(f"{src}: a deps list this check cannot read ({raw[:120]})")
                continue
            for d in dsts:
                j = by_name.get(d)
                if frozenset((src, d)) in seen:
                    continue                      # the pair named from its other end too: reported once
                seen.add(frozenset((src, d)))
                if j is None:
                    bad.append(f"{src} -> {d}: {d} is not an accessor of any mem_controller here")
                elif chain_of[j][0] != chain_of[i][0]:
                    bad.append(f"{src} -> {d}: on two controllers ({chain_of[i][0]}, {chain_of[j][0]})")
                elif not chain_of[i][2]:
                    bad.append(f"{src} -> {d}: {chain_of[i][3]}")
                elif len(chain_of[i]) > 4 and chain_of[i][4] != chain_of[j][4]:
                    bad.append(f"{src} -> {d}: in blocks {chain_of[i][4]} and {chain_of[j][4]} of {chain_of[i][0]}, an "
                               f"arbiter-tree controller whose chains are per block (a token across blocks pairs "
                               f"executions that need not alternate)")
        if bad:
            raise EmitError(
                f"@{self.func.name}: a memory dependence (handshake.deps) whose accesses are not on one program-order "
                f"chain: " + "; ".join(bad) + ". bdc lowers no LSQ; it orders a dependence only between the accessors "
                f"of one controller in one basic block (research/data/memorder/README.md)")
        for i in sorted(chain_of):
            if any(k.split(".")[-1] == "deps" for k in nodes[i].attrs):
                print(f"emit: deps: {_acc_name(nodes[i])} on {chain_of[i][0]}: every access its list names is on this "
                      f"controller's one program-order chain", file=sys.stderr)

    def width(self, ssa):
        return self.ch[ssa][0]

    def is_control(self, ssa):
        return self.ch[ssa][1]

    # -- net helpers -------------------------------------------------------

    def req(self, ssa):
        return f"{vname(ssa)}_req"

    def ack(self, ssa):
        return f"{vname(ssa)}_ack"

    def data(self, ssa):
        """The data net, or a literal zero for a control channel.

        Control channels genuinely have no data net; handing back 1'b0 is what
        lets a cell that needs a W parameter be wired up without one existing.
        Reading this on an OUTPUT port would be a bug, so emitters must use
        `data_out` for that direction instead.
        """
        return "1'b0" if self.is_control(ssa) else f"{vname(ssa)}_data"

    def data_out(self, ssa):
        """The data net for an output port: unconnected on a control channel.

        The bd-config convention requires the output be genuinely unread --
        connecting it anywhere puts the datapath LUTs back that leaving it
        dangling removes.
        """
        return "" if self.is_control(ssa) else f"{vname(ssa)}_data"

    # Producer-side accessors.  Identical to the consumer-side ones unless the
    # channel has a bd_link on it, in which case the producer drives the link's
    # input and the link drives everything the consumer sees.  Keeping this as
    # a separate set of accessors -- rather than a flag threaded through each
    # lowering -- is what lets the storage policy change without touching a
    # single op's code.
    def _u(self, ssa):
        return f"{vname(ssa)}_u" if ssa in self.linked else vname(ssa)

    def oreq(self, ssa):
        return f"{self._u(ssa)}_req"

    def oack(self, ssa):
        return f"{self._u(ssa)}_ack"

    def odata(self, ssa):
        return "1'b0" if self.is_control(ssa) else f"{self._u(ssa)}_data"

    def odata_out(self, ssa):
        return "" if self.is_control(ssa) else f"{self._u(ssa)}_data"

    def emit_links(self):
        """One link per linked channel, between producer and consumer.

        A bd_pipe rather than a bd_link wherever ring_depths() asked for more
        than one stage -- the two have the same port list, and bd_pipe at N=1
        is a bd_link, so the split here is only so that the common case reads
        as the cell it is.

        A link on a CONTROL channel is a link on the handshake alone.  Rule 2
        in link_sites() puts them there, and a control channel has no data net
        declared at either end -- so the link's data_out must be left
        genuinely unconnected, exactly as data_out() does for every other
        cell.  Naming a net that was never declared would not error: Verilog
        would invent a one-bit wire and the link would look connected.
        """
        # A link on a source's literal (source_literals) latches nothing: the value is the same forever, so the link is
        # W=1 on 1'b0 and the consumers read the literal's net directly.  Why (2026-12-08,
        # research/data/ceret/srcfork/README.md): latching it put a 32 / 64-bit LUT-latch array on the link's C-element
        # output (36 / 68 readers); the router reached the cell's own feedback pin last (loops 906 / 1124 ps), while
        # the source answers in three LUTs, and the C-element's input changed before its own feedback arrived (-28 /
        # -100 ps at FAST_MIN, a 12 ps dip on the enable in the GLS).  The ack delay is unchanged: it is on that return.
        src_lit = source_literals(self.func)
        for ssa in sorted(self.linked):
            w = self.width(ssa)
            lit = ssa in src_lit and not self.is_control(ssa)
            inst = f"ulink_{vname(ssa)}"
            n = self.depth.get(ssa, 1)
            # DELAY 0 everywhere except in front of a select, where the link's
            # request would otherwise arrive a latch arc ahead of the value the
            # select is made of.  One delay element per stage matches the lead
            # bd_link.v measures (one latch arc per stage); like every other
            # matched delay here it is a placeholder that tighten.py replaces
            # with the post-route number.
            # Four elements per stage, not one.  The lead to cover is a
            # latch arc (152 ps in the sim model, and bd_link.v measures the
            # same on silicon) while a bd_delay element is a LUT1 whose RISE
            # arc is 56 ps -- so it takes three to cover one latch arc, and a
            # fourth is the guardband the bundling constraint asks for.
            # SELECT_PAD, not a literal 4.  The 4 above was derived from the
            # INTRINSIC lead only -- a latch arc over a LUT1 rise arc -- and it
            # ignores the routing skew between the request net and the select
            # net, which on this part is most of every hop.  On silicon that
            # shows up as vectors whose loop has to take a real branch simply
            # never completing, deterministic per bitstream and DIFFERENT on a
            # different place-and-route seed, with err_sticky always clean
            # because a mis-steered token deadlocks rather than computing a
            # wrong answer.  Until tighten.py audits select channels and hands
            # back a per-route number, this is the knob that buys margin.
            #
            # A GLOBAL CONSTANT CANNOT WORK HERE, and that is measured, not
            # argued.  Swept on silicon against the sixteen-vector gcd rig:
            #
            #     pad  4   7 of 16 vectors complete      6820 LUT sites
            #     pad 32  16 of 16 on one route,          7492
            #             9 of 16 after an unrelated
            #             one-LUT change to the rig       7483
            #     pad 64   8 of 16, and gcd(1,1) -- the
            #             most trivial vector there is
            #             -- was one of the dead ones     8251
            #
            # Not monotone.  Padding a select buys margin on THAT channel and
            # spends it everywhere else: 24 channels of 64 elements is 1536
            # LUT1s of chain, congestion rises, and the routing skew on the
            # selects that were already marginal grows faster than the padded
            # ones improve.  The number has to come from the route, per channel.
            pad = SELECT_PAD * n if ssa in self.selects else 0
            pad = self.select_pads.get(inst, pad)
            d = self.delay(inst, pad)
            # A control channel's link latches a constant: nothing to hold.
            a = self.delay(f"{inst}_uack", 0 if self.is_control(ssa) else ACK_PAD)
            wl = 1 if lit else max(w, 1)
            if n > 1:
                # The request line on each internal stage boundary: rule I.
                s = self.delay(f"{inst}_sdelay", STAGE_PAD)
                self.emit(f"    bd_pipe #(.W({wl}), .N({n}), "
                          f".DELAY({d}), .SDELAY({s}), .DACK({a})) {inst} (")
            else:
                rf = ", .RFAST(1)" if BDC_LINK_FASTFALL else ""
                self.emit(f"    bd_link #(.W({wl}), .DELAY({d}), "
                          f".DACK({a}){rf}) {inst} (")
            self.emit(f"        .rst(rst),")
            di = "1'b0" if lit else self.odata(ssa)
            self.emit(f"        .req_in({self.oreq(ssa)}), .ack_in({self.oack(ssa)}), "
                      f".data_in({di}),")
            v = vname(ssa)
            self.emit(f"        .req_out({v}_req), .ack_out({v}_ack), "
                      f".data_out({'' if lit else self.data_out(ssa)}));")
            if lit:
                self.emit(f"    assign {self.data_out(ssa)} = {self.odata(ssa)};   // a source's literal: not latched")

    def emit(self, text=""):
        self.lines.append(text)

    def delay(self, inst, default):
        self.delays.append((inst, default))
        return f"DELAY_{inst.upper()}"

    # -- per-op lowering ---------------------------------------------------

    def lower(self, node, index):
        try:
            self.table.lookup(node)
        except Unmapped as e:
            raise EmitError(f"line {node.src_line}: {e}") from None

        fn = getattr(self, f"_op_{node.op}", None)
        if fn is None:
            raise EmitError(
                f"line {node.src_line}: handshake op {node.op!r} is in "
                f"bd-config.json but has no lowering in emit.py. Write one; "
                f"do not fall through to something adjacent")
        inst = instname(node, index)
        self.emit(f"    // {node.op}  (line {node.src_line})")
        fn(node, inst)
        self.emit()

    def _pass_through(self, src, dst):
        """One channel driving another: a rename, not a cell."""
        self.emit(f"    assign {self.oreq(dst)} = {self.req(src)};")
        self.emit(f"    assign {self.ack(src)} = {self.oack(dst)};")
        if not self.is_control(dst):
            self.emit(f"    assign {self.odata(dst)} = {self.data(src)};")

    def _op_br(self, node, inst):
        self._pass_through(node.operands[0], node.results[0])

    def _reshape(self, node, expr):
        """trunci / extui / extsi: the handshake passes straight through and
        only the data bundle changes shape.

        None of the three has any logic depth -- a slice is a wire and a
        zero-extend is a constant -- so none gets a matched delay.  That is the
        whole reason bdc/compute.py's header refuses to build units for them:
        a unit would place a bd_join and a bd_delay around a renaming.

        The request is NOT delayed here even though the data changes, because
        it does not change in a way that costs time.  If that ever stops being
        true -- if a reshape grows a mux -- it stops being a reshape and needs
        a unit, and this method is the wrong place to notice that.
        """
        src, dst = node.operands[0], node.results[0]
        self.emit(f"    assign {self.oreq(dst)} = {self.req(src)};")
        self.emit(f"    assign {self.ack(src)} = {self.oack(dst)};")
        self.emit(f"    assign {self.odata(dst)} = {expr};")

    def _op_trunci(self, node, inst):
        w = self.width(node.results[0])
        self._reshape(node, f"{self.data(node.operands[0])}[{max(w, 1) - 1}:0]")

    def _op_extui(self, node, inst):
        src, dst = node.operands[0], node.results[0]
        sw, dw = max(self.width(src), 1), max(self.width(dst), 1)
        if dw <= sw:
            raise EmitError(f"line {node.src_line}: extui from {sw} to {dw} "
                            f"bits does not widen. Dynamatic emitted an "
                            f"extension that is not one; do not silently slice")
        self._reshape(node, f"{{{dw - sw}'b0, {self.data(src)}}}")

    def _op_extsi(self, node, inst):
        src, dst = node.operands[0], node.results[0]
        sw, dw = max(self.width(src), 1), max(self.width(dst), 1)
        if dw <= sw:
            raise EmitError(f"line {node.src_line}: extsi from {sw} to {dw} "
                            f"bits does not widen. Dynamatic emitted an "
                            f"extension that is not one; do not silently slice")
        d = self.data(src)
        self._reshape(node, f"{{{{{dw - sw}{{{d}[{sw - 1}]}}}}, {d}}}")

    def _op_merge(self, node, inst):
        ops = node.operands
        if len(ops) == 1:
            self._pass_through(ops[0], node.results[0])
            return
        z = node.results[0]
        w = self.width(z)
        n = len(ops)
        self.units.setdefault(f"bdc_amerge{n}_{w}", emit_amerge(w, n))
        d = self.delay(inst, compute.merge_delay(n))
        self.emit(f"    bdc_amerge{n}_{w} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for k, o in enumerate(ops):
            self.emit(f"        .in{k}_req({self.req(o)}), "
                      f".in{k}_ack({self.ack(o)}), .in{k}_data({self.data(o)}),")
        self.emit(f"        .z_req({self.oreq(z)}), .z_ack({self.oack(z)}), "
                  f".z_data({self.odata_out(z)}), .index());")

    def _op_control_merge(self, node, inst):
        """result + index.  Two channels out of one arrival, so even the
        single-input case needs a fork: the index is a real channel with its
        own consumer, not a side effect of the result."""
        ops = node.operands
        res, idx = node.results
        if len(ops) == 1:
            self.emit(f"    bd_fork #(.N(2)) {inst} (")
            self.emit(f"        .rst(rst), .req({self.req(ops[0])}), "
                      f".ack({self.ack(ops[0])}),")
            self.emit(f"        .req_out({{{self.oreq(idx)}, {self.oreq(res)}}}),")
            self.emit(f"        .ack_in({{{self.oack(idx)}, {self.oack(res)}}}));")
            if not self.is_control(res):
                self.emit(f"    assign {self.odata(res)} = {self.data(ops[0])};")
            # One predecessor means the index is a compile-time constant, and
            # a constant needs no matched delay: it is valid before the
            # circuit powers on, never mind before the request arrives.
            self.emit(f"    assign {self.odata(idx)} = "
                      f"{self.width(idx)}'d0;")
            return
        # The arbitrated merge already produces the index, so result and index
        # leave together and both need forking off one arrival.  The merge's
        # own matched delay covers the index.
        w = self.width(res)
        n = len(ops)
        iw = max(1, (n - 1).bit_length())
        if self.width(idx) < iw:
            raise EmitError(
                f"control_merge at line {node.src_line}: {n} inputs need "
                f"{iw} index bit(s) but the index channel is "
                f"{self.width(idx)} wide. Do not truncate a winner")
        self.units.setdefault(f"bdc_amerge{n}_{w}", emit_amerge(w, n))
        d = self.delay(inst, compute.merge_delay(n))
        m_req, m_ack = f"{inst}_req", f"{inst}_ack"
        self.emit(f"    wire {m_req}, {m_ack};")
        if not self.is_control(res):
            self.emit(f"    wire [{max(w, 1) - 1}:0] {inst}_data;")
        olink = inst in MERGE_OUT_LINK
        z_req, z_ack, z_dat, z_idx = m_req, m_ack, inst + '_data', f"{self.odata(idx)}[{iw - 1}:0]"
        if olink:
            z_req, z_ack, z_idx = f"{inst}_lreq", f"{inst}_lack", f"{inst}_lidx"
            self.emit(f"    wire {z_req}, {z_ack};")
            self.emit(f"    wire [{iw - 1}:0] {z_idx};")
            if w and not self.is_control(res):
                z_dat = f"{inst}_ldata"
                self.emit(f"    wire [{max(w, 1) - 1}:0] {z_dat};")
        self.emit(f"    bdc_amerge{n}_{w} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for k, o in enumerate(ops):
            self.emit(f"        .in{k}_req({self.req(o)}), "
                      f".in{k}_ack({self.ack(o)}), .in{k}_data({self.data(o)}),")
        self.emit(f"        .z_req({z_req}), .z_ack({z_ack}), "
                  f".z_data({z_dat if w else ''}), "
                  f".index({z_idx}));")
        if olink:
            wd = w if (w and not self.is_control(res)) else 0
            ld = self.delay(f"{inst}_olink", SELECT_PAD)
            la = self.delay(f"{inst}_olink_uack", ACK_PAD)
            din = f"{{{z_dat}, {z_idx}}}" if wd else z_idx
            dout = f"{{{inst}_data, {self.odata(idx)}[{iw - 1}:0]}}" if wd else f"{self.odata(idx)}[{iw - 1}:0]"
            self.emit(f"    bd_link #(.W({iw + wd}), .DELAY({ld}), .DACK({la})) {inst}_olink (")
            self.emit(f"        .rst(rst),")
            self.emit(f"        .req_in({z_req}), .ack_in({z_ack}), .data_in({din}),")
            self.emit(f"        .req_out({m_req}), .ack_out({m_ack}), .data_out({dout}));")
        if self.width(idx) > iw:
            self.emit(f"    assign {self.odata(idx)}"
                      f"[{self.width(idx) - 1}:{iw}] = "
                      f"{self.width(idx) - iw}'d0;")
        rlink = inst in MERGE_RES_LINK
        r_req, r_ack = self.oreq(res), self.oack(res)
        if rlink:
            r_req, r_ack = f"{inst}_rreq", f"{inst}_rack"
            self.emit(f"    wire {r_req}, {r_ack};")
        self.emit(f"    bd_fork #(.N(2)) {inst}_f (")
        self.emit(f"        .rst(rst), .req({m_req}), .ack({m_ack}),")
        self.emit(f"        .req_out({{{self.oreq(idx)}, {r_req}}}),")
        self.emit(f"        .ack_in({{{self.oack(idx)}, {r_ack}}}));")
        if rlink:
            ctl = self.is_control(res)
            rd = self.delay(f"{inst}_rlink", STAGE_PAD)
            ra = self.delay(f"{inst}_rlink_uack", 0 if ctl else ACK_PAD)
            rw = 1 if ctl else max(w, 1)
            rin = "1'b0" if ctl else f"{inst}_data"
            rout = "" if ctl else self.odata(res)
            if MERGE_RES_DEPTH > 1:
                rs = self.delay(f"{inst}_rlink_sdelay", STAGE_PAD)
                self.emit(f"    bd_pipe #(.W({rw}), .N({MERGE_RES_DEPTH}), .DELAY({rd}), .SDELAY({rs}), "
                          f".DACK({ra})) {inst}_rlink (")
            else:
                self.emit(f"    bd_link #(.W({rw}), .DELAY({rd}), .DACK({ra})) {inst}_rlink (")
            self.emit(f"        .rst(rst),")
            self.emit(f"        .req_in({r_req}), .ack_in({r_ack}), .data_in({rin}),")
            self.emit(f"        .req_out({self.oreq(res)}), .ack_out({self.oack(res)}), .data_out({rout}));")
        elif not self.is_control(res):
            self.emit(f"    assign {self.odata(res)} = {inst}_data;")

    def _op_fork(self, node, inst):
        x = node.operands[0]
        n = len(node.results)
        fl = {r for r in node.results if vname(r) in FORK_OUT_LINK}
        rq = {r: (f"{vname(r)}_freq" if r in fl else self.oreq(r)) for r in node.results}
        ak = {r: (f"{vname(r)}_fack" if r in fl else self.oack(r)) for r in node.results}
        for r in node.results:
            if r in fl:
                self.emit(f"    wire {rq[r]}, {ak[r]};")
        reqs = ", ".join(rq[r] for r in reversed(node.results))
        acks = ", ".join(ak[r] for r in reversed(node.results))
        self.emit(f"    bd_fork #(.N({n})) {inst} (")
        self.emit(f"        .rst(rst), .req({self.req(x)}), .ack({self.ack(x)}),")
        self.emit(f"        .req_out({{{reqs}}}), .ack_in({{{acks}}}));")
        # Data is broadcast, which is wiring -- bd_fork routes the handshake
        # and nothing else.
        for r in node.results:
            if r in fl:
                ctl = self.is_control(r)
                li = f"ulink_{vname(r)}_folink"
                d = self.delay(li, STAGE_PAD)
                a = self.delay(f"{li}_uack", 0 if ctl else ACK_PAD)
                w = 1 if ctl else max(self.width(r), 1)
                rf = ", .RFAST(1)" if FORK_OUT_FASTFALL else ""
                self.emit(f"    bd_link #(.W({w}), .DELAY({d}), .DACK({a}){rf}) {li} (")
                self.emit(f"        .rst(rst),")
                self.emit(f"        .req_in({rq[r]}), .ack_in({ak[r]}), .data_in({chr(39).join(['1', 'b0']) if ctl else self.data(x)}),")
                self.emit(f"        .req_out({self.oreq(r)}), .ack_out({self.oack(r)}), .data_out({'' if ctl else self.odata(r)}));")
            elif not self.is_control(r):
                self.emit(f"    assign {self.odata(r)} = {self.data(x)};")

    _op_lazy_fork = _op_fork

    def _op_join(self, node, inst):
        ops = node.operands
        z = node.results[0]
        reqs = ", ".join(self.req(o) for o in reversed(ops))
        acks = ", ".join(self.ack(o) for o in reversed(ops))
        self.emit(f"    bd_join #(.N({len(ops)})) {inst} (")
        self.emit(f"        .rst(rst), .req_in({{{reqs}}}), .ack_out({{{acks}}}),")
        self.emit(f"        .req({self.oreq(z)}), .ack({self.oack(z)}));")

    def _op_cond_br(self, node, inst):
        """The condition is its own channel, so it has to be joined with the
        data before the steer sees it -- bd_steer takes a request and a LEVEL,
        not two channels.  Joining is also what makes the level legal: the
        bundling contract holds s still from req-rise to ack-fall, and after a
        join the request only rises once the condition token has arrived."""
        cond, dat = node.operands
        true_r, false_r = node.results
        jr, ja = f"{inst}_req", f"{inst}_ack"
        self.emit(f"    wire {jr}, {ja};")
        self.emit(f"    bd_join #(.N(2)) {inst}_j (")
        self.emit(f"        .rst(rst), .req_in({{{self.req(cond)}, {self.req(dat)}}}),")
        self.emit(f"        .ack_out({{{self.ack(cond)}, {self.ack(dat)}}}),")
        self.emit(f"        .req({jr}), .ack({ja}));")
        # req0 = req.~s, req1 = req.s -- so branch 1 is the true result.
        self.emit(f"    bd_steer {inst} (")
        self.emit(f"        .req({jr}), .s({self.data(cond)}[0]), .ack({ja}),")
        self.emit(f"        .req0({self.oreq(false_r)}), .ack0({self.oack(false_r)}),")
        self.emit(f"        .req1({self.oreq(true_r)}), .ack1({self.oack(true_r)}));")
        for r in (true_r, false_r):
            if not self.is_control(r):
                self.emit(f"    assign {self.odata(r)} = {self.data(dat)};")

    def _op_mux(self, node, inst):
        sel = node.operands[0]
        ins = node.operands[1:]
        z = node.results[0]
        w = self.width(z)
        n = len(ins)
        d = self.delay(inst, compute.CELL_DELAY["wide"])
        if n == 2:
            # s = 0 picks x, so x is input 0 -- the order the index counts in.
            ff = ", .FASTFALL(1)" if BDC_LINK_FASTFALL else ""
            self.emit(f"    bd_mux #(.W({max(w, 1)}), .DELAY({d}){ff}) {inst} (")
            self.emit(f"        .rst(rst),")
            self.emit(f"        .x_req({self.req(ins[0])}), "
                      f".x_ack({self.ack(ins[0])}), .x_data({self.data(ins[0])}),")
            self.emit(f"        .y_req({self.req(ins[1])}), "
                      f".y_ack({self.ack(ins[1])}), .y_data({self.data(ins[1])}),")
            self.emit(f"        .ctl_req({self.req(sel)}), "
                      f".ctl_ack({self.ack(sel)}), .s({self.data(sel)}[0]),")
            self.emit(f"        .z_req({self.oreq(z)}), .z_ack({self.oack(z)}), "
                      f".z_data({self.odata_out(z)}));")
            return
        iw = max(1, (n - 1).bit_length())
        if self.width(sel) < iw:
            raise EmitError(
                f"mux at line {node.src_line}: {n} inputs need {iw} index "
                f"bit(s) but the index channel is {self.width(sel)} wide")
        self.units.setdefault(f"bdc_muxn{n}_{w}", emit_muxn(w, n))
        self.emit(f"    bdc_muxn{n}_{w} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for k, o in enumerate(ins):
            self.emit(f"        .in{k}_req({self.req(o)}), "
                      f".in{k}_ack({self.ack(o)}), .in{k}_data({self.data(o)}),")
        self.emit(f"        .ctl_req({self.req(sel)}), "
                  f".ctl_ack({self.ack(sel)}), "
                  f".s({self.data(sel)}[{iw - 1}:0]),")
        self.emit(f"        .z_req({self.oreq(z)}), .z_ack({self.oack(z)}), "
                  f".z_data({self.odata_out(z)}));")

    def _op_source(self, node, inst):
        z = node.results[0]
        w = max(self.width(z), 1)
        self.emit(f"    bd_src #(.W({w}), .VAL({w}'d0)) {inst} (")
        self.emit(f"        .req({self.oreq(z)}), .ack({self.oack(z)}), "
                  f".data({self.odata_out(z)}));")

    def _op_sink(self, node, inst):
        x = node.operands[0]
        w = max(self.width(x), 1)
        self.emit(f"    bd_snk #(.W({w})) {inst} (")
        self.emit(f"        .req({self.req(x)}), .ack({self.ack(x)}), "
                  f".data({self.data(x)}));")

    def _op_constant(self, node, inst):
        ctl = node.operands[0]
        z = node.results[0]
        value = node.attrs.get("value")
        raw = getattr(value, "value", value)
        if not isinstance(raw, int):
            raise EmitError(f"constant at line {node.src_line} has value "
                            f"{value!r}, which is not an integer")
        w = self.width(z)
        # Two's complement into an unsigned literal: a negative constant is a
        # bit pattern here, and Verilog would sign-extend a bare minus into the
        # width instead of masking to it.
        self.emit(f"    assign {self.odata(z)} = {w}'h{raw & ((1 << w) - 1):x};")
        self.emit(f"    assign {self.oreq(z)} = {self.req(ctl)};")
        self.emit(f"    assign {self.ack(ctl)} = {self.oack(z)};")

    def _op_end(self, node, inst):
        """The function's results, which are ports, not cells -- except a result no call bounds, which is joined with
        a copy of every control result the call does bound (see free_running() and the block comment above it)."""
        if len(node.operands) != len(self.func.results):
            raise EmitError(
                f"end at line {node.src_line} has {len(node.operands)} "
                f"operand(s) for {len(self.func.results)} function result(s)")
        plan = call_join_plan(self.func, node) if CALL_JOIN else None
        if plan is not None and self.store_plan:
            raise EmitError(f"@{self.func.name}: a function with a store and a result no call bounds -- the stores' "
                            f"completion join and the call join are not combined yet (research/data/suite/stores.md)")
        tied, joined = plan if plan is not None else ([], [])
        base = [portname(r.name) for r in self.func.results]
        if plan is not None:
            fb = ", ".join(base[i] for i in joined)
            what = "this result" if len(joined) == 1 else "these results"
            self.emit(f"    // {fb}: no call bounds {what} (a source's tokens, joined with no argument's): "
                      f"joined with a")
            self.emit(f"    // copy of every control result the call bounds ({', '.join(base[t] for t in tied)}), so "
                      f"each leaves once per call, with them.")
            # One fork per bounded control result: copy 0 to its port, copy j + 1 to free result j's join.
            for t in tied:
                tok = node.operands[t]
                cp = [f"{inst}_{base[t]}_c{j}" for j in range(len(joined))]
                self.emit(f"    wire {', '.join(f'{c}_req, {c}_ack' for c in cp)};")
                reqs = ", ".join([f"{c}_req" for c in reversed(cp)] + [f"{base[t]}_req"])
                acks = ", ".join([f"{c}_ack" for c in reversed(cp)] + [f"{base[t]}_ack"])
                self.emit(f"    bd_fork #(.N({len(joined) + 1})) {inst}_ufork_{base[t]} (")
                self.emit(f"        .rst(rst), .req({self.req(tok)}), .ack({self.ack(tok)}),")
                self.emit(f"        .req_out({{{reqs}}}), .ack_in({{{acks}}}));")
            for j, i in enumerate(joined):
                src = node.operands[i]
                cp = [f"{inst}_{base[t]}_c{j}" for t in tied]
                reqs = ", ".join([f"{c}_req" for c in reversed(cp)] + [self.req(src)])
                acks = ", ".join([f"{c}_ack" for c in reversed(cp)] + [self.ack(src)])
                self.emit(f"    bd_join #(.N({len(tied) + 1})) {inst}_ujoin_{base[i]} (")
                self.emit(f"        .rst(rst), .req_in({{{reqs}}}), .ack_out({{{acks}}}),")
                self.emit(f"        .req({base[i]}_req), .ack({base[i]}_ack));")
                if not self.is_control(src):
                    self.emit(f"    assign {base[i]}_data = {self.data(src)};")
        skip = set(joined) | set(tied)
        if self.store_plan:
            # A function with a store returns its data results only together
            # with the memEnd of every controller that has a store (Dynamatic's
            # end waits for all of them): out0 and memEnd otherwise travel
            # independent paths, and a caller (the bench) that takes out0 as
            # the call's completion would read the array, or start the next
            # call, with a store still in flight.  One join over those
            # operands, one fork to their ports; the data is bundled by the
            # join's request, which rises after the data's own.
            #
            # Only those.  The other control results stay direct, because one
            # of them is typically the start token passed straight through
            # (single_loop: `end ... %0#1`), and holding it would hold the
            # start fork's acknowledge -- and with it the loop header's
            # return to zero -- until the call ends: a deadlock (measured,
            # cells/sim RTL of fill, before this was narrowed).
            stends = {m for m, i in self.mc_info.items()
                      if any(k == "store" for k, _ in i["accessors"])}
            sel = [i for i, s_ in enumerate(node.operands)
                   if not self.is_control(s_) or s_ in stends]
            if len(sel) >= 2:
                n = len(sel)
                reqs = ", ".join(self.req(node.operands[i]) for i in reversed(sel))
                acks = ", ".join(self.ack(node.operands[i]) for i in reversed(sel))
                preqs = ", ".join(f"{base[i]}_req" for i in reversed(sel))
                packs = ", ".join(f"{base[i]}_ack" for i in reversed(sel))
                self.emit(f"    wire {inst}_all_req, {inst}_all_ack;")
                self.emit(f"    bd_join #(.N({n})) {inst}_ujoin (")
                self.emit(f"        .rst(rst), .req_in({{{reqs}}}), .ack_out({{{acks}}}),")
                self.emit(f"        .req({inst}_all_req), .ack({inst}_all_ack));")
                self.emit(f"    bd_fork #(.N({n})) {inst}_ufork (")
                self.emit(f"        .rst(rst), .req({inst}_all_req), .ack({inst}_all_ack),")
                self.emit(f"        .req_out({{{preqs}}}), .ack_in({{{packs}}}));")
                for i in sel:
                    if not self.is_control(node.operands[i]):
                        self.emit(f"    assign {base[i]}_data = {self.data(node.operands[i])};")
                skip.update(sel)
        for i, (res, src) in enumerate(zip(self.func.results, node.operands)):
            if i in skip:
                continue
            self.emit(f"    assign {base[i]}_req = {self.req(src)};")
            self.emit(f"    assign {self.ack(src)} = {base[i]}_ack;")
            if not self.is_control(src):
                self.emit(f"    assign {base[i]}_data = {self.data(src)};")

    # -- memory --------------------------------------------------------

    def _op_load(self, node, inst):
        """A load: its own bdc_load_<AW>_<DW>[_seq] station, driving one
        slot of the mem_controller's shared port.  addressResult is
        absorbed into the controller (see _resolve_mem_accessors) and gets
        no net; operand 1 is that same round trip read back from the
        controller's side and is never referenced here -- it exists only so
        the pre-pass could verify the round trip holds.
        """
        if BDC_LINK_FASTFALL:
            raise EmitError("BDC_LINK_FASTFALL=1 is not audited for a kernel "
                            "with memory: bd_mem samples its request edges, "
                            "and a fast-falling request shortens the RAM "
                            "clock's low phase (rtl/bd_link.v RFAST)")
        xtok = node.attrs.get("bdc.xtok") is True        # BDC_MEM_XBLOCK: [c] operand, a token result
        if len(node.operands) != 2 and not (xtok and len(node.operands) == 3):
            raise EmitError(
                f"load at line {node.src_line} has {len(node.operands)} "
                f"operand(s), expected 2 (address, mem_controller readback)")
        addr = node.operands[0]
        addr_res, z = node.results[:2] if xtok else node.results
        info = self.accessor_info[addr_res]
        aw, dw, seq = info["aw"], info["dw"], info["seq"]
        cap = info.get("cap", False)
        name = mem.unit_name("load", aw, dw, seq=seq, cap=cap)
        self.units.setdefault(name, mem.emit_unit("load", aw, dw, seq=seq, cap=cap))
        zr, za = self.oreq(z), self.oack(z)
        if xtok:
            # BDC_MEM_XBLOCK: z is also the controller's next program-order token (the third result), as a load-first
            # port's z_fork below but onto a graph channel: the load sees the C-element of both acknowledges
            tok = node.results[2]
            zr, za = f"{inst}_zf_req", f"{inst}_zf_ack"
            self.emit(f"    wire {zr}, {za};")
            self.emit(f"    bd_fork #(.N(2)) {inst}_uxtok (.rst(rst), .req({zr}), .ack({za}),")
            self.emit(f"        .req_out({{{self.oreq(tok)}, {self.oreq(z)}}}), .ack_in({{{self.oack(tok)}, {self.oack(z)}}}));")
        elif "z_fork" in info:
            # The first accessor of a load-first port: its z is also the second accessor's program-order token
            # (see _resolve_mem_accessors).  The data is broadcast; the request is forked; the load sees the
            # C-element of both acknowledges.
            tok_req, tok_ack = info["z_fork"]
            zr, za = f"{inst}_zf_req", f"{inst}_zf_ack"
            self.emit(f"    wire {zr}, {za};")
            if info.get("z_fork_link"):
                # BDC_MEM_TOKLINK: the token goes through a latch (control: no data, no acknowledge pad)
                li = f"ulink_{inst}_toklink"
                lr, la = f"{inst}_tl_req", f"{inst}_tl_ack"
                d = self.delay(li, STAGE_PAD)
                a = self.delay(f"{li}_uack", 0)
                self.emit(f"    wire {lr}, {la};")
                self.emit(f"    bd_fork #(.N(2)) {inst}_uztok (.rst(rst), .req({zr}), .ack({za}),")
                self.emit(f"        .req_out({{{lr}, {self.oreq(z)}}}), .ack_in({{{la}, {self.oack(z)}}}));")
                if MEM_TOKLINK_DEPTH > 1:   # BDC_MEM_TOKLINK_DEPTH: D stages, a load up to D iterations ahead
                    sd = self.delay(f"{li}_sdelay", STAGE_PAD)
                    self.emit(f"    bd_pipe #(.W(1), .N({MEM_TOKLINK_DEPTH}), .DELAY({d}), .SDELAY({sd}), .DACK({a})) {li} (")
                else:
                    self.emit(f"    bd_link #(.W(1), .DELAY({d}), .DACK({a})) {li} (")
                self.emit(f"        .rst(rst),")
                self.emit(f"        .req_in({lr}), .ack_in({la}), .data_in(1'b0),")
                self.emit(f"        .req_out({tok_req}), .ack_out({tok_ack}), .data_out());")
                print(f"emit: BDC_MEM_TOKLINK: {inst}: a latch on its program-order token ({li})", file=sys.stderr)
            else:
                self.emit(f"    bd_fork #(.N(2)) {inst}_uztok (.rst(rst), .req({zr}), .ack({za}),")
                self.emit(f"        .req_out({{{tok_req}, {self.oreq(z)}}}), .ack_in({{{tok_ack}, {self.oack(z)}}}));")
        self.emit(f"    {name} {inst} (")
        self.emit(f"        .rst(rst),")
        if seq:
            self.emit(f"        .c_req({info['c_req']}), "
                      f".c_ack({info['c_ack']}),")
        self.emit(f"        .a_req({self.req(addr)}), .a_ack({self.ack(addr)}), "
                  f".a_data({self.data(addr)}),")
        self.emit(f"        .z_req({zr}), .z_ack({za}), "
                  f".z_data({self.odata_out(z)}),")
        self.emit(f"        .p_req({info['p_req']}), .p_ack({info['p_ack']}), "
                  f".p_addr({info['p_addr']}),")
        self.emit(f"        .p_wdata({info['p_wdata']}), .p_we({info['p_we']}), "
                  f".p_rdata({info['p_rdata']}));")

    def _op_store(self, node, inst):
        """A store: its own bdc_store_<AW>_<DW>[_seq] station.
        addressResult and dataResult are absorbed into the owning
        mem_controller and get no net.  z (the access completing) is
        control-only: if this store is the first accessor of a 2-way
        arbitrated chain, z becomes the SECOND accessor's program-order
        token (bdc/mem.py's own mechanism -- "a store's completion channel
        IS the next access's token", no new cell); with a single accessor
        nothing downstream needs to know a store finished, so z is tied off
        exactly as bd_snk would (cells/rtl/bd_end.v: assign ack = req).
        """
        if BDC_LINK_FASTFALL:
            raise EmitError("BDC_LINK_FASTFALL=1 is not audited for a kernel "
                            "with memory: bd_mem samples its request edges, "
                            "and a fast-falling request shortens the RAM "
                            "clock's low phase (rtl/bd_link.v RFAST)")
        pstore = node.attrs.get("bdc.pstore") is True
        if len(node.operands) != (3 if pstore else 2) and not (node.attrs.get("bdc.xtok") is True
                                                                and len(node.operands) == 3):
            raise EmitError(
                f"store at line {node.src_line} has {len(node.operands)} "
                f"operand(s), expected {'3 (address, value, guard: BDC_PSTORE)' if pstore else '2 (address, value)'}")
        addr, val = node.operands[:2]
        addr_res = node.results[0]
        # store_completion_rewrite's third result: z IS the completion
        # channel, into the block's completion join (see that function).
        done = node.results[2] if len(node.results) == 3 else None
        info = self.accessor_info[addr_res]
        aw, dw, seq = info["aw"], info["dw"], info["seq"]
        kind = "pstore" if pstore else "store"
        name = mem.unit_name(kind, aw, dw, seq=seq)
        self.units.setdefault(name, mem.emit_unit(kind, aw, dw, seq=seq))
        chained = "z_req_net" in info
        if chained and done is not None:
            raise EmitError(f"store at line {node.src_line}: chained and "
                            f"joined at once (_resolve_mem_accessors refuses "
                            f"this shape)")
        if done is not None and "z_fork" in info:
            # the first store of a store-store port (_resolve_mem_accessors, ss_fork): the completion is forked to
            # the second store's program-order token and to this store's completion channel; the station sees the
            # C-element of both acknowledges (bd_fork), as _op_load's z_fork
            tok_req, tok_ack = info["z_fork"]
            z_req_net, z_ack_net = f"{inst}_zf_req", f"{inst}_zf_ack"
            self.emit(f"    wire {z_req_net}, {z_ack_net};")
            self.emit(f"    bd_fork #(.N(2)) {inst}_uztok (.rst(rst), .req({z_req_net}), .ack({z_ack_net}),")
            self.emit(f"        .req_out({{{tok_req}, {self.oreq(done)}}}), .ack_in({{{tok_ack}, {self.oack(done)}}}));")
        elif done is not None:
            z_req_net, z_ack_net = self.oreq(done), self.oack(done)
        else:
            z_req_net = info["z_req_net"] if chained else f"{inst}_z_req"
            z_ack_net = info["z_ack_net"] if chained else f"{inst}_z_ack"
        if not chained and done is None:
            self.emit(f"    wire {z_req_net}, {z_ack_net};")
        self.emit(f"    {name} {inst} (")
        self.emit(f"        .rst(rst),")
        if seq:
            self.emit(f"        .c_req({info['c_req']}), "
                      f".c_ack({info['c_ack']}),")
        self.emit(f"        .a_req({self.req(addr)}), .a_ack({self.ack(addr)}), "
                  f".a_data({self.data(addr)}),")
        self.emit(f"        .d_req({self.req(val)}), .d_ack({self.ack(val)}), "
                  f".d_data({self.data(val)}),")
        if pstore:
            g = node.operands[2]
            self.emit(f"        .g_req({self.req(g)}), .g_ack({self.ack(g)}), .g_data({self.data(g)}),")
        self.emit(f"        .z_req({z_req_net}), .z_ack({z_ack_net}),")
        self.emit(f"        .p_req({info['p_req']}), .p_ack({info['p_ack']}), "
                  f".p_addr({info['p_addr']}),")
        self.emit(f"        .p_wdata({info['p_wdata']}), .p_we({info['p_we']}), "
                  f".p_rdata({info['p_rdata']}));")
        if not chained and done is None:
            self.emit(f"    assign {z_ack_net} = {z_req_net};")

    def _op_mem_controller(self, node, inst):
        """The shared memory port -- one bdc_memport[_arb]_<AW>_<DW>_<N> --
        wired to each accessor's own station (see _op_load/_op_store).
        Owns nothing else.

        memStart / ctrlEnd / memEnd: see the block comment inline below for
        what dynamatic's real mc_control FSM does and what this reproduces
        -- and where it deliberately stops rather than invent an unreviewed
        completion counter.
        """
        if BDC_LINK_FASTFALL:
            raise EmitError("BDC_LINK_FASTFALL=1 is not audited for a kernel "
                            "with memory: bd_mem samples its request edges, "
                            "and a fast-falling request shortens the RAM "
                            "clock's low phase (rtl/bd_link.v RFAST)")
        memend = node.results[-1]
        info = self.mc_info[memend]
        if info["inst"] != inst:
            raise EmitError(
                f"mem_controller at line {node.src_line}: instance name "
                f"{inst!r} disagrees with the pre-pass's {info['inst']!r} "
                f"-- instname() must be a pure function of (node, index)")
        aw, dw, n, arb = info["aw"], info["dw"], info["slots"], info["arb"]
        accessors = info["accessors"]

        # HOST_MEM: one more slot, the last, wired to the kernel's
        # <m>_host_* ports (see HOST_MEM at the top of this file).  The
        # kernel's own slots keep their numbers, so its stations, its wires
        # and its BD_SZ keys are exactly what they were.
        host = None
        if HOST_MEM:
            # On an arbitrated port (2 accessors) the host slot stands outside bd_arbiter (bdc/mem.py HOST ARB:
            # never live while a kernel slot is -- the bench's obligation, as on the plain port).
            host = host_base(self.func, info["memref"])
            self.host_wired.add(info["memref"])
        nport = n + (1 if host else 0)

        bank = info.get("bank")
        two = tree2p = False
        if MEM_2PORT and arb and bank is None:
            kinds = [op for op, _ in accessors]
            ps = info.get("pstore", False)
            two = (kinds == ["load", "store"] or (ps and kinds == ["store", "store"])) and info.get("mc_marked", False)
            # the tree chain L L S (adopted 2026-12-24, research/data/heldout5): M3's tree chain L L S (tree_tl set: one block
            # chain, the store last and only, all MC with no deps) puts its store alone on port B (mem.emit_port_2p_arb)
            tree2p = (not two and kinds == ["load", "load", "store"] and info.get("mc_marked", False)
                      and info.get("tree_tl") is not None and not info.get("xblock"))
            print(f"emit: BDC_MEM_2PORT: {inst}: " + (("the first store on RAM port A, the predicated store on port B"
                                                      if ps else "the load on RAM port A, the store on port B") if two else
                  "the two loads on RAM port A (arbitrated), the store on port B (tree chain L L S)" if tree2p else
                  f"one port (slots {kinds}{'' if info.get('mc_marked') else ', an accessor not MC with no deps'})"),
                  file=sys.stderr)
        if bank is not None:
            # BDC_MEM_BANK: two RAM gangs by address parity, each bank's load on port A and store on port B
            pname = f"bdc_memport_2pbank{'_neg' if MEM_BANK_NEG else ''}{'_host' if host else ''}_{aw}_{dw}_{nport}"
            self.units.setdefault(pname, mem.emit_port_2p_bank(aw, dw, host=bool(host), keepbit=bool(MEM_BANK_NEG)))
        elif two:
            pname = f"bdc_memport_2p{'_host' if host else ''}_{aw}_{dw}_{nport}"
            self.units.setdefault(pname, mem.emit_port_2p(aw, dw, host=bool(host)))
        elif tree2p:
            pname = f"bdc_memport_2parb{'_host' if host else ''}_{aw}_{dw}_{nport}"
            self.units.setdefault(pname, mem.emit_port_2p_arb(aw, dw, host=bool(host)))
        elif arb and host:
            pname = f"bdc_memport_arb_host_{aw}_{dw}_{nport}"
            self.units.setdefault(pname, mem.emit_port(aw, dw, slots=nport, arb=True, host=True))
        else:
            pname = f"bdc_memport{'_arb' if arb else ''}_{aw}_{dw}_{nport}"
            self.units.setdefault(pname, mem.emit_port(aw, dw, slots=nport, arb=arb))

        # ONE PAIR OF DELAYS PER RAM -- mem.py's own header: each bd_mem in
        # a gang is placed and routed separately, so rule B and rule C
        # measure and propose a number per RAM, not per gang.  Keys match
        # verify/tighten.py's macro() convention (dots and underscores both
        # sanitise to '_'): BD_SZ_<UUT>_<INST>_UMEM<k>_USETUP/_UCO.
        nram = mem.ram_count(dw)
        parms = []
        for k in range(nram * (2 if bank is not None else 1)):    # BDC_MEM_BANK: bank b's RAMs are umem{b * nram + i}
            dset = self.delay(f"{inst}_umem{k}_usetup", mem.DEFAULT_DSETUP)
            dco = self.delay(f"{inst}_umem{k}_uco", mem.DEFAULT_DCO)
            parms.append(f".DSETUP_{k}({dset})")
            parms.append(f".DCO_{k}({dco})")
            if two or tree2p or bank is not None:
                parms.append(f".DSETUP_B_{k}({self.delay(f'{inst}_umem{k}_usetup_b', mem.DEFAULT_DSETUP)})")
                parms.append(f".DCO_B_{k}({self.delay(f'{inst}_umem{k}_uco_b', mem.DEFAULT_DCO)})")

        aw1, dw1 = max(aw, 1), max(dw, 1)
        for k in range(n):
            self.emit(f"    wire {inst}_s{k}_req, {inst}_s{k}_ack, "
                      f"{inst}_s{k}_we;")
            self.emit(f"    wire [{aw1 - 1}:0] {inst}_s{k}_addr;")
            self.emit(f"    wire [{dw1 - 1}:0] {inst}_s{k}_wdata;")
        self.emit(f"    wire [{dw1 - 1}:0] {inst}_rdata;")
        if bank is not None:
            self.emit(f"    wire [{dw1 - 1}:0] {inst}_rdata1;")
            self.emit(f"    wire {inst}_tok1_req, {inst}_tok1_ack;")
        for j in range(info.get("tree_links", 0)):
            self.emit(f"    wire {inst}_tok{j}_req, {inst}_tok{j}_ack;")
        for c, (bbk, ks) in enumerate(info.get("tree_chains", ())):
            # THE CHAIN'S ORDER, CHECKED IN SIMULATION (not a gate, not synthesised): at every RAM edge of the tree
            # port the selected slot, if it is on this chain, must be the chain's next one, cyclically -- the program
            # order the token chain is there to give.  research/data/tree/rtl.sh greps the logs for the FAIL line.
            v = f"{inst}_ord{c}"
            self.emit(f"    // bdc tree chain {inst} block {bbk}: slots {' '.join(map(str, ks))}")
            self.emit("`ifndef SYNTHESIS")
            if info.get("tree_tl") is not None:
                # the chain with the pair's decoupling (tree_tl): the loads keep their cyclic order among themselves,
                # and the store of trip k comes after the last load of trip k (a later trip's loads may pass it --
                # the one reorder the latch gives up, A71's)
                ld, st = ks[:-1], ks[-1]
                self.emit(f"    integer {v}_next = 0, {v}_bad = 0, {v}_nl = 0, {v}_ns = 0;")
                self.emit(f"    always @(posedge {inst}_uport.umem0.ram_clk) if (rst === 1'b0) begin")
                for q, sl in enumerate(ld):
                    self.emit(f"        {'if' if q == 0 else 'else if'} ({inst}_uport.tsel[{sl}] === 1'b1) begin")
                    self.emit(f"            if ({v}_next != {q}) begin {v}_bad = {v}_bad + 1; if ({v}_bad <= 5) $display("
                              f"\"  FAIL bdc tree chain {inst} block {bbk}: slot {sl} at %0t, out of program order "
                              f"(loads {' '.join(map(str, ld))})\", $time); end")
                    self.emit(f"            {v}_next = {(q + 1) % len(ld)};")
                    if q == len(ld) - 1:
                        self.emit(f"            {v}_nl = {v}_nl + 1;")
                    self.emit("        end")
                if tree2p:
                    # tree chain L L S: the store is alone on port B, so its edge is port B's clock, not port A's
                    self.emit("    end")
                    self.emit(f"    always @(posedge {inst}_uport.umem0.ram_clk_b) if (rst === 1'b0) begin")
                    self.emit(f"        if ({inst}_uport.tsel[{st}] === 1'b1) begin")
                else:
                    self.emit(f"        else if ({inst}_uport.tsel[{st}] === 1'b1) begin")
                self.emit(f"            if ({v}_ns >= {v}_nl) begin {v}_bad = {v}_bad + 1; if ({v}_bad <= 5) $display("
                          f"\"  FAIL bdc tree chain {inst} block {bbk}: store slot {st} at %0t before its trip's last "
                          f"load\", $time); end")
                self.emit(f"            {v}_ns = {v}_ns + 1;")
                self.emit("        end")
                self.emit("    end")
                self.emit("`endif")
                continue
            self.emit(f"    integer {v}_next = 0, {v}_bad = 0;")
            self.emit(f"    always @(posedge {inst}_uport.umem0.ram_clk) if (rst === 1'b0) begin")
            for q, sl in enumerate(ks):
                self.emit(f"        {'if' if q == 0 else 'else if'} ({inst}_uport.tsel[{sl}] === 1'b1) begin")
                self.emit(f"            if ({v}_next != {q}) begin {v}_bad = {v}_bad + 1; if ({v}_bad <= 5) $display("
                          f"\"  FAIL bdc tree chain {inst} block {bbk}: slot {sl} at %0t, out of program order "
                          f"(slots {' '.join(map(str, ks))})\", $time); end")
                self.emit(f"            {v}_next = {(q + 1) % len(ks)};")
                self.emit("        end")
            self.emit("    end")
            self.emit("`endif")
        if arb and info.get("chained", True):
            # The token wire a chained store's z becomes -- see _op_store.
            # Declared here, not there: Verilog wires are order-free and
            # this is the one place that always runs for an arbitrated
            # controller regardless of which accessor happens to lower
            # first.
            self.emit(f"    wire {inst}_tok_req, {inst}_tok_ack;")

        def cat(sig):
            names = [f"{inst}_s{k}_{sig}" for k in range(n)]
            if host:
                names.append(f"{host}_{sig}")
            return names[0] if len(names) == 1 else "{" + ", ".join(reversed(names)) + "}"

        ack_port = f".s_ack({cat('ack')})" if arb else f".p_ack({inst}_s0_ack)"
        self.emit(f"    {pname} #({', '.join(parms)}) {inst}_uport (")
        self.emit(f"        .rst(rst),")
        self.emit(f"        .s_req({cat('req')}), .s_addr({cat('addr')}), "
                  f".s_wdata({cat('wdata')}),")
        if bank is not None:
            self.emit(f"        .s_we({cat('we')}), {ack_port}, "
                      f".p_rdata({inst}_rdata), .p_rdata1({inst}_rdata1)"
                      + (f", .h_rdata({host}_rdata));" if host else ");"))
        else:
            self.emit(f"        .s_we({cat('we')}), {ack_port}, "
                      f".p_rdata({inst}_rdata));")
        if bank is not None:
            pass                     # the banked port muxes the host's read data itself (h_rdata, by its bit 0)
        elif host and arb:
            # The arbitrated port hands the host slot its own acknowledge (s_ack[2], in cat('ack') above).
            self.emit(f"    assign {host}_rdata = {inst}_rdata;")
        elif host:
            # The plain port's acknowledge and read data are shared by every
            # slot; the kernel's stations gate them with their own `joined`,
            # so an idle station ignores a host access (bdc/mem.py: done).
            self.emit(f"    assign {host}_ack = {inst}_s0_ack;")
            self.emit(f"    assign {host}_rdata = {inst}_rdata;")

        # memStart / ctrlEnd / memEnd.
        #
        # dynamatic/data/verilog/support/mc_support.v's real mc_control FSM:
        # a 2-state IDLE/RUNNING machine.  memStart_valid moves IDLE ->
        # RUNNING.  ctrlEnd_valid latches "no more requests will come".
        # memEnd_valid = that latch AND allRequestsDone AND fsm_running;
        # memEnd_valid moves RUNNING -> IDLE (function_return) and clears
        # the latch.  For a LOAD-ONLY controller (dynamatic's own
        # mem_controller_storeless.v), allRequestsDone is HARDWIRED 1'b1 --
        # Dynamatic's own accepted simplification: loads are never tracked
        # for completion.  A controller with a STORE
        # (mem_controller_loadless.v) instead needs a real up/down counter,
        # remainingStores, incremented by each basic block's own ctrl count
        # token (the constant this pre-pass skips in the accessor group) and
        # decremented per completed store -- and ctrl_ready never
        # backpressures it, so promised counts can race ahead of actual
        # completions.
        #
        # This reproduces the load-only case with proven cells and nothing
        # new: a bd_link naturally captures memStart's one-shot pulse and
        # holds req_out high until its consumer's ack arrives -- exactly
        # "wait here until ctrlEnd shows up" -- then bd_join #(.N(2)) with
        # ctrlEnd produces memEnd.  Once both branches release, the link is
        # empty again, ready for the next invocation -- the same
        # IDLE-reset behaviour the real FSM has, and functionally identical
        # to mem_controller_storeless's own accepted limitation.
        #
        # For a store-having controller this same shortcut is correct only
        # because store_completion_rewrite has made ctrlEnd itself arrive
        # after every store of the call: each block's outgoing control token
        # (or, in the exit block, this controller's ctrlEnd) is joined with
        # the completions of that block's stores.  remainingStores == 0 is
        # then implied by ctrlEnd, by construction rather than by a counter
        # racing it.  The per-block store-count tokens carry nothing more
        # (their values were checked there) and are sunk here, so their
        # producers are not stalled.
        for k, c in enumerate(info.get("counts", ())):
            self.emit(f"    bd_snk #(.W({max(self.width(c), 1)})) {inst}_ucount{k} (")
            self.emit(f"        .req({self.req(c)}), .ack({self.ack(c)}), "
                      f".data({self.data(c)}));")

        memstart, ctrlend = info["memstart"], info["ctrlend"]
        hold = f"{inst}_started"
        d = self.delay(f"{inst}_uhold", 0)
        self.emit(f"    wire {hold}_req, {hold}_ack;")
        self.emit(f"    bd_link #(.W(1), .DELAY({d})) {inst}_uhold (")
        self.emit(f"        .rst(rst),")
        self.emit(f"        .req_in({self.req(memstart)}), "
                  f".ack_in({self.ack(memstart)}), .data_in(1'b0),")
        self.emit(f"        .req_out({hold}_req), .ack_out({hold}_ack), "
                  f".data_out());")
        self.emit(f"    bd_join #(.N(2)) {inst}_uend (")
        self.emit(f"        .rst(rst), "
                  f".req_in({{{self.req(ctrlend)}, {hold}_req}}),")
        self.emit(f"        .ack_out({{{self.ack(ctrlend)}, {hold}_ack}}),")
        self.emit(f"        .req({self.oreq(memend)}), "
                  f".ack({self.oack(memend)}));")

    # -- compute units -----------------------------------------------------

    def _compute(self, node, inst, chans):
        """Any op whose lowering is a bdc/compute.py unit.

        `chans` maps the unit's port prefixes onto operand positions.  The
        order is not guessable and is not the operand order for `select`:
        handshake spells it select(cond, true, false) and the unit computes
        `s ? a : b`, so cond is `s` and the true value is `a`.
        """
        pred = None
        if node.op == "cmpi":
            pred = self._predicate(node)
        w = self.width(node.operands[chans["a"]])
        name = compute.unit_name(node.op, w, pred)
        self.units.setdefault(name, compute.emit_unit(node.op, w, pred))
        d = self.delay(inst, compute.default_delay(node.op, w))
        z = node.results[0]
        self.emit(f"    {name} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for port, pos in sorted(chans.items()):
            o = node.operands[pos]
            self.emit(f"        .{port}_req({self.req(o)}), "
                      f".{port}_ack({self.ack(o)}), "
                      f".{port}_data({self.data(o)}),")
        self.emit(f"        .z_req({self.oreq(z)}), .z_ack({self.oack(z)}), "
                  f".z_data({self.odata_out(z)}));")

    @staticmethod
    def _predicate(node):
        for item in node.arg_items:
            if isinstance(item, parse.OperandSegment):
                for sub in item.items:
                    if isinstance(sub, parse.LiteralArg) and sub.text in compute.CMPI:
                        return sub.text
        raise EmitError(f"cmpi at line {node.src_line} carries no recognised "
                        f"predicate; known ones are {sorted(compute.CMPI)}")

    # -- BDC_OP_FUSION: fused regions --------------------------------------

    def lower_fused(self, region, index):
        """One handshake op AS the anchor of a fused region.

        Every other member of `region` was put in self.fusion.skip by
        compute_fusion() and emit_func's driver loop never calls lower() on
        them -- the whole region becomes this one instantiation.  Mirrors
        _compute() above except for reading the wiring off `region` instead
        of a single node's operands.
        """
        nodes = self.func.nodes
        anchor = nodes[region.anchor]
        try:
            self.table.lookup(anchor)
        except Unmapped as ex:
            raise EmitError(f"line {anchor.src_line}: {ex}") from None
        inst = instname(anchor, index)
        chain = " + ".join(nodes[i].op for i in region.node_ids)
        self.emit(f"    // {chain}  fused by BDC_OP_FUSION "
                  f"(anchor line {anchor.src_line})")
        name, default = self._emit_fused_module(region, inst)
        d = self.delay(inst, default)
        if region.outputs is not None:
            self._lower_fused_multi(region, inst, name, d)
            return
        z = anchor.results[0]
        if inst in SPEC_INC:
            ds = self.delay(inst + "_short", SPEC_INC[inst][1])
            self.emit(f"    {name} #(.DELAY({d}), .DELAY_SHORT({ds})) {inst} (")
        else:
            self.emit(f"    {name} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for k, ssa in enumerate(region.ext_inputs):
            p = f"e{k}"
            self.emit(f"        .{p}_req({self.req(ssa)}), "
                      f".{p}_ack({self.ack(ssa)}), .{p}_data({self.data(ssa)}),")
        self.emit(f"        .z_req({self.oreq(z)}), .z_ack({self.oack(z)}), "
                  f".z_data({self.odata_out(z)}));")
        self.emit()

    def _lower_fused_multi(self, region, inst, name, d):
        """BDC_RING_FUSE: a region with several results (Region.outputs).  The cell has one output channel `<inst>_z*`
        whose data is every result side by side (the first output in the low bits); a bd_fork `<inst>_fo` splits its
        request into one channel per result, each taking its slice of the data -- the same split _op_fork makes for
        a fork, BDC_FORK_OUT_LINK included, so a result that rule F (or the flow's storage search) links gets its link.
        Not `<inst>_f`: that suffix is a control_merge's result fork to research/tools/eventgraph (whatif.py,
        search.py), which would name a stage on a result BDC_MERGE_RES_LINK=<inst>, a knob nothing here reads."""
        outs = region.outputs
        widths = [max(self.width(v), 1) for v, _ in outs]
        zr, za, zd = f"{inst}_zreq", f"{inst}_zack", f"{inst}_zdata"
        self.emit(f"    wire {zr}, {za};")
        self.emit(f"    wire [{sum(widths) - 1}:0] {zd};")
        if inst in SPEC_INC:
            raise EmitError(f"BDC_SPEC_INC={inst}: not on a multi-result region (BDC_RING_FUSE)")
        self.emit(f"    {name} #(.DELAY({d})) {inst} (")
        self.emit(f"        .rst(rst),")
        for k, ssa in enumerate(region.ext_inputs):
            p = f"e{k}"
            self.emit(f"        .{p}_req({self.req(ssa)}), "
                      f".{p}_ack({self.ack(ssa)}), .{p}_data({self.data(ssa)}),")
        self.emit(f"        .z_req({zr}), .z_ack({za}), .z_data({zd}));")
        vals = [v for v, _ in outs]
        fl = {v for v in vals if vname(v) in FORK_OUT_LINK or (RING_FUSE_LINK and v not in self.linked)}
        rq = {v: (f"{vname(v)}_freq" if v in fl else self.oreq(v)) for v in vals}
        ak = {v: (f"{vname(v)}_fack" if v in fl else self.oack(v)) for v in vals}
        for v in vals:
            if v in fl:
                self.emit(f"    wire {rq[v]}, {ak[v]};")
        reqs = ", ".join(rq[v] for v in reversed(vals))
        acks = ", ".join(ak[v] for v in reversed(vals))
        self.emit(f"    bd_fork #(.N({len(vals)})) {inst}_fo (")
        self.emit(f"        .rst(rst), .req({zr}), .ack({za}),")
        self.emit(f"        .req_out({{{reqs}}}), .ack_in({{{acks}}}));")
        lo = 0
        for v, w in zip(vals, widths):
            sl = f"{zd}[{lo + w - 1}:{lo}]"
            lo += w
            if v in fl:
                li = f"ulink_{vname(v)}_folink"
                dl = self.delay(li, STAGE_PAD)
                a = self.delay(f"{li}_uack", ACK_PAD)
                rf = ", .RFAST(1)" if FORK_OUT_FASTFALL else ""
                self.emit(f"    bd_link #(.W({w}), .DELAY({dl}), .DACK({a}){rf}) {li} (")
                self.emit(f"        .rst(rst),")
                self.emit(f"        .req_in({rq[v]}), .ack_in({ak[v]}), .data_in({sl}),")
                self.emit(f"        .req_out({self.oreq(v)}), .ack_out({self.oack(v)}), .data_out({self.odata_out(v)}));")
            elif not self.is_control(v):
                self.emit(f"    assign {self.odata(v)} = {sl};")
        self.emit()

    def _emit_fused_module(self, region, inst):
        """The fused region as a self-contained Verilog module: one
        keep_hierarchy boundary, one bd_join over region.ext_inputs, one
        matched delay, and the interior ops written as plain wire assigns so
        yosys can fold constants and share logic across the whole region.

        The module name is keyed on `inst`, the anchor's own instance name,
        which instname() already guarantees unique per function -- unlike
        compute.py's single-op cells, two fused regions are only the same
        netlist by coincidence (their folded constants may differ), so this
        deliberately does not try to share modules across instances the way
        compute.emit_unit's (op, width) naming does.
        """
        nodes = self.func.nodes
        name = f"bdc_fused_{inst}"

        default_total = 0
        body_lines = []
        node_wire = {}
        path_to = {}                      # trip fusion: the longest member path ending at each member (topological)
        for i in region.node_ids:
            n = nodes[i]
            w = self.width(n.operands[_FUSABLE_CHANS[n.op]["a"]])
            ow = self.width(n.results[0]) if n.op in CAST_OPS else None
            own = 0 if n.op in CAST_OPS else compute.default_delay(n.op, w)
            default_total += own
            path_to[i] = own + max([path_to[region.ref[(i, p)][1]] for p in _FUSABLE_CHANS[n.op]
                                    if region.ref[(i, p)][0] == "wire"] or [0])
            pred = self._predicate(n) if n.op == "cmpi" else None

            def ref_expr(port, _i=i, _w=w):
                kind, val = region.ref[(_i, port)]
                if kind == "const":
                    pw = 1 if port == "s" else _w
                    return f"{pw}'h{val & ((1 << pw) - 1):x}"
                if kind == "ext":
                    return f"e{val}_data"
                return node_wire[val]

            ports = {p: ref_expr(p) for p in _FUSABLE_CHANS[n.op]}
            extra, expr, out_w = _fused_node_expr(n.op, w, pred, ports, f"n{i}", out_width=ow)
            wname = f"w_n{i}"
            body_lines.extend(extra)
            if n.op == "cmpi":
                body_lines.append(f"    wire cmp_z_n{i} = {expr};")
                body_lines.append(f"    wire {wname};")
                body_lines.append(
                    f"    (* keep *) LUT1 #(.INIT(2'h2)) uz_n{i} "
                    f"(.I0(cmp_z_n{i}), .O({wname}));")
            else:
                body_lines.append(f"    wire [{out_w - 1}:0] {wname} = {expr};")
            node_wire[i] = wname

        if TRIP_FUSE and getattr(self.fusion, "trip", True):
            default_total = max(path_to.values())
        anchor = nodes[region.anchor]
        out_w = 1 if anchor.op == "cmpi" else self.width(anchor.results[0]) if anchor.op in CAST_OPS else self.width(
            anchor.operands[_FUSABLE_CHANS[anchor.op]["a"]])
        z_expr = node_wire[region.anchor]
        if region.outputs is not None:
            # BDC_RING_FUSE: every result side by side, the first in the low bits (_lower_fused_multi slices them)
            parts = [node_wire[i] for _, i in region.outputs]
            if RING_FUSE_NEGCTL:
                # the negative control: every result after the first carries the first one's value instead (its low
                # bits, or zero-extended), so a consumer of any later result reads the wrong data
                w0 = max(self.width(region.outputs[0][0]), 1)
                bad = [parts[0]]
                for v, _ in region.outputs[1:]:
                    wk = max(self.width(v), 1)
                    if wk == w0:
                        bad.append(parts[0])
                    elif wk < w0:
                        bad.append(f"{parts[0]}[{wk - 1}:0]")
                    else:
                        bad.append(f"{{{{{wk - w0}{{1'b0}}}}, {parts[0]}}}")
                parts = bad
            out_w = sum(max(self.width(v), 1) for v, _ in region.outputs)
            z_expr = "{" + ", ".join(reversed(parts)) + "}"

        ext_w = [self.width(ssa) for ssa in region.ext_inputs]
        decls = []
        for k, pw in enumerate(ext_w):
            pad = ' ' * max(0, 7 - len(str(pw - 1)))
            decls += [f"     input  wire             e{k}_req,",
                      f"     output wire             e{k}_ack,",
                      f"     input  wire [{pw - 1}:0]{pad}e{k}_data,"]
        req_cat = "{" + ", ".join(f"e{k}_req"
                                  for k in reversed(range(len(ext_w)))) + "}"
        ack_cat = "{" + ", ".join(f"e{k}_ack"
                                  for k in reversed(range(len(ext_w)))) + "}"

        chain = " -> ".join(nodes[i].op for i in region.node_ids)
        reqline = compute.request_delay("joined")
        extra_param = ""
        if inst in SPEC_INC:
            k, nshort = SPEC_INC[inst]
            if [nodes[i].op for i in region.node_ids] != ["addi"] or len(ext_w) != 1:
                raise EmitError(f"BDC_SPEC_INC={inst}: needs a single-op addi region with one external operand "
                                f"(got {chain}, {len(ext_w)} operands)")
            kk = k - 1
            extra_param = f", parameter DELAY_SHORT = {nshort}"
            reqline = (f"""wire z_long, z_short;
    bd_delay_gated #(.N(DELAY)) udly (.a(either), .gate(joined), .z(z_long));
    bd_delay_gated #(.N(DELAY_SHORT)) udly_s (.a(either), .gate(joined), .z(z_short));
    // speculative completion (BDC_SPEC_INC): long line only when x's low {k} bits are all ones (this carry runs
    // past bit {k}) or all zeros (the previous increment's carry is still discharging)
    wire spec_abort = (&e0_data[{kk}:0]) | ~(|e0_data[{kk}:0]);
    (* keep *) LUT3 #(.INIT(8'hE4)) uspec (.I0(spec_abort), .I1(z_short), .I2(z_long), .O(z_req));""")
        text = f"""
// Fused region: {chain}.  Generated by bdc/emit.py under BDC_OP_FUSION --
// do not edit.  One keep_hierarchy boundary, one bd_join, one matched delay
// for the whole region: see the BDC_OP_FUSION block comment above
// FUSABLE_OPS in bdc/emit.py for why this does not cost auditability.
`default_nettype none
(* keep_hierarchy *)
module {name} #(parameter DELAY = {default_total}{extra_param})
    (input  wire             rst,
{chr(10).join(decls)}
     output wire             z_req,
     input  wire             z_ack,
     output wire [{out_w - 1}:0]{' ' * max(0, 7 - len(str(out_w - 1)))}z_data);

    // Every external operand must have arrived before the region's logic
    // means anything.  A folded constant is not among these -- see
    // compute_fusion(): it is always available and never returns to zero,
    // so joining against it would be a rendezvous with something that
    // cannot be late.
    wire joined;
    bd_join #(.N({len(ext_w)})) ujoin (
        .rst(rst), .req_in({req_cat}), .ack_out({ack_cat}),
        .req(joined), .ack(z_ack));

    wire either;
    (* keep *) LUT1 #(.INIT(2'h2)) uor (.I0(joined), .O(either));
    {reqline}

    // The datapath.  yosys picks the implementation, across the WHOLE
    // region at once; the matched delay above is what makes whatever it
    // picks safe.
{chr(10).join(body_lines)}
    assign z_data = {z_expr};
endmodule
`default_nettype wire
"""
        self.units.setdefault(name, text)
        return name, default_total


def _bind_compute(op):
    chans = {"a": 0, "b": 1}
    if op == "select":
        chans = {"s": 0, "a": 1, "b": 2}

    def fn(self, node, inst, _chans=chans):
        self._compute(node, inst, _chans)
    return fn


for _op in ("addi", "subi", "muli", "cmpi", "andi", "ori", "xori",
            "shli", "shrsi", "shrui", "select") + tuple(sorted(compute.DIV)) + tuple(sorted(compute.MINMAX)):
    setattr(Emitter, f"_op_{_op}", _bind_compute(_op))


# ---------------------------------------------------------------------------
# Module assembly

def emit_func(func, table=None):
    """One handshake.func as (module_text, generated_units, delay_list)."""
    if func.is_declaration:
        raise EmitError(f"@{func.name} has no body")

    e = Emitter(func, table)

    seen = {}
    for ssa in e.ch:
        v = vname(ssa)
        if v in seen:
            raise EmitError(f"SSA names {seen[v]!r} and {ssa!r} both sanitise "
                            f"to {v!r}; the net name mapping is not injective")
        seen[v] = ssa

    for i, node in enumerate(func.nodes):
        if e.fusion is not None and i in e.fusion.skip:
            # Absorbed (source, constant) pair, or a fused region member
            # other than its anchor -- not individually lowered, but still
            # validated against bd-config.json exactly as lower() would.
            try:
                e.table.lookup(node)
            except Unmapped as ex:
                raise EmitError(f"line {node.src_line}: {ex}") from None
            continue
        if e.fusion is not None and i in e.fusion.anchor_region:
            e.lower_fused(e.fusion.anchor_region[i], i)
            continue
        e.lower(node, i)

    if e.linked:
        e.emit("    // Storage.  See link_sites() for the policy and for what")
        e.emit("    // went wrong without it.")
        e.emit_links()

    # Ports.  Arguments are driven from outside, results drive outward.
    ports = ["    input  wire             rst"]
    for arg in func.args:
        if arg.ssa_name in e.memrefs:
            # A memref is not a channel -- see _resolve_widths().  Its
            # mem_controller instances get no top-level port; the memory
            # lives entirely inside the kernel, behind bd_mem.
            continue
        b = portname(arg.name)
        ports.append(f"    input  wire             {b}_req")
        ports.append(f"    output wire             {b}_ack")
        if not arg.is_control:
            ports.append(f"    input  wire [{arg.width - 1}:0]     {b}_data")
    for res in func.results:
        b = portname(res.name)
        ports.append(f"    output wire             {b}_req")
        ports.append(f"    input  wire             {b}_ack")
        if not res.is_control:
            ports.append(f"    output wire [{res.width - 1}:0]     {b}_data")

    # ---- host memory ports (HOST_MEM; see its note at the top of this file) --
    # One set per memref argument, in signature order, after every channel, so
    # nothing a caller already connects by position moves.
    if HOST_MEM:
        taken = {portname(a.name) for a in func.args} | {portname(r.name) for r in func.results}
        for arg in func.args:
            if arg.ssa_name not in e.memrefs:
                continue
            aw, dw = e.memrefs[arg.ssa_name]
            b = host_base(func, arg.ssa_name)
            if b in taken:
                raise EmitError(f"--host-mem: the host port of memref {arg.name!r} would be named "
                                f"{b!r}, which is already a channel of @{func.name}")
            ports += [f"    input  wire             {b}_req",
                      f"    output wire             {b}_ack",
                      f"    input  wire [{aw - 1}:0]     {b}_addr",
                      f"    input  wire [{dw - 1}:0]     {b}_wdata",
                      f"    input  wire             {b}_we",
                      f"    output wire [{dw - 1}:0]     {b}_rdata"]
            if arg.ssa_name not in e.host_wired:
                # No mem_controller reads or writes this memref, so there is no
                # RAM behind its host port: complete every handshake at once and
                # read zero, which is what the kernel itself would see.
                e.emit(f"    // {arg.name}: no mem_controller uses this memref; its host port has no RAM.")
                e.emit(f"    assign {b}_ack = {b}_req;")
                e.emit(f"    assign {b}_rdata = {dw}'b0;")

    # ---- probe ports -------------------------------------------------------
    # BDC_PROBE=<chan>[,<chan>...] brings an INTERNAL channel out of the kernel
    # so it can be latched and read back over JTAG.
    #
    # This exists because a gate-level simulation of the routed netlist is a
    # MODEL, and on gcd the model and the die disagreed in a way neither could
    # settle alone: cells/gls said `cmpi sgt(diff, -1)` returns 0 for positive
    # diff, the board failed exactly the vectors that predicts, and the change
    # that provably removed the modelled cause left the board's verdict word
    # bit-for-bit unchanged.  One of the two is lying and only the silicon
    # knows which.  A probe port is how you ask it.
    #
    # The probe is a TAP, never a consumer: it reads <chan>_data and <chan>_req
    # and drives no ack, so it cannot complete a handshake, cannot steal a
    # token, and cannot change the schedule of the design it is measuring.  It
    # does add fanout, which moves placement -- so a probe build is a different
    # route and its verdict word is only comparable to another probe build.
    # A `_u` suffix asks for the PRODUCER side of a linked channel, in front of
    # its link, and that distinction is the whole reason two probes can be
    # compared at all.  Between a cell's data input and its own data output
    # there is no storage, so the two are the same iteration by construction and
    # a check across them needs no skew argument.  Across a LINK they are not:
    # the link holds a result while the input channel is free to accept the next
    # value, so `n135__2` and `n136` caught at one instant may be a trip apart.
    probes = []
    for name in [p for p in PROBE if p]:
        base, pre = (name[:-2], True) if name.endswith("_u") else (name, False)
        ssa = next((s for s in e.ch if vname(s) == base), None)
        if ssa is None:
            raise EmitError(
                f"--probe names {name!r}, which is not a channel in @{func.name}. "
                f"Channels are named as they are in the emitted Verilog "
                f"(`n136`, not `%136`); `grep 'wire n.*_req' <output>` lists them. "
                f"A trailing `_u` asks for the pre-link bundle and is only valid "
                f"on a channel that carries a link.")
        if pre and ssa not in e.linked:
            raise EmitError(
                f"--probe names {name!r}, but channel {base!r} carries no link, "
                f"so there is no pre-link bundle to tap -- probe {base!r}.")
        if e.fusion is not None and ssa in e.fusion.dead_values:
            raise EmitError(
                f"--probe names {name!r}, but BDC_OP_FUSION folded that "
                f"channel into a fused cell -- there is no net left to tap. "
                f"Probe an external input or the region's own output instead.")
        if ssa in e.mem_absorbed:
            raise EmitError(
                f"--probe names {name!r}, but that channel is a load/store's "
                f"address or data round trip with its own mem_controller, "
                f"absorbed entirely inside a bdc_load/bdc_store station -- "
                f"there is no net left to tap. Probe the load's dataResult "
                f"or the accessor's own operand instead.")
        w, ctl = e.ch[ssa]
        probes.append((name, w, ctl))

    for name, w, ctl in probes:
        ports.append(f"    output wire             probe_{name}_req")
        if not ctl:
            ports.append(f"    output wire [{w - 1}:0]     probe_{name}_data")

    # The bare name taps the CONSUMER side of any link on the channel -- the
    # same nets the real consumer sees, so what is measured is the value the
    # design acts on rather than one a link is still holding.  `<name>_u` taps
    # the producer side instead; see above for when that is the one you want.
    probe_taps = "\n".join(
        [f"    // Probe taps.  Read-only: no ack is driven from these."] +
        [line for name, w, ctl in probes
         for line in ([f"    assign probe_{name}_req = {name}_req;"] +
                      ([] if ctl else
                       [f"    assign probe_{name}_data = {name}_data;"]))]
    ) if probes else ""

    params = ", ".join(f"parameter DELAY_{i.upper()} = {d}"
                       for i, d in e.delays)
    param_clause = f" #({params})" if params else ""

    # Every channel is declared, function arguments included, and every driver
    # is an assign.  Declaring an argument's channel implicitly as
    # `wire v_req = b_req` was shorter and stopped working the moment an
    # argument could carry a link -- the link needs to drive a wire that
    # already exists.  Uniform is worth more than short here.
    decls = []
    for ssa, (w, ctl) in e.ch.items():
        if e.fusion is not None and ssa in e.fusion.dead_values:
            # Absorbed by BDC_OP_FUSION: an eliminated (source, constant)
            # pair, or a fused region member other than its anchor.  Nothing
            # drives or reads these nets any more, so they are not declared
            # at all rather than left as unused wires -- the "DECLARATIONS
            # FIRST" note below is about ordering what IS referenced, and a
            # declaration for a name nothing references invites exactly the
            # confusion that note is guarding against.
            continue
        if ssa in e.mem_absorbed:
            # A load's addressResult, a store's addressResult/dataResult, or
            # a mem_controller's own data-output result -- the station's
            # internal p_addr/p_rdata round trip.  See _resolve_mem_accessors:
            # no net exists for these, by design, so none is declared.
            continue
        decls.append(f"    wire {vname(ssa)}_req, {vname(ssa)}_ack;")
        if not ctl:
            decls.append(f"    wire [{w - 1}:0] {vname(ssa)}_data;")
        if ssa in e.linked:
            # A linked channel has a second bundle, in front of its link.
            u = f"{vname(ssa)}_u"
            decls.append(f"    wire {u}_req, {u}_ack;")
            if not ctl:
                decls.append(f"    wire [{w - 1}:0] {u}_data;")

    # A function argument's channel IS the port. Bridged onto the PRODUCER
    # side, because an argument's channel can carry a link like any other.
    bridge = []
    for arg in func.args:
        if not arg.ssa_name or arg.ssa_name in e.memrefs:
            continue
        b, v = portname(arg.name), e._u(arg.ssa_name)
        bridge.append(f"    assign {v}_req = {b}_req;")
        bridge.append(f"    assign {b}_ack = {v}_ack;")
        if not arg.is_control:
            bridge.append(f"    assign {v}_data = {b}_data;")

    body = "\n".join(
        [f"(* keep_hierarchy *)",
         f"module bdc_{func.name}{param_clause} (",
         ",\n".join(ports) + ");",
         "",
         "    // Every internal channel: req and ack always, data unless the",
         "    // channel is control -- a control channel has no data net at",
         "    // all, which is what makes the W=1-tied-low convention free.",
         "\n".join(decls),
         "",
         # DECLARATIONS FIRST, AND THAT ORDER IS LOAD-BEARING.
         #
         # These assigns used to come before the wires they drive.  Verilog
         # wires have no order, so yosys read it exactly as intended and every
         # synthesis gate passed -- flow.sh routed a design with real 32-bit
         # carry chains in it.  iverilog does not: an undeclared name in an
         # assign becomes an IMPLICIT ONE-BIT NET, so `n_arg0_data` was 1 bit
         # wide in simulation and every argument was truncated to its low bit.
         #
         # It was reported only as `warning: implicit definition of wire`,
         # buried in a wall of them, and it silently made the simulation
         # gate's answers meaningless while every other gate stayed green.
         # Do not move these back above `decls`.
         "    // Function arguments, as channels.",
         "\n".join(bridge),
         "",
         "\n".join(e.lines),
         probe_taps,
         "endmodule"])
    # MIRS (bdc/mirs_check.py; the audit's T259 check of the 2026-12-07 deadlock class): one fork reaching two inputs of
    # one merge with no storage on either path. A hit refuses the emission, as xblock_ring_check does; a walk too large to
    # decide is reported, not passed silently.
    dead = set(e.fusion.dead_values) if e.fusion is not None else set()
    hits, undecided = mirs_check.mirs_hits(func, e.mem_absorbed, dead, e.linked, e.depth, MERGE_OUT_LINK, MERGE_RES_LINK,
                                           FORK_OUT_LINK, instname, vname)
    for u in undecided:
        print(f"emit: MIRS: {func.name}: WARNING {u}", file=sys.stderr)
    if hits:
        raise EmitError(f"@{func.name}: MIRS: {hits[0]} ({len(hits)} such pair(s)): a merge input that cannot return to "
                        f"zero until the merge fires again (deadlock class of 2026-12-07; bdc/mirs_check.py)")
    return body, e.units, e.delays


def emit_top(func, delays, inst="uut"):
    """A two-pin top, in the shape of cells/verify/soak_top.v.

    Not a functioning kernel and not trying to be -- like soak_top.v it exists
    so that nothing folds, nothing merges, and every net is real enough for the
    router.  The gates downstream measure topology and arrival times.

    The two rules it exists to obey are bdc/compute.py's, learned the hard way
    and restated here because they bite a whole kernel exactly as they bit one
    unit: operands must come from real STATE, or every bit is a function of one
    pin and yosys folds the datapath away; and the environment must not close a
    COMBINATIONAL loop around the design, or tighten.py sees every matched
    delay as a state node and measures requests arriving at themselves.
    """
    name = f"bdc_{func.name}"
    # A memref argument is not a channel and gets no top-level port on
    # bdc_<func> (see emit_func's ports/bridge loops and _resolve_widths) --
    # so this top, which drives every argument from its own spine, must skip
    # it too or the instantiation below names a port that does not exist.
    real_args = [a for a in func.args if not a.raw.startswith("memref")]
    inputs = [portname(a.name) for a in real_args]
    outputs = [portname(r.name) for r in func.results]
    total = sum(a.width for a in real_args)
    # Every driven pin gets its OWN spine bit and they must not overlap.  The
    # first version let the result acknowledges land on top of the last
    # argument's data slice, which does not fail: it routes, and it silently
    # ties an acknowledge to a data bit of the design under test.
    req_base, data_base = 0, len(inputs)
    ack_base = data_base + total
    nb = max(32, ack_base + len(outputs))
    seed = int("5A3C" * (nb // 16 + 1), 16) & ((1 << (nb - 1)) - 1)

    defines = "\n".join(
        f"`ifndef BD_SZ_{inst.upper()}_{i.upper()}\n"
        f" `define BD_SZ_{inst.upper()}_{i.upper()} {d}\n"
        f"`endif" for i, d in delays)
    params = ",\n".join(f"        .DELAY_{i.upper()}(`BD_SZ_{inst.upper()}_{i.upper()})"
                        for i, d in delays)

    conns, obs, bit = [], [], 0
    for i, arg in enumerate(real_args):
        b = portname(arg.name)
        # Each request gets a DIFFERENT live signal: tying them together lets
        # yosys collapse the joins downstream into wires.
        conns.append(f"        .{b}_req(spine_q[{req_base + i}]),")
        if not arg.is_control:
            conns.append(f"        .{b}_data(spine_q[{data_base + bit + arg.width - 1}:"
                         f"{data_base + bit}]),")
            bit += arg.width
        conns.append(f"        .{b}_ack({b}_ack),")
        obs.append(f"{b}_ack")
    for i, res in enumerate(func.results):
        b = portname(res.name)
        # The consumer is a latch bit, never the design's own request: feeding
        # a request back would make every matched delay behind it a cycle, and
        # tighten.py treats a pin on a cycle as a state node.
        conns.append(f"        .{b}_req({b}_req), .{b}_ack(spine_q[{ack_base + i}]),")
        if not res.is_control:
            conns.append(f"        .{b}_data({b}_data),")
        obs.append(f"{b}_req")
        if not res.is_control:
            obs.append(f"^{b}_data")
    if HOST_MEM:
        # The host ports are idle here: this top never fills a memory.
        for a in func.args:
            m = re.fullmatch(r"memref<(\d+)x[iu](\d+)>", a.raw) if a.raw.startswith("memref") else None
            if m:
                b = host_base(func, a.ssa_name)
                aw = max(1, (int(m.group(1)) - 1).bit_length())
                conns.append(f"        .{b}_req(1'b0), .{b}_addr({aw}'b0), "
                             f".{b}_wdata({m.group(2)}'b0), .{b}_we(1'b0),")
    conns[-1] = conns[-1].rstrip(",")

    decls = []
    for a in real_args:
        decls.append(f"    wire {portname(a.name)}_ack;")
    for r in func.results:
        decls.append(f"    wire {portname(r.name)}_req;")
        if not r.is_control:
            decls.append(f"    wire [{r.width - 1}:0] {portname(r.name)}_data;")

    return f"""
// Matched-delay lengths.  PLACEHOLDERS, exactly as verify/soak_top.v's are,
// and deliberately generous: tighten.py tightens and never pads, so a delay
// that has to GROW after routing is a bundling violation rather than a sizing
// result.
//
// The `include is half the mechanism and leaving it out fails SILENTLY --
// flow.sh accepts BD_SIZES, says it is using measured lengths, copies the file
// in, passes -DBD_SIZES, and nothing includes it.  Every gate then passes on a
// design that ignored its own measurements.
//
// Each key is named after the INSTANCE PATH, because that is what
// verify/tighten.py calls it: macro('{inst}.umux0') -> BD_SZ_{inst.upper()}_UMUX0.
// A key named after the module would be proposed by resize.sh, written to
// sizes.vh, read by nothing, and the loop would report success having changed
// nothing.
`ifdef BD_SIZES
 `include "sizes.vh"
`endif
{defines}
// The spine's own ack-fall hold (bd_link.v DACK), sized by rule H like any
// other -- its data is constant, but the audit cannot know that.
`ifndef BD_SZ_UPIPE_UACK
 `define BD_SZ_UPIPE_UACK {ACK_PAD}
`endif
// ... and its stage-to-stage request pad (bd_link.v SDELAY), sized by rule I.
`ifndef BD_SZ_UPIPE_SDELAY
 `define BD_SZ_UPIPE_SDELAY {STAGE_PAD}
`endif

`default_nettype none
module {name}_top (input wire pin_in, output wire pin_out);

    wire rst = pin_in;

    // A free-running spine: the pipe acknowledges itself, so nothing settles
    // and its {nb} latch bits keep changing.  Its latches are keep'd LUT
    // feedback loops and so are opaque to constant folding, which is the only
    // reason the datapath below survives synthesis.
    wire        p_ack_in, p_req_out;
    wire [{nb - 1}:0] spine_q;
    wire        spine;
    bd_delay #(.N(3)) uspin (.a(p_ack_in), .z(spine));

    bd_pipe #(.W({nb}), .N(4), .SDELAY(`BD_SZ_UPIPE_SDELAY),
              .DACK(`BD_SZ_UPIPE_UACK)) upipe (
        .rst(rst),
        .req_in(~spine), .ack_in(p_ack_in),
        .data_in({{{nb - 1}'h{seed:x}, pin_in}}),
        .req_out(p_req_out), .ack_out(p_req_out), .data_out(spine_q));

{chr(10).join(decls)}

    {name} #(
{params}) {inst} (
        .rst(rst),
{chr(10).join(conns)});

    // EVERY output is observed, requests included.  An output nobody reads is
    // an output yosys deletes, and a deleted request takes its whole matched
    // delay with it -- after which tighten.py measures a cell with no delay in
    // it and calls that a violation.
    assign pin_out = p_req_out ^ {' ^ '.join(obs)};
endmodule
`default_nettype wire
"""


# BDC_LINK_RST=1 (opt-in, research/data/suite/hangs.md; unset, the output is byte-identical): every link's data latch is
# defined at reset.  bd_link's latch (bd_latch) has no reset, so it powers up at whatever value the die gives it and the
# gate starts it at X; a value read before the first token has passed is then undefined (the automatic ipow seed-4
# route's first call: an exit test read X from the e >> 1 latches and the X stayed in the C-elements).  The reset value
# is a polarity, not a new primitive (CLAUDE.md): bd_latch_rst with RESET_VALUE 0, in a link composed here from the
# same frozen cells and instance names as bd_link (bd_link_ctl ctl, bd_delay rdly / uack) so every matched delay and
# every rule's chain keeps its name.  Cost: one LUT per latch bit instead of one per two (bd_latch packs a pair).
LINK_RST = os.environ.get("BDC_LINK_RST", "0") == "1"
LINK_RST_UNITS = """
module bdc_link_rst #(parameter W = 8, parameter integer DELAY = 0, parameter integer DACK = 0,
                      parameter BROAD = 1, parameter integer LDN = 0, parameter RFAST = 0)
    (input  wire             rst,
     input  wire             req_in,
     output wire             ack_in,
     input  wire [W-1:0]     data_in,
     output wire             req_out,
     input  wire             ack_out,
     output wire [W-1:0]     data_out);
    wire c;
    bd_link_ctl ctl (.req_in(req_in), .c_next(ack_out), .rst(rst), .c(c));
    bd_latch_rst #(.W(W), .RESET_VALUE(64'd0)) lat (.d(data_in), .en(c), .rst(rst), .q(data_out));
    bd_delay #(.N(DELAY), .FASTFALL(RFAST)) rdly (.a(c), .z(req_out));
    bd_delay #(.N(DACK), .FASTRISE(1)) uack (.a(c), .z(ack_in));
endmodule

module bdc_pipe_rst #(parameter W = 8, parameter N = 2, parameter integer DELAY = 0,
                      parameter integer SDELAY = 1, parameter integer DACK = 0, parameter BROAD = 1)
    (input  wire             rst,
     input  wire             req_in,
     output wire             ack_in,
     input  wire [W-1:0]     data_in,
     output wire             req_out,
     input  wire             ack_out,
     output wire [W-1:0]     data_out);
    genvar i;
    generate
    if (N == 1) begin : one
        bdc_link_rst #(.W(W), .DELAY(DELAY), .DACK(DACK), .BROAD(BROAD)) u (
            .rst(rst), .req_in(req_in), .ack_in(ack_in), .data_in(data_in),
            .req_out(req_out), .ack_out(ack_out), .data_out(data_out));
    end else begin : many
        wire [N:0] r, a;
        wire [W*(N+1)-1:0] dat;
        assign r[0] = req_in;
        assign ack_in = a[0];
        assign a[N] = ack_out;
        assign req_out = r[N];
        assign dat[W-1:0] = data_in;
        assign data_out = dat[W*N +: W];
        for (i = 0; i < N; i = i + 1) begin : stage
            bdc_link_rst #(.W(W), .DELAY(i + 1 == N ? DELAY : SDELAY),
                           .DACK(DACK), .BROAD(i + 1 == N ? BROAD : 0)) u (
                .rst(rst),
                .req_in(r[i]), .ack_in(a[i]), .data_in(dat[W*i +: W]),
                .req_out(r[i+1]), .ack_out(a[i+1]),
                .data_out(dat[W*(i+1) +: W]));
        end
    end
    endgenerate
endmodule
"""


def _link_rst(text):
    """BDC_LINK_RST: every bd_link / bd_pipe instance becomes its reset-latch twin."""
    for m in re.finditer(r"\bbd_(?:link|pipe) #\(\.W\((\d+)\)", text):
        if int(m.group(1)) > 64:
            raise EmitError(f"BDC_LINK_RST: a {m.group(1)}-bit link (bd_latch_rst's RESET_VALUE holds 64 bits)")
    text = re.sub(r"\bbd_link #\(", "bdc_link_rst #(", text)
    return re.sub(r"\bbd_pipe #\(", "bdc_pipe_rst #(", text)


def generate(path, table=None, top=True):
    """One .mlir file -> one Verilog string containing everything it needs."""
    funcs = [f for f in parse.parse_module(open(path).read(), filename=path)
             if not f.is_declaration]
    if len(funcs) != 1:
        raise EmitError(f"{path}: expected exactly one defined handshake.func, "
                        f"found {len(funcs)}")
    func = funcs[0]
    body, units, delays = emit_func(func, table)
    parts = ["// Generated by bdc/emit.py from " + path,
             "// DO NOT EDIT -- regenerate instead.",
             "`default_nettype none"]
    if LINK_RST:
        units = {k: _link_rst(v) for k, v in units.items()}
        units["bdc_link_rst"] = LINK_RST_UNITS
        body = _link_rst(body)
    parts.extend(units[k] for k in sorted(units))
    parts.append(body)
    parts.append("`default_nettype wire")
    if top:
        parts.append(emit_top(func, delays))
    return "\n".join(parts), func, delays


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("mlir")
    ap.add_argument("-o", "--out", help="write here instead of stdout")
    ap.add_argument("--no-top", action="store_true",
                    help="emit the kernel module only, without the two-pin top")
    ap.add_argument("--probe", default="", metavar="CHAN[,CHAN...]",
                    help="bring these internal channels out as read-only "
                         "probe ports (names as they appear in the emitted "
                         "Verilog, e.g. n136_u); also settable as BDC_PROBE")
    ap.add_argument("--host-mem", action="store_true",
                    help="give every memory a host port: one more one-hot slot "
                         "on its bdc_memport, wired to <memref>_host_* kernel "
                         "ports (a no-op for a kernel without memref "
                         "arguments); also settable as BDC_HOST_MEM=1")
    args = ap.parse_args()

    if args.probe:
        PROBE[:] = [p for p in args.probe.split(",") if p]
    if args.host_mem:
        global HOST_MEM
        HOST_MEM = True

    text, func, delays = generate(args.mlir, top=not args.no_top)
    if args.out:
        with open(args.out, "w") as f:
            f.write(text)
        print(f"wrote {args.out}: module bdc_{func.name}, "
              f"{len(delays)} matched delay(s)")
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
