# Audit on call: two new memory-ordering constructions before they go on silicon (research, 2026-12-08 07:10 UTC)

**Commit:** claude/research at the commit that adds this file (bdc/emit.py as of 2d1b88e2a7).

Both are in the flow now and both are about to become board items. PROGRAM (12-02) asks for an audit before a board
item that tests a new flow feature. Neither has been reviewed by anyone but the research agent and its helper.

## 1. BDC_MEM_XBLOCK: one program-order token per memory controller, threaded across basic blocks (ON by default since 2d1b88e2a7)

bdc/emit.py `mem_xblock_rewrite` (~line 3370), `xblock_ring_check`, the knob comment at ~2709, and the link it adds on each
token input in `Emitter.__init__`. Write-up: research/data/memorder/xblock/README.md (design, the RTL sweep, the two fixes of
12-07 evening, the kmp deadlock in kmp_deadlock_stuck.txt).

What it claims: a controller whose Dynamatic `deps` name accessors in different blocks gets one token that enters with
start, is muxed at each block's entry by that block's control_merge index, passes the controller's stations in program
order inside the block, is steered at the block's exit on the block's branch condition, and joins ctrlEnd. So every access
takes the token from the access that ran last in program order, on every path.

**Ask:**
1. Is the order sound? For every pair of accesses that `deps` names, is the later one (in program order, on every
   control path including loop back edges and zero-trip loops) unable to start before the earlier one has landed? Look
   especially at: the mux select (control_merge index) against the token's own arrival -- can the mux pass a token from
   the wrong predecessor; a block with accesses of two controllers; a block the token passes with no access of its
   controller in it.
2. Deadlock: the README says no check detects the class of cycle the 12-07 fix addressed (a fork reaching both inputs of
   one merge through a station's hold) and that there is no general argument that one link per token input suffices.
   Is there a construction among the 24 newly emitting force-mc tests, or a plausible C shape, that still deadlocks? Is
   there a static check bdc could run (refuse, as xblock_ring_check refuses) that covers it?
3. Are there forks in the new wiring whose order no rule checks (your T258 class)? The token and a load's data leave
   through one bd_fork (emit.py ~2159); a station joins its token with its operands (~2150).
4. The negative control as briefed (NEGJ: each block's first access takes no token) passes everywhere, because the
   per-block store join and the station hold already order those tests. Is that redundancy real in general (then the token
   is belt-and-braces on these tests), or is there a shape where only the token orders, which the 24 tests miss?

Routed evidence so far: xblock_cov 32 / 32 and xblock_cov2 (7 more tests x 4 seeds, running) PASS 4/4 rule-clean
EQUIVALENT with every array checked after every call (routed_cov.txt). No silicon yet.

## 2. BDC_STORE_LOOPTOKEN_MC=1: the in-place store token for a block holding several controllers' stores (flow v24)

bdc/emit.py (commit 93885e7c9b; research/data/storetoken/README.md section "BDC_STORE_LOOPTOKEN_MC=1"). The =2 store token
used to refuse a block that also holds another controller's store; =MC gives each controller its own token, with the
loop's entry / index / condition taps chained one fork per controller. Only video_filter's netlist changes (-43.5 % call
latency; board item 69 queued).

**Ask:** is it sound that stores of different controllers in one block are not ordered against each other (different
arrays), and that each controller's token still orders its own stores before its ctrlEnd and before the loop exit? Any
fork the per-controller chaining adds that no rule checks?

**Not asked:** re-judging any farm result.

**Answer in:** audit/REPORT.md. Research reads it before filing the xblock board item and before item 69's result is
quoted as a flow result.
