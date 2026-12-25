# m15b: rule F' no-path and elem_arc on every through-cell hop (helper, 12-25 04:40-05:35 UTC)

Research's answer of 12-25 04:35 (`git -C repo show ca22d22d7d8`, research/FOR-NPNR.md), ported from its description
(their code is not in git yet; vocabulary from what is):
1. A rule F' line with no path back is not vacuous. An unmeasurable F' line is a GATING gap `F'-unmeasured`; only an
   exhaustive polarity-blind no-path is excused, as `F'-nopath`, COVERED.
2. elem_arc applies to every through-cell hop of the polarity walk, not only to SLICE_LUTX hops.

Everything is PROVISIONAL until research's code (v341d) lands: see "Re-align" at the end.

## What changed (local nextpnr branch npnr-m15, never pushed)

Two commits on 19df1e51 (m15 pre), 10 files, +152 / -61, all in xilinx/rulec:
- **c61235b5**: the two rules.
- **06d434c8**: elem_arc memoized per call (no change in meaning; see "Speed").

Flags and defaults are the same as at 19df1e51 (`rulec.h:150`, `rulec_round.h:49`: polf, fprime, elem_arc; the
`--no-polf` / `--no-fprime` / `--no-elem-arc` switches). Only the meaning of elem_arc widened. The C++ name
`elem_arc_lut` became `elem_arc` everywhere (options, CLIs, ctx, polf_test), and `lut_min` became `every_hop`.

| file:line (at 06d434c8) | what |
|---|---|
| rulec.h:143-150 | the Options comment: elem_arc is every through-cell hop at its own instance's smallest arc |
| rulec.h:477 | `shortest_to(..., int limit = 200000, bool *limited = nullptr)`: the blind walk reports a cut-off |
| rulec.h:500-506 | `shortest_to_pol(..., bool every_hop, int limit = 400000, bool *limited)`. PolSetup has no LUT list any more |
| rulec.h:575 | `FPRIME_NOPATH[] = "no path back, even polarity-blind (exhaustive)"`: the row text that marks the excused case |
| rulec.h:609-611 | `fprime_nopath(row)`: rule F', status gap, why starts with FPRIME_NOPATH |
| rulec_walk.cc:485, 523-526 | shortest_to sets `*limited` when it stops at its limit |
| rulec_walk.cc:619-671 | shortest_to_pol: the elem_arc memo (per-pin generation stamp, thread-local) |
| rulec_walk.cc:736 | `bool emin = through && (every_hop \|\| ps.forced[inst] == (int8_t)r2);` (was: `\|\| (lut_min && lut[inst])`) |
| rulec_ctx.h:1448-1456, 1529-1549 | rule_fprime: the no-path cases (below). The vacuous row is gone |
| rulec_verdict.cc:563 | exit_codes: an F'-nopath row is not a tighten problem; every other F' gap still is |
| rulec_verdict.cc:1267 | triage: an F' gap's kind is `F'-nopath` when fprime_nopath(row), else `F'-unmeasured` |
| rulec_verdict.cc:1518-1523 | `F'-nopath` goes in as COVERED, with why "rule F' (gated): neither the polarity walk nor the polarity-blind walk from the line's tail reaches its input, and neither stopped at its limit: no rule F walk can cross this line (formal A124 Q2, polf ARGUMENT 4(e)), so premise P3 is not relied on here". F'-unmeasured keeps its GATE text |
| rulec_round.cc (header) | comment: elem_arc on every through-cell hop (m15b) |
| polf_test.cc:86, 97 | new mode `verdict`: puts rows the way run_tighten does, runs c.triage(), prints each gap's disp / kind / why, the tighten exit code and PASS / FAIL. The blind walk prints `(limit)` |

## The exact no-path definition (rulec_ctx.h:1529-1549)

The case applies to each FASTRISE line whose taps come from one net and whose chain is traceable. Lines with taps from
more than one net, or with an untraceable chain, were already gaps (F'-unmeasured) and are unchanged.

1. **P** = `shortest_to_pol(tail, RISE -> src, FALL)` on W[EARLY], with elem_arc on every through-cell hop (when
   elem_arc is on). Its limit is 400000 states (pin x rise/fall). A state is counted when it is popped, after the
   target test and after skipping stale entries.
2. If P is found, the line is a measured F' row, as before.
3. If P is ABSENT because the walk stopped at its limit: gap, **F'-unmeasured** (GATE). Why: "the walk from the tail's
   rise back to its input's fall reached its limit -- not audited".
4. If P is ABSENT and the walk ended on its own, then **B** = `shortest_to(tail -> src)` on W[EARLY]. This is rule F's
   walk from before polf (rulec_walk.cc:485, the port of tighten.shortest_to). It follows every arc of the graph, with
   no side-arc skips and no polarity. Its limit is 200000 pins, counted the same way.
   - If B is found: **F'-unmeasured** (GATE). Why: "no path ... by polarity, but a polarity-blind one (B) -- not
     audited".
   - If B is ABSENT because B stopped at its limit: **F'-unmeasured** (GATE). Why: "... and the polarity-blind walk
     reached its limit -- not audited".
   - If B is ABSENT and B ended on its own: **F'-nopath**, COVERED, and not a tighten problem. Why: FPRIME_NOPATH + ":
     the tail reaches its input by no path -- no rule F walk crosses this line".

In short, F'-nopath means: neither walk reaches the input, and neither walk was cut off. Any cut-off, or a blind path
where the polarity walk found none, is F'-unmeasured and gating.

## Builds and shas (final: npnr-m15 06d434c8)

- **Drivers** (rulec_size, rulec_round_compat, polf_test, ...): rebuilt with rc 0 and 0 warnings.
- **Pre-builds**, rebuilt in place (build/m15pre{,c,t}, FORCE=1, after checking /proc/*/exe): rc 0; 0 warning lines in
  xilinx/. The only warnings, 10 lines, are in common/hashlib.h. Version `0.9.2-260-g06d434c8`; build/ == tc/.

  | toolchain | sha256 (06d434c8) | toolchain.sh |
  |---|---|---|
  | tc/m15pre | `dc7a5ab5a15d82a4ea81c8adcbdad8401b4fc2cfef76e11566429dcf9a8727e3` | 10 ok |
  | tc/m15prec | `223fdd16559dde6978b97ae937a2d0d846423c6f5de48133e78fa25d7a4eb02d` | 10 ok |
  | tc/m15pret | `c26bb898d2829acfd09faf4769336b87d7bf942ef63b1605d759604eb5c39479` | 10 ok |

  toolchain.sh gives rc 0 and 10 / 10 ok for each, run from repo/ and from runs/m15/res.
- **Superseded shas** (pass 1, c61235b5, no memo): db2cb760..., 0c77e89f..., 1e3c6ebc....
- **Literals.** All three binaries contain `F'-nopath`, the FPRIME_NOPATH text, "but a polarity-blind one (" and "the
  polarity-blind walk reached its limit". tc/m14 contains none of them.
- **Patch.** repo/npnr/patches/m15pre/npnr-async-timing.patch was regenerated (`git diff e79c6b16 npnr-m15`):
  34452 lines, 68 files, +33622 / -15.
  - sha256 **`80716f63b10f81467d09099c98c4290469d7f98369d3105c50dac29282493dd1`**; the old m15pre patch was 7b651af9....
  - srcchk (e79c6b16 + the patch against npnr-m15's tree): diff -r rc 0, 1080 files, 0 diff lines.
  - The patch file in repo/ is modified and not committed: the caller commits it.

## Checks

Every check ran twice: once on c61235b5 (pass 1) and once on the final 06d434c8 binaries (pass 2). Pass 2's chk.log
equals pass 1's line for line, with times masked. The logs are in results/.

**d. Unit cases** (scratch/m15b/unit/mkcases.py on polf_test; results in unit/out.txt): **40 / 40 ok, RESULT PASS.**
- The polf cases are kept. e2's expectation is flipped: a non-LUT hop now takes its smaller arc, 300 (polf: 330). The
  old vacuous p3 case was dropped.
- The new cases:
  - e3: a MUXF7 hop I0 -> O (80) is charged S -> O's 50: 300 (without elem_arc: 330).
  - e4: a CARRY4 hop CI -> CO3 (120) is charged S3 -> CO3's 60: 310 (without: 370).
  - e5: a CARRY4 entered at its smaller arc is unchanged: 310.
  - p1 (verdict mode): F' +140, PASS, exit 0.
  - p2: F' -760, FAIL, exit 1.
  - p3: an exhaustive blind no-path is a gap row with the FPRIME_NOPATH why, COVERED F'-nopath, PASS, exit 0.
  - p4: taps from 2 nets, GATE F'-unmeasured, FAIL.
  - p5: a blind path of 300 and no polarity path: GATE F'-unmeasured, FAIL, exit 1.
  - p6: the polarity walk is cut off (a binate chain, 2 x 200203 states > 400000): GATE F'-unmeasured, FAIL, and the
    why names the limit.
  - p7: the polarity walk is exhaustive (200203 states) and the blind walk is cut off (200203 pins > 200000): GATE,
    FAIL.
  - Walk probes: p3's blind walk returns None and is not limited; p6's polarity walk returns None (limit); p7's blind
    walk returns None (limit).
- **Negative control:** m15pre's polf_test fails exactly the 14 changed cases (unit/out_old.txt, RESULT FAIL (14)).

**a. Regression, F' and elem_arc off** (`--no-fprime --no-elem-arc`; 15 rounds of scratch/m15pre: cl_r1 cl_r4 a1_r1
if3_r1 lf_r1 pr_r1-6 tm_r1-4):
- **15 / 15: p1 2/2 RESULT SAME, 0 DIFFER lines.** Every F row equals the combined tree's Python, for example cl_r1
  8470/8470 and 8365/8365, pr_r5 1078/1078, tm_r1 670/670.
- Each round's cmp output is identical (masked) to m15pre's chk1.
- rulec_round_compat on the 14 lane rounds: 14 SAME / 8 DIFFER each (the known in-net candidate list), identical to
  m15pre's round files.

**b. elem_arc on every hop against LUT-only.** This ran m15pre's drivers (LUT-only) against the new ones, with F' and
elem_arc on, every audit run dumped (--so-dump), both corners, and every F and F' row compared.
- **13 of 15 rounds: 0 rows move.** That is 0 F rows and 0 F' rows at both corners (results/chk.log, the "b" lines).
- **pr_r5 and pr_r6: one line moves, `F bridge_i.udut.udivui0.udly`**, in every audit run (67 runs on pr_r5 at each
  corner, 68 on pr_r6). The value only goes down, with no sign change:
  - SLOW: -828 ps (pr_r5 base 15987 -> 15159).
  - FAST: -362 ps (6974 -> 6612).
  - 0 F' rows move.
- **Through which primitive:** a DSP48E1 and a SELMUX2_1 (MUXF7/F8), not a CARRY4. tools/hopdiag.py re-walks the line
  in Python on frdiag's twin graph (tighten.shortest_to_pol with a predecessor per state) three ways: forced hops only,
  + LUT hops, + every hop. Results: results/hop_pr_r5_{slow,fast}.txt.
  - The path is the same in all three walks: 48 hops SLOW, 50 FAST.
  - Two hops are charged below their own arc:
    - The multiplier `ucmpi4 ... sliceB[0].mul` (DSP48E1), into P7 on a fall: own arc 1391 is charged 707 SLOW
      (-684); 609 is charged 308 FAST (-301).
    - `ucmpi4 ... mux8/OUT` (SELMUX2_1), on a rise: 220 is charged 76 SLOW (-144); 80 is charged 19 FAST (-61).
  - Sum: SLOW -828, FAST -362, exactly the C++ rows' move. That makes this an independent Python cross-check of the C++
    walk.
- **Consequence:** pr_r5 FAST sizes.vh changes (results/sizes_diff_pr_r5_fast.txt):
  - `BD_SZ_BRIDGE_I_UDUT_UCMPI4` 613 -> 620, i.e. +7 links on the line whose DSP sits on the walk, about the 362 ps
    lost;
  - `BD_SZ_BRIDGE_I_UDUT_ULINK_N46_UACK` 106 -> 108.
  - 8 of the 77 FAST audit runs have different keys on the two sides (matched 69, only-old 8, only-new 8), most likely
    the runs that carry the changed sizes. The dumps are deleted, so this was not confirmed.
  - pr_r5 SLOW, both corners of pr_r6, and every other round: sizes.vh SAME. negative_sized.tsv and signoff.txt are
    SAME everywhere. Every driver returns rc 0 on both sides.
- **The every-hop rule can bind on every route:** the census (results/chk.log "census") finds non-LUT outputs whose
  own-instance in-arcs differ on all 15 rounds. Examples: CARRY4 on cl_r1, 164 cells and 1198 differing outputs;
  SELMUX2_1 317; prime's 6 DSP48E1, 540 outputs. It binds on a walk only on pr_r5 and pr_r6.

**c. F' on** (base run, per corner; SLOW and FAST are identical):
- **Totals per corner: measured 498, F'-nopath 13, F'-unmeasured 0, F' gating rows 0.**
- Measured counts equal m15pre's F' rows on every round:
  - tm_r1 35, tm_r2-4 2;
  - pr_r1 44, pr_r2-3 10, pr_r4-6 11;
  - cl_r1 158, cl_r4 6;
  - if3_r1 47, a1_r1 111, lf_r1 38.
- F'-nopath lines:

  | round | line |
  |---|---|
  | tm_r1 | ulink_n_arg1.uack |
  | pr_r1-6 | ulink_n1__0.uack |
  | cl_r1, if3_r1, a1_r1 | ulink_n1__1.uack |
  | lf_r1 | 3 lines: ulink_n11.uack, ulink_n_arg0.uack, ulink_n_arg1.uack |
  | tm_r2-4, cl_r4 | none |

- **Cross-check with frdiag.py** (research's P3 diagnostic, re-run at runs/m15/res): 511 lines, 498 measured, 13 NA.
  frdiag's blind t_back is also NA on all 13, and there are 0 other cases. **The C++ nopath list equals frdiag's NA
  list on 15 / 15 rounds at both corners.**
- verdict.tsv against m15pre's full run, with F' on:
  - It gains one `COVERED G - G F'-nopath <line> rule F' (gated): ...` line per nopath line, and the header's covered
    count rises by the same number (for example cl_r1 92 -> 93; lf_r1 +3). Nothing else differs (results/verdict_diff_*).
  - report.txt gains that triage entry and the `F'?` gap note.
  - Tighten exit codes are unchanged.

**e. Refusals, no environment, hook faults** (drv_m15b.sh and lanes_m15b.sh: scratch/m15pre's scripts, re-run on the
rebuilt binaries):
- **Refusals:** rc 3 for the s11t / rw / v341b / m5c2 / m14 / polfres2 trees and rc 0 for m15/res. The names are the
  same: npnr-m13 (2), m12, m10, m14 (1 each).
- **Parallel-arc control:** dup and hookP give rc 1 with the same words; plain and plain_m14 give rc 0, and their
  verdict.tsv is the same as the step's.
- **refuse.txt and pa_route.txt against m15pre's (masked): SAME.**
- **No environment** (mul_example s2, task 152, tc/m15pre; no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable):
  - hold fix off: hold FAIL (-186 ps, 13 failing), fasm e71f3953af2f, npsdf cae4c5558502;
  - NEXTPNR_HOLD_FIX=1: PASS, fasm 4c9d7a44fa27, npsdf 109ddf327078;
  - both results SAME as m15pre's and m14's (nextpnr sha masked).
- **Hook faults** (tc/m15pret, XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson, test_memory_10 s2):
  - rounds 1 and 3 fall back with the same warnings, and round 2 runs in-process;
  - the round lines and final sdf 5a313643 / fasm 441a4c48 are the same as m15pre's tm_m15t_e4 and tm_m15c;
  - every file cmp_round compares is ==.
  - cmp_round still prints rc 1, "VERDICT DIFFERS (6)". All 6 are routed.json / arcs.tsv present only in the new lane,
    because m15pre's records were pruned to md5s.
  - Against those md5s, 5 files differ:
    - the routed JSONs differ only in the creator string: with `0.9.2-260-g06d434c8` replaced by m15pre's
      `0.9.2-258-g19df1e51`, the md5s equal m15pre's (r1 f874b63a, r2 97729c97, r3 04571fc8, hw 97334358);
    - the .bit is 1 byte longer, because its header carries the lane path (runs/m15b against runs/m15). Its fasm is
      identical.

## Speed (the second commit)

Every through-cell hop now asks for elem_arc, and a CARRY4 output has up to 9 in-arcs. On c61235b5 that made prime's
sign-off sizing about 1.7x slower: pr_r1 SLOW 13.4 s against 7.1 s before.
- Fix: elem_arc is kept per call, which is what the Python's emin dict does (rulec_walk.cc:649-671).
- memo_chk.sh (results/memo.log), pr_r1 / pr_r5 / cl_r1 at both corners: every row of every family, verdict.tsv,
  sizes.vh, negative_sized.tsv and signoff.txt are SAME with and without the memo.
- Times with the memo: pr_r1 6.99 s (13.40 s without), pr_r5 8.97 s (15.00), cl_r1 19.1 s (19.3).
- Pass 2's check b times, every hop against LUT-only: pr_r1 6.96 / 6.80 s, pr_r5 9.29 / 9.09 s, cl_r1 18.76 / 20.11 s
  (every round within +3%).

## Predictions scored (PREDICT.txt, written before any build or check)

| id | prediction | result |
|---|---|---|
| B1 | compiles, 0 warnings in xilinx/ (the same 206 upstream lines) | **hit**: 0 in xilinx/. The upstream count was wrong: incremental builds compiled 19 and then 3 files, and their output has 15 and then 10 hashlib.h warning lines |
| B2 | toolchain.sh 10/10 for the three | **hit** |
| U1 | every unit case passes, e2 flipped, the new cases as listed | **hit** (40/40) |
| A1 | regression SAME on 15, compat as m15pre | **hit** |
| Bb1 | 0 F rows move on all 15; if any, through a CARRY4 | **miss**: pr_r5 and pr_r6 each move one line (udivui0.udly, -828 SLOW / -362 FAST) through a DSP48E1 and a SELMUX2_1, not a CARRY4 |
| Bb2 | 0 F' rows move | **hit** |
| Bb3 | non-LUT cells with differing in-arcs exist (CARRY4 at least) | **hit** (CARRY4, SELMUX2_1, DSP48E1 on every prime route) |
| C1 | measured = m15pre's F' rows, 498 a corner | **hit** |
| C2 | F'-unmeasured 0 | **hit** |
| C3 | nopath = frdiag NA, blind NA too; 11 a corner, lf_r1 one | **partial**: the lists are equal and blind NA holds on each, but there are 13 a corner (lf_r1 has 3) |
| C4 | verdict differs only by the F'-nopath lines and header; sizes and negative_sized SAME; exit codes unchanged | **partial**: the verdict part, negative_sized and exit codes hit. sizes.vh differs on pr_r5 FAST because of Bb1's move (elem_arc, not F') |
| E1 | refusals and parallel-arc control as m15pre | **hit** |
| E2 | no environment: e71f3953af2f / cae4c5558502 FAIL; fix PASS 4c9d7a44fa27 | **hit** |
| E3 | hook faults: r1 and r3 fall back, final 5a313643 / 441a4c48, cmp_round VERDICT SAME | **hit in substance**: every compared file is ==, and the md5 differences are only the version string and the bit header's path. cmp_round's own verdict text reads DIFFERS because m15pre's record was pruned |

Score: 10 hits, 2 partial, 1 miss, plus E3 a hit with one wrong detail.

## Re-align when research's code (v341d) lands

1. **Names and texts:** the kinds `F'-nopath` and `F'-unmeasured`; the FPRIME_NOPATH prefix and the three unmeasured
   texts (rulec_ctx.h:1536-1547); the COVERED why (rulec_verdict.cc:1520-1522); the `F'?` gap note; the header's
   covered count.
2. **Whether F'-nopath is a tighten problem** (exit code). Here it is not (rulec_verdict.cc:563).
3. **The exhaustiveness test.** Here both walks end on their own, without reaching their limits: 400000 polarity states
   and 200000 blind pins, counted at the pop after the target test and the stale skip. Research may use an unlimited
   reach (a BFS as in nachk/reach.py), other limits, or another count. The blind walk here follows every arc with no
   side-arc skip, like tighten.shortest_to. Check that theirs does the same.
4. **The order of the cases.** This port tries the polarity walk first and runs the blind walk only if the polarity
   walk is exhaustive. A limited polarity walk is gating without a blind walk. All three unmeasured cases gate, so only
   the why text could differ.
5. **The elem_arc predicate and domain** (rulec_walk.cc:736 and the memo's min). Every through hop (cell input ->
   output of the same instance) takes the minimum arc over all of that output's in-arcs from its own instance: every
   input, whatever its unateness, including DSP48E1 and SELMUX2_1. This matches Python's `through` and elem_arc as
   they stand in git. If research restricts the domain (combinational or LUT-like cells only, or by polarity), the
   prime move above is where it shows. Research's census of 128 routes said only LUT hops changed anything; on these
   15 rounds pr_r5 and pr_r6 move through a DSP48E1 and a SELMUX2_1. Check their census against pr_r5 and pr_r6 (FAST
   sizes ucmpi4 613 -> 620).
6. **The census numbers:** 498 measured, 13 nopath and 0 unmeasured a corner here, against their 589 / 59 SLOW and
   525 / 58 FAST over 128 routes. Compare the line lists on the routes both have.
7. **The memo** is an implementation detail. Drop it if theirs differs; the rows will not change.
8. **The opt-in status** of F' and elem_arc (flags unchanged here), and the row key, text and placement of F' rows.

## Files

- **Scripts** (scratch/m15b):
  - check scripts: chk_m15b.sh, pipe_chk.sh, pipe2.sh, cmp_cx.py, census_nonlut.py, memo_chk.sh;
  - build and lane scripts: builds_m15b.sh, drv_m15b.sh, lane_m15b.sh, lanes_m15b.sh, srcchk_m15b.sh;
  - tools/hopdiag.py; unit/mkcases.py.
- **Results:** scratch/m15b/results/, logs with paths scrubbed.
- **Bulk:** runs/m15b, pruned to 31 MB (logs, drv/, the pruned lanes' md5 records). runs/ is at 20G, as it was
  before this campaign. Delete runs/m15b when this lead lands or is dropped.
