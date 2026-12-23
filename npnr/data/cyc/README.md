# cyc: how much of the x4 cycles' wire placement could take back (lead after a21; FOR-NPNR 12-14)

## Measured on v29's countloop seed 1 (run.sh: wt/v29 c42537904d, tc/x34 = a18)
- **The route reproduces v29's spec exactly:** x4 shipped, P 16166, sdf 254909f6.
- **x4 critical cycle** (hops.py; hops_countloop_x4_s1_v29.txt): wire 13782 + cells 2384 = P 16166.
  - Inter-unit: 12 hops, 7235 ps (45 % of P).
  - Intra-unit: 7 hops, 2526 ps. Chain: 18 hops, 4021 ps.
- **Inter-unit hops by distance:**

  | distance | hops | mean wire |
  |---|---|---|
  | same CLB | 2 | 350 ps |
  | 1-2 CLBs | 3 | 498 ps |
  | 3-5 | 1 | 732 ps |
  | 6-10 | 1 | 663 ps |
  | more than 10 | 5 | 729 ps |

  - The long hops cluster around one unit, ucond_br15 (the loop's branch), which sits 8-14 rows from its cycle
    partners n81 / n78 / n_trueResult_22. The 4-phase cycle crosses those hops twice, rising and falling.
  - The branch also reads its condition from the data path, which pulls it away.
- **Bounds:** long hops brought to 1-2 CLBs: ~1.5 ns (9.5 % of P); to same-CLB cost: ~2.6 ns (16 %).
- **The x2 route** (hops_countloop_x2_s1_v29.txt, P 15136): inter-unit hops are 42 % of P; ~390 ps even in the same
  slice, ~610 ps at 3-10 CLBs. Bound 7-11 %.

## The what-if (first pair invalid; rerun with the sizer from 17:05 UTC; written 16:53 UTC)
- **What it tests:** does weighting the critical cycle's nets move the cycle?
- **Setup:**
  - tc/cw = a18 + a scratch reader (nextpnr npnr-cw, never adopted): NEXTPNR_NET_WEIGHTS gives the named nets a
    placement weight.
  - cw8.txt holds the 14 nets of the x4 cycle outside delay chains (cwnets.py), at weight 8.
  - Both arms rebuild research's v29 spec (countloop_s1.spec, INPLACE=1, so lines are re-sized in nextpnr on the new
    placement) and are timed at the flow column (fixed_ab.sh run in wt/v29).
- **Prediction** (PREDICT.txt): P -3 .. -10 % against base, and base reproduces 16166.

## First pair: invalid (17:06 UTC)
- **Results:** base 15996 (sdf 0bcf70e0), cw8 15957 (-0.2 %); both EQUIVALENT.
- **Why it doesn't count:** v29's research/tools/corner/rebuild_variant.sh ignores the spec's INPLACE=1. Both arms were
  built at the iteration's start sizes and never re-sized. That is why base is not the spec's route.
- **Base's event graph is broken too:** it has 74 nodes and no cycle through the marker, so its P is only the marker's
  measured period.
- **What cw8 still shows:** its critical cycle moved to other far hops (ucond_br20, ucontrol_merge2, n59__0_u_req:
  1148 ps across 15 rows).
- **How near-critical the reference graph is** (cwslack.py): 606 of its 1020 arcs, on 148 nets, are within 2 % of P.
  So weighting one cycle's nets may only hand the bound to the next.
- **The rerun:** a copy, rebuild_variant_ip.sh, adds board_rebuild.sh's sizer variables. Prediction: base_ip =
  254909f6 / 16166, and cw8_ip -2..+2 %.

## Sized pair (18:34 UTC, one arm at a time: seq_ip.sh)
- **base_ip** (tc/x34 + nextpnr's sizer): sdf **254909f6**, P **16166**, EQUIVALENT. That is research's v29 route,
  reproduced exactly (sizer CLEAN after 5 evaluations, 710 -> 509 elements). The first half of the prediction held.
- **cw8_ip** (tc/cw, weight 8 on the 14 nets): sdf 48dfc394, **P 15359 (-5.0 %)**, EQUIVALENT; sizer CLEAN after 4
  evaluations, 521 elements.
- **Call latency, which research's comp_ab rule judges:** 2460 -> **2400 ns (-2.4 %)**. That is the sum over the 10
  bench batches of latmax x 12 ns (pc_worst.txt).
- **Mechanism:** the weight did shorten its arcs. The 7 of the 19 reference cycle arcs still present in cw8_ip carry
  2442 ps of wire, and the reference cycle had 9761. But the critical cycle moved to other far hops: ucond_br20 and
  n59__0_u_req, three hops of more than 10 CLBs at 873 ps.
- **Reading:** one sample. v29's own four seeds spread 2370-2538 ns in latency (+-3.5 %). a20 against v29 moved one
  seed 7 %.
- **Next (running 19:25 UTC):** seeds.sh pairs at placer seeds 2, 3 and 4, each weighted on its own base route's
  critical cycle. Prediction: mean P -1..-5 %, mean latency 0..-3 % over the four pairs.

## Paired seeds (seeds.sh; lat.sh gives P and call latency), 21:17 UTC
| seed | base P | cw8 P | dP | base lat ns | cw8 lat ns | dlat |
|---|---|---|---|---|---|---|
| 1 | 16166 | 15359 | -5.0 % | 2460 | 2400 | -2.4 % |
| 3 | 16752 | 14802 | -11.6 % | 2532 | 2352 | -7.1 % |
| 2 | 17337 | 15386 | -11.3 % | 2580 | 2400 | -7.0 % |
| 4 | 15782 | NA (eventgraph.py: marker node not found) | | 2412 | 2292 | -5.0 % |
| 5 | 15584 | 15833 | +1.6 % | 2424 | 2424 | 0.0 % |
- All routes are EQUIVALENT. The weights are each base route's own critical cycle: 14 nets on s1, 10 on s3, 14 on s2.
- **Prior art to judge this against:** research's lever 10 (research/JOURNAL.md, the "lever 10 closed" entry).
  - What it did: PLACE_WEIGHT x16 on one named ring's 42 handshake nets (BD_PLACE_WEIGHT_CELLS). Lever 10b weighted
    both binding rings.
  - What it found: every variant gained on one seed and lost ~1 ns on the other. The cycle moved to the ring the
    weighting pulled apart. Research closed it: "the placer has no objective for the ring's period, so weights move
    the problem."
  - Where this test differs: the weights here are each route's own measured critical cycle, re-derived per seed, and
    nextpnr's sizer re-sizes after the move. The paired seeds will show whether that differs or only repeats lever 10.

- **Seed 5:** the cycle did NOT move. The same ring stayed critical, with n52_ack / n51__2_req still 6-10 CLBs
  apart. Inter-unit wire went 7006 -> 6032 ps, but intra-unit 1912 -> 2772 and chain 4226 -> 4521.
- **Five pairs:** latency mean -4.3 % (-2.4, -7.0, -7.1, -5.0, 0.0); P -5.0, -11.3, -11.6, NA, +1.6 %.

## Farm A/B (np_cw), written 00:03 UTC 12-21 before any farm result
- **Why:** countloop gained on 4 of 4 seeds (latency mean -5.4 %), beyond my prediction (0..-3 %). One kernel isn't
  the suite.
- **The critical cycle is the same structure on every seed:** s2 shares 13 of 14 nets with s1, s3 9 of 10; it is the
  main loop's ring through ucond_br15. So a cycle found on one route could weight every later placement of the same
  netlist, with no cycle analysis inside each placement.
- **np_build_cw:** tc/cw on the farm (patch npnr/patches/cw, 7c5fff5b85844703 = a18 + the NEXTPNR_NET_WEIGHTS reader).
  Gate: v14 binary_search s1 = a18's route to the byte.
- **np_cw_a / np_cw_b** (ab_body.draft via mk_ab.sh, filed after the build):
  - 12 loop kernels x seeds 1-4.
  - Each task builds base (a18) and cw (weight 8 on base's own critical-cycle nets).
  - Both arms: the kernel's v29 spec at seed S, untrimmed, nextpnr's sizer, worst corner.
  - Seed 1's base must reproduce the spec's sdf.
  - Before filing: one task run locally with the same body.
- **PREDICTION (paired cw / base, over the pairs where both arms time):**
  - latency geomean -1..-4 %, and at least 30 of 48 pairs faster;
  - P geomean -2..-6 %;
  - countloop near its desktop -5 %;
  - kernels whose critical cycle is mostly delay chain gain least.
- **Prior art:** research's lever 10, named rings weighted, was seed-sensitive (+-1 ns). A split like that across
  seeds here would say this is no better.

### Filed 01:2x UTC 12-22: np_build_cw ready, the body tested locally, np_cw_a / np_cw_b filed
- **np_build_cw:** farm tc/cw sha 2028154723c21a94. toolchain.sh 10 ok; the proof route is a18's (sdf 27c6fabb,
  91.02 MHz).
- **Local run of the body** (task 12: xorshift s1, fake $SHARED at the desktop's x34 / cw) found two bugs, both now
  fixed:
  - three kernels have no vec.hex and need suite_one.sh's gate vectors (without them P=NA);
  - the scrub missed $OUT.
- **The fixed body's result** (ab_local_xorshift_s1.txt):
  - base reproduces the spec (sdf 7f421218, P 14318 = the spec's P);
  - cw P 14488 (+1.2 %), latency 8232 -> 8280 (+0.6 %): a pair with no gain;
  - weight 8 on 19 nets; the cycle's inter-unit wire went 6387 -> 5888, but intra-unit and chain grew.

## 01:27 UTC 12-22: two more farm requests, filed before any np_cw result (Jason: full usage until 17:00 UTC)
### np_cwf_a / np_cwf_b: the full flow with the weights (abf_body.draft)
- **What runs:** flow v29's suite_x4.sh K S 4 4, with its rule, draws, bits, x4 search and trims.
- **The weights:** every nextpnr call uses tc/cw with NEXTPNR_NET_WEIGHTS = the critical-cycle nets of the kernel's
  v29 spec rebuilt at seed S with a18 (np_cw's base arm, inside the same task).
- **The tasks:** 12 loop kernels x 4 seeds.
- **Control:** v29's composition rows (comp_ab_rows.tsv), scored with research's comp_ab rule (npnr/data/a20/score.py),
  as np_ab_a20 was.
- **Check:** the task logs how many of the flow's nextpnr runs read the weights.
- **PREDICTION:**
  - comp_ab geomean 0.97-1.00, i.e. about half of the fixed-spec gain;
  - all 48 PASS-clean and EQUIVALENT;
  - the x2-only kernels (collatz, collatz64, iterative_division, lfsrfind, sqrtsub) about 1.00, because their x4 nets
    don't exist in x2 netlists and only the matching names are weighted.

### np_cwv_a / np_cwv_b: dose and scope on the fixed specs (abv_body.draft)
- **What runs:** per task, the base again, plus three weighted arms:
  - w4 and w16: the same cycle nets at weight 4 and at 16;
  - nc4: every net of an arc within 2 % of P (cwslack.py, 148 nets on countloop s1) at weight 4.
- **PREDICTION:**
  - w4 gains about half of w8;
  - w16 within +-1 % of w8;
  - nc4 about 0 (+-2 %): weighting most handshake nets is research's lever 4 again (PW8 on all 267 nets was slower).
- **Why seed 4's weighted route has P=NA** (runs/cyc/fx/cw8_s4/pc_worst/eventgraph.log): eventgraph.py's auto marker
  chose bridge_i.udut.ucond_br17_req ("run of 62 equal intervals"). That net has no node in the graph, so `next(...)`
  at the marker lookup raised StopIteration, on both the stride-1 and the stride-2 pass.
  - This is the tool's marker choice, not the route: latency is measured apart from it.
  - If the farm shows it often, tell research (the marker should be chosen among the graph's own nodes).
- **Correction to np_cwf's prediction reasoning** (01:34 UTC 12-22, before any np_cwf result; the numbers stand):
  - I wrote that the x2-only kernels' "x4 nets don't exist in x2 netlists". That is backwards: those five kernels' v29
    specs are x2, so their weighted nets are x2 nets, and the flow's x2 builds are weighted.
  - It is the seven x4-spec kernels whose x2 builds carry none of the (x4) names, so only their x4 builds are
    weighted.

## Partial farm results, 02:45 UTC 12-22 (score_*_partial.txt; all EQUIVALENT, every seed-1 base = its spec's sdf)
| A/B | pairs back | latency geomean, weighted / base |
|---|---|---|
| np_cw w8 | 28 / 48 | 0.988 (15 faster, 12 slower) |
| np_cwv w4 / w16 / nc4 | 10 | 1.004 / 1.008 / 0.998 |
| np_cwf (full flow, against v29 rows) | 17 | 0.986 on 3 complete kernels; 1.011 over 6 partial |
- Single pairs swing from -13 % to +10 %, and the dose doesn't order (w4 / w8 / w16).
- So far this looks like the re-placement's own noise around a mean near 1.00. That is what research's lever 10 saw.
- np_cwv's base arms are np_cw's routes to the byte, so the comparisons are paired.
- **Filed np_cwp_a/b, the placebo** (abp_body.draft, cwplacebo.py). Per task it draws as many nets as the cycle has,
  at random among nets with >= 10 % of P slack, at weight 8. On countloop s1 only 39 of 207 nets outside chains are
  that far from critical.
- **PREDICTION** (written now, with np_cw at 28 / 48): the placebo's latency geomean is within 1 % of np_cw's, with the
  same spread, i.e. the cycle weight is not a real lever at suite scale. The countloop pairs alone (desktop -4.3 %;
  farm 0.94) are the case to watch: if the placebo is ~1.00 there, the lever is countloop-specific.

## The cycle pass inside nextpnr (built 03:20 UTC 12-22 by a helper; variant cyc, never filed for adoption yet)
- **nextpnr npnr-cyc 7a8bcf0b** (local), = a21 + 161 lines. Patch npnr/patches/cyc/npnr-async-timing.patch
  (5009a544ae9de81a); desktop tc/cyc 48be14a409cbc80b.
- **NEXTPNR_CYCLE=<cmd>:** once per process, on the first route that ships, after the sizer.
  1. nextpnr writes routed.json, nextpnr.sdf and routed.fasm to <sizer dir>/cyc.
  2. It runs the cmd (cycle_step.sh: p_corner worst on that route, then cwnets.py at weight 8 -> nets.txt).
  3. It moves the sizer's pass-1 files to cyc/pass1.
  4. It re-places the same attempt on the same seed with the weights (cycle_request_exception in command.cc's
     attempt loop), then routes and sizes again.
  5. If the cmd fails, or names no net, the first route ships.
- **Weights:** NEXTPNR_NET_WEIGHTS still works (a process-wide store now).
- **Test, countloop s1 v29 spec (fab.sh harness), exact on all three:**
  - pass 1 = base_ip (sdf 254909f6, fasm e4aa7797, P 16166);
  - its nets = cw8.txt (14);
  - final = cw8_ip (sdf 48dfc394, P 15359, the same BENCHRES, so latency 2400).
- **Byte for byte:** unset, tc/cyc = tc/a21; with NEXTPNR_NET_WEIGHTS, = tc/cw.
- **Cost on the loaded desktop:**
  - the step: 218 s;
  - pass 2's place / route / size: ~20 min;
  - in total about +24 min on a 60-min build.
- **Not exercised yet:** pass 2 missing the bench clock (it re-places on S+100(k+1) with the weights on), and a step
  failing at run time.
- **Storage:** cyc/pass1 is ~570 MB per run, so a farm body must delete it.
- **Status:** ready to A/B. Whether to is np_cwp's question: it is worth a farm build and a full-flow A/B only if the
  cycle weights beat the placebo.

## Selection, not weighting (03:22 UTC 12-22, from the farm pairs back so far: 35 np_cw, 22 per np_cwv arm)
Keep, per pair, the route whose P (p_corner worst, which nextpnr's cycle step already measures) is lower:
| second route | arm alone | keep lower P | oracle (lower latency) | P picks the faster |
|---|---|---|---|---|
| cw w8 (np_cw) | 0.994 | **0.976** | 0.975 | 33/35 |
| w4 / w16 / nc4 (np_cwv) | 0.991 / 0.994 / 0.996 | 0.977 / 0.984 / 0.982 | = | 20-21/22 |
| base at another seed (reseed) | 1.00 by symmetry | 0.983 (94 ordered pairs) | 0.983 | 91/94 |
| best of {base, cw, another seed} | | 0.970 (92) | | |
- **What the table shows:**
  - P chooses the faster route nearly every time.
  - Keeping the better of two placements is worth about 2 %, whatever the weights do on average.
  - The cycle-weighted re-place is a better second draw than a fresh seed (0.976 against 0.983).
- **The lever:** the cycle pass ships the better of its two routes by measured P.
  - Its cost is one more p_corner step (~4 min) on top of pass 2 (~20 min).
  - It has no knob.
- **PREDICTION** (before it is built):
  - On np_cw's fixed-spec pairs it gives 0.97-0.98, and is never slower than base by more than P's misranking (2/35).
  - In the full flow (comp_ab): 0.98-0.99.
- The placebo (np_cwp) only says whether the weighted draw beats a random weighted draw. The selection machinery
  stands either way.

## Partial results, 03:39 UTC 12-22
| A/B | back | latency |
|---|---|---|
| np_cw w8, arm alone | 41 / 48 | 0.994 (19 faster, 19 slower) |
| np_cwp placebo, arm alone | 19 / 48 | 0.995 |
| the 19 tasks both have: cw / pl, arm alone | 19 | 0.983 / 0.995 |
| the same 19: cw / pl, keeping the lower-P route | 19 | 0.971 / 0.980 |
| np_cwf, full v29 flow with the weights, new/v29 (comp_ab) | 24 / 48, 6 kernels 4/4 | **1.010** |
- **Placebo:** it lands as predicted, within 1 % of np_cw overall.
  - On matched tasks the cycle leads by 1.2 % alone and 0.9 % with selection.
  - Per-task cw/pl ratios swing +-7 % (19 tasks), so this does not yet tell the cycle from a random weighted draw.
- **Full flow:** 1.010 is outside my 0.97-1.00 prediction (partial). Fixed weights hurt the flow by 1 %.
  - Reading: the flow builds other routes (x2 and x4 forms, its search iterations) than the spec route the weights
    came from, so the weights land on routes they were not measured on.
  - The selecting cycle pass is self-consistent by construction: it takes each route's own cycle, and keeps the first
    route unless the re-place measures better. So this result does not speak against it.
- score_flow.py's columns now say "new" instead of a20 (it is a20's scorer copied).
- **04:33 UTC:**
  - np_cw 44 / 48: weighted route always shipped 0.992, keeping the lower-P route 0.976.
  - Matched cw / placebo (36 tasks): weighted route always shipped 0.991 / 0.997, keeping the lower-P route 0.975 /
    0.984. cw/pl 0.994 +- 0.008 (se), so not separable.
  - np_cwf 1.008 over 8 kernels (partial).

## The selecting pass, drafted for the farm (05:29 UTC 12-22; filed once the helper's build passes its two local tests)
- **np_build_sel** builds nextpnr sel (a21 + the cycle pass + selection) from npnr/patches/sel. It is made from
  np_build_cw.
- **np_sel_a/b** (absel_body.draft): 12 loop kernels x 4 seeds, v29 spec at seed S, nextpnr's sizer.
  - Arms: base (a18, again) and sel (NEXTPNR_CYCLE), each with its wall time.
  - The exact check: base = np_cw's base sdf, and sel's sdf = the lower-P one of np_cw's (base, cw) pair.
  - Where the cycle step's P differs from the farm's P on a pair, sel may pick the other route. That is a finding, not
    a failure, and is listed.
- **np_self_a/b** (abself_body.draft): the full v29 flow with sel on every nextpnr call, judged by comp_ab against v29's
  rows.
  - The step runs under the flow's environment (CA_*, AUTO_* ...), so its P is the flow's measure. Both passes are
    timed under it, so the choice is consistent.
  - The cost: the full flow's tasks took 20-227 min (median 63) on the farm with cw. Each nextpnr call gains a second
    pass and two steps, so expect up to ~2x, inside the 720-min limit.
- **Predictions:**
  - np_sel: latency 0.97-0.98 (0.976 from np_cw's pairs), sel's sdf in np_cw's pair on >= 44 / 48, wall about 1.4-1.6x
    base's.
  - np_self: 0.98-0.99, all PASS-clean.

## np_cw final (06:05 UTC 12-22; score_cw.txt)
- **47 of 48 tasks.** twoloops s1 (a10) died of the farm scratch's "Disk quota exceeded" at 01:34-02:03 UTC, as did
  np_cwv's countloop s1 (a3). Afpga is told.
- **The weights:** cw w8 against base: latency geomean **0.993** (22 faster, 21 slower, 4 even), P 0.988. All
  EQUIVALENT; every seed-1 base = its spec.
  - Prediction: -1..-4 %, >= 30 / 48 faster, P -2..-6 %. Latency and P were at the edge or outside; the faster count
    was outside.
- **countloop**, the kernel the desktop test chose: 0.946 on all 4 seeds (0.976 0.930 0.929 0.950).
  - The desktop's 5-seed mean was -4.3 %, so the desktop result held.
  - lfsrfind gained 0.959. varshift (1.029) and xorshift (1.027) lost.
- **Reading:** weighting a route's own cycle is no suite-wide lever; it helps where the cycle's inter-unit wire
  dominates (countloop).
  - What carries over is selection: keeping the lower-P of the two routes, 0.976 over 44 (README above).
- **Quota and the next requests:**
  - A lane worktree is a full checkout of ~23.6k files (13k of them research/data/suite). About 190 tasks were started
    within 20 min, each with a lane.
  - The np_sel arms now delete their trees as soon as they are timed.
  - np_sel's parts and np_self are filed one at a time, not together.

## The selecting pass: built and tested (06:12 UTC 12-22; helper's write-up in sel/README.md, predictions in sel/PREDICT.txt)
- **The build:** nextpnr npnr-sel e1068723 = npnr-cyc + 3 files, +450 / -17 (common/cycle_select.h, command.cc,
  line_size.cc).
  - Patch npnr/patches/sel (ca3dc725c59182d8); desktop tc/sel 3b4f26ac478b4c72, toolchain.sh 10 ok.
- **How it ships the better route:**
  - At pass 1's cycle point a forked copy holds pass 1's state. The original runs pass 2 and times it
    (cycle_step.sh DIR measure).
  - The lower P ships; ties and every pass-2 failure ship pass 1.
  - Why a fork: libgomp's thread pool does not survive one, so the copy only finishes pass 1, which uses no OpenMP after
    that point. Python cannot restart, so pass 1 cannot finish first.
  - The measuring write runs in a forked copy too. Writing the route one extra time re-ordered the shipped SDF's
    IOPATH lines and json ports (the same content, sorted): a defect of cyc that sel fixes.
- **Tests, all as predicted:**
  - countloop s1: P1 16166, P2 15359, pass 2 ships = cw8_ip's route to the byte (json too).
  - countloop s5: P1 15584, P2 15833, pass 1 ships = base_s5's route to the byte (sdf 0d3bacca, fasm fe4f5405; json
    without its creator line; BENCHRES, sizer files).
  - Bare runs: pass-1 win, pass-2 win and a failed step each equal a21 or cw byte for byte.
- **Cost:** +26 min on a ~25-min build (step 3.2, pass 2 ~20, measure 3.1), whichever pass ships. The keeper uses
  ~300 MB. The sizer dir's cyc/ is ~950 MB.
- **Not run yet:**
  - pass 2 asking for a re-place, or stopping on an ERROR (both reach the tested pass-1-ships path);
  - a process dying mid-run;
  - the pass on a re-placed attempt (k > 0);
  - other kernels, and the farm.
- **Filed: np_build_sel** (gate: every fingerprint, and binary_search s1 = a18's route to the byte with the pass
  unset).
  - np_sel_a follows when it is READY. Then np_sel_b, then np_self, one at a time for the farm's file quota.
- **06:29 UTC: an independent review of npnr-sel** (sel/REVIEW.md) found no hang, and five things to fix before the farm.
  1. A pass-2 crash (an exception nextpnr does not catch) loses pass 1.
  2. PNR_TIMEOUT kills both passes.
  3. cyc/ is ~950 MB / 440 files per build, never deleted in the full flow.
  4. Selection by P alone can prefer a NOT CLEAN route.
  5. An orphaned keeper.
  - They are fixed as variant sel2 (helper), and np_sel / np_self will use sel2.
  - np_build_sel (filed before the review) is left to run; tc/sel stays unused.

## np_cwp final, the placebo (07:02 UTC 12-22; score_cwp.txt)
- **The placebo arm:** latency **1.002** over 48 (22 faster / 22 slower / 4 even), P 1.003, all EQUIVALENT.
- **Matched with np_cw (46 tasks):**
  - Alone: cw 0.994, pl 1.001; cw/pl **0.993 +- 0.007** (se).
  - Keeping the lower-P route: cw 0.977, pl 0.984; cw/pl **0.992 +- 0.004**.
  - countloop: cw 0.976 / 0.930 / 0.929, pl 1.015 / 0.963 / 1.005.
- **Prediction** "the placebo within 1 % of np_cw's": held, 0.9 % apart.
- **Reading:**
  - Alone, the cycle's nets are barely better than random non-critical nets, and neither moves the suite.
  - As the second draw in a selection, the cycle-weighted re-place beats the random draw by 0.8 % at ~2 se. That
    matches its margin over a fresh seed (0.976 vs 0.983). So the selecting pass keeps the cycle weights.

## sel2: the review's fixes (08:08 UTC 12-22; the helper's write-up in sel/README.md "sel2", predictions sel/PREDICT.txt)
- **The build:** nextpnr npnr-sel2 c113f55a (one commit on npnr-sel). Patch npnr/patches/sel2 (839ff0f52607c14f);
  desktop tc/sel2 3a9fabc4ffbf6eaa, toolchain.sh 10 ok.
- **The fixes, one per finding:**
  1. A pass-2 exception ships pass 1.
  2. No second pass when 2.2 x the elapsed time exceeds the flow's PNR_TIMEOUT. It is checked before the step and
     again before the fork; unset means no check.
  3. The step deletes hw/ and pc/ on every exit, and nextpnr deletes each write and the losing pass's sizer files:
     cyc/ is **18 files, 456 KB** per build (was ~950 MB).
  4. Pass 2 ships iff its sizer ends with fewer short rows, or as many and a lower P. The step fails unless the VERDICT
     is EQUIVALENT.
  5. PDEATHSIG on the keeper.
  6. A failed move after the fork ships pass 1 with a Warning.
- **Tests, all as predicted** (bare runs on countloop s1's netlist):
  - pass-1 win, pass-2 win, failed step: = a21 / cw8 byte for byte.
  - Budget skip before the step, and before pass 2: = a21.
  - A pass-2 exception, provoked without a knob through the xdc nextpnr re-reads: sel aborts (134, nothing shipped);
    sel2 ships a21's route, rc 0.
  - A non-EQUIVALENT route in either step: = a21, no pass 2.
  - Flow case countloop s1: pass 2 ships, the same files as sel's to the byte.
- **Not covered:**
  - a SIGSEGV or OOM kill (nothing ships, as in a plain crash);
  - unequal sizer states;
  - PDEATHSIG actually firing;
  - other kernels, and the farm.
- **Filed: np_build_sel2.** np_sel_a follows when it is READY, with its farm sha; then np_sel_b, then np_self. The
  drafts now name tc/sel2.

## np_cwf final, the full v29 flow with fixed cycle weights (08:47 UTC 12-22; score_cwf.txt)
- **Result:** 48 / 48 tasks, all PASS-clean. comp_ab geomean new/v29 **0.997** over 12 kernels.
  - Gains: varshift 0.930, countloop 0.978, horner 0.979, collatz / sqrtsub 0.983.
  - Losses: lfsrfind 1.061 (its form changed on 1 seed), xorshift 1.024, twoloops 1.023.
- **Prediction** 0.97-1.00, all PASS-clean: held, at the top of the range. The partial 1.010 (6 kernels) moved to 0.997
  as the rest came in, so the earlier note "outside the prediction" was a partial reading.
- **Reading:** as in the fixed-spec pairs, fixed weights do nothing suite-wide. Weights taken from one spec route also
  land on routes they were not measured on. The selecting pass (np_self) is the version that can gain in the flow.

## np_sel_a filed (09:07 UTC 12-22)
- **The build:** np_build_sel2 is READY: farm sha 0ebe1ef21a3c92f8, toolchain.sh 10 ok. With the pass unset,
  binary_search s1 = a18's route (27c6fabb, 91.02 MHz).
  - The pre-review np_build_sel also built and passed its gate (e2c91a110c906057), but it is not used.
- **np_sel_a:** tasks 1-24, seeds 1-2. Arms base (a18) and sel (sel2 + NEXTPNR_CYCLE), with wall times.
  - np_sel_b (seeds 3-4) is filed when part a is done, for the farm's file quota.
- **PREDICTIONS (unchanged from the draft):**
  - Latency sel / base 0.97-0.98.
  - On >= 22 of 24 tasks, base's sdf = np_cw's base, and sel's sdf = the lower-P route of np_cw's (base, cw) pair.
  - sel wall about 1.4-1.6x base's. No task lost to the farm's limits.

## np_cwv final, the weight variants (09:22 UTC 12-22; score_cwv.txt; 47 of 48, a3 lost to the farm quota)
| arm | alone (latency) | keeping the lower-P of (base, arm) |
|---|---|---|
| w4 (cycle nets, weight 4) | 0.991 (26 / 18 / 3) | 0.977 |
| w8 (np_cw) | 0.993 | 0.976 |
| w16 | 0.991 (22 / 17 / 8) | 0.982 |
| nc4 (all nets within 2 % of P, weight 4) | 0.996 (25 / 20 / 2) | 0.982 |
| placebo (np_cwp, random non-critical nets, w8) | 1.002 | 0.984 |
| best of {base, w4, w16, nc4} by P | | 0.968 |
- **Predictions:**
  - "w4 about half of w8": wrong. w4 = w8 within noise, alone and with selection.
  - "w16 within +-1 % of w8": held.
  - "nc4 ~0 +-2 %": held (0.996).
- **Reading:**
  - No weight moves the suite alone (0.991-1.002).
  - As one second draw, the cycle's nets at weight 4-8 are the best measured (0.976-0.977).
  - More draws give more: best of 4 routes is 0.968. Each costs another ~20-min place / route / size, so sel2 keeps one
    draw until np_sel shows the cost.
- All four cycle-weight A/Bs are done. The selecting pass is under test as np_sel_a.
- **np_sel_a partial, 11:10 UTC** (score_sel.py, 11 of 24):
  - Latency sel / base **0.983** (6 faster, 0 slower, 5 even), P 0.976.
  - **Exact on 11 of 11:** base = np_cw's base, and sel ships the route np_cw's own Ps pick. The pass's in-process P
    equals the farm's p_corner P (collatz s1: 24114 / 24969, the same as np_cw).
  - Wall time **2.13x** base's (median 2.08x), above the predicted 1.4-1.6x. On the farm the two steps (~2 min each)
    and pass 2 weigh more against a short base build than on the desktop.
- **12:03 UTC:**
  - np_sel_a, 14 of 24: latency **0.972** (9 faster, 0 slower, 5 even), P 0.960, exact 14 / 14, wall 2.10x.
  - np_sel_b FILED (seeds 3-4). Part a has only its 7 longest tasks left, so this keeps the concurrent task count far
    under the ~190 that met the file quota.
- **13:51 UTC:**
  - np_sel 31 tasks: latency **0.972** (17 faster, 2 slower, 12 even), P 0.961, wall 2.06x.
  - **Exact on 29 of 31.** twoloops s1 has no np_cw pair (lost to the quota); its pass 2 had the lower P and +3.6 %
    latency, a P misranking.
  - horner s1's pass 2 is another route than np_cw's cw. Its attempt 0 missed the bench clock, so the route that ships
    is attempt 1 (seed 101). The pass repeats that attempt's seed with the weights, while np_cw's cw started on seed 1.
    This is the k > 0 path, never run before: it works as designed (pass 2 P 30397 < 30588 ships).
  - The flow's PNR_TIMEOUT 21600 reaches nextpnr: the budget lines show 8055-8622 s projected, so pass 2 ran.
- **np_self_a FILED** (full v29 flow with sel2, seeds 1-2). np_sel has 4 + 12 tasks left, so concurrency stays ~40.
  - **Prediction** (unchanged): comp_ab 0.98-0.99, all PASS-clean.
  - Fixed weights gave 0.997 in the same flow (np_cwf). Wall time per task about 2x np_cwf's (20-227 min there).
- **14:11 UTC:** np_sel_a done. np_self_b FILED. Concurrency stays ~60 tasks (np_sel_b 10 left, np_self 48), far below
  the ~190 of the quota hit.
- **14:45 UTC: the first np_self result:** collatz s2, PASS, draws 4/4, it 0, sdf 81278438 = np_cw's base.
  - The pass ran inside the full flow: budget 450 / 724 s projected against PNR_TIMEOUT 21600.
  - Pass 1 P 24738, pass 2 P 25155 (= np_cw's cw P): pass 1 ships. 243 cycle lines in the flow's logs.
- **15:39 UTC:**
  - **np_sel, 42 tasks:** latency **0.977** (21 faster, 3 slower, 18 even), P 0.967, wall 1.96x. Exact 38 of 42, and
    all four exceptions are explained:
    - horner s1 and xorshift s4 are the k > 0 path. Base's attempt 0 missed the bench clock, so pass 1 is attempt 1
      (seed S+100), and pass 2 repeats it with the weights, while np_cw's cw started on seed S. Selection is right in
      both.
    - fold64 s3: pass 2 missed the bench clock and asked for a re-place, so pass 1 shipped, by design. np_cw's cw
      re-placed and reached P 39957 against 43273 (-7.7 %).
    - twoloops s1: no np_cw pair.
  - **A possible refinement**, not built: let pass 2 re-place within the attempt limit and the budget, then select.
    Count how often pass 2 misses the clock once np_sel is complete.
  - **np_self, 16 of 48:** comp_ab **0.974** over 3 complete kernels (0.979 over 5), all PASS-clean
    (score_self_partial.txt).
- **18:31 UTC: correction: np_sel_a lost 3 of its 24 tasks**, which the "done" state hid: quadrec s1, twoloops s2,
  varshift s2 (tasks 8, 22, 23).
  - All three started at 10:02:44 and FAILED after 25:42-25:51 with no exit line in the log. That points to a node
    failure, not to the pass; the logs do not prove it.
  - **np_sel_c FILED:** the same body on those three. If one fails again, the pass is the suspect.
  - np_self 29 of 48: comp_ab 0.979 over 5 complete kernels, 0.982 over 10 partial, all PASS-clean.
- **21:44 UTC: how often the second route goes unused.**
  - np_sel, 45 builds: 3 missed the bench clock (collatz s3, fold64 s3, quadrec s3) and 1 had no P (countloop s4, the
    event graph's marker bug).
  - np_self, 41 tasks (surviving logs only): 2 missed the clock (collatz s3, quadrec s3) and 1 step failed (countloop
    s1, no event graph).
  - Letting pass 2 re-place after a missed clock is worth perhaps 0.3 % suite-wide (3 of 45 builds at ~5 %): not built.
  - The marker bug is reported to research.
- **22:48 UTC 12-22: np_sel FINAL, 48 of 48** (np_sel_c re-ran np_sel_a's 3 node failures: quadrec s1, twoloops s2, varshift
  s2; all COMPLETED, none failed). Scores in score_sel.txt.
  - **Latency 0.978** (23 faster, 3 slower, 22 even), P 0.969, wall 1.97x (median 2.02x). The 45-task partial was
    0.977.
  - **Exact:** 43 of 48 pairs; all 5 exceptions are explained.
    - **The k > 0 path (3):** horner s1, xorshift s4 and, new, quadrec s1. The base route shipped attempt 3, so pass 2
      re-placed on seed 301 ("attempt 4 starts again on its own seed (301)"), not on np_cw's seed 1.
    - **fold64 s3:** pass 2 asked for a re-place, and pass 1 shipped.
    - **twoloops s1:** no np_cw pair to check against.
- **23:01 UTC 12-22: countloop s4 (cw8) re-timed with research's marker fix (de717a2057; egfix/).**
  - P = 14567 ps, the marker's measured period. Base s4 is 15782, so 0.923.
  - The graph has only 40 nodes, against ~650 on other countloop routes. There is no critical cycle, so no check.
  - Under the fix, np_sel's countloop s4 pass 2 would have shipped: same sizer rows assumed, 7.7 % lower P than pass 1.
  - Reported to research as a possible second bug.
- **00:27 UTC 12-23: np_self 47 of 48 back** (np_self_b done, 24/24 COMPLETED; np_self_a task 4, fold64, still running).
  - **0.980** over the 11 kernels with 4/4 seeds; 0.981 over all 12.
  - All PASS-clean, no failures. Prediction: 0.98-0.99.
  - Per kernel: varshift 0.954, lfsrfind 0.943, collatz 0.967; countloop 1.010 and twoloops 1.011 are the two slower.
- **04:06 UTC 12-23: np_self FINAL, 48 of 48, all PASS-clean: latency 0.981** over 12 kernels (score_self.txt).
  - Prediction 0.98-0.99: inside. Pass 2 shipped on 25 of 48 builds.
  - **Baseline drift** (self_drift.py / .txt). The reference is v29's composition rows, not a paired base arm.
    - Of the 23 builds that shipped pass 1, 19 have v29's route exactly (same sdf).
    - 4 do not: countloop s1 / s4 and horner s3 / s4, whose v29 rows come from arm x4all (flow v28 + switches at
      8177e3c9a, other fixtures). Their ratios are 1.126 / 0.936 / 1.027 / 0.971, geomean 1.013: drift, not the
      pass.
    - With those 4 set to v29's own value, the geomean is 0.980. countloop's 1.010 becomes 0.995.
  - **Per kernel:**
    - lfsrfind 0.943, varshift 0.954, collatz 0.967, collatz64 0.974;
    - fold64 0.987, horner 0.991, iterative_division 0.989, quadrec 0.984, sqrtsub 0.982, xorshift 0.983;
    - twoloops 1.011.
  - **Cost:** nextpnr runs ~2x as long (np_sel: 1.97x). Mean task wall was 3.0 h.
