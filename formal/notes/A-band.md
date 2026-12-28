# Job 3: races at the board's measured band (shard A, 2026-11-29)

PROGRAM.md (resumed 2026-11-29): "Once the board has measured delay bands, prove designs correct for those bands
(margin in g / kappa); a proof for a band has to cover that 7.7 % movement of the operating point."

## The band, as a hypothesis

- **The measurement** (claude/board 8341695231):
  - item 36 tonight: LUT-only rings x = 0.228 / 0.233, CARRY4 y = 0.36 / 0.37, MUXF7 y = 0.32, each +-0.01; per-ring
    fit residual median 0.89 %, p90 3.15 %, max 5.57 %;
  - the August 128-ring route re-run: every ring 7.7 % faster than in August (one factor 0.9229).
  - Research's position p of an arc: d = FAST_MIN + p (SLOW_MAX - FAST_MIN).
- **The rewrite** (`tools-A/band/band_1129.json`, `pin_band.py`): every decoded arc is rewritten so that Spec's corner
  c walks the die from tonight (c = 0) to August (c = 1).
  - LUT / wire / site-pip arcs: 0.222-0.236 tonight, 0.282-0.294 in August.
  - CARRY4 and MUXF7: their measured window tonight, times 1.0835 for August.
  - MUXF8, FF, DSP48 and RAMB18 were not measured; they keep the whole prjxray band at every corner.
  - kappa is the within-die scatter around the measured position.
- **In Lean** (`Formal/Target/BandPin.lean`, check.sh OK): `adm_pin` / `adm_full` say what `Adm` means on a rewritten
  arc, and `wf_rearc` that the rewritten net is well formed. `HBand := Behaves` on it. B's race lemmas are generic in
  the net's arcs, so on the rewritten net they speak about the measured band.

## The races bounded, and how each tool was checked

All five tools are untrusted extraction plus arithmetic; the race logic is B's Lean (SettleAll / ChainHold / SteerSettle).

| race class | tool | checked against simx (deterministic, every arc at the measured band) |
|---|---|---|
| steer settle (condition before request) | B's steersafe.py | B's own validation (bound <= adversary's first failure, B27 / B32) |
| output capture | B's outsafe.py | -- |
| RAM port setup | tools-A/race/ramsafe.py | dot2 s2: bound +513 ps, simx 517 ps. The first version missed the BRAM clock routing (~1 ns); simx caught it |
| link hold (rule H) | tools-A/race/holdsafe.py | item 47 v13, 88 stages: no data-side violation. Enable side 2-3 ps under simx (simx clamps zero hops to 1 ps). A walk crossing C-elements was unsound (~290 ps); removed |
| link capture (rule I) | tools-A/race/capsafe.py | item 47 v13, 2616 events: data <= 4 ps late (the clamp); close never later than simx. Its capture condition omits the latch's feedback window, which A74 showed matters (up to one loop optimistic); the Lean CloseRace instances carry it |
| RAM port setup, arbitrated ports: the grant race (Lean: `RamArb.arb_setup`, A82) | tools-A/race/lean_ramarb.py (five launches per port: a0 / a1 / b0 / b1 / host) | worst-mix simx on two races (data side S, clock side F, corner 0, kappa 1/20): DI setup +897 / +661 ps beyond the widest check, above the bounds +248 / +41. ramsafe.py had called every arbiter claim an empty race under a premise the grants break (A82) |
| RAM clock-to-out (load capture latch; Lean: `RamCo.co_safe`, A79; link readers: `RamOpen.open_safe`, A81) | tools-A/race/ramco.py (A74), lean_ramco.py (A79), lean_ramopen.py (A81) | 7 routes, injection on CLK -> DO under the bound's worst mix (cocheck.sh): first failure 34 ps to 1.4 ns above the bound. The first version (no feedback window) failed 17-43 ps INSIDE its bound on share_test_2 s1; fixed |

`tools-A/race/bandscreen.sh MDIR OUT` runs them all on a decoded route, whole band and measured band.

## Coverage, and what is missing

- **Bounded on every route screened so far:** steers and RAM port setup (A43, A44, items 44 / 45). Arbitrated ports'
  grant races only since A82 (ramsafe assumed them away). The output capture
  is bounded on few routes; the bench reads out0 >= 24 ns after its request, so it is not a board race.
- **Partial:**
  - link holds: 70-95 % of stages bounded plain, more under rule H's own premise. Mux / merge-fed links are not
    bounded: their release crosses an acknowledge C-element whose value at the launch the walk cannot establish.
  - link captures: same-pipe stages only (8-12 of 75 on item 47 v13).
- **Not covered:** C-element and join hazard freedom, arbiters (control merges), RAM hold. (Loads read by a link stage
  directly are in Lean since A81, `RamOpen`.)
- **Mux selects** (A95, 2026-11-30 00:55 UTC): lean_steerrace.py states a 2-way mux join's select race (select latch against the
  select link's request line). Under the Lean premise most bound negative even at kappa 0: 7 of item 53c's 8
  weakest, with collatz s1's proved at +4 ps. The Lean premise lets the select latch's data source (the previous pipe
  stage's latch) change until just before the control rises. So these races rest on the select link's own bundling,
  which research's corner audit checks (tighten.py rules D / E / I). The screen's latch-held term counts only the
  control's paths.
- **The steer screen's premise** (A93): steersafe.py takes an opened operand latch's data PIN as settled at the launch;
  lean_steerrace.py takes the pin's SOURCE as stable from the launch and counts the routing. bd_link.v's
  req-leads-data means the cells do not give the screen's premise. `steersafe.py --srcroot` runs the screen under
  the Lean premise (compare and feeder terms only). On 61 v14 routes, 18 bounds drop; one, branchloop s2, falls below
  kappa 1/20.
- **Calibration on silicon** (A94, board item 54): on the races silicon lost (ucond_br5 / br6, per audit T221's
  GLS), the steer screen's kappa-0 bound sits 211-378 ps below the die's margin (one line element too pessimistic),
  and the Lean bound at kappa 1/20 is two elements too pessimistic. Formal's draws (research's draw model) broke at the step silicon broke.
- **RAM band position** (A73 / A74): `ramsafe.py --ram-y` and `ramco.py --ram-y` price the RAM's setup checks and CLK ->
  DO at band position y, with everything else at the measured band. `lean_ramrace.py --ram-y` makes the setup races
  Lean instances at y (A77: Formal/Band/Inst/RamY/, 18 files). At y = 0.5 / 0.35 every A73 port is proved except
  share_test_2's (refused shape). At the widest checks gather s1's X0Y18 port is not proved at kappa 1/20 (-19 ps). In y terms the setup race is the thinner one: it
  tolerates 0.32-0.45 of error on DI pins, against clock-to-out's 0.72-1.0. These tolerances are about the routes
  as built, with lines sized for prjxray's widest values. For a route whose lines are re-sized at a priced y they
  are extrapolations, not bounds: rebuilding moves placement and routing too (A86; A79 / A81 corrected in place).
- **Lean-checked, per race class** (generic theorem, then generated instances; arcs on band revision b; kappa
  1/20 unless stated; the corner range cut into 4 slices; premises are each port's / steer's own handshake facts):
  - **RAM port setup, arbitrated ports** (`Formal/Band/RamArb.lean`, `tools-A/race/lean_ramarb.py`, A82): item 44's
    110 grant races (thinnest +430 ps) and the v14 routes' 60 (thinnest +89). Untrusted over 46 routes: 400 races,
    all positive, thinnest +41 ps. The b-case premise holds the requestor from its fastest arc into q's LUT before
    q's turn (causality); holding it only from the turn made three races look negative (A82's correction note).
  - **RAM port setup** (`Formal/Band/RamSetup.lean`, `tools-A/race/lean_ramrace.py`).
    - A47: dot2 s2's thinnest port, 148 ps, and also at kappa 2/25 with 8 slices.
    - A50: 135 (port, launch) pairs on 23 of the 30 board-item memory routes; thinnest 167 ps (iir host write).
      24 pairs are empty races and 17 are refused (payload LUT decided by several stable sources).
  - **Steer races, rule E** (`Formal/Band/{TabMem,TabStable,SteerRace}.lean`, `tools-A/race/lean_steerrace.py`).
    - A51 / A52: the weakest steer of board items 38 / 40 / 42 / 43 / 46 / 47 and of 41 of the 47 item-44 / 45 / 46
      routes with steers.
    - Thinnest: item 46 unpadded's latch-fed steer, 71 ps.
    - 6 are refused (DSP48 in the cone). Item 37 has no proof (-994 ps).
  - **Link holds, rule H** (`Formal/Band/{HoldRace,HoldRace2}.lean`, `tools-A/race/lean_holdrace{,2}.py`). Each
    chains the ack walk holding the senders' controllers (TabMem), the sender latches holding while closed
    (CtlChain.hold_mem), the data path, and B's LatchHoldPin.latch_close_pin.
    - A54, a latch fed straight from a sender latch: the two or three tightest on every board item's route.
      Thinnest: item 38, 93 ps.
    - A56, a latch fed through a compute with tied senders (TabStable for the cone): the two tightest on 8 board
      routes; item 38 has none. Thinnest: item 37, 695 ps.
    - Not handled: latches with an untied sender, several data pins, or cones that reach a boundary or a DSP48.
  - **Matched delay at an operator's output link, rule A at the latch** (`SteerRace.steer_safe` with a latch LUT as
    the reader, `tools-A/race/lean_caprace.py`, A58): the tightest latch bit of v14's and item 42's add stages, 16
    instances; thinnest v14 uaddi0 from ulink_n10__1 with m36 carry, 408 ps. Control at kappa 1/5: instOK = false.
  - **Untrusted: the same race over all bits** (`tools-A/race/capsafe.py --joins`, A57):
    the stage opens only after its data has settled; the walk crosses the joins between the two controllers under
    "no token in flight". Per latch (`--perbit`: each latch's enable against its own data), v14p collatz's add stages are at 0.125-0.154, item
    42's at 0.27-0.36; the tightest bits are Lean-checked (A58). The close
    deadline: simulation only (`tools-A/race/capscreen.sh`, targeted adversary + injected-delay negative control).
  - **Link captures, rule I** (`Formal/Band/CloseRace.lean`, `tools-A/race/lean_closerace.py`, A62): three TabMem walks
    chained at the four-phase events, then TabStable and latch_close_pin. The tightest bit of 19 stages (v14 and item
    42's add stages; items 37, 43, 47 v10). Thinnest: item 37, 323 ps. It carries a premise on the upstream's high
    time, which item 42's uaddi0 stage from ulink_n10__2 misses at corner 0 in simx.
    - A69: the 49 stages behind control merges (arbiter premise in walk 1): 718 of 736 in Lean.
    - A67: 622 of the 669 no longer assume the upstream's high time (close_safe_a / _ma derive it from walks 1 + 2).
    - A66: 669 of 736 (each upstream latch with its own enable delay); thinnest 181 ps (item 47 v10).
    - A65 (supersedes A62 / A64's premises): every board route, 665 of 736 capture pairs, tightest latch bit each.
      Premise roots are required on their own windows only; muxes and merges are handled with a premise (the other
      arm idle, the select held). Thinnest: item 47 v10's trueResult_14 stage 1 at 7 ps. 49 pairs are not reached
      (arbiters).
  - **Not yet in Lean:**
    - link captures with the data straight from a latch; DSP-fused stages;
    - the output capture;
    - arbiters and joins.
- So no route is PROVED correct at the band. What exists is: every race formal can bound, bounded, with the thinnest
  named.
- The piece that would close it is THE goal's open S2 / S4 (every capture certified, the list proved complete). It is
  parked by the owner.

## Results so far (FOR-RESEARCH)

- A43: items 46 / 47 and v13 dot2 / fill / gather / memsum s2, whole band against measured band.
  - Thinnest: item 46 unpadded's latch-fed steer, 0.000 -> 0.097. The adversary first fails at 0.15 at the measured
    band.
  - v13 fill / dot2 RAM ports: -0.034 / -0.000 -> 0.084 / 0.092.
- A44: board item 37 has no structural proof for its loop steers (-0.033 at the measured band). The adversary finds
  no failure up to 0.20 there, with xor19 or with its own judge's points.
- Item 44 (50 routes) and the newly landed v12 routes: in progress.
- A87 (flow v14 farm parts, 106 routes): every route rebuilt SAME. Every thin plain RAM port and every arbitrated
  port is in Lean (RamV14, RamArb). Board items 53 / 53b / 53c (A89 / A90 / A95): steers, RAM setup and
  clock-to-out in Lean, mux selects not.
- A93 / A94 / A95: the premise gap, the silicon calibration and the mux selects, above.
- A96: the store-token A/B (v14st2), 16 routes SAME. In Lean: 139 of 140 grant races, the token steer on all 16, and 22
  of 24 ring mux selects.
- A97: the fusion-cap A/B (v14fc8), its first 10 routes SAME, nothing thin.
- A98: two RAM ports for in-place controllers (research's plan). The token-level ordering is in Lean (MemOrder2: no
  collision and sequential loads under NoRAW, at any TOKLINK depth). The read-to-write collision window is a new
  timing race, not yet bounded.
