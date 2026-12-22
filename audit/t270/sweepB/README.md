# Assumption sweep, half B: published figures and flow decisions (audit T270, helper sweepB)

STATUS: FINAL, 2026-12-22 23:31 UTC (date -u on this node). The interim version was written at 23:10.

Read: /tmp/bot/t270/research (claude/research 4e068edbed), /tmp/bot/t270/cluster (claude/cluster 6fb030f8a2),
$SHARED/dyn38/front* (Dynamatic's staged inputs, read only). Paths below are relative to /tmp/bot/t270/research unless they
start with results/ (= /tmp/bot/t270/cluster/results/) or $SHARED (= /orcd/scratch/orcd/012/zjason/afpga/shared).
"RECOMPUTED" = computed here by a script in scripts/, output in out_*.txt. Nothing here reads research's journal as evidence;
journal lines are cited only to show what research already knew.

## AUDIT_ASK.md from helper sta
NOT FOUND. Checked at 23:00 and again at 23:31 UTC:
- no file AUDIT_ASK* under /tmp/bot/t270/research;
- none in origin/claude/research after `git fetch` (tip 63d7690199 at 23:17 UTC).

63d7690199 is a new PROGRAM section, "afpga session, 2026-12-22 23:16 UTC: what ten independent reviewers found". It overlaps
this sweep; see "Overlap with the 23:16 section" below. The only research files on sign-off are older:
hw-docs/05-timing-signoff.md and hw-docs/ref/xc7/timing_signoff.py.

## The places (one row each)
Grades: BOUNDED = something measured limits it; PARTLY = partly limited (what is missing is said); UNBOUNDED = nothing does.
S = a sample decides it; C = two unlike things compared; M = a hole in the new static method (22:38 / 22:47).

| id | place | what is sampled / compared | what it decides | what bounds it (evidence) | grade |
|---|---|---|---|---|---|
| S1 | kernel set: data/headline38/table_u8ms.txt (37 kernels) vs data/validation/table/summary.txt:4-9 (13) | the 37 are the suite kernels that had a ratio in flow v10 (JOURNAL.md:10501-10503: loop-free kernels and test_bitint / test_flatten_array / test_memory_1 / _2 left out because the OLD per-iteration P did not exist for them; sobel out by farm time limits, data/fifteen/README.md:45). 21 suite kernels are not in it (kernels/SUITE.md vs the table: straight, cmpchain, test_loop_free, divmods, divmodu, gcd, isprime, nested, nest3, brhash, sobel, spmv, ...). The flow was tuned on the 37. | the headline geomean (0.782 / 0.829) | validation set: 1.741 over 13 (form-matched), median 1.359, 12 of 13 slower. RECOMPUTED bootstrap over kernels: 37 -> 0.66-0.92, 13 -> 1.28-2.44 (do not overlap). Out: out_seed_scatter_u8m.txt, out_seed_scatter_val.txt | PARTLY: an out-of-sample test exists and disagrees by ~2.1x; the headline does not carry it; the 21 left out by an old method are never timed now that per-call time works for them |
| S2 | the call set: research/tools/suite/suite_one.sh:26-37 (gate vectors), $SHARED/dyn38/front/K/est.txt | verification vectors choose the work per call. Same file on both sides: RECOMPUTED cmp of $SHARED/dyn38/front/*/vec.hex against the checkout's source, 38 / 38 equal. Representative? RECOMPUTED from Dynamatic's per-call cycles: 6 kernels rest on ONE call (iir, loop_path, nested_loop, share_test_1, single_loop, video_filter), 8 more have an effective 2.0-2.5 calls; validation calls are tiny (test_memory_10: 44 cycles over 7 calls, test_memory_12: 21 over 3, crcu8: 72 over 12), so call-boundary cost decides those rows | every kernel's ratio (work mix: per-call overhead vs per-iteration) | sameness BOUNDED (cmp 38/38). Nothing measures the ratio under another input mix. Out: out_callset_shares.txt | PARTLY (same: yes; representative: UNBOUNDED) |
| S3 | 4 routes (nextpnr seeds) per kernel per side: research/tools/headline38/table38.py:12,72-74 | placement scatter | per-kernel ratios, geomean, the ">1.5x" count | RECOMPUTED: median CV ours edge 3.2 %, Dynamatic edge 4.8 %; per-kernel ratio SE ~3.2 %; geomean 95 % CI over seeds 0.773-0.790 (u8ms). The ">1.5x" count is not bounded (loop_path 1.496; route extremes straddle 1.5 on several) | BOUNDED for the geomean (+-1 %); PARTLY for per-kernel claims and counts |
| S4 | per-(kernel, seed) form choice on ONE route each: research/tools/suite/suite_x4.sh:10; research/tools/headline38/assemble_v30.sh:8,49-50; data/headline38/u8m_rule.txt | x2 / x4 / p8 / x8 ship if "strictly smaller" lat_call_sum_ns, one route each | which form ships per seed, so which rows enter the headline | RECOMPUTED: per-seed noise of a route-vs-route ratio is sd 4.3 % (S5). 9 of the 23 x8 adoptions are within +-8.6 % (2 sd). The kept route is the min of two noisy routes: about -1.7 % bias on near-tie seeds (0.56 x the ~3 % per-route sd); under 0.5 % on the geomean (estimate). Out: out_u8m_choice_noise.txt | PARTLY (small; not stated anywhere) |
| S5 | A/B test 2 "no kernel's 4-seed geomean above 1.03": data/ffmem/README.md:95-97, data/ifconv/README.md:102-105, data/divack/README.md:223-225; research/tools/ab_pair_ctl.py, data/ffmem/ab_judge.py | 4 seeds per kernel against a 3 % threshold | adoption of ffm (refused, edn_fir 1.049), divack (refused; test_divui 1.049 tripped although predicted 1.00), ifconv / M3 / storeonly (adopted) | RECOMPUTED per-seed sd of log(arm / ctl): 4.35 % (ffm_ab2, 14 no-mechanism kernels, n = 53) and 4.29 % (divack_ab, 5 kernels, n = 19). Then: SE of a 4-seed geomean 2.2 %; a no-effect kernel trips the rule 7-9 % of the time; a 16-kernel A/B with NO effect fails the rule 70-77 % of the time; a true +5.9 % regression passes 10 % of the time. Out: out_ab_noise_ffm.txt | UNBOUNDED (no power analysis; the threshold is below the noise). storeonly's rule was written after its data (data/storeonly/README.md:275, disclosed) |
| S6 | A/B measure = ship latency, bench-inclusive, rounded up to 12 ns, median over 4 delay draws: research/tools/suite/suite_one.sh:298-309 | a kernel-only change r shows as 1 + (r - 1)(1 - b), b = bench share (crcu8: b ~0.69, PROGRAM 22:34) | every past adoption (M3, ifconv, storeonly, u8m, p8, x4) and the 1.03 test | owner 22:34 moves every A/B to kernel-only time from now on. Past adoptions are not re-judged | PARTLY |
| S7 | pinned control vs rebuilt arm: data/ffmem/ab_judge.py (control = v30's build record named in the spec header) | arm built at today's checkout, control at v30's | ffm, M3, storeonly (4 of its 16 pairs used the pinned record), divack | same-checkout ctl rebuilds the record's sdf: ffm_ab2 15 / 15 REPRODUCES (seed 1 of each kernel only), storeonly 12 / 12, if_ab all 4 seeds. Kernels with no pinned record are left unjudged (ffm: share_test_2 s1/s2, while_loop_3, image_resize s4) | PARTLY (seeds 2-4 rest on build determinism) |
| S8 | one board, one die, one session's band: band 0.2305 with CARRY4 0.365, SELMUX 0.32, FF 0.40, RAMB 0.30 (header of every Dynamatic sta.txt, e.g. results/dynedge38_u8r/11/sta.txt); SIM-VS-BOARD.md row 10 (7.7 % drift between sessions; whether that was the die or the host clock is open, PROGRAM 23:16 section 7) | one die's calibration as "the corner" of the main column | the headline column (measured band) | RECOMPUTED on the same v25 routes: ratio at SLOW_MAX / at the band = 0.931 geomean (0.947 -> 0.881), 0.581 (while_loop_3) .. 1.037 (digitdiv); 10 of 37 kernels move > 10 %. Out: out_corner_ratio.txt | PARTLY (both columns kept, owner 22:38; no die-to-die data) |
| S9 | Dynamatic on silicon: SIM-VS-BOARD.md:25-31 (item 64) | ONE kernel (collatz), 4 routes, against ours' 207 routes (SIM-VS-BOARD.md:33-38) | "each side's model error" beside the headline (headline38/README.md "Each side's model error") | collatz only: silicon edge 1.05-1.20 x the GLS edge, 1.32-1.49 x the measured-band STA; ours per call 0.99 of GLS. So at the band the model is calibrated for our LUT chains, not for Dynamatic's carry / FF paths | UNBOUNDED beyond collatz |
| S10 | board per-call check at 12 ns host cycles: SIM-VS-BOARD.md:35-38 | bench-inclusive time, quantized | the claim "GLS within 1-2 % of silicon" now applied to kernel-only windows (22:34) | none for the kernel window: on crcu8 the kernel is ~18.5 ns of a 60 ns call (PROGRAM 22:34), under two host cycles | UNBOUNDED for kernel-only figures on short calls |
| C1 | toolchain per side: every row of ours_u8m.tsv (nextpnr 8eb763d9512916cd = npnr_a18) vs every Dynamatic task's toolchain.txt (6e5d224472232d5d, the image) | a nextpnr with LUT-pin delay pricing, the critical input on A6 and a re-place pass (patches/README.md:341-372) against stock-plus-fixes | every headline and validation row (37 / 37, 13 / 13) | research never measured it (JOURNAL.md:18872, 19338, 20227 state the split). MEASURED HERE (a18test/, scripts/a18_one.sh, a18_compare.py -> out_a18_vs_image.txt). Dynamatic's rolled routes were rebuilt with research's own build38.sh plus xray_delay.py and dyn_sta.py at the band. The image binary reproduces the farm's sta_ps exactly (4 / 4). With npnr_a18 the static period is 0.914 of the image's (geomean over 16 kernels, 64 routes, range 0.848 twoloops .. 0.981 fill), shorter on 60 of 64 routes. a18 never re-placed (no "re-place" in pnr.log), and its own reported Fmax looks WORSE (countloop s1 14.31 vs 12.56 ns). So only the same-model STA shows the gain | UNBOUNDED in research; measured here: ~9 % on Dynamatic's period, so ~+9 % on ours / Dynamatic |
| C2 | form-matched headline: research/tools/headline38/assemble_v30.sh:13-16, data/unroll8/README.md:126-137 | Dynamatic built on the form OUR measurement chose (x8 on countloop: Dynamatic +37.5 %, twoloops +55 %, varshift +44 %) | the headline (0.782) and u8m's adoption rule (3) (">= 3 % drop") | RECOMPUTED over 37: ours u8m / v30 0.981, Dynamatic form-matched u8m / v30 1.041. Headline 0.782 vs Dynamatic at its faster form 0.825 (+5.5 %). At the faster form the move is 0.841 -> 0.825 (-1.9 %): rule (3) would fail. Research predicted and disclosed this (unroll8/README.md:131-132) under the owner's 12-03 "same input" rule. Out: out_u8m_decompose.txt | PARTLY (column exists; the adoption used the favourable one) |
| C3 | Dynamatic's buffering: research/tools/dyn38/front.sh (on-merges, version=fpga20) | Dynamatic's untuned buffering against our tuned flow | every Dynamatic row | nothing yet: the owner ordered a timing-driven sample (22:38 "Two more"); JOURNAL.md:22184-22189 says queued | UNBOUNDED |
| C4 | "nextpnr's period is SLOW_MAX": research/tools/suite/dyn_sta.py:7, PROGRAM.md:1362, owner 22:38 ("use nextpnr's own SLOW_MAX period only in the SLOW_MAX column"); the "Dynamatic at nextpnr" / "shipped ratio" columns of every table | nextpnr's chipdb delays against prjxray's SLOW_MAX (what the GLS and ours use) | the published shipped column (0.475 in table_u8ms) and the planned SLOW_MAX column | RECOMPUTED on dyn_smax.tsv (149 routes): dyn_sta at prjxray SLOW_MAX is 1.16-1.53 x nextpnr's period (median 1.32); the SLOW_MAX GLS FAILS at nextpnr's period on 95 / 149 routes (28 kernels). Research knew (JOURNAL.md:10348-10351 "1.28x nextpnr's"; :15958 "they mix models"). Out: out_smax_edge_vs_nextpnr.txt | UNBOUNDED as published |
| C5 | margins: ours as shipped (sizing guard, 1.155 etc.) vs Dynamatic's bare STA | unlike margins | the new static headline | RECOMPUTED (bench-inclusive, u8m rows): ours ship / Dynamatic cycles x STA 0.662; less 36 ns per call 0.612; with Dynamatic x 1.155 0.530. So the matched factor moves the figure 13 %. And ours' margin is not one factor: edge = ship on 5 routes (no rung of margin), ship / edge up to 1.233 (branchloop). Out: out_static_estimate.txt | PARTLY (owner 22:38 orders the match; how an additive guard is matched is open) |
| C6 | mixed versions in one table: ours_u8m.tsv parts, dyn_u8ms.tsv rows | ours: 105 v29 routes (tfedge cut/comp, 6 commits, 12-13/14) + 24 v30 p8 (local) + 23 u8m; Dynamatic: 8 source tables, 12-03 .. 12-22, >= 14 tree commits (status.txt of each request). Validation stays at v30 while the headline moves | which rows sit side by side | RECOMPUTED provenance (scripts/dyn_provenance.py): dyn.tsv 55, v22s 24, p8 24, u8m 23, u4b 11, v20 6, v22pb 4, st2 4. Bounded by: emission byte-identity checks (data/pred8v29/README.md:59-62, 77 / 83 identical), the version-check task in dynedge38_v22pb, and only 8 commits touching cells/gls, research/tools/dyn38 or dyn_sta.py in 8acc13adfc..4e068edbed (git log), each stated exact. The resume gap: audited in T26x | PARTLY |
| C7 | memory harness: research/tools/dyn38/wrap38.py:14-20, cells/hw/gen_bench.py:189-191 | Dynamatic store kernels share one RAM port through one extra LUT; Dynamatic arrays filled by a simulation backdoor (no host mux); ours carries a host slot in its memory port | memory kernels' rows | disclosed for Dynamatic (headline38/README.md v22 section); not measured on either side | UNBOUNDED (small, opposite signs) |
| C8 | call boundary: research/tools/suite/dyn_vsim.py:128-133 and research/tools/dyn38/host38.py:3-6 (reset between calls) vs ours' kernel window (req rise -> done rise, 22:34) | where a call starts and ends on each side | short-call rows (test_memory_12 ~7 cycles per call: one cycle is ~14 %) | not checked | UNVERIFIED. Also: Dynamatic's harness resets per call, so it cannot measure the owner's new throughput metric (22:47 item 3) |
| C9 | area: research/tools/dyn38/build38.sh:80 vs research/tools/suite/suite_one.sh:161-164 | Dynamatic = yosys LUT count of the whole dynsil_top (wrapper, memories, kernel) after synthesis; ours = routed SLICE_LUTX under udut | the owner's new area columns (22:47 item 2) | not like with like yet; no area column published | UNBOUNDED (fix before publishing) |
| C10 | front page: README.md:141-150 | Dynamatic 12.73 / async 47.66 ns (3.7x) etc., August flow, one route at nextpnr's default seed (data/dynamatic_ref/README.md) | a published figure | contradicts table_u8ms (xorshift 0.797); not marked superseded (README.md last changed 2026-09-20) | UNBOUNDED (stale) |
| B1 | Dynamatic's cycles per call: research/tools/suite/dynamatic_est.py, checked by research/tools/suite/dyn_vsim.py | an estimator's cycle count | every Dynamatic figure (cycles x period) | RECOMPUTED: all 112 vsim.txt under $SHARED/dyn38/front*/ say "N calls, 0 differ" (results and cycles, zero-delay Verilog) | BOUNDED |
| B2 | combinational loops in Dynamatic's timing graph: research/tools/suite/dyn_sta.py:191 (unsorted pins are left out) | pins on or after a loop | Dynamatic's static period | RECOMPUTED: "unsorted pins 0" on 363 / 363 sta.txt in results/ | BOUNDED |
| B3 | our edge-tool changes across the rows' dates: git log 0e8781bcfc..4e068edbed on research/tools/ouredge, margin, cells/gls, bench_gate.sh | rows of ours made 12-13 .. 12-22 | which rows mix | 2 commits, both process only (stop / retry a rung: e208958155, 5a79d20937) | BOUNDED |
| S11 | the validation PREDICTION: data/validation/README.md:148 | predicted geomean 0.90 (0.75-1.05) for the 13-17 kernels | how far the headline generalises | result 1.741 (table_vals.txt): outside the range by ~1.7x. Two kernels with our rows are out of the mean for want of a Dynamatic row (prime: NO-RESULT; modul64: NOT-FILED, predicted 1.50) | measured; supports S1 |
| M1 | research/tools/suite/dyn_sta.py:191-199 | captures with no arrival are skipped silently; DSP48E1 (and some RAMB18 pins) have no clock-to-out, so no launch | Dynamatic's static period on 19 of 37 headline kernels (any with a DSP), and 3 validation kernels | RECOMPUTED over all 363 Dynamatic sta.txt in results/: unanalysed captures = 63.8 + 9.6 per DSP48E1 + 16.7 per RAMB18 (rms 21); 133 / 363 routes have DSPs; 0 / 363 critical paths launch at a DSP. Proven misses (edge > STA): share_test_2 s1-s4 1.16-1.32 AND mul_example s1 / s2 1.005 / 1.089 at the band; mul_example s2 1.074 at SLOW_MAX. hw-docs/05-timing-signoff.md:27,50 asks for the opposite ("nothing to report must be unreachable by accident"). Out: out_dyn_unanalysed_by_kernel.txt, out_dyn_unanalysed_fit.txt, out_dyn_edge_vs_sta_u8ms.txt | UNBOUNDED. Checked directly on horner s1's SDFs (nextpnr's and xray_delay's, a18test/horner_s1_a18/): its 3 DSP48E1 cells carry 0 IOPATH and 0 SETUPHOLD, so no path into, through or out of a DSP is timed. RAMB18 cells DO have CLK->DO and setup arcs (fill / gather SDFs); their ~17 unanalysed pins per RAM fit constant-driven inputs (DI / DIP of load-only memories), i.e. likely harmless (UNVERIFIED per pin). "STA >= GLS edge" is necessary, not sufficient: the edge comes from test inputs |
| M2 | research/tools/suite/dyn_sta.py:18 | no clock network delay, no skew, no uncertainty, no hold check | Dynamatic's static period | the owner's sign-off (22:47 item 1) wants the capture clock at its min and uncertainty added | UNBOUNDED (size UNVERIFIED; a BUFG clock's skew + jitter is typically 0.1-0.3 ns, 1-4 % of a 7-9 ns period) |
| M3 | "typical silicon" column (22:47) = both sides at the measured band | Dynamatic's STA at the band vs ours' GLS at the band | the column's label | item 64: Dynamatic's silicon runs 1.32-1.49 x faster than its band STA; ours' band GLS is within 1-2 % of silicon (S9). A static period is not a typical-silicon figure | PARTLY (one kernel on Dynamatic's side) |

## The places that matter most

1. **The kernel set (S1, S11). Grade PARTLY.**
   - The headline's 37 kernels were picked by an old method (kernels with a per-iteration P in flow v10). They are also the
     kernels the flow was tuned on.
   - On 13 new kernels the ratio is 1.741, against 0.829 on the 37: a factor of ~2.1. The validation PREDICTION was 0.90
     (0.75-1.05).
   - The two sets' kernel-resampling intervals do not overlap: 0.66-0.92 against 1.28-2.44.
   - 21 suite kernels are not timed at all.
   - This is the largest effect on any published figure. It is measured, but the headline does not carry it.
2. **Dynamatic's static period misses paths (M1, M2). Grade UNBOUNDED.**
   - In the SDF, DSP48E1 cells have no timing arcs at all (0 IOPATH, 0 SETUPHOLD on horner's 3).
   - dyn_sta.py skips every capture that has no arrival time, with no warning: about 10 pins per DSP48E1, on all 133 DSP
     routes (19 headline kernels).
   - The GLS proves a miss on share_test_2 (edge / STA 1.16-1.32) and also on mul_example (1.005 and 1.089), which no
     owner text names.
   - There is no clock skew or uncertainty either.
   - All of this makes Dynamatic's period too short, which favours Dynamatic. The size is known only where the GLS
     exposes it.
3. **Dynamatic is not set up at its best (C1, C2, C3). These go the other way and favour us.**
   - Same nextpnr binary: MEASURED here. a18 shortens Dynamatic's static period to 0.914 of the image's (16 kernels,
     60 of 64 routes), so about +9 % on ours / Dynamatic.
   - Its own form: +5.5 % on the edge headline (0.782 -> 0.825). This also carried the u8m adoption: at Dynamatic's
     faster form the move is -1.9 %, not the 3 % that rule (3) needs.
   - Timing-driven buffering: not measured.

   Grades: C1 and C3 UNBOUNDED in research; C2 PARTLY.
4. **nextpnr's period is not prjxray SLOW_MAX (C4). NEW; not in the 23:16 list. Grade UNBOUNDED as published.**
   - At prjxray SLOW_MAX, dyn_sta gives 1.16-1.53 x nextpnr's period (median 1.32).
   - The SLOW_MAX GLS fails at nextpnr's period on 95 of 149 routes.
   - Two things still use nextpnr's period: the published "shipped" column and the owner's 22:38 plan for the SLOW_MAX
     column. Both pair two different delay models. The fix: use dyn_sta.py --band 1.0 on xray.sdf (edge38.sh already
     computes it as "prjxray SLOW_MAX").
5. **The A/B rule cannot see what it decides on (S5, S4). NEW; not in the 23:16 list. Grade UNBOUNDED.**
   - The noise per seed is 4.3 % (sd of log(arm / ctl): 4.35 % in ffm_ab2, 4.29 % in divack_ab).
   - The threshold is 3 % on a 4-seed geomean. So a 16-kernel A/B with no effect fails 70-77 % of the time, and a real
     6 % regression passes 10 % of the time.
   - 9 of the 23 x8 per-seed adoptions were within 2 sd of that noise.
6. **One die, one corner, one Dynamatic kernel on silicon (S8, S9, S10, M3). Grade PARTLY.**
   - Moving from the band to SLOW_MAX changes the ratio by -7 % on the geomean, and by more than 10 % on 10 kernels.
   - Dynamatic's model error on silicon is known for collatz only. There, silicon runs 1.32-1.49 x faster than its band
     STA, while ours is within 1-2 % of its band GLS. So a "typical silicon" column of band STA against band GLS is not
     like with like.
   - Board checks count 12 ns host cycles, so they cannot check a kernel-only window of tens of ns.

## Overlap with the afpga 23:16 UTC section (63d7690199, "ten reviewers")
Already named there, and confirmed here with numbers:
- forms (C2): the same 0.981 / 1.041 split;
- per-(kernel, seed) in-sample form choice (S4): adds 9 of 23 within the noise;
- every suite kernel gets a row (S1): adds the non-overlapping bootstrap and the PREDICTION miss;
- the same nextpnr (C1): the 23:16 text estimated 5-10 %; MEASURED here 8.6 %;
- DSP48E1 arcs (M1): adds that dyn_sta drops the captures silently, ~10 per DSP, the SDF has 0 arcs, and mul_example;
- memory banking / port B (C7), throughput without the reset (C8), clock uncertainty (M2), and the stale SLOW_MAX column.

NOT named there (new from this sweep): C4 (nextpnr period is not SLOW_MAX), S5 (A/B threshold below the noise), S6 (past
adoptions on bench-inclusive, rounded time), S2 (6 kernels rest on one call; validation calls of 2-7 cycles), S10 (board
resolution against kernel-only windows), M3 ("typical silicon" column unlike), C9 (area counted at different stages and
scopes), C10 (stale front-page figures in README.md:141-150).

## Scripts and outputs (all in /tmp/bot/t270/sweepB/)
- scripts/dyn_edge_vs_sta.py -> out_dyn_edge_vs_sta_u8ms.txt, out_dyn_edge_vs_sta_val.txt (edge / STA per Dynamatic row).
- out_dyn_sta_tasks.txt (363 Dynamatic sta.txt headers + DSP / RAMB counts from fasm_audit.log / route.txt),
  out_dyn_unanalysed_by_kernel.txt, out_dyn_unanalysed_fit.txt (the per-DSP fit).
- scripts/seed_scatter.py -> out_seed_scatter_u8m.txt, out_seed_scatter_val.txt (CVs, bootstrap).
- scripts/u8m_decompose.py -> out_u8m_decompose.txt; out_u8m_choice_noise.txt.
- scripts/ab_noise.py -> out_ab_noise_ffm.txt.
- scripts/a18_one.sh, scripts/a18_compare.py -> out_a18_vs_image.txt; a18test/ (results.txt, results2.txt, per-route logs;
  SDFs kept for horner_s1_a18, fill_s1_a18, gather_s1_a18 as M1's evidence).
- out_ab_noise_divack.txt (divack's per-seed noise).
- scripts/dyn_provenance.py (C6); scripts/static_estimate.py -> out_static_estimate.txt; out_smax_edge_vs_nextpnr.txt;
  out_corner_ratio.txt; out_callset_shares.txt.

## Not checked (UNVERIFIED)
- The size of M2 (clock skew / jitter), C7 (memory harness LUTs), C8 (call boundary): estimates only.
- Which RAMB18 input pins are the ~17 unanalysed per RAM (fits constant DI / DIP pins; not checked pin by pin).
- The a18 sample (C1) is 16 kernels in their ROLLED form, at the band only. It is not the headline's x4 / x8 forms, and not
  SLOW_MAX (image-binary SLOW_MAX figures exist here for 4 routes only). Like every dyn_sta figure, it misses DSP paths (M1).
- Whether a18's async patches do anything unsafe to a clocked netlist (the 23:16 text asks for this check): not checked here.
