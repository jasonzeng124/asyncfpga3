# Gate-level formalization of asyncfpga3: feasibility

Owner's question: can this project's circuits be formalized at gate level and
proved correct (in Lean 4 or similar), and how feasible is that?
Program: `formal/PROGRAM.md`. Shard A writes this file from all three shards'
journals (`JOURNAL.md`, `JOURNAL-B.md`, `JOURNAL-C.md`) and `formal/notes/`.

**Status: a verdict for every track (1–15). Since 2026-10-31 everything serves THE goal; read the dated blocks below newest first.**

**2026-11-29 (lead, the only shard since the restart): research's store-token knobs proved at the token level, the RAM races priced against the RAM's own band, race bounds at the board's measured band, and the arbitrated port's grant race found unmeasured and now proved (A82).**
- Job 1, rewrites as passes (Lean, standard axioms, token level):
  - research's BDC_STORE_LOOPTOKEN, which takes store completions off the loop's control, `Rewrite/StoreToken.lean`
    (A70). memEnd, and with it out0, comes after every store completion of the call, for every graph the knob builds.
    `ptcheck.py` confirms on bdc's own graphs that 4 / 4 (=1) and 13 / 13 (=2) rewritten controllers have the
    pattern. The final array is unchanged with one store per controller. Two stores writing one address in different
    executions can reorder; the knob does not refuse that shape, and research was told.
  - =2 and BDC_MEM_TOKLINK (A71, `Rewrite/MemOrder.lean`). The only access the port can take out of program order is
    a later load before an earlier store. Without read-after-write across iterations, the loads and the array are
    the sequential ones.
  - End to end on bdc's graphs (A76, `tokcheck.py`): every store completion of a call lies in memEnd's causal past,
    for every condition outcome and every schedule. Covered: =1, =2 (nests included) and bdc's own per-block join
    on all 21 store fixtures. NOJOIN fails the check.
  - Fusion cap 8 (A72): proved equal to cap 4 on every importable kernel it changes.
  - the routed plain loop-test move, `PlainRoutePass` (on a new general lemma, `ClassMap`). brhash and nested were in
    research's flow v13 with per-kernel proofs only; the pass proves them and 8 more fixtures (A41).
  - the constant-bound move, `ConstPass` (with `Oblivious`). lfsrfind is proved (A45).
  - auto_rewrites.sh runs both.
  - Audit T190 confirmed A41. Its point that `check` alone does not keep the result (`out_kept`, per kernel) is
    answered, and `check` now refuses a vacuous `na`.
- Job 2, race search on board items:
  - item 47 (A40): no failure.
  - item 37 (A44): no failure at the measured band, but no structural proof for its loop steers.
  - items 44 / 45 and the newly landed v12 routes: screens in progress.
  - Coverage statement A42: RAM port captures were not searched; ramsafe.py now bounds their setup.
- Job 3, bands: the measured band (item 36 + the August route re-run, the 7.7 % movement) is Spec's own delay model
  on rewritten arcs (`Target/BandPin.lean`).
  - Rule I (a link stage latches its data before it closes) is in Lean on the ten board routes: 718 of 736 capture
    pairs at kappa 1/20, every corner (A65-A69). Thinnest 181 ps (item 47 v10); 10 pairs refused, 8 DSP48 stages
    not covered.
  - Farm parts v14_1b / v13_1a (A68) and v13_1b (A78): every route rebuilds SAME. if_convert s1 (v14) has a steer at
    0.047, broken by the adversary at 0.20.
  - The RAM's own band (A73 / A74 / A77, for research's planned RAM-band rule):
    - The thin RAM ports are setup races. In Lean, with the checks at y = 0.5 / 0.35, they keep 552-947 ps.
    - The clock-to-out race is bounded by a new tool and checked against simulation. That check refuted the
      no-feedback capture convention, and A61 is corrected.
    - Coverage: the store token's steer and mux selects are now in the race screen (A75).
    - The RAM's clock-to-out race in Lean (A79, `RamCo.co_safe`), and A73's setup races at the RAM band positions
      research would price (A77).
  - Research's store-token board candidate (A80): both routes SAME, with the board-item Lean set at kappa 1/20.
  - At that band, every steer and RAM setup race on the routes screened has a positive bound. The thinnest steer is
    item 46 unpadded's 0.097 (the adversary fails there at 0.15).
  - The arbitrated RAM port's grant race (A82). The payload mux selects on bd_arbiter's grants, which rise beside the
    request that clocks the RAM. ramsafe.py had called every such launch an empty race, under a premise the grants
    break. `lean_ramarb.py` now measures five launches per port, and `RamArb.arb_setup` proves them:
    - Lean: all 110 on item 44's routes (thinnest +430 ps) and all 60 on the v14 routes (thinnest +89 ps);
    - untrusted: 400 races on 46 routes, all positive, thinnest +41 ps. Two worst-mix simulations sit above their
      bounds (+897 / +661 ps against +248 / +41).
    - A46 / A50's claims about these ports are corrected in place. The first A82 (18:25) reported three negative
      races from a premise that started the requestor's hold too late; corrected the same hour.
  - Farm parts v13_2b (A83) and v13_2a_k (A84): 38 routes SAME, draws pass; thinnest RAM setup share_test_2 s2
    0.069; the adversary finds nothing at the measured band up to 0.20.
  - Link holds and captures are bounded only in part (holdsafe / capsafe, checked against simx).
  - No route is proved correct at the band: the capture list is not complete (THE goal's S2, parked).
  - notes/A-band.md has the whole picture.
- **Later the same night (2026-11-29 / 30, A85-A95):**
  - Job 1:
    - A92: the store token's step from bdc's graph to the ring premises is in Lean (`Rewrite/StoreGraph.lean`)
      for all 13 of =2's controllers, byte-identical with BDC_MEM_TOKLINK. Audit T220 confirmed it.
    - A71's no-RAW premise read from the 7 in-place kernels' C. This is a reading, not a proof.
    - A96: the store-token A/B (v14st2) as it lands: 20 routes, every one SAME. In Lean: 139 of 140 grant races (the
      other is A88's known a0), the token steer on all 20, 22 of 24 ring mux selects on 16 of them. The in-place token
      latch adds no race.
    - A97: the fusion-cap A/B (v14fc8): its first 10 routes SAME, nothing thin.at the measured band.
    - A98: research's 2-port / deeper-TOKLINK questions, answered before it builds them. A71's no-RAW premise covers
      every distance. The same-iteration read-to-write collision window is a new race to bound once its number is
      fixed. MemOrder needs a two-port restatement.
  - Job 2, board items:
    - 51 / 52 / 53 / 53b / 53c all passed on silicon (A80, A88, A89, A90, A95). Formal's bits were the board's on every
      route, with Lean sets at kappa 1/20.
    - Item 53c (18 routes) has every race class formal states in Lean: steers (each route's weakest by kappa_lo, and
      the audit GLS's thinnest in ps), RAM setup, clock-to-out, link holds, link captures. Mux selects are out:
      7 of the 8 that are weakest bound negative under the Lean premise (A95).
    - Item 54 failed on purpose at 3 elements. Corrected per audit T221: the races are ucond_br5 / br6, which Lean
      proves at 9 and 7. On them the bound is 211-378 ps pessimistic at kappa 0 (A94).
  - Job 3:
    - A87: the flow-v14 farm parts (139 routes) rebuild SAME. Every thin plain RAM port and every arbitrated port
      is in Lean (RamV14, RamArb).
    - A93: the steer screen takes an opened operand latch's data pin as settled at the launch. The Lean extraction
      takes only the pin's source as stable and counts the routing. bd_link.v's req-leads-data means the cells do not
      give the screen's premise. On the v14 routes, branchloop s2 / s3 fall below kappa 1/20 under the Lean premise
      (0.047 / 0.009). The adversary finds no contradiction of the screen's premise there.

**2026-11-22 late morning (lead): a new bdc knob proved per kernel on the day it became a candidate; two Lean results from C.**
- A37 (A): research's BDC_SHIFT_MASK, which masks variable shift amounts. formal's importer now applies the same mask
  when the build knob is set (`tools-A/rewrite/patches/shmask_patch.py`). varshift's v13 graph (memo md5 281e44fb)
  imported that way is proved against its C: `Rewrite/ShiftMask/AutoVarshiftSM.lean`, standard axioms. A wrong mask
  (15) is refused with a concrete counterexample. gcd is not covered (not proved even unmasked, A28).
- C (Lean, checked locally with core Lean; not yet in the root import):
  - `LiveCertsKeepDepth.lean`: 13 kernel-checked "no trap" certificates for quadrec under AUTO_SEARCH_KEEPDEPTH, in
    C's stage model.
  - `StageNetRingOpaque.lean`: a trap-free ring always keeps a boundary that holds a token.
- MARGINS: the audit's T182 simulation of the routed design confirms B36's latch-fed race on v11 test_flatten_array s2
  under an extreme corner split. The padded half passes the same split. Silicon is for board item 46.

**2026-11-20 morning (lead): checks hardened, the exit-test knob characterised, exit1 routes judged.**
- Audit T171 update: the auditor's control run (NEGCTL without BDC_AUTO) crashed `mr_verilog_check` with a TypeError.
  Both packed-cell checkers now give a per-kernel verdict and never a traceback; re-run on research 99146b03d (bdc with
  minui): 22 / 22 OK, NEGCTL 22 / 22 MISMATCH, as before.
- BDC_FE_EXITCOND by op counts (untrusted): 35 of 37 kernels only turn loop-exit compares into `!=`; gcd gains no `!=`
  test at all, and its one change is the nsw-based `slt -> ult` behind A28's divergence.
- Exit-test knob: 12 kernels now proved (nested, varshift, brhash, quadrec, lfsrfind, fold64, twoloops, nest3 added); every importable fixture but gcd. nested needed an automatically
  inferred, inductively checked reachability invariant (`i < a`), the step a general pass would need (notes/A-exitcond-pass.md).
- What the proved rewrites are worth (research's journal 18:24, flow v10 vs suite13t, one seed, paired). P (the
  period of the loop's critical cycle) went down: collatz eq2 -36 %, countloop -14 %, xorshift -7 %, twoloops -7 %
  (and now rule-CLEAN); horner moved +1.7 %, inside scatter. countloop with plain move + sibling fusion: -26 %
  (local). Research's numbers, not formal's.
- A33: the loop-test move now reaches brhash and nested by translation validation (an untrusted edit, proved per
  kernel against the C).
- Research's new BDC_SIBLING_FUSE (A30): proved for all six plain-move graphs by the fusion checker. 13 of the 14 changed
  default kernels formal can import are proved, by the fusion checker or against their C; gcd is left. The merged cells'
  Verilog is checked by simulation. Finding: a merged cell makes the loop test wait on inputs it does not read.
- Shards B / C on research's newest routes:
  - B21: a race research's rule calls clean, a steer whose condition comes through a link latch, deadlocks exit1
    varshift s1 inside the prjxray fast interval (kappa 0); the same race fails at 0.03-0.06 on three more routes.
  - C68: exit1 spmv s1 hangs in 11 / 32 draws, starting at the steer the rule flagged as short.
  - B20 / B23: trims move the steer races; the draws' "k elements of margin" overstates the distance to formal's
    first lost bound.
- Research's first trimmed routes (lfsrfind s1, countloop s2) checked from the bits (A29): only the intended LUT INITs
  changed, each new entry passes the side input, live lengths = record; negative control caught.
- Shard C: the exit-test fixtures stay live in the exhaustive model (C67: 59 LIVE, 9 sampled-live, 0 deadlock);
  10 exit1 memory routes rebuilt sdf-identical pass 32 / 32 draws (C60, 170 memory routes judged in all).

**2026-11-20 night (lead): the ring-fusion model checked against bdc's Verilog; ring fusion 19 / 26; the exit-test
knob checked (FOR-RESEARCH A27 updates, A28).**
- Audit T171 (OVERSTATED) fixed: `mr_verilog_check.py` passed research's own corrupted packed cell (NEGCTL). Now it
  parses nested concatenations and checks which region member is packed at each window; NEGCTL is caught on 22 / 22.
  New `mr_expr_check.py` simulates every packed cell's emitted Verilog (iverilog) against the model expression:
  22 / 22 kernels OK, NEGCTL 22 / 22 MISMATCH (untrusted: finite vectors).
- Ring fusion proved per kernel by local steps on 20 / 26 importable kernels (sqrtsub: planner; nest3: new checked
  `unabsorb` step); iterative_division and iterative_sqrt under a stated input-width assumption. No importable kernel is refused.
- Research's BDC_FE_EXITCOND (LLVM's exit-test rewrite, opt-in) is proved to compute the C on xorshift, countloop,
  isprime and horner (BDC_AUTO=1, Lean). gcd's graph changes on inputs where the C overflows: (2147483647, -1) hangs by
  default and returns -1 with the knob. LLVM's proof uses C's no-overflow rule, so this is a counterexample to graph
  equality, not to the C. bdc cannot emit dot2, gather or memsum with the knob on (minui).
- Shards B / C overnight: suite12 (flow v8) 22 non-array kernels SAME + 16 / 16 draws, kappa_lo 0.062-0.431 on 19 (B19);
  139 memory routes with host writes, no draw failure; research's additive RAM guard fits the draws better than the
  multiplicative one (C65); share_test_1 s1 kernel-side ADDR setup 165 ps (C66).

**2026-11-19 morning (lead): every rewrite research's automatic path used is now a proved pass, and bdc's operator
fusion is checked in Lean (FOR-RESEARCH A23-A25).**
- Eight families of local graph rewrites are proved for ANY handshake graph (Absorb = fusion of a comp into its only reader,
  ForkJoin, ForkSplit, ForkComm, Cong, Dedupe, Wire, ConstData), and any script of them that a Bool checker accepts is
  sound (`Rewrite/Steps/ScriptSound.runScript_sound`). Token level, standard axioms.
- pre_eq2 (collatz / collatz64, ~30 % of the automatic collatz per audit T163) is proved from the graphs alone; with
  plain pre_dec (A23) all three of research's hash-listed rewrites have a pass that matches structure and keeps its
  output only on a Lean proof (`tools-A/rewrite/{eq2_pass.py, plain_pass.py, auto_rewrites.sh}`).
- `fuse_check.py`: on all 26 kernels dfimport can read, the default fused graph = the unfused graph, a fusion cap of 8,
  and BDC_AUTO=1 (constant data folding) are proved equal (no refusal). Ready for research's fusion pass (ringfuse).
- Shard B: formal's simx agrees with research's headline on 33 routes (B14), reproduces the divider failure (B12) and
  the N-way mux select runts (B13).
  **Afternoon:** B15-B17 give the project's first PROVED kappa_lo, for one race per build (the output capture; Lean, stated
  premises): items 38-41 at 0.108-0.281; test_divui with research's divsize fix sits at the edge (no proof on seed 1).
  C60: simx runs memory kernels from their bits (RAMB18E1). C61: liveness on research HEAD, none deadlocks.
  A26: research's BDC_RING_FUSE=2 proved per kernel against the C on 6 kernels. **Evening (A27):** ring fusion (flow
  v8's BDC_AUTO default) proved per kernel from the graphs alone, 18 of 26 importable kernels incl. gcd (two new general Lean
  steps: two-input ForkComm, join extension); 4 refused (>2-input cells, nest3, sqrtsub). B18 / B19: every ringfuse1 route
  and the first suite12 (flow v8) routes pass formal's simx, output-capture kappa_lo 0.02-0.35. C62: ring fusion keeps
  every fixture live (exhaustive model). C64: spmv s4 (PASS in research's table) has a host-write ADDR race on umem0,
  22 ps margin, guarded -890 ps -- next to if_loop_1 s1's failing -1108 (C63: research's RAM guard fixed that one). Shard C: liveness of research's token floor (C59), sobel's default-flow deadlock
  in progress; RAMB18 in simx next.

**2026-11-17 late (lead): one delay model (FOR-RESEARCH A18).** `build_net.py` RC_TREE=1 adds prjxray's Elmore tree
as research's calculator does. Per-sink delays now match research's SDF to ~1 ps, except FF control pins. With it the
band positions coincide: August collatz 0.216 (research 0.222), rings 0.286 (0.288). Formal's earlier 0.39 was missing
RC, not a different board. The default build is unchanged; the proofs use it.

**2026-11-17 evening (lead): how close the simulator is to the board, and which measurement decides (FOR-RESEARCH
A14 / A15; simulation, untrusted).**
- Five measured August bitstreams (collatz, collatz64, gcd, ipow with its DSP48E1, isprime) run in formal's simx with
  ONE band position, b = 0.39 of formal's [FAST_MIN, SLOW_MAX]. Their board timings come out within -2.0 % to +0.9 %.
  Fitted per kernel: 0.383-0.409. The audit (T145) finds the same in research's coordinates (x 0.22-0.23).
- Not placed by any August measurement:
  - LUT vs routing (every measurement has the same mix);
  - CARRY / F7 and the DSP band (0.00 ns effect on per-iteration time).
- The 128 August rings sit at 0.465 in formal's coordinates (research: 0.288 vs 0.222), +9 % per stage. In the model,
  a ring stage is the same as a kernel delay-chain stage.
- Deciding tests:
  - the August ring and kernel bitstreams back to back in one session (no build);
  - CARRY4 / F7 rings (BOARD-QUEUE item 36).
- Formal's prediction for the second ring route is committed before its board run (A15).

**2026-11-17 (lead): the band question on the August BOARD bitstreams (FOR-RESEARCH A13).** Formal decodes the
bitstreams that ran (collatz, collatz64, gcd), names their boundary from the routed JSONs, and reproduces the board's
per-iteration costs with ONE band position per delay model: b = 0.38-0.40 in formal's arcs (research's full stack:
0.22; its arcs are ~20 % slower, cause partly traced). The CARRY / F7 band does not affect any of these loop times
(0.00 ns over b_c 0.2-1.0), so the August data cannot fit it. Superseded: the rebuild-based numbers of 2026-11-16/17.

**2026-11-16 evening (lead): the board decides (owner). How close is the simulator to the board?** The decoded
August gcd design (rebuilt from the measuring commit) reproduces the board's 20 per-input latencies to 0.9 % RMS with
one band position b = 0.39 of prjxray's [FAST_MIN, SLOW_MAX] and a 36 ns harness offset (FOR-RESEARCH A11; simulation,
untrusted; a rebuild, not the measured bitstream). The timing shape is right within gcd. The SCALE is not pinned: rebuilt August collatz / collatz64 (tightened, as the measured
builds probably were) both give b ~ 0.75; gcd / xorshift rebuilds (untightened, longer chains) give 0.39 / -0.03.
Tentative: the board near 0.75 of the prjxray band, not proved without the measured bits. Asked for the measured
bitstream or a board run of one formal has.

**2026-11-16 (lead): margins for research's builds (first priority); every number is search, none is a lower bound.**
- **Margin tool (C, `formal/tools/margin/run.sh`; untrusted search, failures re-checked by two checkers):** runs
  unattended on gcd_ps and on research's bench builds (10-25 min per build on the farm). kappa_hi at g = 1 (smallest
  within-die scatter with a checked failing assignment, one route slow at a time): gcd_ps 0.40 (0.36 livelock, Lean);
  research's known-bad builds below their good neighbours (BAD xf2_1 0 vs item 23 > 0.45; nc64_7 0.05 vs pc64_7 0.39);
  board candidates item 27 xorshift > 0.45, item 25 collatz 0.42 (w 0 only), item 26 collatz64 0.26, **item 28 collatz
  0.42** (other seeds of its structure 0.27-0.41), shortened-select collatz 0.21-0.32. The binding race on every
  collatz-family build is one kind: a link's latch bits seeing that link's own enable late (`formal/target/MARGINS.md`).
- **Coverage (A, 2026-11-16):** C's candidates are routes into storage LUTs only; a select reaching a mux's data LUT
  late was invisible. `tools-A/target/selrun.sh` adds every combinational LUT feeding storage: on item 28 and on fcsel0
  no such race fails below 0.45; the umux select race exists but needs ~0.85. Still single-route, corner 0.
- **Races in picoseconds (A, `tools-A/target/race_ps.py`, after the owner's "a kappa is not a result"):** item 28
  and item 26 bind on the same internal race (ulink_n13's latch enable against the next data through umux1 from
  falseResult_5 stage 1): slack 1,343 / 1,209 ps at the fast-window mid (about 6x the 8.5 % ring error). The low
  kappas of the other collatz routes (fcsel3m s24/s7, fcsel0 s24, item 25 at w 0) are input-boundary races: a latch
  reading the operand bus still closing when the kernel drops its acknowledge, failing only against a sender that
  changes data within 0.6-1.2 ns, which the board's PS harness never does (FOR-RESEARCH A9).
- **The frozen statement has a vacuous case (C found, A proved, `Target/SpecWF.lean`):** with a request shared by
  several channels, a partial acknowledge makes Spec.Env unsatisfiable, so a hang there is not a counterexample.
  Weak-fairness repair `NetCorrectSeqRuntWF` keeps every refutation; adoption waits for the audit.
- **kappa_lo:** none, for any build. A proved lower bound needs every capture certified and the capture list proved
  complete; B's select certificates (SelectCapture/Hold/Tree) and the 185 RaceTablePS rows are single-race pieces.
- **Decoder (A):** a flop whose D-mux has no bit (nextpnr FASM gap; research's ffmux_scan.py) now decodes as
  storage with D undefined, with a warning; such a build should not go to the board.

**2026-11-15 (lead): the owner put research's timing rule first (PROGRAM.md, 0691ea88); the gcd theorem is second.**
- **A, rewrites (Lean, check.sh OK, standard axioms):** research's three loop-test rewrites preserve the function, at
  token level, from the MLIR: `Formal.Rewrite.XorshiftPredec.same_as_original` (xorshift `i + 1 < n` -> `i < n - 1`
  with the ring carrying `n - 1`), `Formal.Rewrite.Collatz.same` (collatz `n' == 1` -> `n == 2`, 32-bit),
  `Formal.Rewrite.Collatz64.same` (64-bit; C transcribed by hand since cfront is 32-bit only). Each: on every input
  on which the C returns r, the original and the rewritten graph (imported by C's dfimport with bdc's parser) both
  end with [r] on every complete run, under any schedule. The key fact `Eq2.collatz_eq2` (n' == 1 <=> n == 2) holds
  for every width w >= 3 and fails at w = 2. Not covered: inputs where the C diverges; gates and delays.
  FOR-RESEARCH A6. What it took: C's generic simulation `Auto.sim_call` was enough; the generated autoproof failed on
  exactly the rewrite obligations (xorshift: its correspondence pool has no `n - 1` and its invariants are copies
  only; collatz: its tactic timed out on n' == 1 <=> n == 2), which were then proved by hand in ~1 h each.
- **A, MARGINS.md (new, `formal/target/MARGINS.md`):** one row per build. gcd_ps_e6bb4aec: kappa* at g = 1 in
  (0.35, 0.36] with or without H_RUNT(20); upper end Lean (livelock at merge4's arbiter acknowledge), lower end
  search only.
- **A, gcd theorem (second priority; Lean, check.sh OK):** `Formal.Target.CertRun.netCorrectSeq_of_run`: THE
  statement follows from ONE certificate per behaviour, started during reset, delivering boundary count facts
  (interleavings, ordered enabled changes, out0's k-th rise after the k-th request, the gcd on out0, the last
  episode ends). No island, no reset bound, no per-pair quiet start: this removes the chaining obstacle of
  2026-11-10 (a fastest SeqEnv re-requests while the circuit still settles). Conditional; no instance.
- **C** leads the margin tool (`formal/tools/margin/run.sh`), **B** the select race in Lean (`Cells/ForceTree.lean`,
  in progress); see their journals.

**2026-11-10 (lead): THE statement now has ONE non-allowed hypothesis, the per-pair step (A, Lean, check.sh OK).**
`Formal.Target.PlanRPS.the_of_stepR_all`: for every g > 0, 0 ≤ κ < 1 and reset R ≥ ⌈(1+κ)g⌉·(15,600 + 87·3,881) + 1
ps, `StepHypR` ⇒ `NetCorrectSeq net boundary arbs p T R su Δo` (THE statement, every T, su, Δo). `StepHypR`: in every
behaviour meeting THE hypotheses, from the *read island* `IslR` at a rising pair request, one complete pair episode
(`Assembly.StepCore`: input acknowledges and out0 per four-phase, out0 once with gcd of the pair, back to a low
boundary) that ends in `IslR`. `IslR`: some set of logic nodes containing a.ack, b.ack, start.ack, out0.req (C's 414-node idle island
at reset end), each forced low by a pin set whose current reads see island/env sources that have stayed low since. Proved here: the
reset base (C's island argument with a bounded environment), the quiet clause (monotone read maps), Isl ⇒ IslR.
Why not the simpler island (`PlanPS`, also checked): a fastest sequential env re-requests 1-2 ps after out0.req falls,
so "island low for 3.9 ns" fails at episode ends; IslR holds there in simulation (untrusted, one run, 2 episodes).
**What it does not do (audit T56: CONFIRMED as a conditional reduction, OVERSTATED as first phrased):** it establishes
nothing at any parameter. StepHypR is false wherever THE statement is refuted (g = 1, κ ≥ 9/25; g ≥ 8/5) and open
below; it is the whole per-pair circuit argument (S4 + per-pair liveness); nothing of it is
proved on THE target yet. It fixes the exact theorem the S4 certificate (B, C) must deliver, in Spec's own terms.

**2026-11-10 (lead), also: the last step from a one-pair certificate to Spec (A, Lean, check.sh OK).**
`Formal.Target.CertN1.onN1_of_cert`: if, in every behaviour offering one pair satisfying `Q` (e.g. (12, 18)), a timed
certificate started at the request delivers `EpN1` (counts of every node an ideal of its order at every time; the
five boundary handshakes ordered, possibly transitively; each boundary change enabled at earlier counts; out0.req
rising once; the out0 bus = gcd while out0 is up; boundary and C's island low at the end), then THE statement holds
for every environment offering one such pair (`NetCorrectSeqOnN Q (· = some 1)`), any g > 0, κ < 1 with the reset
bound. `CertSpec` turns count facts into Spec's AckMoves/ReqMoves. This is the Spec end of C's one-pair route; the
other end (EpN1 from C's `timedA_follows`/`timedA_live` for THE target's certificate) is not done. Conditional.

**2026-11-10 (lead), B and C today (from their journals, to ~10:05 UTC):**
- **C (Lean, check.sh OK, generic):** the all-pairs control route is assembled. `AO/Unroll*`: for EVERY word of
  loop-iteration kinds, timed safety and liveness of the unrolled certificate (`timedA_follows_unrollC`,
  `timedA_live_unrollC`) follow from finitely many kind / consecutive-kind / sub-word checks, except the behaviour,
  the environment, the claim obligations on env nodes, hDE and the delay bound. `AO/TimedUp`: an upper-bound claim
  join rule (needed by the c = 0 data-layer residue) proved sound inside the timed theorems. All 20 datapath units of
  THE target have timed versions over THE statement's circuit (bundling premise: inputs held). Python: c = 1 data
  layer 0/264 failing at (12,18), c = 0 still 42 (one claim end). Nothing is about THE target's certificate yet.
- **B (Lean, check.sh OK):** `CornerSlice` (one integer net per corner slice covers every corner in it),
  `SliceReads`, and `SliceNetPS.target_reads_slice`: THE target's timed net `tnPS` (19,878 logic gates, dead and
  constant pins dropped) and, for every Spec behaviour, read times meeting TBehX's rd/mono/geq on it; `tnPS_lo1`.
  So the read side of the Spec-to-certificate bridge is done for THE target; quiet/env fields are not.
- With A's `CertN1` (Spec end) the one-pair route now has its two ends in Lean; the middle (a certificate for
  (12,18) on `tnPS`, checked) is the open piece.

**2026-11-10 (lead): from the other shards' 2026-11-09 journals (S4 pieces; no hypothesis of THE list discharged yet).**
- **Shard C, Lean (audit T50-T54 CONFIRMED):** `reset_quiet_PS` (THE target's 3,224-node reset island holds its
  values during reset); `uselect1_ps` + 18 more datapath units (`Net/Compute/PS/*`, 19 of 20): each unit's decoded
  gates compute its MLIR op when settled (zero-delay equations), side conditions kept; `uselect1_timed`: operands held
  on [T0, T1] give the output from T0 + ⌈(1+κ)g⌉·8,815 ps (only this unit is timed); generic `AO/Window(T)`,
  `SpecSettleSym`, the relative Up clause. Not done: uori4, the other timed units, bundling (operand hold) and the
  every-(g, κ) reset corollary (OOM, parked in Wip).
- **Shard B, Lean (generic, no instance):** `UnionUp`, `CovUp`/`CovUpMain` (claims timed by upper bounds from their
  anchor; `timedA_follows_cu`), Boolean checkers `UnionUpDec`, `CovUpDec`, `CovUpGC`, `AOCertDec`.
- **Python (untrusted), B and C:** the data layer of a one-pair certificate passes for (12,18), (17,5), (8,12),
  (1071,462) at both corners in B's builder (0 failing guards); C's merged builder: (12,18) c=1 0/264, c=0 42 (one
  loop class left). Four Lean hypotheses the Python does not discharge (hInit with A = none, constant-pin covers, dead
  pins, union/segment claim emitters). The first instance theorem ("every admissible delay at g = 1, κ = 0 computes
  gcd(12,18)") needs these emitted as Lean data.

**2026-11-09 (lead): the g = 1 margin is below 0.40, and the races B's rows certify are not the ones that bind.**
- **Shard B, Lean, audit T47 CONFIRMED:** `Formal.Cells.CexX16.not_netCorrectSeqRunt20`: THE headline statement
  (H_RUNT(20), sequential env) is false at g = 1, κ = 10/25 = 0.40, reset 400 ns, every T ≥ 132, su, Δo ≤ 3 ns, on the
  full-width pair (0x49e9c618, 0x35bf992e): with the pin-0 route of merge4's arbiter acknowledge C-element
  (SLICE_X16Y21.A6 = `ucontrol_merge4.uarb1.ua2`, reading the fork) at the top of its window and every other arc at
  the bottom, the circuit deadlocks quietly. The failure is pair-dependent: on (1071, 462) the same adversary is
  correct at 0.43, which is why the 2026-11-07 sweeps (that pair only) missed it. By `SeqRunt` monotonicity it also
  refutes the plain statement (w = 0) there.
- **Correction (B, JOURNAL-B 2026-11-08 19:3x) to the 2026-11-06/07 blocks below:** B's race rows (κ ≤ 0.415) certify
  one race per storage node (its feedback loop against its acknowledge path). They are NOT a lower end of the frontier:
  the κ = 0.40 failure is a different race (a storage node's non-feedback input arriving late relative to the rest of
  the handshake), which no row models. So "the frontier is in [0.415, 0.44)" was wrong; what is known is only
  that the g = 1 margin is below 0.40 (Lean) and, in simulation, that this adversary is correct at 0.35 and never
  answers (a livelock, no quiet end) at 0.36-0.39 on that pair.
- **New (A, Lean, standard axioms): refuted at κ = 9/25 = 0.36 by a LIVELOCK.** `Formal.Target.Frontier36`:
  THE statement (any w ≤ 20, and the plain w = 0 one) is false for every g ≥ 1, κ ≥ 9/25, T ≥ 140, Δo ≤ 3 ns, every
  reset R ≥ 400 ns. Same adversary as B's at 0.40; at 0.36 the run never goes quiet: from 491 ns, 140 nodes oscillate
  with period 79 ps for ever and out0 never answers. A run that never stops is infinite, so this needed a new checker:
  `SpecPeriodic` (generic: if every node of a gate is periodic from t0 and the gate relation holds on one window
  [start, V+Q) with a seam and a floor condition on the read maps, it holds at every time; the read maps are
  extended periodically and a narrow pulse is shifted back a period) and `CexRuntQ` (the per-gate finite check on
  the run unrolled 21 periods; `xQ_shift` stretches a periodic run to any reset). Data: 150 generated modules
  (`tools-A/target/gen_runtq.py`); six gate chunks with heavy oscillating LUTs needed finer kernel slices (one
  single gate needs ~5 GB). **Reading:** on this race the g = 1 margin is in (0.35, 0.36] (the upper end Lean, the
  lower end simulation of one adversary and one pair only). Verified checkers can now refute liveness, not only
  safety.

**2026-11-09 (lead), also: H_DECODE now covers the slice OUTPUT hops.** `FormalWit.NM.Data.hop_wired` (Lean, standard
axioms; generic `Formal/Target/NodeMergeHop.lean`, data from `tools-A/target/gen_nm.py`): for every hop `h` and gate
`g` of THE target's netlist with `h` reading `g`'s output, a slice-logic node, `g` is named `S.<gs>` for a slice site `S`
of prjxray's tilegrid, and `h` drives the node whose canonical wire is output pin `p` of `S`'s own tile and rank
(tile_type_*.json), with `gs -> p` one of the 7-series slice's output paths (O6 to `<L>` or `<L>MUX`, O5/F7/F8/XOR/CY to
`<L>MUX`, CO3 to `COUT`; a trusted table). 9,573 hops, 9,380 driver gates. Together with 2026-11-08's pips, LUT
inputs and MUXF/CARRY selects, every routing connection of the logic is now checked against prjxray in Lean;
left: the converse (two netlist nodes that are one fabric node) and the slice-internal model itself (H_PRIM).

**2026-11-08 (lead): H_DECODE now covers the netlist's WIRING, not only its feature list.** Until today the Lean
round trip re-encoded each pip gate as its FASM feature from the gate's NAME and never looked at the nodes the gate
reads and drives, so a decoder that wired a pip or a LUT pin to the wrong node would have passed every Lean check
(only a Python comparison with nextpnr's routed netlist covered connectivity). New, Lean, standard axioms
(`check.sh --wit`; data generated by `tools-A/target/gen_nm.py` from prjxray-db's tilegrid.json, tileconn.json and
tile_type_*.json for the xc7z010):
- `FormalWit.NM.Data.pips_ok` / `pips_linked` (generic: `Formal/Target/NodeMerge.lean`): every one of the 157,229
  pip gates (70,028 configured, 87,201 implicit) is named `[~]T.D.S` by a tile and two wires of prjxray's tables, and
  the nodes it reads and drives are, through tileconn, the electrical nodes of `T.S` and `T.D`; so wherever the
  netlist feeds one pip from another, the chip's fabric connects them.
- `luts_ok` / `lut_pins_driven` (`NodeMergeLut.lean`): every one of the 16,488 LUT gates reads, on input j, the node
  of its slice's site-pin wire `<L><j+1>` (prjxray site pins): the pin order A1..A6 that Spec's `addr` and the INIT
  indexing assume is the chip's, now in Lean.
- `xs_ok` (`NodeMergePin.lean`): every MUXF7/F8 gate reads its select from site pin AX/CX/BX, and every CARRY4 output
  gate its carry-in through tileconn from CIN, or from the netlist's constant-0 node (`k_const19697`).
Trusted: prjxray's tables as transcribed (part of H_DECODE). Not covered: site hops and site-internal nets (the
slice's own wiring, H_PRIM/decoder model), and the converse (two netlist nodes that are one fabric node; Python:
385 nodes are read but undriven: FF, BUFG/BUFHCE and floating site-pin outputs, free by design, and routing
nodes (GND tie-offs, bounces, FF-driven LOGIC_OUTS) that reach no logic gate through copy gates).
Also since the 2026-11-07 block (shard B, Lean, audit T38 CONFIRMED): latch hold windows for 670 of 4,185 latches as
every-behaviour theorems (data premise at the pin; binding latch SLICE_X32Y90.C κ ≤ 0.440, lowest row 0.376), and
181/185 race rows; premises (the network argument) still open. No positive result for n ≥ 1 pairs yet (S4/S6).

**2026-11-07 (lead): THE statement is refuted on THE target, with and without the runt filter, at the board's
reset, along both axes of the owner's frontier; one race binds it.** Lean, standard axioms, check.sh OK:
- **Refutations** (`Formal/Target/FrontierRuntR.lean`, all for every reset length R ≥ 400 ns, any su, Δo ≤ 3 ns):
  - `not_seqRunt_le20_above44_R`: false for every runt width w ≤ 20 (the owner's headline H_RUNT(20) included),
    every g ≥ 1 and every κ ≥ 11/25, T ≥ 123;
  - `not_seqRunt_le20_aboveG16_R`: false for every w ≤ 20, every guard g ≥ 8/5 and every κ ≥ 0, T ≥ 137;
  - `not_seqRunt40_above60_R`: false for every w ≤ 40, g ≥ 1, κ ≥ 15/25, T ≥ 88;
  - `not_seq_above44_R` / `not_seq_aboveG16_R`: the plain frozen statement likewise.
  Witness runs: shard C's (one C-element's feedback race, JOURNAL-C 07:31-07:40) and A's (the same race with 40 ps of
  slack for the w = 40 filter). Checked by A's runt witness check (`CexRunt72/CexRuntP/CexRuntG/CexRuntD .RBase`:
  per LUT pin, reads jump over chains of narrow pulses inside the delay window), extended to any reset length by a
  generic stutter lemma (`SpecStutter`), and made monotone by `FrontierRunt` (down-set in (g, κ), up-set in w).
  Shard C proved the κ = 11/25 and g = 8/5 points (every reset ≥ 400 ns) independently, with its own witness check
  and stretch lemma (`Formal/Net/CexR44`, `CexRg16`, `Net/Stretch`), so each has two independent Lean proofs; audit
  T37 confirms the runs and the Lean refutations a third time.
- **The binding race, safe side.** Shard B proved the same race safe in every behaviour at g = 1, κ ≤ 0.41, every
  corner (`RaceCertPS.race_margin`, `target_b_switch_041`; one race row of 185, local premises open). In simulation
  the adversary is correct at κ = 0.42 and 0.43. **So at g = 1 the margin of THE statement is below 0.44, and the race
  that sets it is safe to 0.41;** on the guard axis below 1.6 (B's sufficient bound 1.56).
- **What the runt filter buys:** nothing up to 20 ps; at 40 ps the failure point moves from κ = 0.44 to at most 0.60.
  The circuit's problem is a race (an acknowledge returning before the C-element's own feedback loop), not runts.
- **Not proved: any positive result for n ≥ 1 pairs.** Whether the statement holds anywhere (for example at
  κ ≤ 0.41) needs the network argument (C's S4/S6, A's `Plan`), which is not done.

**2026-11-06 (lead): where THE theorem stands on THE target `gcd_ps_e6bb4aec.bit`** (details and the shrinking
hypothesis list: `formal/target/STATUS.md`). Lean-checked, standard axioms:
- **Decoded netlist = the bits** (H_DECODE reduced to prjxray's tables plus the parts listed in STATUS): Lean round
  trip of every pip and LUT INIT bit (`FormalWit/RTPS`), extended 2026-11-06 to the output-mux and carry selects
  (`FormalWit/RTPSSel` `roundtrip_sel`, leftovers 14,322 -> 9,017, every select included; none of the rest is read by the Spec),
  `DecodedPS.net_wf`, `BoundaryPS.boundary_ok`; independent check against nextpnr: 43,986/43,986 pins (Python); every gate is a modelled primitive
  (B's `PrimsPS.prim_cover`: no FF, latch, DSP or RAM in the circuit).
- **Zero pairs, every g > 0 and κ < 1** (C's `correct_n0_all`, with a Lean witness): after reset the circuit is idle
  and stays idle. **One pair, one run**: a Lean-checked gate-level run of the decoded bitstream meets every hypothesis
  of `NetCorrectSeq` and computes gcd(12, 18) (C's `w1_hyps_and_correct`): the statement is not vacuous.
- **Races**: 185 storage nodes' acknowledgement races are safe for every corner and admissible delay up to
  g²(1+κ)/(1-κ) ≤ 2.433 (g ≤ 1.56 at κ = 0, κ ≤ 0.415 at g = 1; B's `RaceFrontierPS`, rows from simulation).
- **The statement's shape** (A, 2026-11-06): the margin is a down-set in (g, κ) and in T, and up-closed in su, Δo
  (`SpecMono.seq_weaken`); `Assembly.netCorrectSeq_of_plan` restates THE statement, for every netlist wired like the
  targets (one request node, end request = start request), as a per-pair `Plan` (base, quiet, step): the all-time
  bookkeeping of Correct is proved once; the circuit argument itself is not made smaller. H_RUNT(w) is now
  on LUT pins only, as the owner worded it (`SpecRunt`, audit T9).
- **COUNTEREXAMPLE, Lean-checked (shard C, audit T28):** NetCorrectSeq on THE target is FALSE at g = 1, κ = 0.84 (w = 0)
  for every T ≥ 36 (`CexPS.not_netCorrectSeq`): one input-ack C-element slowed to the top of its window and everything
  else fast loses a handshake through ~6 ps runts. Refuted at κ = 0.72 too (CexPS72, T ≥ 62); with `FrontierPS` both carry to every g ≥ 1. The
  headline κ must be below 0.72; [0.415, 0.72) is where the g = 1
  frontier lies if B's race bound becomes a theorem.
- **Not proved: NetCorrectSeq for n ≥ 1.** What is left is exactly `Plan` on `DecodedPS`: an invariant and the
  per-pair step (S4: cell-level composition over the collapsed view; S6: liveness). Verdict: feasible, with the
  remaining effort in one place (the step); a counterexample is known only at κ ≥ 0.84 (above); the gcd_hw ua1 runt at κ ≈ 0.155 does not
  carry over (on gcd_ps the binding race is at κ ≈ 0.42, B).

**2026-11-01 (lead, kept as history; mostly about the PREVIOUS target gcd_hw_03e82630 — the 2026-11-06 block above supersedes it for THE target): THE goal (owner, 2026-10-31) replaces the phase plan.** One theorem: the gcd_hw bitstream
`formal/target/gcd_hw_03e82630.bit` (BOARD-QUEUE #1, rebuilt and tied to its FASM byte for byte except the header
date) computes gcd on the board. Where it stands, plainly:
- **THE target switched (owner decision 1) to `formal/target/gcd_ps_e6bb4aec.bit`** (BQ#4, 2026-11-01 19:3x UTC): the same
  kernel with full 32-bit operands from the PS. Rebuilt bit-identical up to the date, read back (338,510 features),
  decoded (Python round trip 0 invented; boundary at the kernel's ports with 32+32 distinct operand nodes, so the
  owner's "every pair below 2^31" is now representable); 8/8 full-width vectors correct in simulation at three
  corners. The Lean netlist compiles, `DecodedPS.net_wf` is proved, and the decoder round trip checks in Lean
  (`FormalWit/RTPS` `roundtrip`, `o5_gates`: pips and LUT INITs re-encode exactly to the read-back); nothing about
  its behaviour yet. Results below that
  name gcd_hw_03e82630 are about the previous target.
- **The statement** compiles (`formal/lean/Formal/Target/Spec.lean`, part I: netlist, H_PRIM/H_DELAY gate relation,
  H_ARB, H_ENV, the safety and liveness conclusion) and part I is frozen, with two journaled changes: H_ARB reads the
  arbiter's state-LUT inputs (audit row); `Adm` is the g-scaled corner window (owner decision 3, 2026-11-01; audit row
  requested). Owner decisions 2026-11-01 (PROGRAM.md): the target theorem is `NetCorrectSeq` (sequential env);
  H_RUNT(w) is a sixth allowed hypothesis (`SpecRunt.lean`, margin reported against w, w = 20 ps headline); a
  full-width gcd bitstream will replace the 16-vector target when research builds it.
- **The sequential statement `NetCorrectSeq` (the one left to prove) is not proved, and has a candidate counterexample
  at κ ≥ 0.16**: shard B (JOURNAL-B 09:47-10:35, audit T6 confirms) finds a runt on the ua1 feedback switch that the
  frozen H_PRIM lets circulate for ever; the decoded arcs hold at κ = 0.15 and fail at 0.16 (`Ua1Static`, Lean, on
  `Decoded.net`); with a runt filter the same run recovers. Simulation, not a Lean refutation. Below that κ, 16/16 rig
  vectors and 60/60 random sequential runs are correct in simulation; no proof route at 200k gates exists yet.
  Under H_RUNT(w) (owner decision 2), the same adversary in simulation: w = 20 ps holds to κ = 0.19 and fails at 0.20;
  w = 10 fails by 0.18, w = 40 holds at 0.20 and fails at 0.25 (one adversary, corner 0.5; `tools-A/target/out/hrunt_sweep.txt`).
- **The target does not match THE goal's wording**: its three input requests are one net and its operand buses come
  from a 16-entry table (a: 18 distinct nets, b: 20, constant-tied high bits), so it cannot be offered every pair below
  2^31 or independent pipelined pairs (`formal/target/BOUNDARY.md`, `formal/FOR-RESEARCH.md` 1). The statement is
  written for the pairs the wiring can represent.
- **Decoder**: an untrusted decoder (`formal/tools-A/target/`, on shard C's fasm2lean3) gives the target's netlist at
  pip level from the read-back FASM: 200,097 nodes, 199,736 gates (167,588 pips, 17,850 LUT outputs, 1,200 F7/F8,
  472 CARRY4 outputs), prjxray arcs per pin. Checks (untrusted scripts): Python round trip 0 invented features;
  every LUT/MUXF/CARRY4 input pin's driver equals nextpnr's routed netlist (46685 pins, an independent code base; 3
  don't-care A6 pins differ); no undriven node in the kernel's cone. Lean round trip (pips and LUT6 INIT bits, `FormalWit/RT/All.lean` `roundtrip`): the features re-encoded from the Lean
  gates plus a listed leftover set are exactly the read-back FASM's 355,126 features, each once (the wire-to-node
  merge and the leftovers' meaning are not checked); `o5_gates`: every LUT5 output is the low INIT half of its LUT6
  on the same first five pins. **No theorem that the target is correct exists**; the theorems
  about it are the refutation below and well-formedness/wiring facts (`formal/target/STATUS.md`).
- **COUNTEREXAMPLE, LEAN-CHECKED** (`FormalWit/V9V4/Refute.lean`, `refuted_range`, standard axioms; built by
  `check.sh --wit`; re-checked ~3x cheaper with per-node cuts as `FormalWit/V9V4c`): the pipelined `NetCorrect` is false for the decoded target at the strictest delay model.
  Simulation first found it: under the owner's pipelined environment the target
  gives results out of order or deadlocks: on the netlist decoded from the target's bits, every arc inside its
  prjxray band, rig vector 9 then 4 -> out0 [1, 4096]; vector 9 twice and 15 then 5 deadlock; (2^19,2^19),(3,5)
  reorders at the fast end, slow end and with ±20% scatter. Shard C proves the reordering at token level in Lean
  (PipeGcd). Input data must also be held until the acknowledge falls ("broad" four-phase). With a sequential env the
  decoded netlist computes all 16 rig vectors. So Spec.lean keeps `NetCorrect` (pipelined, refuted) and adds
  `NetCorrectSeq` (sequential), the statement left to prove. `formal/FOR-RESEARCH.md` 2 and C1.
- **Cross-checks by B and C (their journals, 2026-11-01)**: C's GLS of the target route (nextpnr SDF, gate passed)
  with a pipelined env loses results in every run and delivers vector 4's gcd before vector 9's, the same as A's
  decoded-netlist simulation; C's FASM import of the target's bits is claimed in Lean (every read-back instance
  computes its yosys cell under rho), and C's `SpecSettle` (interval settle/hold, sound for Spec's Behaves, no loops)
  is the first generic checker piece on the frozen Spec. B's `spec_double_ack`: the frozen H_ARB(T) does not rule
  out an arbiter acknowledging both clients, so a proof of the sequential statement must derive per-arbiter
  "q settled before A0" from the bands; B's `ArbClean`: separated arbitrations need no H_ARB.
- **Lean data**: the decoded netlist is generated as Lean (`Formal/Target/Net/`, 80 chunks, well-formedness by
  chunked `decide +kernel`); `Formal/Target/Witness.lean` (proved) checks a concrete behaviour against `GateOK`.
- **What carries over**: C's FASM import of other gcd_hw routes, `gcd_hw_graph_computes_gcd` (token level, one
  invocation), B's cell proofs, A's XAudit/E9 verdicts. Every arbiter hypothesis of A's best earlier verdict
  (`design_verdict9arbnet_env`: the 12 `ArbEnv` fields, QQuiet after S, `hbase`, ArbOrd; audit P18 1a corrects the
  earlier "one explicit list") is an assumption about the circuit's own behaviour, which THE goal forbids, and the
  research-GLS zero-violation counts offered as evidence for them are not instances of those premises (the GLS is
  not a band-respecting behaviour: audit P18 3a). They are leads for the proof, not parts of it.

## Short answer (provisional)

Yes for the logic and timing layers, with work: everything the probes have
tried so far at the cell level checks in Lean 4 with no `sorry`, no extra
axiom and no `native_decide`, in hours per probe rather than weeks. Gate-level
statements are cheap because a LUT is a finite object (`decide +kernel`
handles all 3^6 Kleene input vectors of one LUT6 in about 2.5 s). The hard and
expensive parts are not the proofs. They are (1) the **hypotheses about the
silicon** that every theorem needs (the Kleene behaviour of a LUT with a
mid-rail input, delay bands that are correlated across a die, the arbiter's
analog resolution), which no proof can discharge and which need GLS or board
experiments; and (2) **connecting** the proofs to the real routed design
(netlist import, delay numbers per arc), which is engineering.

## Status against the owner's three goals (2026-10-29 ~08:40 UTC; drafted by probe FeasDraft from all three journals and the audit, reviewed by the lead; A's rows updated 2026-10-31)

1. **A correct model of the chip.**
   - **Checked in Lean (A, this session):**
     - the LUT as an A6-rooted mux tree with per-pin transport (`Core/LutTree`, `Events2Pin`);
     - LUT6_2, MUXF7/F8, CARRY4 and the slice OUTMUX/site hops, with prjxray-db numbers generated
       per corner (`Core/Prims/{Xray,XrayData,Muxf,Carry,Lut62,Hops,GenCheck}`, PrimsComb, 1331
       decls). MUXF Kleene mux: a select change with equal data is glitch-free for any delays, and
       the select-rises-while-deselected-input-changes glitch is forced for every admissible delay
       pair. CARRY4: no single-pin hazard, and a two-pin (S0, DI0) hazard on CO0 whose order the
       prjxray bands allow at both corners;
     - pure, inertial, involution and SAF channels. New this session:
       - the full IDM trace semantics with chained cancellation (`Core/Delay/InvolutionTrace`, 321
         decls; the real exp/log instance is not checked);
       - the involution OR loop: a unique critical runt s*, unbounded resolution time near it, and
         s* > δ∞/2 strictly for symmetric channels (`Core/Delay/InvolutionLoop`, `crit_unique`; at
         orbit level, not yet every signal solution);
     - what a passing GLS run implies: `GLSPass`, fixed for autoImplicit=false, which answers audit
       `6863284` "GLSPass ... OK" REFUTED (not re-audited). For research's per-pin fid GLS:
       `GLSFid`, `GLSPass2`. One run fixes the final values past the STA horizon. The min and max
       runs bracket the band only for acyclic monotone nets with rising inputs;
     - the shared corner plus local scatter κ (`Corner`, `CornerDiff`, `CornerCode`, `CornerNat`).
       The value of κ is unmeasured;
     - flops and latches (`Core/Prims/Seq{Next,Flop,Latch,Xray,Gls,Sync}`, PrimsSeq, 845 decls):
       per-input setup/hold windows, X bounded by cqHi+res then definite (res = named
       H_FF_RESOLVE, no MTBF, a free parameter: so x_contained / sync_two_flop restate that
       assumption rather than derive it, audit `53d5cc9`), two-flop synchronizer; prjxray ships no fast-corner setup/hold
       (H_WINDOW_SLOW_ONLY). **2026-10-31:** the windows were SLICEL-only, and a SLICEM flop's D
       hold is 262 ps against SLICEL's 241 (unsafe side; audit `53d5cc9` P10b OVERSTATED). SLICEM
       numbers added (`SeqXray.regFFM/ff5M/latM`, site-selected `regFFAt`, `slicem_hold_longer`);
       the site type of a placed flop is the named H_FF_SITE.
     - DSP48E1 as ipow uses it (`Core/Prims/{Dsp,DspData,DspTimed}`, PrimsDSP, 700 decls): the combinational cascade = (a*b) mod 2^32 for all inputs; sound coarse X model; lumped settle bound (7267/3074 ps), tight to 1 ps only for a single generic stage, not for the composed 6-DSP cascade, and with zero cascade wire assumed (audit `8c97528` minor OVERSTATED);
     - xaudit sound in continuous time (`Core/XSimChan*`, `XAudit/Sound*`, XSound2, 1470 decls): transport channels, and inertial iff ρ ≤ (hi+1−lo)·q (the 'only if' is about the ChanCells cover property; an end-to-end wrong verdict is shown at one point only, audit `9e1499e`);
     - the arbiter loop at signal level (`Core/Delay/InvolutionLoop{Bridge,Signal,Rate}`, InvLoop2, 994 decls): for every solution q latches iff s > s*, loses iff s < s*, oscillates forever iff s = s*; laps to resolution between two logarithmic bounds under channel slope bounds;
   - **From shard B:**
     - `KleeneWin`: each binary edge gets its own X window, and every race gains c + a exactly. This
       drops the assumption H_X_UNIFORM;
     - `KleenePess`: a pessimistic bracket strict ≤ model ≤ H_KLEENE_LUT. Every safety and exclusion
       result transfers to it. Every result that needs a definite output (hold, restore, reset)
       needs pass(v) instead. This answers audit `abe7d25` KleeneBox: "H_KLEENE_LUT is the
       hazard-free extension (optimistic)".
   - **Open:**
     - RAMB18E1 is not modelled (bd_mem's BRAM is opaque in Gen; probe PrimsRam launched);
     - which channel the silicon LUT is (transport, inertial or involution) is a hypothesis, with no
       measured pulse-rejection figure;
     - per-edge windows have no data (prjxray has fast and slow corners only);
     - κ is unmeasured;
     - the research GLS's flop reads x on SR/CE as 0, and its resolver centre has no derivation
       (Fid3, [C]).

2. **A correct gcd.**
   - **2026-10-31 (from JOURNAL-B / JOURNAL-C, not re-checked by A):** B's driver-bound gate-level
     theorem `gcd_hw_safe_fin_netB` (tied cells' pins driven by the netlist-named cell where the netlist names a
     tied driver: only 63 of 175 links are bound on both sides at that commit, 223 of 729 tied pins are driven by
     pinless contract cells; audit 0780fd30 OVERSTATED, now corrected; later Bwit2/3/4 (per B's commit summaries, not re-checked by A) give joint witnesses with 124, 164 and 170 of
     175 links bound, adding gate models for bd_mux, the arbiters and the C-element trees) now has a
     joint witness (`gcd_hw_fin_netB_witness`, one run a=12, b=18, unit LUT delay, wire delays 1-3, out0
     latches 6); C's H_OTHER for the 192 non-link operators is still a hypothesis. B withdrew "FEnv1
     derived" and "first joint witness" for Bfin2/Bfin3 (audit P12b). C repaired TxWin (audit P12a row 18:
     the old form forced infinitely many offers, so, per C (audit P14 row 10), phys5_cls/_gen were vacuous on terminating runs) with a
     finite witness, and accepted "96 of 221 sampled channels checked against Formal.Gen, H_FN on
     H_ZD_BITS + H_WIDTH" (row 19). Claimed 8z5: H_NO_DEADLOCK'' narrowed to NoBlock (still open).
   - **Token level [L]:** bdc's gcd_hw graph returns `Nat.gcd a b` for a, b < 2^31 on every
     schedule, live and bounded without fairness (`Net/GcdHwLive.gcd_hw_graph_computes_gcd`,
     8i/8k).
   - **Circuit level, safety [L]: `Net/CapstoneWalk.gcd_hw_circuit_safe3`.** For a, b < 2^31, every
     out0 latch of the concrete 465-channel network is `Nat.gcd a b`, under three hypotheses:
     H_CELLS (the unit-time Ops gate models), H_BUNDLE (`Held`, on zero-delay traces) and
     H_START_ONCE. H_WALK is now a theorem (`gcd_hw_walk`, 8s).
     - Non-vacuity: `Net/CapstoneWitness3.gcd_hw_joint_witness3` (and `gcd_hw_witness3_consistent`,
       which applies `gcd_hw_circuit_safe3` to it): one run (a=12, b=18) that meets all three
       hypotheses and latches 6. The run is the 8t run of `CapstoneWitness.gcd_hw_joint_witness`
       (audit `299a16f` CONFIRMED: one input, one unit-delay schedule, sources offer once).
     - The audit `f4696cc` row on the capstone confirms it as SAFETY only. H_CELLS is not derived
       from the netlist, and the arbiter model assumes the grants never overlap.
   - **What is still open on the way to "the routed gcd_hw":**
     - **Cells → H_CELLS.**
       - B's own ledger (Bhyp2) found that no B cell hypothesis is a Lean hypothesis of any
         capstone theorem. B's rows enter only through unmechanised bridges.
       - Since then, B proved:
         - `LutFbBridge`/`LutFbBridge2`: C's LutFb/FbFirst premises follow from B's physical
           model plus a four-phase environment;
         - `Cells/LutFbBridge2Env.gcd_hw_safe_phys_links`: H_CELLS for the 175 links is replaced by
           B's physical link model. Its statement still takes H_CM_FORCED (read in the Lean), and
           each link's environment Env1 is assumed. The circle cell ← Env1 ← neighbours is not
           closed for the network;
         - `ContractBridge`: H_CTREE_ATOMIC, H_SEL_PIN (steer and mux) and ungated H_DELAY_LUMPED
           from B's models.
       - **H_ARB_EXCL as stated is not derivable from B's per-pin arbiter**
         (`ContractBridge.arb_excl_not_derivable`). It holds per arbitration only, inside B's
         QUIET/COMMIT window.
     - **Physical → zero-delay (C-8x).** B proved the cell half for one token
       (`ZeroDelayRefine`: a bd_link stage refines iff its six rows hold, `link_ref_iff`). Steer and
       mux are also covered. The network half and multi-token are open. C's 8x is running.
     - **Laps.**
       - H_START_ONCE is false over a rig run. First result only: `Net/CapstoneRig.gcd_rig_first`,
         and `Cells/RigSrc.gcd_rig_first_env` with the env cells.
       - B now has joint witnesses for the env form (`SelfAuditB6.rig_env_feeds`, degenerate in its
         delays; `RigSrcWitness.gcd_rig_first_env_joint`, lagging read maps, urdly 7). This answers audit `ae791b6, 824f130`
         UNVERIFIED (not re-audited).
       - Every result: `Cells/RigLaps.gcd_rig_every` holds under LapInv. It has no witness, and
         `lap_cut_fails` shows LapInv fails at a close when the p_end loop beats out0's return
         (H_PEND_FAST, expected on silicon).
     - **Liveness:** `Net/CapstoneLiveNdWalk.gcd_hw_live_final`. The first out0 token comes within
       (1168(8 Lrun+23)+1)(H+1) ticks, carrying gcd, under H_CELLS, H_BUNDLE, H_START_ONCE,
       H_BOUNDED_DELAY', H_START_ENV, H_ARB_UNCONTESTED_BOUNDED and the open H_NO_DEADLOCK'. Audit
       `fccbd1b` CONFIRMED it as conditional: there is no witness, because the 8t run violates
       H_BOUNDED_DELAY'. C's 8z2 is running.
     - **Reset:** `Cells/ResetCapstone.gcd_hw_safe_after_reset` connects B's GMW reset to C's safety
       from T0 = 23(D+W+1). H_MAP has no mechanised table, and B's self-audit 4 found MapOK too weak
       (it admits a non-wiring map). H_CELLS_AFTER is assumed.
     - **Routed timing:**
       - Per-obligation tcheck rows, matched to the Ops fields by hand (8w: 4500/4572 rows
         matched).
       - A's `Core/XAudit/Events8Beh.design_verdict8`: CLEAN at the slow and fast corners on the 4
         seeds, under SatPin, constant wires and reset, H_ARB (HARB7), SelOK, SelPart and HDsub. **2026-10-29: HDsub is discharged (`Events9.design_verdict9`), but H_ARB as encoded (HARB7) is FALSE on real uncontested bd_arbiter runs (`Core/XAudit/Events8Arb.unc_not_harb`: R0 can rise before the grant from ustate's own q read; the virtual grant is 2 steps late), and C's untimed `Unc 0` is not enough (`noFree_not_harb`). So the CLEAN verdict currently covers no real run. A corrected virtual core and the sufficiency proof are probe E8ArbFix.** **E8ArbFix (2026-10-29): with the corrected core (each reader of q gets its own pin band; R0 a merge of two shadow grants) the real cell is proved a behaviour of it at cell level under per-reader timing conditions B1/B2/C and a settle bound H (`Events9Arb.core_of_settle`, checked; audit P12c 2b: it leaves q free -- the real state LUT enters only through the settle bound hstall, which may be ~1e12, and four RdOK hypotheses; its non-vacuity witness has one client active; and `design_verdict9arb` takes HARB7 from HARB7' by projection, so the corrected core adds no soundness to the design verdict), and it fits 576/576 recorded arbiter runs; but xevents9 with it gives NO CLEAN gcd_hw row: 54 structural residuals per row (6 per arbiter, all relying on "R0 is a merge of the grants"), needing a new liveness rule (probe E9Par).** **Other hypotheses of the verdict (2026-10-29, claimed):** HDsub proved (`Events9`); SelOK at real pins derived from an H_BUNDLE-shaped hypothesis (audit P12c 2a: it is assumed as Held on A's own wires, not imported from a C theorem, and the channel map's entOK only checks that a buffer route exists), with hold rows (`Events9Sel*`; split rows CLEAN on all slow/fast/gb rows, but the split lag is a named hypothesis, not a causal consequence: `Events9PrefixSel.sibling_lag_neg`); a prefix-by-prefix verdict (`Events9Prefix.design_verdict9_upto`) with H_ACK_LAG replaced by checked rows at a source-anchored lag (rows not yet generated: probe E9SelRun). Remaining on a row: SatPin (the model), constants/reset, C's H_BUNDLE, setup, and the arbiter (corrected core + liveness rule + Unc).
         Audit `eb346fb` CONFIRMED it conditional on those hypotheses; its Lean certificates are
         UNVERIFIED. The gb ENTRY claim was OVERSTATED: E8Mux reran it with the OUTMUX hop, and 2 of
         3 failures are real ([C], same Lean checker).
     - **Routed timing, 2026-10-31 (A):** the corrected-core verdicts left unclaimed on 10-29 are now
       claimed (Events9Par, SelL/SelJ, Setup/Full, ArbNet/ArbNetEdge), and one combined statement,
       `Core/XAudit/Events9FullArb.design_verdict9_full_arb`, removes HARB7'/HRst: they are replaced by
       decidable checks at the real bd_arbiter LUTs (ArbOK, from the INITs and read paths) plus the rows
       ArbRowsOK, and by per-arbiter edge-window hypotheses ArbEdge (QClean = no metastable runt; a quiet
       start; a settle bound; no re-request while switching; A0 high around request falls). gcd_hw R5 was
       rebuilt (4 seeds, md5s identical to 10-29), and every committed run reproduced byte for byte.
       **Negative:** ArbRowsOK holds for only 3-7 of 9 arbiters at slow/fast and 0-1 at gb/indep. Only the
       B1 row fails: the real grant can fall through its q pin before its request pin sees the request
       fall, and the core's C-element grant cannot. This is an abstraction limit, not a demonstrated
       failure (`notes/A-e9arbnet.md`). So the combined theorem covers **no** gcd_hw row yet.
       **Later the same day:** B1 holds on every failing reader if the arcs share their position inside
       the band (min margin 51 ps), and also under path scatter κ ≤ ~0.047 (untrusted print). Making B1 a
       behaviour hypothesis ArbOrd (`Events9ArbB1`; `ord_of_row`: automatic where the band row holds) gives
       `Events9FullArb.design_verdict9arbnet_ord`. All its checked premises hold on 10 gcd_hw rows
       (slow/fast on all 4 seeds, gb on 3/4), **but ArbOrd cannot be discharged at the B1-failing readers as
       stated** (audit P15a: it constrains the classically chosen SatPin warps, and some admissible witness
       violates it there), so these rows are NOT covered for the bands. **Fixed later the same day (SatPinW):** the
       verdicts now take a behaviour WITH its warps, so ArbOrd is a condition on the user's behaviour; the rows are
       covered exactly for the behaviours whose warps meet ArbOrd at the B1-failing readers (for fixed per-pin delays,
       `Events9ArbB1.arbOrd_of_transport` reduces ArbOrd to four path-delay rows per arbiter; with the corner model
       those rows hold for κ below ~0.047 at the B1-failing readers, untrusted numbers), not for
       every behaviour in the bands. Those rows rest on SatPin, constants/reset, ArbEdge, ArbOrd
       (the in-corner correlation question), SelOK and SelPart. This is the routed control skeleton, not
       gcd correctness. **Joint satisfiability of these hypotheses on a real gcd_hw/ipow/xorshift run is not
       shown** (no witness), so the rows are conditional, not shown non-vacuous.
       QClean was then reduced to quiet input reads (`qclean_of_arb`), and to quiet reads only after reset
       (`design_verdict9arbnet_ordS`). GLS evidence for QQuiet: the first monitors checked less than the Lean
       statement (audit P15a); rerun with corrected monitors in `tools-A/xaudit/glsq/out2/` (see the journal).
     - **Arbiters vs κ:**
       - B's `OnGcdArbKappa` is safe for κ ≤ 16587/374773 ≈ 0.0443. That is the server-free arc
         form, tight on the 1 fs grid for its binding row (`OnGcdArbKappaTight.rt1b_safe` /
         `rt1b_unsafe`; answers audit `861de85` "tight" mildly OVERSTATED, not re-audited). It is
         **not** a gate-level threshold of the routed design.
       - With the server, the A0 branch and the ustate arc credited (`OnGcdArbKappaSrv`):
         - D1 (the bare cell) is safe to κ ≈ 0.0802, but its counterexample needs a
           non-four-phase withdrawal;
         - D2 (the 12 held four-phase forms) is safe to κ ≈ 0.2166.
       - Which of D1 and D2 applies to gcd_hw is open.
       - The cons reading fails at κ = 0 on two rows.
       - Arc data provenance is UNVERIFIED (audit `7c4df29` ArbPin2). κ itself is unmeasured.
     - **Data path:** H_COMPUTE_FN (the yosys fused units compute bdc's expression) is not proved.
   - **Every hypothesis, graded, with the theorem that uses it and the test that would settle it:**
     `out/gcd_hw_hypotheses.md` (refreshed 2026-10-29 from B's `notes/B-gcd-hyps-for-A.md`,
     JOURNAL-C and this section).

3. **Reusable on other designs.**
   - **How-to:** `out/HOWTO-new-kernel.md` (A: xaudit, xevents) and `notes/C-howto-new-kernel.md`
     (C: tcheck).
   - **Second kernel at circuit level [L]:** `Net/IpowCapMain.ipow_circuit_safe3`. Every out0
     latch of the concrete ipow network is `ipowSpec b e`. Audit `8965ea0` CONFIRMED it, incl.
     non-vacuity (3^7 and a wrapping vector; the spec uses i32 wrap). It has the same hypothesis
     shape as gcd (H_CELLS, H_BUNDLE, H_START_ONCE).
     - B's `IpowCells.ipow_safe_of_contracts` replaces H_CELLS by per-cell contracts. But
       `ContractBridge.fbCel_iff_si` shows the feedback contract is equivalent to the bare SI step,
       so those contracts carry **no timing content** as stated. B's fix probe Bfc is running.
     - ipow's two multiplies (3 cascaded DSP48E1 each) were unmodelled by every shard until
       PrimsDSP (`Core/Prims/Dsp*`, claimed 2026-10-29: the cascade computes (a*b) mod 2^32; settle bound 7267/3074 ps prjxray, zero cascade wire).
   - **Token level [L]:** ipow for all i32. Collatz only conditional on C termination
     (unconditional for 1 ≤ n < 256; 8v).
   - **Routed:**
     - tcheck on 12 collatz/xorshift/ipow routes (10n, [C] front end, proved core). No disagreement
       is a fixed-point prjxray failure. Finding for research: rule A times GND/VCC tie-offs as data
       (audit `7f46f23` CONFIRMED).
     - Collatz: xevents5/7 CLEAN at slow and fast on 4 seeds (A-k2); xaudit certifies one
       transaction at slowmax only.
     - A's K3 (xevents8 on ipow and xorshift, 10-29). xorshift seeds 4 and 6 did not place.
     - **2026-10-31, current tool (A):** corrected arbiter core + arbiter link (`k3/run_e9_k3.sh`) on the
       rebuilt ipow/xorshift (md5s reproduce). On 10 rows (ipow 3/5, xorshift 5/8/9, each at slow and fast)
       every checked premise of `Events9FullArb.design_verdict9arbnet_edge` holds (xevents9par CLEAN,
       ArbOK + ArbRowsOK 2/2, OwnOK/RsOK/FixShape). So for those routes the routed control skeleton's
       verdict rests on SatPin, constants/reset, the per-arbiter ArbEdge (no metastable runt, quiet start,
       settle bound, no re-request while switching, the B2 settledness windows, the C window of A0 high around
       request falls), SelOK and SelPart, and not on the refuted
       HARB7. ipow's DSPs are cut (datapath not covered); gb/indep rows fail ArbRowsOK (B1). A boundary
       negative control (+43 ps passes, +44 ps fails) shows the row is evaluated exactly. gcd_hw has no
       such row (`notes/A-k3.md`, `notes/A-e9arbnet.md`).
   - **Not yet:** "proves it correct or prints a counterexample trace" as one tool. C's `vk` (one
     `verify.sh` entry point with counterexample traces) is running.

Note on sources: JOURNAL-B's 2026-10-29 `### progress` times (07:14 .. 12:50) run ahead of the UTC
commit times of the B commits that carry them (e.g. `af3be4d`, 08:35:30 UTC, carries the "12:50"
entry), so B's clock was probably not UTC. Times quoted from JOURNAL-B here are B's own; order by
commit, not by those times.

## How to check

```
formal/setup.sh                 # once: Lean 4.35.0 + Mathlib v4.35.0 (see Toolchain)
formal/check.sh --committed     # build all committed Formal/ modules + axiom audit
formal/check.sh                 # same over every file in Formal/ (incl. uncommitted)
formal/check.sh Formal/Core/Lut.lean ...   # single files (paths relative to formal/lean)
```
The audit runs `collectAxioms` on every declaration in a `Formal.*` module and
fails unless it uses only `propext`, `Classical.choice`, `Quot.sound`. Negative
controls (journal, 2026-10-27): a hidden `sorryAx` fails it, `native_decide`
fails it (`..._native.native_decide.ax_1_1`). Work in progress lives in
`formal/lean/Wip/` (not built, never claimed).

## Verdicts per track

| # | track | verdict | evidence (checks) | effort to finish | buys the project |
|---|---|---|---|---|---|
| 1 | Toolchain | **works, with a workaround** | `formal/setup.sh`, `check.sh` | done | — |
| 2 | Trace representation | **works (all three)**; ℕ-ps discrete chosen for gate/cell proofs, ℝ for analog and fidelity; discretisation proved sound | `Core/Trace/{Discrete,Event,Real,Bridge}.lean`, `Core/Discretize.lean`, `Core/Circuit.lean` | ternary discrete model: `Core/XSim.lean` (timed ternary simulation, sound for every behaviour in the bands, §4b); its soundness for continuous-time transport/inertial channels (probe XSound2, `Core/XSimChan*`, claimed 2026-10-29) | one substrate for B and C; their discrete proofs transfer to real time |
| 3 | Delay channels | pure, inertial, involution, corner-correlated: **all work** | `Core/Delay/{Pure,Inertial,Involution,InvolutionTransfer,InvolutionDMin,InvolutionTrace,InvolutionLoop,Corner,CornerDiff,CornerCode,SAF,GLSPass,GLSFid,GLSPass2}.lean`, `Core/Fidelity.lean` | Done: full IDM trace semantics with chained cancellation (InvolutionTrace), the involution OR loop (InvolutionLoop), the GLS sample-at-fire channel (SAF), what a passing GLS run implies (GLSPass, fixed for autoImplicit=false, 263 decls; GLSFid/GLSPass2 for research's per-pin fid GLS). Open: the real exp/log instance (Wip/InvTrace/ExpReal.lean, needs Mathlib Log oleans); the signal-level loop bridge (InvLoop2, done, not yet claimed); the GLS resolver's trace semantics (GLSResolve running). No time estimate in the journal | sound wire abstraction; exact bundling lemma; GLSPass/GLSPass2: a passing SAF/fid GLS run covers only SAF/fid silicon at the annotated delays (counterexamples inside the band); one run covers the band only for acyclic monotone nets with rising inputs; metastability as a digital effect (unbounded resolution near a unique critical runt) |
| 4 | Kleene LUT | **works**, incl. a hazard audit of all 43 cell LUTs generated from the RTL, and SI environment models (Env/EnvFast: bd_c2, latch, link W=1,2, merge) | `Core/{Kleene,Lut,LutTree,Ternary,TernaryChannels,Bridge,LutCells,LutAudit,Env}.lean`, `Core/EnvFast/*`, `tools-A/lut_extract.py` | environment models exist for bd_c2, latch, link W=1,2, merge, mux (Env/EnvFast); the remaining cells are not estimated. H_KLEENE_LUT (mid-rail select) is untested on silicon (board test in the fidelity table) | decidable per-cell hazard/settling check |
| 5 | C-element | **works** (B) | [L] `Cells/{CElemFn,CElemTiming,CElemCore,CElemInvolution,CTree,CTreeTimed,ConstraintsSel,CElemStrict,CElemStrict2,KleeneWin,KleenePess,LutFbBridge,LutFbBridge2}.lean`. A: `Core/{Ternary,XSim,LutAudit}` (bd_c2). Constraints data: `python3 formal/out/cell_constraints.validate.py` (137 rows, 40 exact, 0 errors; 6 planted faults → 6 errors) | X-window widths are unmeasured (board test XW-1, B-kleene-win). The Env closure for the network (cell ← Env1 ← neighbours) is done only for the 2-stage pipe. C-trees: tree latency is unchecked on routes. No time estimate in the journals | **INITs:** machine-checked (audit `71ee3e86` CElemFn CONFIRMED). **Own-feedback race:** exact on every variant only in the STRICT form, one tick (H_X_UNIFORM). With per-edge windows it gains +wq (`KleeneWin`). **C-element fork wait** E ≥ dwmax+dlmax−dlmin: sufficient (B) and necessary (audit `drop_env_latency_cex`); no rule checks it. **C's LutFb/FbFirst:** derived from B's physical model for every bd_c2 in OpsGen, bd_c3 and the mux joins. **Routes:** the RT_FB race is real on bare Muller rings (8 seeds, [C] C-10f) but not reached on the gcd_hw kernel. It fails at the rig's `uenv1` under the band on seeds 2 and 4. Two sources, different tools: C-10h (`aa5919c`, notes/C-10h-tcheck3.md, tcheck with per-pin arcs) seed 2 −117/−221, seed 4 −86/−243 ps (fastG/slowG); the audit's own model (REPORT.md at `83b1290`, row `1e7947a` tcheck routes, CONFIRMED) −114/−219 and −81/−201 ps banded. C-10f2 (rerun with the xMUX hop) is in progress. **Kleene:** the "definite output" results depend on H_KLEENE_LUT; the safety results do not (`KleenePess`) |
| 6 | Latch / link | **works** (B) | [L] `Cells/{Latch,Bundling,LinkHandshake,LinkTimed,LinkExact,PipeTimed,PipeTimedN,PipePerPin,PipeWitness,RulesKL,FifoFidelity,LibGapLatch,ForkData,WinFifo,WinFifoCausal,NoRevert,ZeroDelayRefine,Necessity5Link,Necessity5Flink}.lean` | The network half of the physical → zero-delay refinement, and multi-token (C-8x running). The FIFO channel hypotheses (Win + H_NO_REVERT) are grade B. No time estimate in the journals | **One exact contract per bd_link stage** (`LinkExact`; audit `69c99a9` CONFIRMED, exact inside `Wf`, which holds 3 timing conditions outside the conjunction). **Physical stage refines C's zero-delay Link iff its six rows hold**, one token (`ZeroDelayRefine.link_ref_iff`; B's self-audit: it is essentially `LinkExact.exact`). **SETUP is proved sufficient only** (audit `71ee3e86` "exact bundling inequality" OVERSTATED). PipeTimedN for every N. Its unit witness was degenerate (audit `c5c6d8b`); `PipeWitness` now gives non-unit and DACK=2 witnesses (not re-audited). **Rules:** tighten.py rule I misses the latch feedback-pin arc (the 200 ps guard covers it), and rule F misses an in-flight value (the guard does not cover it by construction). Both CONFIRMED by audit `71ee3e86`. **FIFO pin-order condition:** with feedback on A1 (up to ~+0.43 ns), it is hidden by the flat SDF |
| 7 | Arbiter (digital race) | **works**; exclusion is **not unconditionally provable**; it holds exactly inside derived race windows (B) | [L] `Cells/{ArbBinary,ArbKleene,ArbInvolution,ArbInvolution2,ArbHandover,ArbA0Fork,ArbCorners,ArbCornersPin,ArbOverlapRace,ArbOverlapPess,Necessity5Arb,TernarySound,TernaryExact,TernaryOnBits,OnNetlistArb,OnNetlistArbKappa,OnNetlistArbKappaExact,OnGcdArb,OnGcdArbA0,OnGcdArbKappa,OnGcdArbKappaTight,OnGcdArbKappaSrv,ConstraintsKappa,KappaCPPR}.lean` (the Kappa files need Mathlib). A: `Core/LutAudit`, `Core/Discretize` (`mutex_between`), `Core/Delay/InvolutionLoop` | **Open:** whether gcd_hw ever runs the bare (non-four-phase) race, which decides the gcd κ threshold between 0.0802 and 0.2166; H_SETTLED. **Board:** the 8% bd_arbcell overlap is NOT explained (needs the measured bitstream's pin map, not archived); κ is unmeasured. No time estimate in the journals | **Metastability comes out of the gate model** under involution channels: a critical same-sense gap, eternal oscillation, arbitrarily late resolution (`ArbInvolution`, A's `InvolutionLoop`). **Runt direction:** from same-sense moves, contrary to the bd_arb header. **Handover exclusion** is relative timing (RT1/RT2), not structural. `grant_skew_exact`: exclusion iff \|d6−d5\| ≤ L (transport model). **link_arb A0 fork:** exact κ thresholds for all 16 cases (`OnNetlistArbKappaExact.exact_X`, mostly irrational; answers audit `861de85` "exact" OVERSTATED, not re-audited); 16/16 safe at κ = 1/11. **gcd_hw:** see goal 2; the 0.0443 figure is the server-free form only. **Withdrawn numbers:** the ArbHeldTimed numeric instances (16 ps, 96 ps, 112 ps server) are corner-mix artefacts (audit `d420b53` OVERSTATED, `71ee3e86` rule-J row REFUTED). ArbCorners' rule-J and RT1b numbers assume q on A3; real routes put q on A5 in 3/4 seeds, which makes rule J 8 ps optimistic for client 1 (audit `c5c6d8b` OVERSTATED); guarded rule J is withdrawn (per-wire counterexample −118.5 ps). **Pessimistic LUTs** do not explain the 8% (`ArbOverlapPess`); under weak0 the detector itself could fire. **H_A0_FORK** is checked by rule J (arb_fork.py), which lacks per-pin site-pin delays (audit `71ee3e86` CONFIRMED) |
| 8 | Composition (Kahn, gcd_hw) | **safety works at circuit level; liveness reduced, not proved; rig first result only** (C, with B's bridges) | [L] `Net/{Handshake*,Muller*,MullerTimed,Kahn,GcdHwLive,Ops*,OpsGen,CapstoneWalk,CapstoneWitness,CapstoneWitness3,CapstoneRig,CapstoneLiveNdWalk,IpowCapMain}.lean`; B: `Cells/{LutFbBridge2Env,ZeroDelayRefine,ResetCapstone,RigSrc,RigSrcWitness,RigLaps,ContractBridge,IpowCells}.lean`. Network regeneration: `formal/tools/capnet` (byte-identical, audit `8965ea0`) | **Open:** H_NO_DEADLOCK' plus a liveness witness (C-8z2 running); physical → zero-delay, network half (C-8x running); the Env closure over all 175 links; every rig result (C-8s3 running; B: LapInv fails at a close); H_MAP as a wiring table; H_COMPUTE_FN; H_ARB_EXCL from a timed arbiter (not derivable as stated). No time estimate in the journals | **The gcd result:** `gcd_hw_circuit_safe3` + `gcd_hw_joint_witness3`: every out0 latch of the real 465-channel network is gcd a b, from 3 named hypotheses, non-vacuous (audits `f4696cc`, `299a16f`). **ipow:** the same at circuit level (`ipow_circuit_safe3`, audit CONFIRMED). **Do not cite:** `Capstone.gcd_hw_conditional` (no gcd content, audit `eecc6f7` OVERSTATED) or 8u's `gcd_hw_live` (likely vacuous, `start_never_closes`). **Negative result:** the hand-drawn gcd graph of 8b/8f deadlocks for every a ≠ 0 (8j). **Pipelines:** FIFO and live given per-link obligations, under H_SI, an isochronic fork and 3 liveness assumptions (audit `71ee3e86` CONFIRMED with caveats); gate-level bd_link chain for every n (9c) |
| 9 | Ring needs 3 stages | **works** (C) | [L] `Net/{Ring,RingFair,RingGen,RingReset,RingResetCert,RingTimed,RingTimedPure,RingCheck}.lean` | Exact cycle time, N > 5 from reset, other cells on the cycle, a gate-level environment. No time estimate in the journals | **Interleaving model (H_SI):** dead for N ≤ 2, one token live iff N ≥ 3 (`ring_three`), k tokens need N ≥ 2k+1 (`k_tokens`); fair window N(N−1)/2 (`RingFair`, answers audit `71ee3e86` doc row). `RingGen` states them over the generated bd_c2n netlist, so a flipped INIT breaks the headline (answers audit "real INITs" OVERSTATED (mild), not re-audited). **Reset:** bdc's reset leaves every ring empty (`bdc_closed_ring_empty`). From reset with one start token, N = 3..5 have exactly one token and no deadlock, and N = 1, 2 deadlock (`RingResetCert`). **Timed:** `timed_ring_three` (inertial and bounded pure FIFO); rise-to-rise ≥ N·dmin, tight; no runt on a persistent ring. **Bench finding:** tb_ring never varied the token count, and N=4 with two tokens is dead (audit CONFIRMED) **2026-11-18 (C, stage model, Lean, standard axioms):** `StageNetRingLive.ring_live_tokens`: a plain ring of S stages with T tokens is live iff T ≥ 1 and S ≥ 2T + 1 (research's ring floor, exact in this model; D = 2T at bdc's reset is a hypothesis); `cycle_noTrap_iff_count`: any cycle with channels either way round (fork-join pairs) has no trap iff dF < F + dB and dB < B + dF (research's conditions 1 and 2 in one counting theorem; the map to research's rest marking is in a docstring, not Lean). `LiveCerts` / `LiveCertsPass`: 189 + 8 kernel-checked no-trap certificates for the fixtures' fixed routing modes; mode changes only by live.py (untrusted exhaustive, C59: matrix / stencil_2d LIVE on research's pass-through floor, DEADLOCK without it). C59 (22:10): every stage research's token floor adds is necessary, 10 / 10 links on the fixtures (minus-one DEADLOCKs, exhaustive, untrusted); isprime default and branchloop AUTO LIVE for 2 invocations (farm) |
| 10 | Verified timing checker | **works on real routes**: core proved sound, front end untrusted Python; the delay data are the limit (C) | [L] `Timing/{Semantics,Checker,CheckerFixedFn,Rules,Unroll,MaxNode,SharedPrefix,FbFirstRt,GrantFork*,RuntAck*,OblBridge}.lean`; [C] `formal/tools/tcheck/` (results per route in `tools/tcheck/results/`) | 10m (arc-by-arc OUTMUX cross-check against the auditor's xrc.py, tie-off false path, rerun all rows), 10f2 (RT_FB with the xMUX hop) and 10l2 (rule K) were lost last session and relaunched. Rule K fails 16-24 of 42 rows per route at every corner, undiagnosed. No time estimate in the journals | **Soundness:** `check_sound` CONFIRMED by the audit. "Per-node exact" holds only when the witness may choose the cell functions (`CheckerFixedFn`; answers audit `71ee3e86` OVERSTATED). **Rules:** E/A/J each have a proved counterexample. Rule A under E's band is sound iff tl ≤ 403 (answers audit `d420b53` off-by-one). **On 16 routes** (gcd_hw ×4, collatz/xorshift/ipow ×12): every disagreement is project-PASS/tcheck-FAIL, and none fails at a fixed prjxray point. Rule A and tcheck time GND/VCC tie-offs as data (audit `7f46f23` CONFIRMED). **Grant fork:** the runt never breaks the handshake on the 36 gcd_hw arbiters at 4 corners (`GrantFork*`, 10j); RuntAck 288/288 + 304/304 (audit `f4696cc` CONFIRMED, one corner per row). **OUTMUX hop:** the audit's PARTLY REFUTED row (`1e7947a`, OUTMUX missing) is against C-10g. The driver-side OUTMUX/xMUX hop (a6lut/a5lut/f7amux/f8mux/carry4 → xMUX) has been in tcheck's `extract.py` since C-10h (`_ic`, driver hop `dh`, extract.py:354-371; first in `29a164e`, 2026-10-27 06:18); audit row `f4696cc` (Contracts*/RuntAck) states "OUTMUX hop IS included (tcheck extract.py since C-10h)", and C's probe note `notes/C-10m-outmux.md` (2026-10-29, WIP) says the same. What is still open is 10m's arc-by-arc cross-check against the auditor's xrc.py and the rerun of every row, so JOURNAL-C's verdict block (which calls the hop missing) is out of date on the hop but right that the rows are provisional until 10m lands. "+490 ps" is a mean |
| 11 | Netlist import | **works for LUTs** (C, B); whole-design bitstream import being rebuilt | [L] `Gen/{Cells,Netlist,Proofs*}.lean` (36 cells/rtl modules, 163 theorems tying them to B's transcriptions), `Net/Import/*`, `Net/Fasm`, `Net/FasmLink`, B's `Cells/OnNetlist`. Run: `formal/tools/gen/gen.sh --check`, `formal/tools/import/import.sh --check`, `formal/tools/fasm2lean/check.sh` | 11f (FF/CARRY4/F7F8 and whole-design bits) was lost and relaunched. The doc's earlier estimate is 3-5 d to extend fasm2lean to gcd_hw (`out/gcd_hw_hypotheses.md` M5) | **Proofs about generated terms:** a flipped INIT breaks the build. The routed link and arbiter bits (4 seeds) compute the logical cells (audit `d420b53` CONFIRMED). The import's "Kleene spec" equality is same-INIT only (audit `d420b53` OVERSTATED wording). **Pin permutation** after P&R is real and moves delay by up to ~0.5 ns. Research's fasm2net on a gcd_hw route: 11619/11619 LUT functions equal, 3 harmless A6 ties (audit `4a44aef`). B's reset netlist was regenerated from the synthesized netlist (audit `f832d38` CONFIRMED) |
| 12 | Other tools | **bound-finders, not provers** (C): about 1 day per tool | [C] `formal/tools/{smt,async,zone}` (z3 BMC/k-induction/Spacer, Storm, TChecker by git clone) | The 12a/b/c thresholds used the fast/slow corner pair as rise/fall, so they are **suspect until 12d's one-corner rerun lands** (running). UPPAAL/Workcraft/PRISM downloads were blocked | Exact thresholds and witness traces for fixed integer delays in seconds; nothing for all delays. Find the bound fast, then prove it in Lean. 12c raised H_GRANT_FORK, which 10i/10j then measured and proved harmless on gcd_hw. A's Env/EnvFast is the kernel-checked SI analogue of Workcraft |
| 13 | Literature | **done** | `notes/A-lit-1.md`, `notes/A-lit-2.md`, `notes/A-lit-3.md` (2026-10-27: paper hosts unreachable from the sandbox, entries tagged abstract/snippet/memory) | — | positioning; nothing like this exists in Lean or any proof assistant (no mechanised involution channels, no verified STA, no async Lean work); κ≈0.1 per arc plausible from 7-series intra-die data (5–8%), 0.2 conservative |
| 14 | MLIR rewrites for the automatic path | **works: per pattern for any graph, and per kernel tied to the MLIR file; plain pre_dec is a certificate-checked pass; pre_eq2 is a script-checked pass (2026-11-19)** (A) | [L] `Rewrite/{IncCmpLib,IncCmpGraph,IncCmp2Lib,IncCmp2,RingMap,IncCmpArith,SplitComp,Rename}.lean`, `Rewrite/Ring/*` (5 kernels, tied to the rewritten MLIR's import), `Rewrite/Plain/Countloop*` (plain form, via autoproof_x; `CountloopTotal`: every input, no fuel hypothesis); `Rewrite/{ChanInv,Swap,PlainArith}` + `Rewrite/Plain/<K>PlainGen`/`<K>PlainTie` (plain form from the graph alone, all 5 ring kernels, generated by gen_plain_gen.py, tied to `out/<k>_plain.mlir`); check.sh OK; A6 files for pre_dec / pre_eq2 | (done 21:34: `Rewrite/PlainPass` = one theorem for every graph whose certificate passes a Bool `check`; `Plain/PassInst` applies it to the 5 fixtures, with negative controls; 21:50: `tools-A/rewrite/plain_pass.py` applies it to any MLIR only when Lean proves it, 7 of research's 108 fixtures PROVED, memory kernels refused because dfimport cannot import them); sle/countdown/non-sgt-guard shapes; control-fired bounds; pre_eq2's multi-input update (**done 2026-11-19:** `Rewrite/Steps/*` = five local steps for ANY graph (Absorb = operator fusion, ForkJoin, ForkSplit, ForkComm, Cong) and `runScript_sound`; pre_eq2 proved on collatz / collatz64 by scripts + renCheck, no C; `tools-A/rewrite/eq2_check.py` = one command, PROVED on both, default and BDC_AUTO=1, research's bdc; 3 controls refused; census: no other fixture has the shape with a library identity); the identity library has one entry; research's fusion pass (ringfuse) not yet seen | Proofs are cheap now. Value is set by timing: the corrected general form is slower (A20); pre_eq2 carries ~30 % of the automatic collatz (audit T163). The plain form pays only where the counter test is the critical cycle (countloop -19 % / -8 % pre-route, A21); elsewhere it is neutral |
| 15 | Operator fusion and BDC_AUTO's graph changes | **works: checked per kernel in Lean, 26 / 26 importable kernels, 3 modes, no refusal** (A, 2026-11-19) | [L] `Rewrite/Steps/{Absorb,ForkJoin,Dedupe,Wire,ConstData,Cong,Script,ScriptSound}.lean`; [C] `tools-A/rewrite/fuse_check.py` (untrusted planner + Lean check), `fuse_census.txt` | memory kernels (dfimport cannot read them); research's BDC_RING_FUSE: proved per kernel by local steps on 20 / 26 (incl. gcd, sqrtsub, nest3 2026-11-20) + iterative_division and iterative_sqrt under a stated input-width assumption (`Steps/Width.lean`): 22 / 22 kernels that fuse a ring (`Steps/{ForkComm2,JoinExt,JoinExtSim,ScriptRF}.lean`, `ringfuse_census.txt`, 2026-11-19 evening), 0 refused; against the C on 6 (`Rewrite/RingFuse/Auto*RF.lean`); trusted: the packed-cell model (fuse_check MR_NEW), its layout and the member packed at each window checked against bdc's Verilog on 22 / 22, research's NEGCTL caught on 22 / 22 (`mr_verilog_check.py`, fixed after audit T171); its values simulated against the model expression on 22 / 22 (35 cells x 200 vectors, iverilog; `mr_expr_check.py`, untrusted) | a fusion pass (bdc's, research's ringfuse) can be checked on every kernel in seconds to a minute, against bdc's own region wiring; trusted: compute.py's Verilog for a region, dfimport |

### 1. Toolchain
Lean 4.35.0, Mathlib v4.35.0, lake project `formal/lean`. The sandbox proxy
blocks release.lean-lang.org, Reservoir, cache.mathlib.org and
lakecache.blob.core.windows.net, so Lean comes from the GitHub release zip and
Mathlib is built from source, only the modules imported (rule: never
`import Mathlib`). Most Core and Cells files need only core Lean. 4 cores /
15 GB: `slot.sh` allows 3 concurrent Lean processes.

### 2. Traces
Three representations did the same benchmark (B0 definitions, B1 fixed delay
composition, B2 bounded transport relation with composition and monotonicity,
B3 pulses, B4 inertial, B5 an AND gate in a conjunction circuit):
- **ℕ → Bool, 1 ps** (`Core/Trace/Discrete.lean`, 505 lines, core Lean, ~2 h):
  all of B0–B5. Non-Zeno for free; ties (simultaneous arrival) exact; `decide`
  does bounded model checks (256 inputs × 10 steps in ~10 s). Rounding to 1 ps
  costs ≤ 1 ps per arc. Weakness: sub-quantum runts are invisible; soundness
  w.r.t. real time needs a separation hypothesis (proved: `Core/Discretize.lean`, §2b).
- **Event lists** (`Core/Trace/Event.lean`, 625 lines, ℝ times): all of B0–B5;
  composition is `List.map`; but every n-input gate needs an event-list merge
  (200 lines for one 2-input gate); only finitely many transitions in total
  (no free-running ring).
- **ℝ → Bool** (`Core/Trace/Real.lean`, 511 lines, ~1.5 h): all of B0–B5,
  channel as a strictly increasing time warp (composition ~10 lines; the
  event-level reading is *proved* from it). B4 carries a named hypothesis
  `RealComplete`, since discharged from Mathlib (audit: this line was stale). Costs:
  every "first event" argument needs completeness; concrete waveforms are
  verbose (ε choices); nothing computes, so no `decide`. Finding: the
  order-preserving warp can never lose a pulse, which is unsound for runts
  (w ≤ hi−lo); the over-approximation `Window lo hi` (output at t equals
  input at some instant in [t−hi, t−lo]) is the sound default for safety.
Decision so far: ℕ-ps for gate and cell proofs (shards B and C chose it
independently), ℝ for analog loops and for the fidelity bridge from prjxray.

### 3. Delay channels
- **Bounded pure (transport) delay** (`Core/Delay/Pure.lean`): channel = FIFO
  retiming with delay in [lo, hi]. Series composition is *exactly* the sum
  band (`chan_comp_iff`); a pulse of width w comes out with width in
  w ± (hi−lo) and can vanish iff w ≤ hi−lo (`pulse_vanish_iff`); the
  bundling lemma `bundle_two_wires`: data stable at request arrival when
  ts + hi_data ≤ lo_req.
- **Inertial** (`Core/Delay/Inertial.lean`): filtering of pulses < ρ;
  output pulse width discontinuous at ρ; inertial channels are **not closed
  under composition** (`inertial_comp_1_2_not_inertialRD`); on runt-free
  inputs inertial = transport (`inertialRD_of_noShort`). Consequence: a GLS
  with inertial LUT paths (today's iverilog GLS) cannot show a LUT runt, so it
  is not evidence of runt-freedom; proofs must never use inertial filtering
  as a hypothesis.
- **Involution** (`Core/Delay/Involution.lean`, Függer/Najvirt/Nowak/Schmid):
  all hypotheses are fields of `InvolutionPair`. Consecutive outputs cancel
  iff t(n+1) − o(n) ≤ −δmin (`cancel_iff`); output pulse width is strictly
  increasing in input width and tends to 0 as the input width decreases to the
  threshold (`pulseWidth_small`: right-hand limit 0 at the threshold, continuity
  elsewhere not stated; the property that makes the model faithful to
  short-pulse filtration), in contrast to inertial (`inertial_gap`). Exp
  channel derived from a first-order RC (exp/log as hypotheses). **Transfer
  lemma, corrected and proved (`Core/Delay/InvolutionTransfer.lean`, answering the
  audit's OVERSTATED row).** `transfer_sep`: if consecutive inputs are at least S apart
  with S > D − δmin (D = max(δ∞↑, δ∞↓)), nothing cancels, each input transition gives
  exactly one output transition with delay in [min(δ↑, δ↓)(S − D), D], and the output
  is a `Pure.Chan` behaviour of the input with that band (`chan_sigOf`). The old
  wording (separation T0, band [δ(T0), δ∞)) was wrong in all three parts.
  `sep_threshold_sharp`: at 0 < S ≤ δ∞↑ − δmin evenly spaced inputs cancel, so the
  threshold is exact for symmetric channels. A concrete instance (`ratPair`,
  δ(T) = 2 − 1/(T+2)) shows the class is non-vacuous. `Core/Delay/InvolutionDMin.lean` removes the `IsDMin`
  hypothesis (δmin exists for every `InvolutionPair`, from its fields alone) and
  closes the asymmetric gap: S-separated inputs never cancel iff
  δ∞↑ − δmin < S and δ∞↓ − δmin ≤ S (`sep_threshold_exact`).
  **Trace semantics** (`Core/Delay/InvolutionTrace.lean`, 321 decls): the IDM channel as a
  map on transition lists (the non-forgetful algorithm as a fold), proved equal to a
  declarative survivors semantics (`channel_eq`); chained cancellation included, no
  transition cancels twice; agrees with `transfer_sep` above the separation threshold;
  a single pulse is cancelled iff width ≤ δ∞↑ − δmin, else the width law holds; exp
  channel over an abstract `ExpLog`: cancelled iff width ≤ τ ln 2. Not covered: the real
  exp/log instance, simultaneous transitions, the equality case at the threshold, η-noise.
  **The arbiter/C-element loop** (`Core/Delay/InvolutionLoop.lean`, 197 decls; B's OR loop
  with one involution channel, orbit level): a stationary pulse train exists and is unique;
  the critical runt s* = δ∞↑ − l is the only width in (0, δ∞↑) that never cancels
  (`crit_unique`); wider runts latch, narrower die; for every N and every time bound there
  are runts near s* that take more than N transitions / resolve later than the bound
  (unbounded resolution time, the digital form of metastability); for a symmetric channel
  s* > δ∞/2 strictly. So handover exclusion cannot be unconditional in this model. Not
  covered: every signal-level solution (InvLoop2's bridge to B's `loop_orb`, claimed 2026-10-29; formerly done but not
  yet claimed), rate law, multi-cell loops.
- **Corner correlation**: the independent band [fast-min, slow-max] is 3–4×
  wide (A-fidelity), so no matched-delay (bundling) condition is provable from
  independent bands; the shared-corner + local-scatter model that replaces them is §3b.

### 2b. Circuit layer and discretisation
- `Core/Circuit.lean`: the owner's layering, representation-independent:
  `Gate := Beh W σ → Prop`, `Circuit := List Gate`, `Sat`, composition is
  conjunction (`sat_compose`), refinement, hiding internal wires by
  projection, assume-guarantee chaining. `Core/Trace/Bridge.lean`: event lists
  denote exactly the right-continuous ℝ → Bool functions with finitely many
  changes (`range_toFun`), so the trace choice locks nothing in.
- `Core/Discretize.lean`: if a continuous behaviour satisfies a bounded
  transport channel and its input has no two transitions within one quantum
  q, its grid samples satisfy the discrete channel with bounds
  [⌊lo/q⌋, ⌈hi/q⌉] (`chan_sample`), and likewise for gates and circuits
  (`circuit_sample`, `transfer`); joint separation over a gate's inputs is
  needed. Shard B's C-element theorems therefore hold at grid points of every
  separated continuous behaviour (`loop_of_continuous`). Without separation a
  sub-quantum runt is invisible: grant exclusion can hold at every grid point
  and fail between them (`mutex_between`) -- exactly the arbiter tie.

### 3b. Corner correlation (`Core/Delay/Corner.lean`)
With one shared PVT corner c and affine nominal delays per arc plus local
scatter |ε| ≤ κ, a bundling condition at both corner endpoints is equivalent to
it at every corner (`bundle_ratio_affine_iff`); monotone nominal delays alone
are not enough (`monotone_not_enough`). The project's guardbands become exact
scatter limits: skew.py rule E is sound iff κ ≤ 383/1927 ≈ 19.9% (`ruleE_sound`,
`ruleE_tight`); rule A *with exact division Pd/5* iff κ ≤ 1/11 ≈ 9.1% (`ruleA_sound_rel`,
`ruleA_tight`); tighten.py's gate as coded (`max(int(0.2*t),200)`, SLACK = 0) is sound iff κ ≤ 25/276 ≈ 9.06% (`Core/Delay/CornerCode.lean`: `ruleA_code_sound`, `ruleA_code_tight`, worst case t_data 1004, t_req 1204, confirming the audit); with SLACK ≥ 1 (resize.sh's search) it is again κ ≤ 1/11. Assumed, not proved in Lean: Python's `int(0.2*t)` = ⌊t/5⌋ for 0 ≤ t < 2^50 (argument plus scans). **What the ring data say about κ, theorem by theorem** (this replaces two
paragraphs that contradicted each other: one said the per-path hypotheses were
refuted, the correction said they were not):
- `Corner.ring_kappa_lower` [L]: if two rings on one die both obey the per-path
  scatter model with a shared scale, then (rᵢ − rⱼ) ≤ κ(rᵢ + rⱼ) for their
  measured/predicted ratios rᵢ, rⱼ. `CornerDiff.ring_kappa_iff` [L]: that bound is
  attained, so (r_max − r_min)/(r_max + r_min) is the best lower bound on per-path κ
  that ratio data alone can give.
- Applied to the 7-link class of the 128 `ro_many` rings (ratios 0.773..1.470,
  cells/hw/README.md; `formal/tools-A/kappa/kappa.py repo` [C], no common offset in
  [0, 988] ps lowers it) this gives per-path κ ≥ 0.311 (`guard_refuted_by_7link_rings`).
  **But** those ratios are measured against SDFs written before
  `patches/nextpnr-xilinx-lut-perm-sink.patch` (shard C, `notes/C-10c-prjxdelay.md`),
  which charged 0–150 ps for permuted LUT pins where the routed hop is ~295 ps, on ~85%
  of chain hops. So the 0.311 bound measures that SDF bug, not silicon scatter, and does
  **not** refute the per-path hypotheses of `ruleE_sound`/`ruleA_sound_rel` (correction
  of 2026-10-27 ~07:00, also at the head of `notes/A-kappa.md`). Against corrected
  predictions, C-10c finds measured/predicted 1.067 (current SDF) / 0.989 (prjxray) over
  47 comparable rings; the audit (`55fde94`, OVERSTATED) notes that the 47 are
  re-routed predictions and only ONE ring (ro_top ring 0, 6293 ps) was measured on
  silicon for this comparison, and that both numbers rest on one global scale fitted to
  the 512-ring median (unscaled 0.939/0.605). So these are not a
  measurement of κ either.
- `CornerDiff` [L]: rules E and A compare two paths, so what they need is a bound κd on
  the scatter of a path *difference*. Both rules are sound under κd with the same limits
  (`ruleE_sound_diff`, `ruleA_sound_diff`, both tight); per-path κ implies κd but not
  conversely (`diff_not_imp_scat_strong`, the auditor's non-degenerate witness: a guarded pair with κd = 0 that violates per-path Scat K at every positive scale; the older `diff_not_imp_scat` witness is a scale artefact, `diff_not_imp_scat_degenerate`), so
  ring data (one absolute path per ring) cannot decide κd either way.
- Net: κ (per path) and κd are **unmeasured** on the current toolchain; whether rules E
  and A are safe on silicon is open; the per-ring data and bitstreams needed to redo the
  ring analysis are not in the tree.
- **κ estimator** (`formal/tools-A/kappa/kappa.py`, `notes/A-kappa.md`;
  `python3 kappa.py selftest`, `python3 kappa.py repo`) [C]: computes the pair bound and
  the differential κ from any per-route two-path data. Proposed board experiment: a ring
  with a shared body splitting into two tails rejoined at a scan-selected LUT mux (the
  shared body, offset included, cancels), ≥ 64 pairs per class, 4 seeds, two
  temperatures; or, cheaper, commit the `ro_many` per-ring raw logs (`kappa.py rawlogs`
  parses them).

### 4. Kleene LUT
- `Core/Kleene.lean`, `Core/Lut.lean`: shared K3 and LUT API (INIT as
  `BitVec (2^k)`, I0 = LSB, LUT6_2 O5/O6). Kleene eval equals the INIT-table
  definition for every k; monotone; single-input change never hazardous
  (`no_static_hazard_single`); two-input change can be — on the C-element itself,
  a b 01→10 with q=0 gives X (`Init.bd_c2_two_change_hazard`). 19 cell INIT constants (23 `*_eval` theorems)
  transcribed with `*_eval` theorems that confirm the RTL header comments.
- `Core/LutTree.lean` (gate fidelity): the LUT as a pass-transistor mux tree.
  Mux-tree Kleene eval = INIT-table semantics for every k, INIT, input
  (`evalTree_eq_tableEval`); tree order irrelevant; with arbitrary per-mux
  delays a single-input change with equal endpoint values never glitches
  (`sic_glitch_free`), under named hypotheses `H_mux_kleene`, `H_sram`.
- `Core/Ternary.lean` + `Core/TernaryChannels.lean`: Eichelberger ternary
  simulation is sound for discrete-time causal behaviours (`Causal`, which
  includes GMW, `gmw_causal`, and discrete transport with lower bound ≥ 1
  step, `causal_of_transport`), and, in continuous time, for every network
  whose nodes are zero-delay gates followed by `Core/Delay` transport
  (`Chan`) or inertial (`InertialRD`/`BoundedInertial`) channels with a
  positive lower delay bound (`ternary_noGlitch_channels`). Settling
  (algorithm B) holds within `|ν|·D` for both channel kinds, `D` the largest
  upper delay bound (`ternary_settle_channels`; for inertial channels via
  `SettlesWithin`, not `Stale`). A zero lower delay bound makes it unsound
  (`zero_delay_chan_unsound`, `zero_delay_inertial_unsound`); grid samples
  of continuous behaviours are `Causal` only under separation
  (`causal_of_sample`; counterexample `sample_not_causal`). bd_c2's every
  single-input flip settles with no static hazard. This is a decidable,
  delay-independent per-cell check.

### 4b. Whole-cell and whole-design checks (A, phases 1–2)
- **Substrate** (`Core/Substrate.lean`, `Substrate/{Chan,CornerNat,Real,Legacy}.lean`;
  guide `notes/A-substrate.md`): the one API for B and C. Delay relation
  `Win lo hi` (fixed ⊂ transport ⊂ `WinR` ⊂ `Win`; GLS SAF ⊂ `WinR 1 d`), composes
  with summed bounds; the corner model in ℕ ps with an endpoint check sound for
  every real corner and real delay within κ (`endpoints_sound_real`).
- **Timed ternary simulation** (`Core/XSim.lean`): sound for every behaviour in
  the bands, feedback allowed; `decide +kernel` verdicts are theorems (130 gates
  × 200 steps in 180 s).
- **SI environment model** (`Core/Env.lean`): bd_c2, the bd_latch pair and
  bd_link (1-bit) are speed-independent under rules H, L and isoEn, each proved
  necessary. Limit: ~1000 states per kernel certificate; the bit-packed checker
  `Core/EnvFast` extends this to link W=1,2, merge and mux (row 4; Findings, bd_mux).
- **xaudit** (`lake build xaudit`; `formal/tools-A/xaudit/run_all.sh`): a
  compiled whole-design X/hazard audit whose engine is proved equal to XSim and
  to Ternary A/B; the JSON parser and the compiler are trusted, one verdict is
  re-checked by the kernel. On a hand-flattened 3-stage pipeline: clean at one
  corner, hold-violation control flagged, and a C-element race flagged when
  the cell's own feedback is slower than a neighbour's response (an obligation
  not found among tighten.py's rules). On gcd_hw: next bullet.
- **xaudit on the real routed gcd_hw R5** (`notes/A-xaudit-gcd.md`, 4 seeds,
  prjxray per-arc bands via the research branch's `xray_delay.py`; 47,894
  wires, 4,599 storage nodes): with bands ≤ 2% wide it **certifies a whole gcd
  transaction** (a=7, b=0) for every delay in band and every power-up state, and
  the negative control is flagged. At prjxray's one-corner widths (~17%) the
  window domain loses precision after 4–11 ns: imprecision, not a race (520
  concrete samples correct; no static own-feedback candidate). With fast and
  slow corners mixed per element, 4–10 own-feedback race candidates per seed;
  one reproduced concretely (a 9 ps runt in `ucontrol_merge4.uarb1.ua2`, seed d).
  The C-element feedback assumption holds at each corner and fails once corners
  mix, so it rests on the shared-corner hypothesis and on κ.
- **gcd_hw control at real prjxray widths** (`Core/XAudit/Events4.lean`,
  `notes/A-events4.md`; seed d only; analysis in Python over a recogniser shared
  with `lake exe xevents4`, rule arithmetic proved, end-to-end `Beh4.safe` still
  open): at one corner, 402/405 C-element stages clean for all time and all
  select sequences (Back margin ≥ 961 ps slow / 434 ps fast). With fast and slow
  mixed per element: 331/405 clean; the two own-feedback races fbrace found, plus
  guarded-ack races (arbiter A_b to −1278 ps, umux3/umux4 −51..−187 ps) and
  a FASTFALL delay-line finding that turned out to be a model artefact
  (Events5: the shared chain after two taps meet was double-counted; corrected,
  64 → 1/4/0/0 lines per seed). All of these need corner mixing, i.e. local
  scatter, which is unmeasured. **Events5** (all 4 seeds, strict margins,
  `Beh4.safe` proved, so the verdict is a theorem about the model; the netlist
  link `design_beh4` and the guard timing are still open): slow and fast corners
  402/405 on every seed (3 = the cascaded arbiter, outside the domain); at
  skew.py's own guardband (one die, 0.668–1.0 × slow max) four items fail:
  three arbiter re-arm entries on seed d (−52, −26, −9 ps) and the rig's `uenv1`
  (−19 ps, seed 5). The real FASTFALL residual is rule F's missing in-flight term
  at the head of `bd_delay_gated` (g[0] is a plain buffer): −365/−726 ps on
  mixed dies, not reached at the rig's ~260 ns source low phase.
  **Events6** (`lake exe xevents5`): the netlist link `design_beh4` is proved
  (per-pin, no `H_ATOMIC_LUT`), so the checker's verdict on the parsed routed
  netlist is a theorem, but for gcd_hw it is still conditional on 45 residual
  obligations per seed (branch labels through merges, the 3-way merge, the
  cascaded arbiter, and 6 guarded acks arriving through delay lines whose
  obligation is expected to be false until the domain gets a guarded
  multi-copy pin kind). Superseded by **Events8** (`Core/XAudit/Events8Beh.design_verdict8`,
  goal 2 above): the checker prints CLEAN at the slow and fast corners on all 4 seeds, conditional on SatPin,
  constant wires and reset, H_ARB (HARB7), SelOK, SelPart and HDsub. **This verifies no real gcd_hw run:
  HARB7 is false on real uncontested bd_arbiter runs (`Events8Arb.unc_not_harb`), and with the corrected
  core no row is CLEAN (54 structural residuals per row). Audit `e91d41ff`/`eb346fb` OVERSTATED rows, answered here.** (audit `eb346fb`
  CONFIRMED as conditional, Lean certificates UNVERIFIED; the gb ENTRY claim OVERSTATED,
  2 of 3 real after E8Mux added the O5/MUXF OUTMUX hop, [C], `notes/A-e8mux.md`).
- **Per-pin race checker** (`lake exe xevents2pin`, `Events2Pin*.lean`): sound
  without the all-pins-at-one-instant assumption (`H_ATOMIC_LUT`); with prjxray
  per-physical-pin bands, per-pin skew costs 11–79 ps of margin. One corner: no
  failing pin on ring3/pipe3/gcd_hw (4 seeds). Mixed corners: 1–4 pins per seed
  on ring3/pipe3, 6–8 on gcd_hw. Site-pin differences (−468..+308 ps) make any
  SDF-fed race check unreliable.
- **Event-count domain** (`Core/XAudit/Events*.lean`, `Events2*.lean`;
  `lake exe xevents`): per-wire transition counts with min-plus timing (timed
  marked graph) over the behaviour's own monotone warps. Closed and open
  Muller networks of real-INIT n-input C-elements with delay chains stay
  binary for all time under explicit decidable obligations (`Back`/`Race`:
  own feedback hi ≤ the lo-sum of the loop back through each neighbour); ring3
  and pipe3 period bounds [135, 171] steps, both attained, via exact cycle-ratio
  certificates. Finding: at an open boundary the race margin is only the port
  route's lo plus the environment's response minus feedback hi (30 ps + env on
  illustrative bands, vs 930 ps inside). Choice (mux/steer) and bundling inside
  loops are the remaining steps toward gcd_hw.

### 13. Literature
`notes/A-lit-1.md` (async/SI/DI verification, involution model,
metastability-containing logic, arbiter theory; 40 sources) and
`notes/A-lit-2.md` (proof-assistant hardware work). Closest prior art:
ACL2 link-joint self-timed proofs (Chau/Hunt/Kaufmann/Roncken/Sutherland);
Graphiti (Lean 4, Dynamatic dataflow rewrites, ASPLOS'26) as the token-level
target; Lutsig (HOL4, 7-series LUT/CARRY4, synchronous). Nobody has
mechanised LUT-built async cells, bundled-data timing together with gate
function, or a gate-level arbiter.

## Fidelity per primitive

### Against the research GLS at 6524fa3 (probe Fid3, 2026-10-29; iverilog/Float experiments, not theorems; notes/A-fid3.md, run: `formal/tools-A/glsdiff3/run-1029/run.sh`)

Grades: A = measured on this part or fixed by a vendor document; B = documented structure or faithful physical model, unmeasured; C = unsourced assumption or known wrong.

| primitive | formal model (Lean) | research GLS (6524fa3, `GLS_MODEL=fid`) | silicon: what is known (source) | grade formal / GLS | test that would settle it |
|---|---|---|---|---|---|
| **LUT function and X** | Kleene mux tree from INIT, A6 at the root (`Core/LutTree`, `Lut.keval = kevalSpec`); hypothesis `H_mux_kleene` (a mid-rail select with equal data passes the data) | `?:` mux tree on the delayed pins (leaf-first; the order does not change values). Equal to Lean on 43,767/43,767 vectors | Structure: LUT6 = two LUT5 + A6 mux (UG474). Single-input change does not glitch (P. Alfke, comp.arch.fpga, informal, not a datasheet). Mid-rail select behaviour: no source | B / B (same model) | board: masked-pin toggle into a fabric edge counter (A-fidelity); SPICE of a pass-gate mux leaf |
| **LUT per-pin arcs** | per-pin bounded transport `[lo, hi]` then the zero-time function (`Events2Pin`, `Pure.Chan`) | per-pin transport, one SDF point per pin (`FID_LUT6`), 1 ps output sampler; `+FID_LEVEL_PS` for internal skew (default 0) | prjxray LUT arcs are flat per output; pin dependence is in site-pin delays (A-fidelity). Internal tree skew: unknown | B / B. GLS = one point of Lean's band (60/60 + 60/60) | per-pin delay ring (A-fidelity) |
| **LUT glitch / runt** | transport passes every pulse; inertial and involution channels are available (`Delay/{Inertial,Involution}`); which one is silicon is a hypothesis | every pulse ≥ 1 ps passes (transport) | no 7-series LUT pulse-rejection figure found (research f3_model.md, A-fidelity: estimated 15-50 ps from R·C, not measured) | B / B: transport is the hazard-pessimistic side; it is optimistic only for a proof that needs a narrow pulse to die | pulse-shrink experiment: XOR with a k-LUT-delayed copy into N hops and a toggle counter (A-fidelity R1) |
| **routing, buffered pips** | `Fidelity.DelayBound` per sink arc [FAST_MIN, SLOW_MAX]; Elmore `rcBound` with κ; shared corner + scatter \|ε\| ≤ κ (`Corner.lean`) | `fid/xray_delay.py`: prjxray `timing.py` RC tree (Buffer per buffered pip, Elmore over the downstream subtree, site-pin delays, fanout C). Transport ICBUF per sink. One SDF column (or `band` = one shared lerp) per run | all 3737 INT_L pips are `is_pass_transistor = 0` (A-fidelity scan of prjxray-db). prjxray's model is ±1.5% from Vivado (not silicon). Board: n=128 ring periods fall inside the summed bands (FEASIBILITY) | B / B for the band. GLS **scatter is unbounded Gaussian**, outside every κ-bounded theorem (FOR-RESEARCH §8, unchanged) | already partly done (ring periods); per-wire scatter from more rings |
| **routing, pass-transistor pips** | zero-delay alias (`H_alias`) | `PassTransistor(R)` in the RC tree (the only ones are fixed CLB site-pin aliases with `delay=null`, `res=0`) | prjxray-db: pass-transistor pips exist only as fixed tile-wire→site-pin aliases on this part (A-fidelity R2) | B / B (agree) | not separately observable |
| **MUXF7/F8** | `Core/Prims/Muxf` (PrimsComb): Kleene mux under `H_MUXF_PASS`, constant transport per arc with prjxray per-corner numbers (`XrayData`); select change with equal data and any single-input change with unchanged output glitch-free for any delays; select-rises-while-deselected-input-changes glitch forced for every admissible delay pair (≥ 16 ps fast / 22 ps slow) | `FID_MUX2`: per-pin transport, Kleene `?:` | structure per UG474; S-toggle with equal data: no source | B / B | board: D0 = D1 = 1, toggle S at ring rate, count OUT falls (expect 0) (A-fidelity M1) |
| **CARRY4** | `Core/Prims/Carry` (PrimsComb): MUXCY+XORCY with the PRECYINIT mux, Kleene, band per arc; adder agreement (512 cases), no single-pin hazard on any output, a two-pin (S0, DI0) hazard on CO0 whose order prjxray's bands allow at both corners; equal to C's Gen model except carry-in CI OR CYINIT vs the PRECYINIT mux (equal under every decoded configuration) | **per-(pin, output) transport, then the same equations** (78de9c2). E1: 60/60 exact on multi-pin random traces | MUXCY/XORCY structure (UG474); arcs per (pin, site output) from prjxray SDF. Note CARRY4 is read-once (each pin has one path to each output), so per-(pin, output) transport is what a transport cascade gives; the SDF arcs need not be additive (they end at site pins) | B / B (now agree; was GLS C) | carry-chain TDC style: launch an edge into CIN/S, sample the CO taps (standard TDC papers) |
| **FF (FDRE/FDSE) function and X** | `Core/Prims/{SeqNext,SeqFlop}` (PrimsSeq): Kleene next state (R beats CE), power-up INIT, CLR priority; `SeqGls`: research's SLICE_FFX has a violation-free run with Q=0 where every Kleene run has Q=X. Census: gcd_hw's kernel has no flops (FDRE/FDSE only in the rig, `bd_flink` in bd_mlink.v, and arb_mtbf) | `if (SR)` / `if (CE)` (default), `sr === 1` / `if (ce)` (fid): **x on SR or CE is read as 0** | an x (mid-rail or unknown) SR/CE gives an unknown next state; nothing documents a definite value | B / **C** (GLS wrong, optimistic: hides X). Fix tested: `patch/prims_x.diff` | `run-1029/run.sh` E7: F1, F2 must print x |
| **FF timing (CK→Q, setup/hold, aperture, min pulse width)** | `Core/Prims/{SeqFlop,SeqXray,SeqSync}` (PrimsSeq): each input read over its own setup/hold (recovery/removal) window, X if not constant there; Q old until cqLo, new after cqHi; on a violation X up to cqHi+res then one definite unspecified value (res = named `H_FF_RESOLVE`, no MTBF); two-flop synchronizer output definite. prjxray-db ships no fast-corner setup/hold (`H_WINDOW_SLOW_ONLY`; fast CK→Q min 112 ps vs slow-only hold 241 ps, `fast_hold_mismatch`). Not covered: clock runts / min pulse width | transport CK→Q; SDF SETUPHOLD aperture (negative SETUPHOLDs read since 666ea57) with an old/new choice and t_r = TAU_FF·ln(ap/2\|δ\|), TAU_FF = 75 ps; CK min pulse width TMPW 70 ± 20 ps | SETUPHOLD per pin in prjxray-db (Vivado numbers). Flop τ: Beer et al. ASYNC 2010, 57/51/73 ps at 130/90/65 nm; no 28 nm figure. Min pulse width: none found in prjxray-db (research could not read DS187) | B (timing as hypotheses) / C (TAU_FF, TMPW assumed) | hw/arb_mtbf-style synchroniser sweep (MMCM fine phase shift) for TAU_FF; CK runt sweep for TMPW |
| **latch (SLICE_LATX, LDCE/LDPE)** | `Core/Prims/SeqLatch` (PrimsSeq): transparency, hold, X containment; not covered: latch G/GE pins, X on the gate | per-pin transport (78de9c2); **X pessimistic** (closed + CE = x → x; CLR = x → x even when the result is SRVAL); no metastability at gate close (stated) | UG474: latch-mode storage element, gate on CK, enable CE, async SR. **No design uses LDCE/LDPE**: `bd_latch` stores on LUTs (cells/rtl/bd_latch.v header) | B / C (pessimistic, harmless today). Fix tested: `patch/prims_x.diff` | E7: L1-L3 must print 0 |
| **LUT state loop: C-element, LUT latch, arbiter q** (metastability) | B: `ArbInvolution` (`stF_runt`), `CElemInvolution.orb`; proved: a critical runt s* exists in (δ∞ − δ(0), δ∞) (`arb_eternal`). A: `Core/Delay/InvolutionLoop` (§3) proves it unique, s* = δ∞↑ − l, s* > δ∞/2 for a symmetric channel, with unbounded resolution time near it (orbit level). Float evaluation (not a theorem): s* = 0.50-0.58·TLOOP (A-fid3 §3 item 3's skew direction is wrong in this model, JOURNAL 08:26, correction pending), deterministic either side; near s* the loop **circulates a pulse train** and resolves with TAU_eff ≈ 1.2-17·TLOOP | `FID_RESOLVE` on self-loop LUTs (gen.py): runt p < TLOOP decided at **TLOOP − WIN/2** (349 of 424 ps), N(0, WIN/4) noise, t_r = TAU·ln(WIN/2\|δ\|), TAU = WIN = 150 ps (assumption). During resolution the node **holds a clean value** (default) or x (`+META_X=1`); one runt reaches fanout, echoes ignored. Multi-cell loops get no resolver | none measured. Without the resolver (`+META_OFF=1`) the GLS's own transport loop circulates the runt forever with period TLOOP (E4: Q 1124↑ 1473↓ 1548↑ 1897↓ …), i.e. the echo is physical and the "rejection" is a modelling choice | B (Lean channel family, unmeasured) / **C** (centre has no derivation; TAU optimistic under involution; clean hold hides the pulse train) | **hw/arb_mtbf**: sweep the r1→r2 skew (MMCM fine phase or IDELAYE2 taps) and record P(r1 wins): the 50% point is at TLOOP/2 (involution) or TLOOP − WIN/2 (GLS), 137 ps apart at TLOOP 424; count q toggles per race with a ripple counter (train vs single runt); resolution-time histogram for TAU |
| **BUFGCTRL** | not modelled (clock only in rigs) | transport I0→O (fid) | no BUFG min pulse width in prjxray-db | — / B | — |
| **DSP48E1** | `Core/Prims/{Dsp,DspData,DspTimed}` (PrimsDSP): ipow's combinational mode only; function exact, coarse X sound, one lumped settle band (H_DSP_LUMPED) | combinational and registered modes; still iverilog module paths (SAF) | ipow uses 6 (two multiplies, three cascaded DSP48E1 each, all pipeline registers 0; `notes/A-prims-dsp.md`); gcd_hw uses none | — / C (SAF) | per-unit exhaustive/random vectors on the routed ipow DSP cone; DSP delay vs the matched delay lines (B-ipow-cells) |

### Earlier table (2026-10-27; superseded by the 6524fa3 table above, kept for history)

(From `notes/A-fidelity.md`, `A-lut-tree.md`, `A-kleene-lut.md`. Where the two tables
differ, the one above is current.)

| primitive | model in Lean | fidelity | hypothesis | how to test |
|---|---|---|---|---|
| LUT function | Kleene mux tree from INIT | logic exact (INIT = function, proved for all k) | `H_mux_kleene`: a mid-rail select with equal data inputs passes the data, no charge-sharing dip; `H_sram` | board: masked-pin toggle into a fabric edge counter; SPICE |
| LUT timing | per-mux delays, arbitrary | order of tree (A6 at root per UG474) only affects delays | prjxray LUT arcs are flat; pin dependence is in site-pin delays (A1 slow ≤ 0.516 ns) | per-pin delay ring |
| routing pip | bounded transport [fast-min, slow-max] per sink arc | all INT_L pips in prjxray zynq7 are buffered; RC tree responds monotonically (no glitch) | band from prjxray via Elmore per sink arc (not summed per pip); shared corner + local scatter (pending) | n=128 ring periods inside summed bands |
| MUXF7/F8, CARRY4 | settle within hi (superseded: `Core/Prims/{Muxf,Carry}`, table above) | "only in datapath cones, never in control" (unchecked; gcd_hw has 857 MUXF7, 343 MUXF8, 59 CARRY4, JOURNAL 2026-10-29 08:11) | "anything before hi" | — |
| FF (FDRE) | — (superseded: `Core/Prims/Seq*`, table above) | PrimsSeq census: FDRE/FDSE only in the rig, `bd_flink` (bd_mlink.v, not emitted by bdc) and arb_mtbf; none in gcd_hw's kernel | standard setup/hold (slow corner only in prjxray) | — |
| delay model in the GLS at research 5d535d7 (superseded: see the 6524fa3 table above; CARRY4/latch early edge FIXED under fid in 78de9c2) | default: sample-at-fire (SAF) on every specify path; `GLS_MODEL=fid`: per-pin transport for LUT and MUXF7/8 (equal to Lean's per-pin transport on 60/60 + 60/60 traces), still SAF for CARRY4, latch, DSP, BUFG | default disagrees with silicon (early edges, swallows runts); fid fixes LUT/MUXF but CARRY4 still propagates edges early (23 ps after the cause through a 223 ps arc) | — | FOR-RESEARCH §8 |

Note: prjxray-db's `timings/*.sdf` triples are (FAST)(SLOW), not rise/fall;
a standard SDF reader misreads them (A-fidelity).

## Findings for the main project (to verify, not confirmed defects)
- **C-element own-feedback obligation, unchecked by the flow** (two shards,
  independently). A's `xaudit` flags C-element glitches in a 3-stage pipe
  when a cell's own feedback is slower than a neighbour's response; C (track 8
  Muller timed, `H_FB_BEFORE_INPUT` / `FbBound`: feedback hi < lo-sum of each
  neighbour loop, strict) derives the same bound and finds it
  placement-dependent: the shortest LUT-to-LUT route of 11b fails it, the
  seed-1 route passes. No tighten.py rule checks it. On routes (C-10f, [C] with
  per-instance Lean certificates `Timing/RtFb*`): real on bare Muller rings (slowE
  4-12 of 64 stages fail on all 8 seeds, worst −116..−231 ps; feedback on pins 1-3;
  C-10f2's rerun with the xMUX hop gives 1-8 fails per seed, WIP) but not reached on
  the shipped gcd_hw kernel (4 seeds, worst slowE +234 ps); the rig's `urig.uenv1`
  fails it under the band on seeds 2 and 4 (numbers in track row 5). B (PinAssign):
  the router puts C-element/latch feedback on the slowest site pin in 12/36 fixture
  pins and 24/64 muller64 stages.
- **The research GLS's LUT delay can propagate an edge early**
  (`notes/A-gls-compare.md`, `tools-A/gls-compare/run_all.sh`). iverilog
  specify paths on `SLICE_LUTX` behave as "sample at fire": a change at t
  schedules an update at t+d that copies the function value when it fires,
  with no cancellation (fits 140/140 random traces; inertial 48, transport 4).
  An edge following an earlier change within d arrives early (reproduced: a
  rise at 1130 ps seen at 1244 ps through a 124 ps arc; down to 4 ps in the
  probe). GLS bundled-data margins can therefore be optimistic for glitchy
  data cones. Not measured: how often in a routed design. The GLS's annotated
  and baked builds also treat wire pulses differently (LUT-like vs transport).
- X-propagation of the GLS LUT/MUXF7 models equals Core `kevalSpec` on all
  43,767 vectors tested; bd_c2 single-input flips clean in both. bd_c2 a,b
  01→10 at q=0: Lean says hazard (X); the GLS shows a sharp skew threshold
  with a clean flip, and endless oscillation with a transport feedback wire.
- The research GLS's `SLICE_LUTX` builds the LUT mux tree with A6 at the
  leaves; the silicon has A6 at the root (UG474). Harmless for logic values,
  differs in timing (A-lut-tree).
- **bd_arb header: "a tie is resolved deterministically" is not true for a
  same-sense tie.** Both requests rising together from idle is a static hazard
  on q for either held q (`LutAudit.arb_tie_from_idle_hazard`; shard B 7a
  reached the same conclusion independently in timed form). Same-sense
  near-ties should be in the MTBF experiment (cells/verify/MTBF.md).
- **The losing grant can pulse without metastability**
  (`LutAudit.arb_grant_near_tie_runt`): q rising while r2 rises, with routing
  skew between the q branches. A2 = C(g2, A0) absorbs it, but bdc/emit.py's
  `won = g2 | ack` drives `index` directly, so index sees the pulse. Now checked
  on gcd_hw: shard C's 10i finds the grant-fork runt live on 32/40 routed bd_arbiter
  instances (up to ~1.2 ns at SLOW_MAX), and 10j proves it never breaks the handshake
  on the 36 routed gcd_hw arbiters at 4 corners (`Timing/GrantFork*`, per-instance
  kernel verdicts, under H_CAUSAL_PATH and H_FF_DRAINED); RuntAck checks 288/288 ack
  and 304/304 index rows (audit `f4696cc` CONFIRMED; one corner per row, no band;
  passes depend on server latency and H_FF_DRAINED; routes not the board bitstreams).
- **bd_mux: three obligations the RTL header does not state**
  (`EnvFast/Mux*.lean`, notes/A-envfast-2.md): return-to-zero (the previous
  token's x_ack/y_ack fall before the next z_ack rises; shard B's H_MUX_RTZ,
  found independently); select held until ctl_req's fall has passed the join
  LUT uj1 (the header says until ctl_ack falls); fork conditions on the z_ack
  and ctl_req branches. Each is shown necessary. bd_merge with its data mux is
  sound under exclusivity and the matched delay; an earlier `selFast`
  obligation is withdrawn (it only bites while the output window is closed).
- Shard B (7b): the bd_arbiter A0 hold relies on a fork ordering H_A0_FORK
  (A0's fall must reach ua2 before A0 → ustate → q → ugrant → g2 does). It IS
  checked by the flow's rule J (`cells/verify/arb_fork.py`; B corrected its earlier
  "unchecked"); 7g proves rule J's condition exact in the box version, and rule J is
  optimistic only by ignoring per-pin site-pin delays (up to ~0.5 ns, not in
  nextpnr's SDF; audit `71ee3e86` CONFIRMED). B proposes rule J'
  (`notes/B-arb-a0fork.md`).
