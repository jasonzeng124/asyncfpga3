# ffmem v2: the memory fast fall, in a version that can be adopted (helper ffm2, 2026-12-22/23)

Owner 2026-12-22 02:05 UTC (PROGRAM): "The memory kernels: they get no fast fall (bdc/emit.py), so the handshake pays its
line twice." ffm (research/data/ffmem, ffm.patch) gave them one; ffm_ab2 judged it NOT ADOPTED on edn_fir's 1.049 (rule 2:
no sampled kernel above 1.03). This directory says why, and prepares v2 and its A/B. Nothing here is filed or landed.

## 1. Why ffm was not adopted: edn_fir's 1.049 is the flow's route comparison, not the fast fall

Per seed, ffm_ab2 arm (8b5a9d81c4 + ffm.patch) against v30's build of the same (kernel, seed) (lat = lat_call_sum_ns,
ffm_ab2's figure, bench-inclusive -- about 0.1 % of it is the bench's handshake on edn_fir, section 4b; P in ps). Sources: origin/claude/cluster results/ffm_ab2/61-64 and val_build_s*/{72,27,86,93} +
the u4 / x2 sibling tasks (auto/*/search.txt, auto/*/log.txt), firffm's out/seed_table.txt; checked again here.

| seed | ratio | v30 ships | arm ships | what differs |
|---|---|---|---|---|
| 1 | 1.079 | u4 it1 403968 | x2 435978 | arm's u4 search builds the 2-deep load-result links (step -830 ps > its 300 ps stop; v30's -272 stopped): it1 P=886707 vs it0 P=26796 -> "ships u4_edn_fir_1_0 (P not lower)"; u4 it0 549744 loses to x2 |
| 2 | 1.002 | x2 426288 | x2 427248 | BOTH searches build the 2-deep links and both refuse them the same way (P 873437 / 876475 vs 25220 / 26221) |
| 3 | 1.053 | u4 it1 381216 | u4 it1 401232 | same form, no refusal: the arm's search stops after the two fork-out steps (best next -269, dataResult); v30's took a third, ulink_n_trueResult depth 3 (-469), and its route came in at P 18545 vs the arm's 19901 |
| 4 | 1.062 | u4 it1 424848 | x2 451104 | as s1 (step -874 vs v30's -61): it1 P=812064 refused, u4 it0 536064 loses to x2 |

Same form and structure, the arm is level: x2 0.996 (0.981-1.018), u4 it0 P 0.991 (0.962-1.014) over the 4 seeds;
rule rows 0 on every route of both arms; the lines carrying RFAST are no longer (firffm section 1, MEASURED).

The refused route is the FASTEST edn_fir route of either arm (firffm section 2, MEASURED on rebuilds whose sdf match the
farm's, npnr_a18 8eb763d9512916cd): per inner trip 17.3 ns against v30's shipped 19.6; bench latency per call at the meas
corner 0.884 (s1) and 0.784 (s4) of v30's shipped route. Its inner trips alternate (a binding cycle over two trips), so
eventgraph.py's auto marker takes an OUTER-loop net and P is one outer trip (886707 ps = 50 inner trips) against it0's
one inner trip (26796): auto_size.sh's `P3 < P0` compares two loop levels as one number. pmarker.patch
(research/data/pmarker, helper pmarker, MEASURED on the same rebuilt routes) fixes that comparison: NOT one loop ->
latency per call, which ships the deep route at 0.650 (edn_fir u4 s1, this arm) / 0.655 (s2, v30) of it0.

So, by seed: s1 and s4 (the two largest ratios) are the comparison flaw; s2 is the flaw in both arms (level); s3 is the
greedy search taking one step fewer in the arm -- ONE seed, a 300 ps stop crossed or not, and the arm's 2-step route
beat its own prediction by 0.27 ns where v30's 3-step route beat its by 1.37 ns: not separable from routing scatter on
one seed (CLAUDE.md: one route is a sample). Whether ffm systematically changes which deepening steps the search takes
(it moved the dataResult step's predicted gain on all 4 seeds: mean -763 vs -406 ps; no arm search took the trueResult step that v30's s3 took) is
NOT shown; the A/B below runs edn_fir on 8 seeds for that.

What it is not: not scatter on one structure (all four seeds >= 1.00, and the mechanism is traced on s1, s4), not a
too-short line or a lost rule check (rule clean, PASS, EQUIVALENT on 85 / 85 tasks); nothing points at the RAM clock.

## 2. v2 = ffm2.patch (on HEAD d8b4c087c4's bdc; 2 files)

- bdc/emit.py: as ffm.patch, BDC_AUTO gives every function the link / 2-input mux fast fall and the three "not audited
  for a kernel with memory" refusals go -- but the safety argument is now CHECKED, not only written:
  `_ff_station_premise` reads the station text bdc/mem.py emits and requires (a) the claim `p_req = joined & ~done`
  (udone's `.O5(p_req), .O6(done)`) and (b) the operand release through `hold` (the 0x00EA asymmetric C-element and
  `{N{hold}}` on the operand acks). AUTO turns the fast fall off on a memory function whose station fails it (one
  "auto: F: no link fast fall on a memory function: <why>" line); an explicit BDC_LINK_FASTFALL=1 is refused there, and
  every load / store station is checked as it is emitted (_ff_station_check). Why that premise is the whole argument:
  every RAM request in bdc is a station's p_req (plain, arbitrated, tree, 2-port, banked ports all take s_req from the
  stations; the bench's host slot is not a kernel link), p_req falls at `done` (the RAM's answer) whatever the operands
  do, and rises again only after `hold` fell (z_ack and p_ack low) and the operand link's request rose through its full
  line; so an operand's earlier request fall moves only `joined`'s fall, which no RAM edge waits for. Data hold is
  unchanged (a link's latch enable c moves as before); the next rise after a fast fall is rule F's, as on scalar
  kernels since v13. Today the premise holds on every station kind (load, seq, cap, store, pstore), so v2 emits exactly
  what ffm v1 rebased on HEAD emits (section 3).
- bdc/test_mem_fastfall.py (5 tests; flow knobs, --host-mem, cloud fixtures fill / gather / if_loop_1): AUTO's
  memory-kernel netlist equals the explicit BDC_LINK_FASTFALL=1 one and differs from =0 ONLY by `, .RFAST(1)` on bare
  links and `, .FASTFALL(1)` on every 2-input bd_mux; every station kind meets the premise and a station claiming on
  `joined` or acking on z_ack fails it; negative control BDC_MEM_NAIVE_ACK=1: AUTO keeps the full fall (logged), the
  explicit knob is refused. On HEAD's bdc 5 / 5 fail; on HEAD + ffm v1 2 / 5 fail (the premise); on v2 5 / 5 pass. bdc
  suite with v2: 131 passed, 1 skipped (the skip is HEAD's).
- edn_fir's case is fixed generally by pmarker.patch (the flow), not by bdc: v2 does not touch research/tools/auto. v2
  therefore goes with pmarker: its A/B builds BOTH arms with pmarker (landed, or applied when not yet).

## 3. Emission (keep/scripts/em5.sh, 241 inputs, two forms each: --no-top and --no-top --host-mem; flow v30's bdc ENV, BDC_AUTO=1)
Inputs (keep/fxlist.txt, 241): cloud/fixtures frontend (111), _u4 (12), _p8 (9), _exitcond (37), _unroll2 (21);
validation frontend (17), _u4 (6), _p8 (2), _u8 (6); research/data/autorw (10); research/data/unroll8/fixtures (10).
Trees: H = HEAD d8b4c087c4, HV1 = H + ffm.patch (v1 rebased), F2 = H + ffm2.patch, V0 = 8b5a9d81c4 (ffm_ab2's checkout,
its fixtures), V1 = V0 + ffm.patch (ffm_ab2's arm). Table: emdiff_ffm2.txt.
- **v2 = v1 on all 241 inputs, both forms**: the premise guard changes no emission at HEAD (no "no link fast fall"
  line anywhere).
- **v2 vs HEAD: 76 change, 121 same, 43 refused by both** (the known refusals; none newly refused or emitted). The 76
  are exactly the inputs with a memory port. In the flow's sets (163 inputs): 51 / 69 / 43, as ffmem v1's 51 / 68 / 43
  (+ xbingcd p8, scalar, new since).
- **vs what ffm_ab2 built**: 64 of the 76 give the same netlist in BOTH arms (arm F2 = V1, ctl H = V0) -- among them
  every form of edn_fir (x2 27, u4 23 RFAST/FASTFALL(1) = ffm_ab2's built_from counts; u8 23), if_loop_3, test_memory_12,
  fill, memsum, gather, iir, share_test_2, video_filter, image_resize, if_loop_1, while_loop_3 p8. 12 differ in BOTH
  arms: if_convert, loop_path, nested_loop, single_loop (storeonly's links), test_memory_10, test_memory_18 (cloud and
  validation; M3's latch), validation countnegative (ifconv's fixture), and frontend_exitcond's fill / nested_loop /
  test_flatten_array (read by no flow body). 5 scalar inputs differ since V0 in both arms for other reasons (ifconv's
  fixtures: cmpchain, brhash x2 / u4, test_loop_free, xbingcd); v2 does not change them.

## 4. The A/B (designed, NOT filed): ffm2_ab
Body keep/v2/ffm2_ab.sh -> research/data/ffmem/v2/ffm2_ab.sh (pm_ab.sh's checks and fixture block, ffm_ab.sh's
built_from). Per task, a private worktree $RUNS/wt_ffm2 at the checkout's HEAD with, committed locally:
- ctl: pmarker.patch when the checkout does not have it yet (PM=patch), nothing when it has (PM=landed);
- ffm2: the same + research/data/ffmem/v2/ffm2.patch.
So arm and ctl differ only by ffm2, both build with the fixed P comparison, and each arm task N has its ctl in the
same request (ctl = N + 80). The body FLOW-FAILs when the checkout's bdc already has the memory fast fall (its ctl would not be the
control), when pmarker is half-landed, or when either patch does not apply; task.txt names the checkout, the patches and
their md5s, "pmarker landed|patch", the fixture md5 and the nextpnr sha.

### Sample (chosen 2026-12-22T22:09:39Z, before any v2 route exists; owner 02:00: time only what changes, a sample by kind)
v2 changes every memory kernel (section 3: 76 fixture-forms). ffm_ab2 already timed a kind sample of them (17 kernels).
Its ratio carries over to v2 for a kernel when, at HEAD, BOTH arms build the netlists ffm_ab2 built (em5: arm = F2 vs
V1 EQ, ctl = H vs V0 EQ, both forms) and pmarker cannot change its decisions (firffm's scan of every farm search / trim
comparison: no level change seen on any of them) and ffm_ab2 judged it on 3-4 seeds. That holds for fill, memsum,
gather, iir, video_filter, image_resize (3 seeds), if_loop_1, if_loop_3 (0.547, the gain) and test_memory_12. It does NOT
hold for:
- **edn_fir** (v, x2 + u4): netlists EQ in both arms, but pmarker changes its ship decision -- the kernel that failed;
- **countnegative** (v): its fixture changed with ifconv (arm and ctl DIFF), and pmarker changes its x2 search (pm_ab);
- **if_convert, nested_loop, loop_path, single_loop** (h): storeonly's links (arm and ctl DIFF);
- **test_memory_10, test_memory_18** (v): M3's tree-port latch (arm and ctl DIFF);
- **share_test_2, while_loop_3** (h; while_loop_3 ships p8): netlists EQ, but ffm_ab2 judged them on 2 and 0 seeds (the
  shipped specs name no farm task, so no pinned control) -- added at 2026-12-22T22:13:28Z, before any v2 result.
These 10 kernels, **seeds 1-8** each, arm + same-checkout ctl: 160 tasks (arm 1-80, ctl N + 80). Why 8 seeds and not ffm_ab2's 4: ffm_ab2's 14
kernels without a mechanism have a pooled within-kernel scatter of the per-seed ratio of 4.35 % (sd of log ratio), so a
4-seed geomean has sd 2.2 % and a NULL change exceeds 1.03 with p ~ 0.09 per kernel, ~0.6 over 10 kernels; at 8 seeds
p ~ 0.03 per kernel, ~0.24 over 10 (a known cost of rule 2 as fixed; see the request's note). And edn_fir's search tips per seed (section 1).
Left out: ns_search, matrix, crc32buf, sumi3_mem, share_test_1 and the other memory kernels ffm_ab2 left out (EQ
netlists, no pmarker exposure known) -- as ffmem's sample. CHECK AT FILING: rerun em5.sh (mk_trees.sh) for the 9
carried kernels at the filing HEAD (trees H = HEAD, F2 = HEAD + ffm2.patch; V0 / V1 as here); any that is no longer EQ in
both arms (e.g. if_loop_3 once divack lands) joins the sample at 8 seeds before filing.

### PREDICTION (written 2026-12-22T22:09:39Z, before any v2 route, before the local start test's result; its FIGURE is superseded by 4b)
ratio = arm / ctl lat_call_sum_ns of the shipped form (bench-inclusive; section 4b restates it on the kernel window); per kernel the geomean over seeds 1-8.
| kernel | predicted geomean (range) | why |
|---|---|---|
| edn_fir | **0.92 (0.85-1.00)** | s1 0.88 (0.82-0.95): the arm's u4 search route (deep load-result links) now ships (pmarker (i): 0.650 of it0 = ~357 us vs ctl 403968); s2 0.96 (0.88-1.05): both ship the deep route; s3 **1.053 exactly** (401232 / 381216: no level change in either arm, both netlists EQ to ffm_ab2's, so the farm's determinism repeats ffm_ab2's pair); s4 0.81 (0.72-0.88); s5-s8 each 0.80-1.20 (which arm's search crosses the 300 ps stop) |
| countnegative | 1.00 (0.93-1.07) | both arms' x2 searches build the deep route and pmarker ships it in both; the fast fall's own effect as ffm_ab2's (1.013) |
| test_memory_10, test_memory_18 | 1.00 (0.96-1.04) each | ffm_ab2 on v30 (before M3): 1.000 / 0.994 |
| if_convert, nested_loop, loop_path, single_loop | 1.00 (0.97-1.03) each | ffm_ab2: if_convert 1.010, nested_loop 1.019; storeonly's links are bd_pipes (no RFAST) |
| share_test_2, while_loop_3 (added 2026-12-22T22:13:28Z) | 1.00 (0.97-1.03) each | ffm_ab2: share_test_2 1.013 (2 seeds); the s1 ctl tasks 73 / 74 vs the arm: 0.995 / 0.992 |
Exact repeats predicted (determinism, same flow code and fixture): ctl edn_fir s1 403968, s3 381216, s4 424848 (v30's,
as pm_ab's own prediction for its pm arm); arm edn_fir x2 s1 435978, s2 427248, s3 421812, s4 451104 (ffm_ab2's).
Correctness: every task PASS / EQUIVALENT / rule clean where its ctl is. built_from.txt: every arm lane at its local
ffm2 commit with "premise: 1", compile "link fast fall 1", RFAST/FASTFALL(1) > 0 on every arm netlist (edn_fir x2 27,
u4 23 = ffm_ab2's), 0 on every ctl netlist; "P markers:" lines in both arms.

### Decision rule (fixed now; ffmem's, read on 8 seeds; its figure is the kernel window since 4b)
ADOPT ffm2.patch as the next flow version iff (0) pmarker is landed (or lands): v2's evidence is built with the fixed
comparison, and without it the arm's search refuses its own faster routes (section 1); (1) research/tools/ab_pair_ctl.py
ffm2_ab research/data/ffmem/v2: no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its ctl; (2) the same:
no sampled kernel's geomean over its seeds above 1.03, with ffm_ab2's carried kernels as judged there (all <= 1.024).
A gain is not required (owner 02:00: it removes a cost the circuit should not pay -- a handshake paying its line twice).
A missing task is rerun before the rule is read. Misses of the PREDICTION's numbers do not decide; they are reported.
If adopted: the kernels it changes are re-timed at the GLS edge at the next headline refresh (as ffmem's rule said).

### Request (draft, NOT filed): keep/v2/ffm2_ab_request.sh -> research/cluster/requests/ffm2_ab.sh
array=1-160 cores=2 mem=16G time=720. time: the longest history is edn_fir's 412-497 min (ffm_ab2 61-64; 3x is above the
720 cap); countnegative 101-207 (if_ab, ffm_ab2), nested_loop 44-124, loop_path 29-88, single_loop 29-73, if_convert
18-50, share_test_2 58-165, while_loop_3 54-98, test_memory_10 / 18 8-13 min. RISK: an edn_fir arm task that now ships it1 runs the phases after the search on
it1 too; if one exceeds 720 min it returns no result and is rerun before the rule is read. mem: 32G instead if it is
filed after the x8 landing AND the validation join has put frontend_u8 fixtures of edn_fir / test_memory_12 in
cloud/fixtures (then suite_x4.sh also builds their u8 forms; x8 builds need 32G).

### 4b. The figure is the KERNEL WINDOW at ship (owner 22:34 / 22:38 UTC; restated 2026-12-22T22:52:39Z)
The owner changed the measure after section 4 was written: every A/B's figure is the kernel-only time per call of the
SHIPPED route -- GLS core request rise to done rise, not the bench's latmin x 12 ns -- and edges are not a speed figure.
So for ffm2_ab:
- **Figure: kernel-window ratio arm / ctl at ship**, per (kernel, seed), from the result-line field helper kwin's patch
  adds (it lands with tonight's compiled-simulator switch); per kernel the geomean over its 8 seeds. The bench-inclusive
  lat_call_sum_ns ratio is reported beside it, labelled, and decides nothing.
- **Decision rule, restated on that figure:** (0) pmarker landed; (1) no PASS / EQUIVALENT / clean lost against the
  ctl; (2) no sampled kernel's kernel-window geomean above 1.03. ffm_ab2's carried kernels were judged bench-inclusive
  (<= 1.024); they are carried as judged there unless kwin's re-time of ffm_ab2's routes is available when this is read,
  in which case their kernel-window ratios replace them (same routes, the figure only).
- **FILE ONLY on the compiled-simulator path with kwin's field in the result line** (as the held batch), and with ab_pair_ctl.py
  (or kwin's judge) reading that field. The body needs no change for it: the switch and kwin's bench are in the checkout,
  so both arms get them (its v30-code checks, ffm2.patch and pmarker.patch were checked against kwin's chain worktree
  /tmp/bot/tmp/kwin/wt = 63e68a084c + the 6 held patches: all pass / apply).
- **PREDICTION restated in kernel-window terms** (2026-12-22T22:52:39Z; DISCLOSED: after one local v2 result, the start test's arm task
  for test_memory_18 s1, bench lat 912 = the M3 arm's figure in mt_ab/5; no ctl and no other v2 result seen):
  - edn_fir 0.92 (0.85-1.00), per seed as in section 4: a call is ~50 us, the bench's <= ~48 ns per call is ~0.1 %, so
    the kernel-window ratio equals the bench-inclusive one to ~0.001 (s3 ~1.053 on the same routes);
  - countnegative 1.00 (0.93-1.07) (calls ~20 us; the bench is negligible);
  - if_convert, nested_loop, loop_path, single_loop, share_test_2: 1.00 (0.96-1.04) (calls 1.3-16 us: bench 0.3-3 %);
  - test_memory_10, test_memory_18, while_loop_3 (p8): 1.00 (0.92-1.08) -- calls of 84-240 ns, where the bench's ~36 ns
    handshake + round-up to 12 ns were 15-50 % of the old figure and its 12 ns grain was 5-14 % of a call: the kernel
    window removes both, so the ratio's deviation from 1 is no longer diluted (up to ~2x larger) but no longer quantised.
  The false-fail estimate in section 4 (4.35 % per-seed scatter) was made on bench figures, whose 12 ns grain dominates
  the short kernels; on kernel windows it is not known yet.
- **edn_fir's 1.049 and the bench:** ffm_ab2's figure was bench-inclusive. Per call edn_fir runs 50-56 us
  (lat_call_med_ns 50154-56388 in ffm_ab2 61-64), and the bench adds the same ~36 ns handshake plus < 12 ns round-up on
  both arms: (435978 - 8 x 42) / (403968 - 8 x 42) = 1.0793 vs 1.0792 on s1. So essentially none of the 1.049 is the
  bench; it is the form flip (x2 shipped where v30 shipped u4 it1) and s3's search step (section 1). firffm's kernel
  windows agree: the refused s1 route is 43339 ns per call at meas against v30's shipped 49080 bench-inclusive (~49040
  kernel) -- the same 0.88.
- Static timing (22:38): the A/B compares what each arm's flow ships, at the same checkout; if the flow stops trimming
  lines below the static rule, both arms do. Nothing here measures at an edge.

## 5. Start test (local)
keep/v2/start_test.sh real1 real 25 89 (2026-12-22T22:09:53Z - 23:13:58Z): a worktree at research HEAD d8b4c087c4 +
these files committed locally (ffm2.patch dbf38b08 = the final 8d4a85d3 minus one docstring rewording), pmarker NOT in
the checkout (the body applied it to both arms), suite_x4.sh run for real, TMPDIR on /tmp, node load 60-120. Tasks 25 / 89
of the 128-line draft = 25 / 105 of the final tasks.txt (the same lines: test_memory_18 s1 set v, arm ffm2 / ctl).
Outputs: start/25, start/89 (task.txt, built_from.txt, result.txt, toolchain.txt, phases.txt).
| | arm ffm2 (task 25) | ctl (task 89) |
|---|---|---|
| worktree head | 31bdbaf2ed = HEAD + pmarker.patch + ffm2.patch (local) | 3ddd649ccd = HEAD + pmarker.patch (local) |
| lane | at that head; premise 1; pmark.py present | at that head; premise 0; pmark.py present |
| compile | link fast fall 1 | link fast fall 0 |
| RFAST/FASTFALL(1) in the netlists | 8 (= emdiff's v_test_memory_18) | 0 |
| result | PASS, EQUIVALENT, rule clean, sdf a95d9fe5, lat_call_sum_ns 912 | PASS, EQUIVALENT, rule clean, sdf b4478f7d, lat_call_sum_ns 912 |
| nextpnr / toolchain.sh | 8eb763d9512916cd / pass | 8eb763d9512916cd / pass |
| wall | 20.9 min | 42.9 min (node load) |
- The ctl's sdf b4478f7d and 912 are mt_ab/5's (the M3 arm, now HEAD's bdc): the same-checkout ctl reproduces the
  record, with pmarker applied (no level change on this kernel: P=NA, no search).
- This is a check of the body, not an A/B point: one seed of one kernel, bench-inclusive (912 / 912; kwin's kernel-
  window field is not in this checkout).
- Stub dry runs (dryrun/dry_stub.txt; suite_x4.sh stubbed): tasks 1 81 33 113 65 73 153 with pmarker applied by the
  body, and 1 81 with pmarker landed in the checkout: right heads, patches, fixtures (edn_fir 9dc336b9 + u4 7af68adb;
  while_loop_3 p8 fe06f06e), memo per set, nextpnr. Negative controls (dryrun/neg_body.txt): a checkout that already has
  ffm2, a half-landed pmarker, a missing task line: all FLOW-FAILED with the reason.

## 6. What this does NOT show
- No v2 A/B route: the A/B is designed, not filed; every ratio in section 4 is a PREDICTION. The only v2 routes built
  are the start test's (section 5), one kernel, one seed, not a sample.
- v2's correctness evidence is v1's: its netlists are byte-identical to ffm v1's at HEAD (section 3), and ffm_ab2's 68
  arm tasks were PASS / EQUIVALENT / rule clean (rule F included) at the flow's corners. The premise check is textual
  (the station text bdc/mem.py emits), not a proof: it catches a station that claims the RAM on `joined` or releases
  its operands on z_ack, not every conceivable change to the ports.
- Whether ffm systematically changes which deepening steps auto_size.sh's search takes (s3; the dataResult step's
  predicted gain) is open: 4 seeds, 1 divergent. The A/B's edn_fir seeds 5-8 are for that.
- v2's adoption rests on pmarker (pm_ab, designed and HELD, not run). Without pmarker, the arm's search refuses its own
  faster routes again wherever ffm tips the deep step past the 300 ps stop.
- No GLS-edge, no board.

## 7. Re-cut for flow v32 (helper heldab, written 2026-12-23T02:41Z, BEFORE any ffm2_ab result; NOT filed)

**Why.** The held batch FLOW-FAILs at today's head (research's start-test at f4539ec726 on fofall / pm_ab; this body had
the same kind of check). This body already accepted the x8 forms line. But it checked "v30's code or a later flow that
keeps it" by grep, and it ran npnr_a18. Flow v32 pins npnr_a21 (PROGRAM 4.2, v32_code.sh).

**Code check (the flow the ctl runs).** The body now sources research/data/v32/v32_code.sh:
- `v32_tc`: npnr_a21 e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21, the variable exported for the step;
- `v32_check`: by emission, fixtures and fingerprints.txt. It includes v30's link fast fall (no ffm), so a checkout that
  already has the memory fast fall fails, as before.
- The pmarker logic (landed / patch) is unchanged. pmarker.patch and ffm2.patch both apply at 7cdcb5acda, which carries
  signoff's gates.patch.
- Set h kernels are checked against headline38/ours_u8m.tsv (v32's rows).

**Forms: the A/B's own (x2, x4, p8); no x8.** None of the 10 sampled kernels has a cloud/fixtures/frontend_u8 fixture.
Set v copies only u4 / p8 into cloud/fixtures, so edn_fir's validation frontend_u8 is never tried. The body refuses a
kernel that gains a cloud x8 fixture, because the sample and the price were made without x8. ffm2 does change memory
kernels' x8 netlists (edn_fir, test_memory_12); that is NOT judged here. mem stays 16G; the 32G case in section 4 was only
for x8 fixtures in cloud/fixtures.

**Judge.** Section 4b already made the KERNEL WINDOW at ship the figure, with the rule restated on it (22:52Z). What was
missing is a reader that never substitutes the bench figure: research/tools/ab_pair_ctl.py pairs a window with the
bench figure on both sides when either window is missing.
- It gains an opt-in `--kwin-only [--min-pairs N]`. Without it nothing changes: on divack_ab's results the output is
  byte-identical to HEAD's.
- With it, a pair without both windows is NA, stays out of the geomean, and a kernel with fewer than N kwin pairs is
  UNDECIDED for test 2 (not passed).
- ffm2_ab is read with `--kwin-only --min-pairs 8` (the rule's 8 seeds). Self-test: dryrun/ab_pair_ctl_kwinonly_selftest.txt.

**PREDICTION and decision rule:** unchanged from section 4 / 4b. They were already on the kernel window, restated at
22:52:39Z. The NA rule above is a reading of "geomean over its 8 seeds", not a change: a kernel whose 8 seeds do not all
carry a window is undecided until rerun, as "a missing task is rerun before the rule is read".

**CHECK AT FILING (section 4), run at 7cdcb5acda:** em5.sh over the 9 carried kernels' flow inputs
(dryrun/em5_carried_at_7cdcb5acda.txt; done 02:46Z): all 13 inputs (c_fill, c_gather, c_if_loop_1, c_if_loop_3, c_iir,
c_image_resize, c_memsum, c_test_memory_12, c_video_filter, v_if_loop_3, v_test_memory_12, v_u4_ / v_u8_test_memory_12)
are **CHANGED EQ EQ EQ**: ffm2 changes each netlist, v2 = v1, the arm equals ffm_ab2's arm and the ctl equals ffm_ab2's
ctl. No carried kernel leaves EQ, so none joins the sample. bdc and every fixture are unchanged from 7cdcb5acda to
63b6bca298, so the check holds there. The census uses v30's bdc environment, which is v32's (v32_code.sh v32_emit).

**Note on section 4's exact-repeat predictions** (ctl edn_fir s1 403968, s3 381216, s4 424848; arm x2 435978 ...). They
assumed the same flow code and nextpnr as ffm_ab2 / v30 (a18). At 7cdcb5acda both arms run npnr_a21, whose only change is
the DSP-chain legaliser (edn_fir uses DSPs), and signoff's audit gates (61d6c3a6bd). So those exact numbers may not
repeat. As section 4 says, misses of the PREDICTION's numbers do not decide; the rule reads arm against same-checkout ctl.

**Under gates every sampled kernel ships NOT CLEAN in both arms, and the search never ships; edn_fir's PREDICTION is NA
by construction (heldab for research, written 04:09Z 2026-12-23 by date -u; after this request's start-test arm task, BEFORE
any ffm2_ab result; research's decision).**
- signoff's gates (61d6c3a6bd) add a `G I-capture` GATE row (fix "unfixable") at every load-result link. Their README
  says: "Every memory kernel will read NOT CLEAN the same way". All 10 sampled kernels have memory.
- The start-test arm task 25 (test_memory_18 s1, 63b6bca298) shipped `status=NOT-CLEAN rule=not-clean-unfixable it=1`,
  with 6 rows `G I-capture bridge_i.udut.ulink_n_dataResult{,_3,_5} ... unfixable` in negative_sized.tsv. Its ctl (task 105, pmarker only) had not
  returned by 04:22Z; that the ctl reads the same rows is expected from signoff's README, but not shown here.
- auto_size.sh:
  - `nneg()` (research/tools/auto/auto_size.sh:846) counts those rows;
  - search_phase takes a search route only when that count is 0 (lines 1239 / 1272), else "no clean route ... ships N_X"
    (line 1285).
  - So no search route ships on these kernels, in either arm.
- **edn_fir's PREDICTION (section 4 and its 4b restatement: 0.92 (0.85-1.00), per seed s1 0.88 "the arm's u4 search route
  now ships", s2 "both ship the deep route", s4, s5-s8 "which arm's search crosses the 300 ps stop") is NA by
  construction.** It is withdrawn, not tested. edn_fir's 16 tasks stay in the sample: they still measure the fast fall on
  the route each arm ships, for tests (1) and (2).
- The decision rule (0)-(2) is unchanged. Test (1) (nothing lost against the ctl) and test (2) (kernel-window geomean) are
  relative, so they read correctly when both arms are NOT CLEAN.
- The other kernels' PREDICTION rows did not rely on the search and are kept.
- The loop's phase 2 (raise-only until a route is clean) can now stop only on its cap or the unfixable verdict. This may
  lengthen tasks; test_memory_18 s1 stopped at it=1. The price is unchanged (time=720 is the cap already).

**START-TEST** (heldab, tree 63b6bca298, local, 1 CPU each; details in ffm2_ab_request.DRAFT.sh's header):
- Task 25 (test_memory_18 s1 ffm2):
  - task.txt "v32_check ok, 63b6bca298 + pmarker.patch + ffm2.patch";
  - built_from: premise 1, pmark.py present, RFAST/FASTFALL(1) 8;
  - result: `status=NOT-CLEAN rule=not-clean-unfixable it=1 bits=EQUIVALENT lat_call_sum_ns=888 kwin=713905` (gates, above).
- Task 105 (its ctl): task.txt "v32_check ok, 63b6bca298 + pmarker.patch". It reseeded after a CERET_GATE NEG on seed 1,
  and its result was not back when this was written.
- Negative controls of the new checks: dryrun/neg_checks_v32.txt.
