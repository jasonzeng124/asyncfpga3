# M5c part 2: the rest of the corner sign-off in C++, retargeted to v34 (the pin, then v34.1a)

This is a helper run on 2026-12-23, from about 17:00 to 22:30 UTC.
- Branch: `npnr-m5c2`, local and never pushed, made from `npnr-m5cx` (fd0ec0f7: part 1 + the M5b trial merge) in the
  worktree `runs/m5c2/npnr`.
- Bulk output: `runs/m5c2/`, which is not backed up.
- Scripts and these notes: `scratch/m5c2/`.
- Predictions were written before each run, in `scratch/m5c2/PREDICT.txt`, and are scored in section 6.

STATUS: final, 2026-12-23 evening. Branch head: 2fac8901 (npnr-m5c2, local).

**What part 2 delivers.** Every item of part 1's section 4 is either done and checked against research's Python (the
v34 pin, then v34.1a for the final code on test_memory_10 rounds 1-4 and countloop rounds 1 and 4), or written up
below with what is missing:
- items 1-3 (rule C's c_pair / dominates / X-relative credit, C / Ch (b), rule S's station credit): done;
- item 4 (A'j under the twin: walk_derive, credit_paths_ok, the aj_dip records): done;
- item 5 (the join dip gate in the round) and item 6 (the in-process round under the sign-off): done, but a checkout of
  v34.1a is still refused until npnr-m5d's parts are merged (section 4);
- item 7 (direct reads): audited; the prices were wrong under the sign-off and are fixed (text only);
- item 8 (rule F's side tap): research landed it as ftap_late in v34.1a (c100d8aad5), the reference since 18:45; the
  compat build now reads it LATE as the flow build does (the `#if` keeps the pin's MIN read for old records);
- part 9 of the pin (ixtwin): cannot be written on this branch (it needs part 4's `_leg_pins`); the plan is in section 4.
- the one row that differs from v34.1a on the routes checked is a rule Ix gating row on countloop r1, part 4's (M5d);
  the C++ is the stricter (it fails closed).

## 1. The reference

**The v34 pin.** Research pinned v34 at `claude/research` 5b6a08845e mid-run; the coordinator retargeted part 2 from
sosize v2 (a3cb05fa07 + patches) to it.
- The tree: `runs/m5c2/res34`, a detached worktree of asyncfpga3 at 5b6a08845e, made from `runs/r34/res` (which stays
  read-only). It is a separate worktree because the pin's skew.py compiles `_walkc` into its own `__pycache__`.
- What part 2 owns of the pin: parts 6 (sosize v3), 7 (derive_ro), 9 (ixtwin), everything under the twin, and section
  4's items 5 and 6. Parts 4, 5, 5b, 8, 10 and F4 are the M5d helper's (npnr-m5d).
- For the sizer, the pin's signoff_size.py, signoff_joindip.py, signoff_netsplit.py and size_step.sh's rule lines equal
  sosize v2's. Its signoff_audit.py adds ixtwin (a no-op without part 4) and B's gate list (the verdict tool's). Its
  corner_audit.py adds derive_ro (A'j's request-walk derivations made with req_only, as the walks were).

**v34.1a.** At 18:42 research landed v34.1a, `claude/research` c100d8aad5 (rule code 38b998c0e8d1), and the coordinator
made it the reference for every row recorded from then on; rows recorded at the pin stay valid except rules F and Ix.
- Of the files the round reads, it changes only tighten.py (ftap_late: rule F's side-tap fall candidate at LATE, the
  subtraction still at MIN, as this branch's flow build already read it) and corner_audit.py (ixrow v2's strict fall
  check, audit T273 B1-4: part 4, npnr-m5d's). I checked every file of the round's hash list: the other 15 are the pin's.
- The tree: `runs/m5c2/res1a`, my detached worktree at c100d8aad5 (`runs/r34/res1a` is read-only, and skew.py builds
  `_walkc` into the tree). `ref34.sh`, `cmp34.sh` and `round34.sh` take REF=1a (the default) or REF=34 (the pin).
- v34.1b (about 22:00: racehole's race patches, probably CARRY4 DI arcs in xray.sdf) is not part of this run.

**The routes.** Part 1's routes had all been deleted, so:
- Step 0 rebuilt test_memory_10 (`runs/m5c2/tm_ref`, KEEP) with M5's lane (`scratch/m5c2/lane_m5c2.sh`: tc/m5 sha256
  844657a2f1dda43a, research `runs/m5/res` 08a7630309, size_step 7a3c4ff0, NEXTPNR_SIZER_XRAY_KEEP=1, so the step
  runs research's Python and every round keeps its nextpnr.sdf): rc 0, 332 s wall.
- Against tm_p's recorded md5s (`runs/m5c2/tm_ref_vs_tm_p.txt`), everything is identical (the final SDF 02b162cd, the
  fasm, both routed JSONs, xray.sdf, every round's nextpnr.sdf, xray.inproc.sdf, soak SDFs, rounds 2-4's routed.json,
  arcs.tsv), except:
  - the .bit: its header embeds the absolute frames path, which differs with the output dir; the fasm is identical;
  - round 1's routed.json: 473bbce3, against the recorded be940e57. be940e57 is M5b's EDITED json (tm_r1_dead: one LUT
    INIT in umem_controller1_uport made independent of I5), written over tm_p's file at about 10:08, before part 1's
    reference ran on it. 473bbce3 equals M5b's own rebuild of that round.
- So part 1's ref2 tm_r1 ran on the edited json. Checked: the merged build against ref2 tm_r1 matches every row of
  every run at both corners except Ch umem0, -34 ps in each of the 66 SLOW runs and -8 ps in each of the 67 FAST runs,
  which is exactly R1's a115_raw (the raw arcs keep the A6 arc the edit made false).
- countloop: M5's cl_fk rounds are pruned (no nextpnr.sdf) and their in-process xray SDF predates xray_delay.py's
  FAST_MAX comments, which the sign-off reads (`signoff_audit: ... has no FAST_MAX comment`). My first rebuild
  (`runs/m5c2/cl_ref`, cl_fk's settings: NEXTPNR_SIZER_INPROC=1) kept no nextpnr.sdf either (the in-process round writes
  it only on request), so it was pruned and rebuilt as `runs/m5c2/cl_sdf` with NEXTPNR_SIZER_SDF=1 added: rc 0, 538 s
  under the lock, 4 rounds (short 47 / 9 / 15 / clean), final SDF acb61192 as cl_ref's, and rounds 1-4's routed.json
  identical to cl_ref's (the SDF switch changes no route).

**The reference runs.** `scratch/m5c2/ref34.sh ID`: the pin's xray_delay.py on the round's routed.json / nextpnr.sdf,
then the pin's signoff_size.py (through `scratch/m5c/so_dump.py`, which dumps every audit run's rows) at SLOW and FAST
at once, with size_step.sh's environment, then merge_rules.py and `signoff_size.py --dip-gate`.
- At the pin: tm_r1-r4 (`runs/m5c2/ref34/tm_rN`): xray 13-15 s; SLOW 218-300 s user, FAST 253-365 s user, about 850 MB
  each; and tm_r1 with a dip carried in (`ref34/tm_r1_dip`).
- At v34.1a: tm_r1-r4 (`runs/m5c2/ref1a/tm_rN`, 245-330 s wall per corner) and countloop r1 and r4 (`ref1a/cl_r1`,
  `ref1a/cl_r4`: 590-805 s wall and 3.1-3.4 GB per corner).
- tm_r1's xray SDF is 5233d187, as part 1's `ref2/inputs.md5` has it, at both revisions (xray_delay.py is unchanged).

## 2. What changed (npnr-m5c2, on npnr-m5cx fd0ec0f7)

| commit | what |
|---|---|
| b46e2503 | merge npnr-m5b final (fa4b9d09). One conflict (Engine::one: the MIN twin and R1's false-arc weights), a union. |
| 2cd76f19 | items 1-3: rule C / Ch / S credit; the false arcs twinned; rule F's compat read a `#if` |
| 4a5881a6 | item 4: A'j under the twin; jd/; the in-net split's candidates |
| 02ea4237 | items 5, 6: the round under the sign-off, with the join dip gate |
| 39dce363 | item 7: the prices at MAX under the sign-off |
| f5048306 | the negative control so_dip_plant (test builds) |
| cde878cd | rulec_signoff.h's head comment (comment only) |
| 00d6b956 | the round's refusal text names the pin once (text only) |
| 2fac8901 | v34.1a: the compat build reads rule F's side tap LATE (ftap_late); the round's hashes are c100d8aad5's |

**Items 1-3 (2cd76f19), rulec_signoff.{h,cc}, rulec_ctx.h, rulec_verdict.cc:**
- `SoCRec` / `SoCMap`: rule C's per-start records (the Python's c_pair tuple), made in rule_bc by `so_c_pair` (a replay
  on so_pwalk / so_chain; bridge_credit when n > 1; the X loop from the last shared node back, `SoTwin::dominates`, and
  the X-relative value `shortest_MIN(X -> tail) - longest_MAX(X -> clk) - d`), and attached to the C and Ch rows.
- `SoTwin::dominates(s, x, tail, clk)`: x on every path from s to both pins in the all-arc graph, no storage expanded but
  s, memoized.
- so_b_value's C / Ch branch (best start by (value, name), credit = best - min d; Ch credited only when its text says
  "(best + delta "), and its S branch (station_credit: each part takes its line's rule C credit; (b) is the worst part).
  Rule S keeps its parts on the Row.
- R1's false arcs (rule Ch's raw arcs) are twinned too (`twin_dead`): under the sign-off hold_delta reads them at MIN.
- Rule F (research's answer): the flow build reads the side tap's fall candidate LATE. One compat-only switch,
  `RULEC_SO_FTAP_LATE_COMPAT` in rulec_ctx.h: 0 is the pin's MIN read, 1 (the default since 2fac8901) is v34.1a's
  ftap_late, the same read as the flow build.

**Item 4 (4a5881a6), rulec_aprime.cc, rulec_signoff.cc, rulec_engine.cc:**
- Under the sign-off (the pin sets corner_audit.DIP_CAPTURE when it installs the twin), the A'j unit records each sized
  row's `aj_dip`: its (launch, capture) pairs with int(m), int(m_own), the data and capture arrivals and the capture
  events; per launch, the request walks' derivations without and with the credit floor; the credit inputs, each with its
  launches' derivations; the credits refused; the failed derivations.
- `walk_derive` re-reads every in-edge of a node as LevelEngine::run used it: a crossing seed's inputs are its stop's
  in-arcs from the level before (an AND node: all of them, plus the floor as an "f" leaf; a req_only walk's link C node:
  its request pin alone); a pin inside a level, its early-graph in-arcs from pins of that level the walk expanded. A
  node whose arrival is not the minimum (maximum, for a join) of its inputs fails the derivation, as the Python's
  ValueError does. The own and cred derivations use req_only (derive_ro, part 7); the credit launches' derivations use
  req_only only for forward-ancestor launches, as the Python.
- `credit_paths_ok` (A115 Q2) refuses a sibling credit unless its conditions hold on every path of the credit walk's
  derivation. This changes rows (the floor), not only the record.
- The base run writes signoff_size.py's `jd/<corner>/twin/result.json` and `jd/<corner>.tsv` (key, rule, status, a, b;
  ints at both builds, since joindip reads them with int()), and keeps the in-net split's candidate pairs: the E
  records of its rows, every check() record and its replayed pairs with nok. `rulec_size --signoff` writes both.

**Items 5 and 6 (02ea4237), rulec_round.cc:**
- `run_so`, one corner of size_step.sh's rule at the pin (both corners at once): MIN and MAX SDFs from the in-memory
  four-value xray text (so_write_corner), the graph from MAX, the MIN twin, guards 1 / 1, a_frac 0, a_min 0, RAM guard
  0, T_CO at MAX, rule J at MIN and MAX, the in-net split (research's signoff_netsplit.py, run as a subprocess on the
  candidates of a base run of its own), the previous round's `ST/dip.tsv`; the sizing; jd/ from the base run.
- After merge_rules, the join dip gate exactly as size_step.sh runs it (research's `signoff_size.py --dip-gate`, a J!
  row when it does not run).
- `REV34`: the pin's rule-file hashes (c100d8aad5's since 2fac8901). size_step, corner_audit, ca_fast, tighten, skew,
  _walkc and station_row differ from a3cb05fa07 + R1's; signoff_size, signoff_audit, signoff_joindip, signoff_netsplit
  and auto_size are added.
- **A checkout of v34 is still refused** (RoundUnsupported, so nextpnr runs research's Python step): parts 4, 5, 5b,
  8 and 10 are npnr-m5d's. `V34_ALL_PARTS` flips that when the branches merge. A checkout of a3cb05fa07 + R1 still gets
  the band round, unchanged. `rulec_round --signoff` runs the sign-off round for tests, without the revision check.

**v34.1a (2fac8901), rulec_ctx.h, rulec_round.cc.** `RULEC_SO_FTAP_LATE_COMPAT` defaults to 1. REV34 holds
c100d8aad5's hashes (corner_audit.py 44654409, tighten.py 98f6c784 by md5; the rest the pin's). A checkout of
c100d8aad5 is refused until npnr-m5d's parts are merged, as the pin was; the pin itself is now recognised and refused by
name ("its rule F reads the side tap at MIN as a fall candidate"). Measured with SZ_R at c100d8aad5 (both
`runs/r34/res1a` and my worktree): rc 3, UNSUPPORTED (parts 4, 5, 5b, 8, 10); at the pin: rc 3, UNSUPPORTED (rule F); at
a3cb05fa07 + R1: the band round, rc 0, short 4 on tm round 1. With `V34_ALL_PARTS` set true (a scratch build, not
committed) and the revision check on, SZ_R at c100d8aad5 takes the sign-off round ("research files of c100d8aad5
(v34.1a) checked: yes") and writes the same cur / corner / merged sizes, negative_sized, jd, joindip, dip.tsv, chains
and status as the `--signoff` test run on tm_r1.

**Item 7 (39dce363), rulec_price.cc.** The audit of part 1's list:
- Rule I's close: the C++ sums `latch_enables(ctl, EARLY)` + `min_out(EARLY)`, which is tighten's arc_later read (MIN
  under the sign-off); `en_late` gives only the pin set. Right.
- aprime's `en_of` and the verdict's controllers read latch_enables for pins only. Right.
- Rules K and L have no C++; the round refuses bd_link_dc. Unchanged.
- The prices were wrong: median_hop and chain_link_costs read `edges` / `early_edges` directly, which the twin leaves at
  the corner's MAX (it twins only what the walks are handed), and the C++ read EARLY (MIN). Now LATE under the sign-off.
  Measured on tm_r1 SLOW: rule A's "want N (P ps/link, own chain)" text went from 478.786 / 497.143 to 580.071 /
  601.071 ps/link; the Python's tighten.log says 580 / 601. Text only: every (b), how text, sizes.vh and
  negative_sized are unchanged (rerun, all runs, both corners).

## 3. Check results

All on the compat build (the standalone `rulec_size` / `rulec_round_compat` of each commit) against research's Python
on the same xray SDF, unless a line says otherwise: the checks against v34.1a (c100d8aad5, the final code) first, then
those against the pin (5b6a08845e), which stay valid for every rule but F and Ix. `cmp34.sh ID "slow fast" TAG` is the
sizer check (every run's rows by `cmp_runs.py`, the jd records by `cmp_jd.py`, sizes.vh, negative_sized, the merge,
research's dip gate on the C++ jd); `round34.sh ID TAG` is the round check.

**v34.1a (2fac8901) against c100d8aad5's Python, tm_r1** (`ref34.sh` REF=1a, `runs/m5c2/ref1a/tm_r1`; xray SDF the
same 5233d187; 328 / 328 s wall per corner):
- c100d8aad5 against the pin on the same route (base runs): 7 rows move at each corner, all rule F and all down, e.g.
  ucmpi0.udly 3698 -> 3509 (SLOW) and 1676 -> 1597 (FAST), the same values the flow build gave at the pin; sizes.vh
  and negative_sized are unchanged (no F row binds on tm).
- `cmp34.sh tm_r1 "slow fast" a1`: SLOW 66 / 66 and FAST 67 / 67 runs matched, every row of every run equal in (b) and
  how text (F included, in "other"), the jd records and jd tsv equal, sizes.vh / negative_sized equal at both corners,
  the merge equal, the pin's dip gate on the C++ jd equal.
- `round34.sh tm_r1 a1` (compat round): everything equal (cur sizes, each corner's sizes / negative_sized / jd, merged
  sizes, gated negative_sized, joindip, dip.tsv, chains, short 3), but the candidate list (25 vs 30, below).
- `round34.sh tm_r1 a1F` (the flow build's round): sizes, negative_sized, merged sizes, the gate's outputs and chains
  equal the Python's, rule F included now. Its jd tsv differs in rule J's (b) only, by 1 ps (2 rows at SLOW, 4 at
  FAST: e.g. J uarb0 c1, the Python's 1022 against the flow build's 1021), the flow build's full precision; the gate
  reads the same verdicts.
- tm_r2-r4 at c100d8aad5 (`ref1a/tm_rN`, one corner after the other, 245-330 s wall each): `cmp34.sh ... a1` and
  `round34.sh ... a1` give the same as on r1 on every round (69 / 76, 65 / 70, 65 / 70 runs matched; status short 16 /
  11 / 11 as the Python's), but the candidate list.
- countloop r1 at c100d8aad5 (`ref1a/cl_r1`, 804 / 771 s wall, 3.4 GB per corner; the C++ 36 / 39 s, 690 MB):
  - `cmp34.sh cl_r1 "slow fast" a1`: SLOW 242 / 242 and FAST 239 / 239 runs matched; every row of every run equal in
    (b) and how text (A 7260 / 7170, E 22506 / 22227, J 2420 / 2390, other 81796 / 80782; countloop has no B, C, Ch or
    S rows); the jd records equal (10 A'j rows, 52 derivations), jd tsv equal (10 A'j and 471 other rows); sizes.vh
    equal at both corners and merged (282 defines); the pin's dip gate on the C++ jd: joindip.tsv (10 rows) and dip.tsv
    equal. No A'j site on countloop has a sibling credit either ("sibling from" appears in neither report).
  - One difference, rule Ix (not an audit-run row: a gating row of the verdict): the C++ adds
    `Ix -463 Ix bridge_i.udut.ulink_n40_folink.ctl.u.u unfixable` at SLOW (so in the merged and gated negative_sized).
    The C++ rule_i_cross is a3cb05fa07's: close >= 7486 ps against data <= 7949. c100d8aad5's ixrow v2 (part 4,
    npnr-m5d's) re-derives the rise and fall legs as one-edge walks (formal A116) and gets close >= 10602, margin +2653,
    COVERED. The C++ is the stricter of the two, so it fails closed; it is the expected gap until the M5d merge.
  - `round34.sh cl_r1 a1`: the same: everything equal but that Ix row (status short 39 against the Python's 38) and the
    candidate list; 57.8 s wall, 1.65 GB, for the whole round.
  - `round34.sh cl_r1 a1F` (the flow build): the same Ix row; FAST sizes and negative_sized equal; at SLOW one tie
    broken the other way (ulink_n44__0: uack 2 / sdelay 1 where the Python has uack 1 / sdelay 2, the same total), so
    the merged sizes and chains differ there; jd tsv rule J (b) 1 ps lower than the Python's on 3 / 6 rows. Both are
    the flow build's canonical order and full precision (part 1's item 9), not the sign-off.
- countloop r4 (the lane's last round, clean under the band rule; `ref1a/cl_r4`, 589 / 596 s wall per corner):
  `cmp34.sh` and `round34.sh` equal in everything (223 / 225 runs matched; status short 30 as the Python's; no Ix
  difference on this round), but the candidate list; the round 37.0 s wall.

**Against the pin (5b6a08845e).**

**Rules C / Ch / S (2cd76f19), tm_r1:**
- SLOW 66 / 66 runs matched (1 base, 63 sensitivity, 2 verify), FAST 67 / 67 (3 verify). Every row equal in (b) and in
  how text: A 660 / 670, B 132 / 134, C 132 / 134, Ch 132 / 134, E 1452 / 1474, J 528 / 536, S 132 / 134, other
  5874 / 5963 (SLOW / FAST).
- sizes.vh and negative_sized identical at both corners; the merge identical (83 defines, negative_sized).
- The pin's numbers, for scale: C umem0 SLOW (a) -666 (b) 1682 (X-relative +1478); Ch umem0 5603 / 7951; S dataResult
  664 / 3102.
- 5.4 / 5.2 s wall per corner (235 MB), against 221 / 253 s user for the Python.

**Negative control so_c_plant** (rulec_size_test, base only): every record of umem0's ack line credited 100 ps too
much. SLOW: only C and Ch umem0 move (+100: 1682 -> 1782, 7951 -> 8051); S keeps its binding part. FAST: C 136 -> 236,
Ch 2682 -> 2782, and S ulink_n_dataResult_5 1106 -> 1173 (+67: its binding part switches to umem1). Nothing else moves.

**Item 4 and the dip gate, tm_r1-r4, both corners** (4a5881a6 on; rerun on cde878cd):
- every row of every run equal in (b) and how text, sizes.vh and negative_sized identical, merges identical;
- the jd records equal: 3 A'j rows and 10 derivations per corner and round, compared structurally (a derivation as
  {(level, pin): (kind, arrival, multiset of inputs)}, its targets by node);
- `jd/<corner>.tsv`: A'j rows identical, and all other rows identical (137 / 137 on r1, 134 on r2-r4);
- the pin's dip gate on the C++ jd: joindip.tsv, dip.tsv (empty) and the gated negative_sized identical to the
  Python's.
- What tm cannot show: no A'j site has a sibling credit (J is None everywhere), so the "f" leaf, credit_paths_ok's
  refusals and a dip > 0 are not exercised; countloop has none either (v34.1a section above).

**Negative control so_dip_plant** (f5048306; rulec_size_test and rulec_round_test): at SLOW, the first first-arrival
node of uaddi3's first launch's request-walk derivation made 200 ps later than its inputs give.
- cmp_jd finds exactly that node (own and cred, one launch); rows, sizes and the FAST record are unchanged.
- The pin's dip gate fails the row closed ("a first arrival is not the minimum of its inputs") and appends one
  unfixable A'j row; the round goes from short 3 to short 4.

**INCR = FULL** (`--mode check --check-every 1`, cde878cd, tm_r1): rc 0, "runs checked against full 66" / "67", and
rows, sizes and jd as the Python's. **Threads 2 = threads 1:** every dump and both jd JSONs byte-identical.

**The round under the sign-off** (`rulec_round_compat --signoff` of 02ea4237-cde878cd, round 1 of each of tm_r1-r4, no
races):
- identical to the pin's Python: the round's cur sizes.vh, each corner's sizes.vh and negative_sized, the jd records,
  the merged sizes.vh, the negative_sized after the dip gate, joindip.tsv, dip.tsv, and chains.tsv (against the pin's
  size_io.py chains on the Python's merge);
- status: short 3 / 16 / 11 / 11 on r1 / r2 / r3 / r4, as the Python's merged negative_sized;
- 12.7-16.4 s wall for the whole round (the two corners, the in-net split subprocess, the dip gate), about 850 MB peak.
  The Python's two corners took 220-394 s wall each (in parallel).
- One difference: the in-net split's candidate list has 25 pairs in the C++ and 30 in the Python, on every tm round
  (countloop r1: 64 / 87 at SLOW, 69 / 93 at FAST). The extra ones are rule E divergence records (X at a link's odd
  latch or C node, the legs into mux / steer select gates) that no C++ row carries; I did not trace which of the
  Python hook's calls make them. On tm each has credit 0; on countloop 3 of them have 23-45 ps. Every C++ candidate is
  in the Python's list with the same credits, and every row of every run is equal, so no row reads the extra ones.
  Only signoff.txt's "in-net split: N pair(s)" differs.
- The flow build (`rulec_round --signoff`, tm_r1): sizes and negative_sized identical to the Python's; rule F rows lower
  by design (the side tap's fall candidate read LATE: e.g. ucmpi0.udly 3509 against 3698 at SLOW). At v34.1a the
  Python reads it so too (above).
- The --dip carry (a non-empty `ST/dip.tsv`, as the round after a dip reads it): "A'j bridge_i.udut.uaddi3 2000" on
  tm_r1, the pin's Python (`ref34.sh` with DIP=, `runs/m5c2/ref34/tm_r1_dip`) against the round (`round34.sh tm_r1_dip`,
  the pin-era compat binary): identical in everything above (cur sizes, each corner's sizes.vh / negative_sized / jd
  records / jd tsv, merged sizes, the gated negative_sized, joindip.tsv, dip.tsv, chains), but the candidate list.
  uaddi3's A'j (b) 3252 / 1562 becomes 1252 / -438: short 3 -> 4, the FAST row "line"; jd/ keeps (b) before the dip.
- The race check under the sign-off (tm_r3's route as round 3, AUTO_RACE_Z=4.5, AUTO_RACE_KAPPA=0.13): the C++ race
  check (M6) and research's race scripts at the pin (`NEXTPNR_SIZER_INPROC_RACE=script`) give identical negative_sized
  (short 17: the rule's 11 + 6 race rows), merged sizes.vh, chains.tsv and status; race stage 0.96 s against 14.2 s.

**Toolchains** (`scratch/m5c2/build_so.sh`: part 1's cmake line, build/so and build/soc re-pointed at runs/m5c2/npnr,
-j2 / -j3), both at 2fac8901 ("0.9.2-185-g2fac8901"; the head's strings checked in both binaries):
- `tc/so`, the flow build: nextpnr-xilinx sha256 7bde61421a3daaf831d46b7ba8fcecc48fb90858ccdd7cc762f4fbe7a4e25873;
- `tc/soc`, the compat build (`-DRULEC_PY_COMPAT=ON`): sha256
  836973abd289d8623adb6d8e1116e1361aeff026373a86bb9f5e2ad32802956f;
- `TC=... cells/verify/toolchain.sh` (repo/, claude/npnr): rc 0, 10 ok, on both (`runs/m5c2/toolchain_{so,soc}.txt`).
- No route was made with either: the checks above ran on the standalone binaries of the same source.

## 4. What is open

1. **v34's parts 4, 5, 5b, 8, 10 (npnr-m5d), with c100d8aad5's strict fall check.** Until they are merged, the round
   refuses a checkout of c100d8aad5 and nextpnr runs research's Python step. To land v34: merge npnr-m5d and npnr-m5c2,
   set `V34_ALL_PARTS = true` in rulec_round.cc, and re-run `round34.sh` (and cmp34.sh) on tm_r1-r4 against
   c100d8aad5 (or v34.1b, whose race patches and DI arcs are not ported); then a route through nextpnr with
   NEXTPNR_SIZER_INPROC=1 and SZ_R at c100d8aad5, round by round against the step (`NEXTPNR_SIZER_INPROC=0`).
2. **Part 9, ixtwin.** The pin's signoff_audit wraps `corner_audit._leg_pins` (ixrow v2, part 4) so that row Ix's
   chain check re-derives a one-edge walk's pin chain over the MIN twin of early_edges and fall_edges, as the walk's own
   table was made (research's land34: digitdiv s1 Ix -118 ns at SLOW without it). There is no `_leg_pins` on this
   branch. In M5d's C++ it is automatic if its shortest search reads `T.W[EARLY]` (MIN under the sign-off) for both arc
   sets, and wrong if it reads the graph's own weights or `T.w(a, LATE)`. After the merge: check that, and test it on
   a route with an Ix row under the sign-off (digitdiv s1 is research's case). Put it in its own commit.
3. **Rule Ix differs until part 4 is merged** (countloop r1: one extra C++ Ix row at SLOW, -463 against the
   Python's +2653; above). It is the same gap as item 1, seen on a route; re-run `cmp34.sh cl_r1` / `round34.sh cl_r1`
   after the M5d merge, with part 9 (item 2), to close it.
4. **The join dip gate and the in-net split run research's Python** (subprocesses: the gate about 0.1 s; the in-net
   split 6.8 s wall per corner on tm under load, mostly prjxray's database load, which is half the round's wall time).
   Porting signoff_joindip (a 270-line recursion) and the in-net split (xray_rc_core's per-sink element lists) to C++
   is possible; it is speed, not correctness. The flow build writes jd/ with ints (truncated), as the Python, so
   the Python gate can read it.
5. **The in-net split's candidate list** is the union over the records the rows carry, a subset of the Python's (above;
   on countloop 3 of the Python-only pairs have a non-zero split credit). A candidate no row reads cannot change a
   margin, and every row matched on both routes, so this is text only so far; making it equal would mean finding which
   rule E calls the Python's hook records beyond the rows' own pairs, and keeping those too.
6. **The race scripts' revision check.** v34's race_mc.py (the pin's part 1, racemc_sd0; c100d8aad5 keeps it) is
   neither f095e385ee's nor 08a7630309's, so `race::check_race_rev` refuses it: a real round at v34 (after the merge)
   that reaches the race check would be refused at that stage. M5b found racemc_sd0 needs nothing ported, and on tm_r3
   the C++ race check equals the pin's scripts (above); if research agrees, add its hash (fnv 1b30858b65b7e55a) to
   race_pad.cc's list.
7. **No route with an A'j sibling credit was checked**, so the "f" leaf, credit_paths_ok's refusals and a dip > 0
   have been compared with the Python only through the so_dip_plant control. research's land34 shows sibling credits
   on prime s1 x2 (rj/head/210). My prime lane never ran: the first attempt failed in 3 s (`runs/m5/res` has no
   build/frontend/prime, which lane2.sh copies the spec's MLIR into); the second, from my own 08a7630309 worktree with
   prime's fixture frontend added, failed in 1 s on a stale worktree entry the first had left (removed with `git
   worktree remove --force`); the third waited on the desktop's lane lock from 20:25 and I stopped it at 20:44, too
   late to finish the lane and two Python corners before 22:30. To run it: a detached worktree of 08a7630309 with
   `build/frontend` copied from `runs/m5/res` plus `research/data/validation/fixtures/frontend/prime` as
   `build/frontend/prime`; `lane_m5c2.sh <it>/research/data/validation/specs/x2/prime_s1.spec pr_ref tc/m5 <it>
   NEXTPNR_SIZER_INPROC=1 NEXTPNR_SIZER_XRAY_KEEP=1 NEXTPNR_SIZER_SDF=1`; then `ref34.sh pr_rN`, `cmp34.sh pr_rN "slow
   fast" a1`, `round34.sh pr_rN a1` (the scripts know pr_rN).
8. **Not exercised by any check:** rule S / C X-relative on a route other than test_memory_10, any RAM design other
   than test_memory_10.
9. Part 1's items 9 (set order: `cont`'s order and the binding pair's text; countloop's one SLOW tie in the flow build
   is this) and 10 (re-record the rulec corpus under the corner rule) are unchanged.

## 5. The patch

`repo/npnr/patches/m5c2/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m5c2` at 2fac8901: 26749 lines,
sha256 667052aab716f7019562a485f307222235e73729caefbe26718737afdb3866ba. It is untracked
(the coordinator commits it). The scrub grep (the home path and the project CLAUDE.md's names) is empty on the patch,
this file, PREDICT.txt and the scripts.

## 6. The predictions (PREDICT.txt), scored

- **P0 (tm_ref reproduces tm_p byte for byte, 85 %): mostly right.** Every routed output is identical; the .bit differs
  only by its embedded path, and round 1's routed.json differs because the recorded md5 was of M5b's edited json.
- **P1 (the pin's xray SDF = 5233d187; the pin's rows about ref2's): right on the SDF; the rows differ only where ref2
  read the edited json** (Ch umem0, -34 / -8 ps).
- **P2 (C++ vs the pin, every row equal, 60 %): right**, in (b) and in how text, every run.
- **P3 (so_c_plant moves only C / Ch umem0 and S where it binds): right.**
- **P4 (item 4's jd equals the pin's on tm_r1-r4, 70 %): right**, 0 differences; tm has no credit floor to test.
- **P5 (countloop: base rows equal 60 %, dip records equal 70 %, a floor somewhere 50 %): right on the first two**
  (every run's rows, against v34.1a, which differs from the pin only in F and Ix); **wrong on the floor**: countloop
  has no sibling credit (I corrected this before running, in P8). Not foreseen: the Ix row (part 4's).
- **P6 (the round under the sign-off equals the Python, 55 %): right except the candidate list** (25 vs 30 pairs, all
  extra ones credit 0).
- **P7 (so_dip_plant: one row failed closed, short 3 -> 4, 90 %): right.**
- **P8 (prime: rows equal 55 %, jd with floors equal 50 %, round equal 45 %): not run** (section 4, item 7).
- **P9 (the --dip carry equals the pin's Python, 75 %; jd's a / b columns 60 %): right**, all of it.
- **P10 (v34.1a's Python equals the flipped compat build on every row, F included, 80 %; F moves as the flow build's
  values, 75 %; sizes equal, 70 %): right on all three.**

## 7. On disk

- `runs/m5c2/npnr`: the worktree (branch npnr-m5c2, local, never pushed). Its standalone builds in xilinx/rulec
  (rulec_size, rulec_size_test, rulec_round, rulec_round_compat, rulec_round_test) are untracked build outputs.
- `runs/m5c2/res1a`: my detached worktree at c100d8aad5, the reference tree (kept for the re-runs after the M5d merge).
  The pin's worktree `runs/m5c2/res34`, the prime attempt's `runs/m5c2/res08` and the pin-era binaries are removed
  (`git worktree remove --force`); for REF=34 re-create res34 at 5b6a08845e and build cde878cd's standalone binaries
  (compat rule F at MIN).
- `runs/m5c2/tm_ref` (KEEP): the rebuilt test_memory_10 lane; `runs/m5c2/tm_ref_vs_tm_p.txt`.
- `runs/m5c2/ref1a/ID`: c100d8aad5's outputs; `runs/m5c2/ref34/ID`: the pin's (route/pnr inputs, rule_{slow,fast},
  dump_{slow,fast}, rule/, jd/, joindip.txt, time.txt). The corner SDF copies are deleted.
- `runs/m5c2/cx/ID/TAG_C` (v34.1a) and `runs/m5c2/cx34/tm_rN/TAG_C` (the pin): the C++ sizer runs (dump/, jd/, sizes,
  *.cmp); `runs/m5c2/rnd/ID_TAG`: the round runs; `runs/m5c2/cmp_*.txt`, `round_*.txt`: the countloop check outputs.
- `runs/m5c2/cl_ref` and `runs/m5c2/cl_sdf`: the countloop lanes, both pruned (`outputs.md5` keeps their routes' md5s);
  rounds 1 and 4's routed.json and arcs.tsv are kept as `ref1a/cl_r{1,4}/round/` (each reference's source.txt points
  there), so the countloop checks re-run as they are. `runs/m5c2/toolchain_{so,soc}.txt`.
- `runs/m5c2/ref2dead`: part 1's ref2 tm_r1 inputs re-linked to M5b's edited json (the "merged build vs v2" check).
- Scripts (`scratch/m5c2/`): `lane_m5c2.sh`, `ref34.sh`, `cmp34.sh`, `cmp_runs.py`, `cmp_jd.py`, `round34.sh`,
  `build_so.sh`; `PREDICT.txt`.
- Storage at 20:50: `runs/m5c2` 2.0 GB (tm_ref 736 MB, the nextpnr worktree 464 MB, res1a 407 MB, ref1a 238 MB, the
  rest under 70 MB each); the whole of runs/ 17 GB. `scratch/m5c2` 92 KB. The build dirs build/so and build/soc are
  part 1's, reused.
