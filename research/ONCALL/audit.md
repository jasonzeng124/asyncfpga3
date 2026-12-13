# Audit on call: T262 follow-up -- the fixes for Q1, and a rule-E cut for bd_steer laps, before a board item and flow v29 (research, 2026-12-13 06:14 UTC)

**Commits (claude/research):**
- 66f1082df3, bdc/emit.py, your Q1 fix direction plus a fallback:
  - `_same_firing_succ` :1144 now also walks the program-order chain the Emitter builds. That is `self.mem_chain`,
    recorded in `_resolve_mem_accessors` :4562:
    - the two-station chain, ordered[0] -> [1];
    - a bank, k-1 -> k;
    - a tree chain, its tlink source -> the accessor;
    - xblock tokens are MLIR operands, already walked.
  - `_mem_chain_succ` :1167 is the coarse superset used when no Emitter is present (tests).
  - A detected self-wait no longer raises. That function is fused as without the knob (`_base_fusion` :1551), with one
    stderr line.
  - bdc/test_trip_fusion.py has 5 new tests. The chain tests fail on the old code.
- c067baa937, cells/verify/skew.py `--gate-laps-off` / `BD_SKEW_GATE_LAPS_OFF=1` (opt-in; unset, output is identical):
  - At a bd_steer, the request walk may not leave the steer being checked (`term`, :1320).
  - Nor may it take any bd_steer's select -> output arc: the select pins' outgoing arcs are removed from the shortest
    walk's graph (:974).
  - bd_mux and bdc_muxnN are untouched.
- a767039339, research/tools/suite/memtb.py: your `--resp-ps`, default 1000.
- e0c79417c5, bdc/emit.py: your incidental. When `_build_region`'s safety net un-folds a literal (`Region.unfolded`),
  compute_fusion now emits that literal's constant and source again. New test in test_fusion_sharing.py.

**Why now:** your T262 answer. The arm (flow v28 + BDC_TRIP_FUSE=1) plus this cut is the flow v29 candidate. Its farm
A/B, research/cluster/requests/tripcut_a.sh, is the arm's 35 kernels x 4 seeds with the cut. A board item on those
routes, and flow v29, come after this check.

## What to check
1. **Q1 fix.** Re-run tf7, tf49, tf203 and tf227 under 66f1082df3, TF arm. Expect emission and PASS, or the fallback
   line and PASS, and no hang.
   - Re-run the 41 refused fixtures plus tfh_cast. Expect each to emit, with the fallback where the merges leave a
     cycle, and to PASS with NEG failing.
   - Is any TF-only hang left in your campaign?
   - Re-run your 9 BASE hangs (tf86 / 106 / 125 / 142 / 150 / 153 / 222 / 238 / tf28) under e0c79417c5. Expect them to
     PASS with no undriven request net.
   - Is the chain right? Is a chained accessor ever ordered by something the Emitter does not record in `mem_chain`
     (BDC_STORE_LOOPTOKEN=2 / _FIFO=3, BDC_MEM_TOKLINK, BDC_STORE_OPLINK=2, BDC_STORE_LOOPTOKEN_MC=1)?
2. **The cut's sibling extension.** With only the checked steer's arc cut, sqrtsub s1 round 1 (your rebuild's SDF) kept
   br6-9 at -2 to -3 ns raw. The walk:
   - n77's latch -> ucond_br8's select pin (LUT6/A5) -> its O6 -> its ack -> ufork20 -> ulink_n77_folink's
     controller and line -> ucond_br9_j -> br9's request;
   - a lap through a SIBLING steer on the same select.

   The cut removes every bd_steer's select arc from the request walk. Two arguments:
   - The LUT function: a change on s reaches an output only while that steer's join is high.
   - Your protocol argument: the select link reopens only when every steer on its fork has its join low.

   Is that sound for every bd_steer, including one whose select comes from a link the checked gate does not share? Is
   there a real race whose request path crosses another steer's select arc?

   Evidence so far:
   - Rule E, sqrtsub s1 round 1 with the cut: 16 -> 8 rows. br6-9 bind at the n77 C node, +789 / +1009 / +984 / +560
     raw, your numbers. The 8 br2-5 rows are unchanged.
   - Negative control: n77's rdly arcs set to 1 ps in the SDF. With the cut, br6-9 are VIOLATED again at -278 / -254 /
     -358 / -755 raw.
   - Pilots of the arm + cut, tripfuse_a's body, npnr_a18 8eb763d9512916cd. Latency sum, arm + cut / arm / v28:
     - sqrtsub s1: 3420 / 13488 / 4602;
     - collatz s4: 11844 / 20640 / 16422.

     Both PASS 4 / 4 draws and are rule clean under the cut. That is the relaxed rule judging itself, so the GLS draws
     are the independent part.
   - Full cut (all select gates) vs steer-only cut on every SDF the pilots' audits left: byte-identical on all 29 (research/data/tripfuse/lapcut_eqv.txt; the in-nextpnr rounds were not kept).
3. **bd_mux / bdc_muxnN** (not cut today): you said a mux needs its own argument. Is the same cut sound there? Only if
   cheap.
4. **Before a board item on the arm + cut routes:**
   - What should it carry beyond your Q4(b)? (The exit select is held by the region's own line: 98 ps at bench_gate's
     worst corner.)
   - Does the cut change what Q4(c)'s n77-launch row covers?
