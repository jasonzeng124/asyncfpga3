# portlap REPORT (helper of the asyncfpga3 research agent) -- memory port handover design study
(Handoff file for a successor helper, as the brief requires; the findings are also in the helper's final message.)

## STATE
- 04:36 UTC 2026-12-22 (date -u): ALL DONE for this job; nothing running (no PIDs). Steps 1-4 of the brief done, plus a
  one-seed routed GLS A/B of the draft on test_memory_12 s1 (section 7).
- Worktree $WD/wt: detached private commit d437158ae8 (parent 1fe7e19355) = keep/portdone.patch (bdc/mem.py only);
  build/frontend/{test_memory_12,binary_search} copied from the fixtures (untracked). Build products of the knob arm in
  $WD/bq/test_memory_12_s1_pd1/ (its lane2 worktree at .../wt/pl_tm12_1: clean up with
  `rm -rf $WD/bq/test_memory_12_s1_pd1; git -C /tmp/bot/repo worktree prune` on ONE line, only when no longer needed).
  GLS of both arms: $WD/gls/tm12_s1_base/, $WD/gls/tm12_s1_pd1/ (how: keep/gls/README.txt).
- NEXT (successor or research agent): (1) seeds 2-4 of test_memory_12 (specs research/data/validation/specs/x2/
  test_memory_12_s{2,3,4}.spec; base from each shipped route, knob arm = the spec + BDC_MEM_PORTDONE=1, exactly as
  keep/specs/test_memory_12_s1_pd1.spec) -- one route is a sample; (2) test_memory_18 / test_memory_10 s1 the same way
  (the tree branch with 3 slots + host; estimates in section 3); (3) a sample of kernels the knob changes for
  regressions (every kernel with an arbitrated port: binary_search, fir, edn_fir, share_test_1, sumi3_mem, countnegative,
  ns_search, test_memory_10/12/18 -- the knob does not touch plain or two-port controllers); (4) the formal question
  (section 4) for the research agent to file; (5) the RAMB18 minimum pulse widths (DS187 / BRAM_L.sdf) vs the shorter
  ram_clk high phase (section 2). This helper filed nothing and committed nothing to the shared tree.

## 0. Verdict
- valslow's HYPOTHESIS (take the 4.5-6.6 ns handover off each serialized pair) does NOT survive the decomposition:
  of the 5.85 ns handover (test_memory_12 store0 -> store1, MEASURED hops) only the RAM's own return to zero
  (m_req fall -> k_ack fall: 2.2-2.5 ns; 3.35 ns on test_memory_18) is waiting. The other ~3.4-3.8 ns is bd_arbiter's
  four-phase protocol through a 2-level tree (claim falls down, root ack falls up, leaf q flips, next grant comes
  down): it stays (trust the arbiter; bd_arb.v's q-hold on A0 is the fix for the 8236 ps double acknowledge).
- Best candidate, generated logic only (bdc/mem.py; no frozen cell): C2 PORT DONE -- the station's THE PORT CLAIM
  pattern applied once more at the RAM: the RAM's request drops at the RAM's own answer, and the root arbiter's A0
  is the C-element C(R0, m_ack). The RAM's return to zero then runs under the acknowledge's round trip to the
  station. ESTIMATES: test_memory_12 -2.1 ns per handover, 2 on the call chain = -4.2 of 72.9 ns (-5.8 %);
  test_memory_18 -2.8 ns per trip (-4.5 %); test_memory_10 ~-2.8 per trip (~-4.9 %, by analogy); fill / gather /
  memsum / sumi3_mem / dot2 0 (critical cycle crosses only the port's rise); fir <= -1.8 of 59.85 ns (<= -3 %).
- MEASURED, one seed (section 7): draft BDC_MEM_PORTDONE=1 on test_memory_12 s1, routed GLS (untrimmed, same spec,
  npnr_a18 8eb763d9512916cd): kernel window 79.95 -> 76.30 ns per call (-4.6 %), store0 -> store1 handover 5.85 -> 4.11
  ns, the RAM's return to zero off the chain; annotate DONE with 0 SDF warnings in both arms; bench latmin 10 in both.
  RTL: tb_bdc_memseq TOKEN 24 edges / 24 accesses; its negative control (A0 falling on R0 alone) loses 12 of 24 edges.
- Two-phase port / early-grant arbiter: frozen cells + the closed arbiter decision; after C2 they buy nothing more on
  the RAM side.

## 1. One serialized pair, test_memory_12 (x2 s1 rung d1, call 1, store0 -> store1) -- MEASURED (GLS hops)
Source: $SHARED/helpers/valslow/gls/test_memory_12_s1_d1/rawhops_call1.txt (valslow's rawhops.py on routed GLS;
nextpnr per that dir's provenance.txt, not re-checked here). Port: 4 kernel slots, 2-level bd_arbiter tree (uarb1 =
slots 0/1, uarb2 = 2/3, uarb0 root) + host slot outside it (uhphase); 2 RAMB18 halves, bd_mem_ff (FASTFALL=2); uackj.
| # | event (net) | t ps | hop ps | part |
|---|---|---|---|---|
| a | ustore0.joined R | 1511 | | station join |
| b | s0_req R (udone O5) | 2012 | 501 | REQUEST RISE |
| c | uarb1.q R, t1_req R | 2534 / 3023 | 522 / 489 | ARBITER GRANT, leaf (q flips) |
| d | uarb0.q R, t0_req R | 3514 / 3726 | 491 / 212 | grant, root |
| e | m_req R (OR with host) | 4050 | 324 | |
| f | usetup 5 el. -> strobe R | 5872 | 1822 | DSETUP (rule B) |
| g | umem0.ram_clk R | 6287 | 415 | RAM CLOCK RISE |
| h | uco 8 el. -> ram_ack[0] R | 9541 | 3254 | DCO (rule C) |
| i | m_ack R, k_ack R (uhphase O5) | 9915 / 10327 | 374 / 412 | ack ctree, host phase |
| j | t1_ack R, s0_ack R | 11004 / 11308 | 677 / 304 | arbiter acks up (A1 = C(g, A0)) |
| k | done R (udone O6) | 11717 | 409 | DONE |
| l | s0_req F (udone O5) | 12014 | 297 | THE CLAIM'S FALL |
| m | t1_req F, t0_req F | 12542 / 13037 | 528 / 495 | claim falls down the tree |
| n | m_req F | 13361 | 324 | |
| o | umem1 strobe F, ram_clk F, ram_ack[1] F | 13772 / 14201 / 14710 | 411 / 429 / 509 | RAM return to zero |
| p | m_ack F, k_ack F | 15155 / 15567 | 445 / 412 | |
| q | t1_ack F (uarb0.ua1) | 16244 | 677 | ARBITER'S RELEASE (root A1) |
| r | uarb1.q F | 16559 | 315 | NEXT GRANT (leaf q, its A0 = t1_ack fell) |
| s | t1_req R, t0_req R, m_req R | 17048 / 17543 / 17867 | 489 / 495 / 324 | next grant down |
| t | DSETUP + ubuf -> ram_clk R | 20104 | 2237 | next capture edge |
Edge to edge 13.82 ns = edge -> claim fall 5.73 (DCO 3.25, ctree+host 0.79, acks up 0.98, done+claim 0.71)
+ handover 5.85 (claim down 1.35, RAM return n->p 2.21 (+0.32 OR fall), root release 0.68, leaf q 0.32, grant
down 1.31) + DSETUP+buffer 2.24.
Also MEASURED: store1 -> store2 (handover at the root; t0_req F 27138 -> k_ack F 29668 = 2.53 ns);
test_memory_18 load0 -> load2 (t0_req F 87257 -> k_ack F 90609 = 3.35 ns; edge to edge 15.48 ns; round trip
k_ack R -> t0_req F 3.20 ns). test_memory_10 load0 -> load1: calltrace_hops only (10-hop fall segment 4.70 ns,
96686 -> 101388); its per-hop split NOT measured (no rawhops_call1 for it).

## 2. Protocol vs waiting; what must stay ordered
PROTOCOL (stays): DSETUP, DCO (rules B/C); the station's claim (already drops one LUT after its ack); bd_arbiter's
four-phase per tree level (R0 follows the client; A1 = C(g, A0); q frozen while A0 high; the leaf's next grant needs
its A0 = the root's A1 to fall, i.e. the root's A0 to fall).
WAITING: (n)-(p), the RAM's return to zero. It starts only after the ack went up to the station and the claim came
back down (i -> n 3.45 ns), and the root's A0 waits for it. The arbiter needs A0 to be a legal four-phase ack of R0,
not the RAM's ack.
Must stay ordered (RAM, synchronous, rising edge only): setup DSETUP before each edge (mux selects on grants,
unchanged); address hold after the edge (BRAM_L.sdf HOLD ~0.36 ns; mux deselects at the claim's fall, unchanged);
one rising edge per access (ram_clk low/high >= RAMB18 minimum pulse widths -- NOT checked against DS187 /
BRAM_L.sdf here; the GLS RAM model does not check them; C2 high phase ~5 ns, low >= ~6 ns, ESTIMATE); DOADO moves
only after a rising edge: the load's CAPTURE latch (closes 2 arcs after done) must close before the next edge's
clock-to-out (next edge needs claim fall + tree release + next grant + DSETUP + Tco: ~6 ns after done with C2, ~8 ns
today; same argument as mem.py's CAPTURE comment); no stale acknowledge (bd_mem: pipelined return-to-zero overlap).
CANDIDATES
- C1 early grant (next grant while the previous claim falls): = the unheld arbiter (bd_arb.v 8236 ps trace). Frozen
  cell + closed decision. REJECTED.
- C2 PORT DONE (recommended; bdc/mem.py generated logic). At an arbitrated port's root, one LUT6_2 replaces the m_req
  OR and uhphase's k_ack output:
      O6 k_ack = ~rst & C(t0_req, m_ack)     rises when the RAM answered; falls when R0 AND m_ack are both low
      O5 m_req = h_req | (t0_req & ~k_ack)   the RAM's request drops at the RAM's own answer
  pins I0 t0_req, I1 m_ack, I2 k_ack, I3 rst, I4 h_req, I5 1 -> INIT 64'h00E8_00E8_FFFF_0A0A (O6 = bd_c2's 0x00E8;
  keep/lutinit.py, which reproduces udone's 64'h00C8_00C8_0C0C_0C0C by the same method). uhphase keeps hphase (O6)
  and gives h_ack = m_ack & hphase (O5). No host slot: I4 = 0.
  By construction: k_ack rises only on R0 & m_ack, and m_ack rises only after m_req rose (R0 & ~k_ack): a fresh
  access; k_ack falls only with m_ack low, so the next m_req can rise only after the RAM returned to zero (no lost
  edge, no stale ack); t0_req reaches O5 and O6 on one pin (udone's argument: no isochronic fork). The root's A0 is a
  legal four-phase ack of R0: the arbiter is untouched. The host obligation is today's (uhphase already relies on it
  including the host's return to zero: a kernel R0 rising into a live host m_ack keeps m_req high today too).
  Cost: 0 LUT levels on request rise and ack rise for ports with a host slot (every bench build); +1 LUT each way on
  host-less arbitrated ports. Not for plain / two-port (bd_mem2p) ports: the station round trip (0.7 ns) is shorter
  than the RAM's return, so it hides nothing and adds a LUT.
- The brief's "RAM clock's low phase overlapping the next address setup": with C2 the clock falls at the RAM's answer,
  so its low phase already spans the round trip, the handover and the next DSETUP; DSETUP itself starts at the grant
  (m_req is the grant's own LUT output; the address is valid only after the mux select) and cannot start earlier
  without shortening it. Nothing more to take there.
- Adoption argument (owner 2026-12-22 02:00, "right in principle"): C2 removes a wait the circuit should not pay -- the
  RAM's return to zero queued behind the station's round trip -- with no delay shortened and the arbiter untouched; it
  still needs the bar's checks (routed GLS, rules B / C / hold on the new route, the fork check, formal's answer).
- C3 two-phase port (pulse per request transition): new RAM cell (bd_mem's header rejects a one-shot) and, to gain
  beyond C2, a two-phase arbiter. Frozen + closed decision. REJECTED for now.
- C4 release the claim at the capture edge (overlap the next grant with DCO): CAPTURE's closing would race the next
  edge's DOADO change -- timing where today is structure. REJECTED.
- C5 (secondary, generated): tree shape by access frequency (hot slot at depth 1): ~1 ns per access of the promoted
  slot, paid by the others. Not estimated per kernel.

## 3. ESTIMATES per kernel (all ESTIMATES: MEASURED hop delays; C2's LUT assumed to cost what the LUT it replaces
cost, 0.41-0.54 ns; routes will move, scatter is hundreds of ps)
Rule: on a chain through a handover, C2 replaces t0_req F -> k_ack F (OR fall + RAM return + ctree + host phase) by
one LUT, provided the RAM's return (from k_ack R: m_req F + lines + ctree) ends before the claim's round trip
(k_ack R -> t0_req F); else the excess stays.
| kernel | where | today | C2 | effect |
|---|---|---|---|---|
| test_memory_12 | 2 handovers on the call chain; RAM return 2.1 < round trip 2.7 (hidden) | 2.53 each | ~0.41 | -4.2 of 72.9 ns kernel window (-5.8 %) |
| test_memory_18 | 1 handover per trip; 2.7 < 3.2 (hidden) | 3.35 | ~0.54 | -8.4 of 186.9 (-4.5 %) |
| test_memory_10 | 1 handover per trip, port shape as tm18 | fall segment 4.70 | - | ~-2.8 per trip of 57.5 (~-4.9 %), analogy |
| fill (mf_fill_2_6) | cycle crosses the port RISE only; now a two-port controller | - | n/a | 0 |
| gather (mf_gather_2_8), memsum (fold_memsum_1), sumi3_mem (su_sumi3_mem_2_5), dot2 (rp_dot2_2_7) | rise only | - | - | 0 |
| fir (fold_fir_1) | 1 handover on the cycle (k_req F -> k_ack F 3.4 ns); RAM return ~3.0 > round trip 1.8 (partly exposed) | 3.4 | ~1.6 | <= -1.8 of 59.85 (<= -3 %) if no other cycle binds |
Graphs are older flow versions (mem_hack nets on gather / memsum). Not estimated: countnegative (valslow: returns
hidden), ns_search / binary_search / edn_fir / share_test_1 (load,load ports; no graph or trace read).

## 4. Question for formal (draft, ONCALL/formal.md style)
Q (PORT DONE): on an arbitrated memory port (bdc/mem.py _emit_port_arb_tree / _emit_port_arb_host), replace
`m_req = R0 | h_req` and `k_ack = m_ack & ~hphase` by one LUT6_2: O6 `k_ack = ~rst & C(R0, m_ack)`, O5
`m_req = h_req | (R0 & ~k_ack)` (INIT 64'h00E8_00E8_FFFF_0A0A). With bd_arbiter (q held on A0), the stations' udone /
uhold, CAPTURE, bd_mem_ff's lines and the host obligation (h_req never live while R0 or m_ack is) unchanged, prove:
 (1) every RAM rising edge has exactly one granted slot's payload on m_addr / m_wdata / m_we, and each s_ack rises
     once per edge made for it (no ack without an edge; m_req never rises while m_ack is high);
 (2) the root's A0 is a four-phase ack of R0 (A0+ after R0+, A0- after R0-), so bd_arb.v's obligations hold;
 (3) the orders that are timing, with their margins: CAPTURE closes before the next edge's DOADO change; address hold
     after each edge; ram_clk high / low phases vs the RAMB18 minimum pulse widths;
 (4) O5 / O6 on one site are hazard-free under single-input changes in every reachable state, host access included.
Counterexample wanted if (1) fails with h_req and R0 racing inside the obligation's window.

## 5. Minimal experiment (steps 1-2 done in section 6; step 3 done for seed 1 in section 7; seeds 2-4 NOT run)
1. Patch (opt-in BDC_MEM_PORTDONE=1; unset = byte-identical emission): in _emit_port_arb_tree(host=True) and
   _emit_port_arb_host emit `uportdone` instead of the m_req OR, take k_ack from it, h_ack from uhphase's O5.
   Emission check: unset -> every fixture cmp-identical; set -> only arbitrated host-port modules differ.
2. Zero-delay (tb_bdc_memseq / tb_bdc_mem style, arbitrated host port): N accesses -> N RAM edges, no exclusivity
   FAIL, read-back = C. Negative control that must fail: O6 = R0 & (m_ack | k_ack) (falls on R0 alone: stale ack).
3. One routed GLS of test_memory_12 s1 (rung d1 sizes; TC=$SHARED/research_tc/npnr_a18, toolchain.sh passing) in a
   private committed worktree as research/data/ffmem/ffm_ab.sh does: knob unset / set, NEXTPNR_SEED pinned (check both
   arms used it), cells/gls ANNOTATE_DONE with no SDF warning, valslow's rawhops.py on call 1. Expect (ESTIMATE)
   store0 -> store1 edge to edge 13.8 -> ~11.7 ns, call 72.9 -> ~68.7 ns. One seed is a sample: 4 seeds before a claim.
4. Gates on the patched route: rules B / C (DSETUP / DCO unchanged), hold, and a T258-style fork check of uportdone.

## 6. RTL checks of the draft (zero wire delay unless stated; cells/sim primitive arcs) -- MEASURED, RTL only
Toolchain check passed before simulating (TC=$SHARED/research_tc/npnr_a18: nextpnr sha256 8eb763d9512916cd; keep/rtl/
toolchain.log). Patch: keep/portdone.patch (bdc/mem.py: knob BDC_MEM_PORTDONE = 1 | neg | unset; uportdone on every
arbitrated port: 2-slot, tree, host 2+1, tree+host).
- Emission, knob unset: byte-identical to HEAD on gen_mem_units' set (port, stations, portarb:10:32:2) and on
  bdc/emit.py --host-mem with the flow's BDC knobs for test_memory_12, test_memory_10, fir, binary_search (only the
  header line naming the fixture path differs). Knob set: only the port module changes (uportdone + uhphase O5 = h_ack,
  the m_req OR and the h_ack AND gone).
- cells/verify/mem_modes.sh (tb_bdc_memseq, 4 modes; the TOKEN mode uses bdc_memport_arb_10_32_2): unset 4 ok;
  BDC_MEM_PORTDONE=1 4 ok, TOKEN "PASS, 24 edges for 24 accesses"; =neg (A0 falls on R0 alone) TOKEN FAILS: "24
  accesses issued, 12 manufactured clock edges at the RAM" -- the stale-acknowledge failure, so the check can fail.
- research/tools/suite/rtl_bench.sh with the flow's knobs (bank/rtl.sh's FLOWENV), expected values from the C oracle
  (oracle_mem.sh: test_memory_12's array starts random, the C leaves 0,1,2,3 -- not degenerate):
  | kernel | arm | verdict |
  |---|---|---|
  | test_memory_12 (4-slot tree + host) | base / PORTDONE=1 / neg (FASTFALL=2) | PASS 3/3 / PASS 3/3 / PASS 3/3 |
  | test_memory_12 | PORTDONE=1 with plain bd_mem lines (FASTFALL=0: slow RAM return) | PASS 3/3 |
  | test_memory_12 | neg with FASTFALL=0 | **FAIL 0/3, MEMORY wrong in batches 0,1,2** |
  | test_memory_12 | base / PORTDONE=1 at RTL_ROUTE_PS=500 | PASS 3/3 / PASS 3/3 |
  | binary_search (2-slot arb + host) | base / PORTDONE=1 / PORTDONE=1 FASTFALL=0 / PORTDONE=1 500 ps | PASS 7/7 each |
  | binary_search | neg with FASTFALL=0 | PASS 7/7 (its accesses never hand over back to back: weak evidence for this port) |
  Reading: the stale-ack form is hidden whenever the RAM's return is faster than the round trip (FASTFALL=2), and fails
  once it is slower (FASTFALL=0); the C-element form passes both -- its order is structural, not a margin. RTL cycle
  counts (36 / 36 / 36 on test_memory_12) are not speed (RTL bench cycles are correctness + a crude predictor).
NOT shown: any routed number; GLS; seeds; the RAMB18 pulse widths; formal.

## 7. Routed GLS A/B, test_memory_12 s1, one seed -- MEASURED (GLS), untrimmed routes
Both arms: the shipped spec research/data/validation/specs/x2/test_memory_12_s1.spec (SEED=1, its start sizes, the
flow's ENV, INPLACE sizer) through research/tools/suite/board_rebuild.sh with TC=$SHARED/research_tc/npnr_a18 (toolchain.sh
passed in each build; nextpnr 8eb763d9512916cd in both build.log); knob arm = the same spec + BDC_MEM_PORTDONE=1
(keep/specs/test_memory_12_s1_pd1.spec) built from the private commit d437158ae8. The seed is the spec's for both; I
did not find it echoed in either log (not separately verified). Base = valslow's rebuild (sdf 36c65f86, the shipped
route; its trimmed fasm == untrimmed fasm). Knob arm: sdf 3432e17f (a new route, as a new netlist must give), sizer
clean at round 4 (rules as the flow: DCO / DSETUP sized by rule C / B on the new route, e.g. umem0.uco 15 -> 14 "bound by
C, 30 ps left"; base also 4 rounds), ffmux-clean. GLS: valslow's meas_dump.sh recipe (fid model, meas band, prjxray SDF,
netlist from the bitstream), same VEC, same cells/gls tree for both.
| | base (36c65f86) | PORTDONE=1 (3432e17f) | delta |
|---|---|---|---|
| annotate | DONE, 0 SDF warn/err | DONE, 0 SDF warn/err | |
| BENCHRES | latmin 10 latmax 10, completed 2/2 per batch | latmin 10 latmax 10, completed 2/2 | bench aclk count unchanged |
| kernel window call 0 / calls 1-5 | 79.21 / 79.95 ns | 75.17 / 76.30 ns | -4.03 / -3.65 ns (-5.1 % / -4.6 %) |
| port time on the call's chain (calltrace call 0) | rise 49.3, fall 13.5 ns | rise 48.5, fall 5.2 ns | fall -8.3 ns |
| store0 -> store1 handover (claim fall -> next m_req rise) | 5.85 ns | 4.11 ns | -1.74 ns |
Knob arm's handover chain (rawhops call 1): s0_req F 12630 -> t1_req F 13153 -> root g1 F 13955 -> root A1 (t1_ack) F
14859 -> leaf q F 15249 -> t1_req R 15736 -> t0_req R 16238 -> m_req R (uportdone O5) 16738: the RAM's return to zero is
OFF the chain (k_ack fell before the root's grant did); what is left is the arbiter tree's protocol, as section 2 said.
The second handover (store1 -> store2) is no longer port-bound: store2's own request (ustore2.udone 26481) now arrives
after the port is free. Ack rise through uportdone O6: 579 ps (base uhphase O5: 412 ps) -- same depth, other route.
The estimate was -4.2 ns per call (from d1-rung hops); measured -3.65 ns at one seed. The bench's latmin stays 10 aclk
(76.3 + 36 ns of bench cost still rounds to 120 ns), so the farm's edge number would not move at this seed.
NOT shown: other seeds (routing scatter is hundreds of ps; the delta is ~3.7 ns, but one route is a sample); the trimmed
/ edge rungs; test_memory_10 / 18; any regression on other kernels; the RAMB18 pulse widths; formal; the board.
