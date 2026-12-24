# v32: the next re-timing campaign, parameterised by which candidates are adopted -- PREPARED, NOT FILED

## STATIC headline (owner 2026-12-22 22:38 UTC; helper x8land, times from date -u): v32 files builds only, on a21

The owner made static timing the headline on both sides (research/PROGRAM.md, "the headline is STATIC timing"): edge
searches are no longer a speed figure and are NOT filed for a new flow version. So v32 files NO edge request on either side
(the old drafts v32e1_v / v32e1_l / v32e1_s and v32d are gone; their bodies v32_edge.sh / v32_dyn.sh stay as records).
v32 = its builds (ship routes) + Dynamatic's routes for STA. The static table is helper sta's (Dynamatic's STA) and helper
kwin's (our kernel-window re-time of the shipped routes); nothing here computes a speed figure.
- **v32's nextpnr is npnr's a21** (FOR-NPNR 22:23; a18 + the DSP-chain legaliser fix, claude/npnr
  npnr/patches/a21/npnr-async-timing.patch sha256 5d2a2f956ffb4977; binary e5015ac1c00ecc25 at $SHARED/npnr/tc/a21).
  `v32_code.sh` pins it (`V32_NPNR`, `V32_NPNR_SHA`, `V32_NPNR_FP`); `v32_tc` refuses any other binary and exports
  TC=$SHARED/research_tc/npnr_a21. **It is not installed there yet**: every v32b / v32r task stops with "no nextpnr at
  $SHARED/research_tc/npnr_a21" until research installs it with patches/ and a cells/verify/toolchain.sh fingerprint that
  fails on a18 (CLAUDE.md). `V32_NPNR_FP` ('chains of type %s column by column') is such a literal: present in
  e5015ac1c00ecc25, absent in a18's 8eb763d9512916cd and in 6e5d224472232d5d (grep -ac, 2026-12-22).
- **v32r_v / v32r_l / v32r_s** (`v32_route.sh`, PART = e1V / e1L / e1S of edge_tasks.txt; 32 tasks, 2 cores, 16G): the
  ship routes v32 reuses are A/B arm routes made on a18. Each task rebuilds one with v32's nextpnr from its e1 spec, exactly
  as edge_task.sh's step 1 does (board_rebuild.sh, INPLACE), after v32_edge.sh's checks, and reports SAME-ROUTE (the
  rebuilt sdf is the arm's: the arm route IS v32's), ROUTE-DIFFERS (that kernel and seed becomes a v32b build:
  `mk_v32.py --rebuild K:S`) or REBUILD-FAILED. No GLS, no edge. Time: 3x the kernels' longest farm build (an INPLACE
  rebuild re-runs the route with the sizes fixed: if_convert s1 took 30 min locally against a 63 min build).
- **v32dr** (`v32_dynroute.sh`, dyn_tasks.txt, 8 tasks, 2 cores, 16G, 60 min): v32_dyn.sh's checks and 8acc13adfc's tools,
  then build38.sh + gls38.sh (the route and its prjxray SDF, as run38.sh makes them; Dynamatic's nextpnr stays
  6e5d224472232d5d), then the five STA columns exactly as 8acc13adfc's edge38.sh computes them, with 8acc13adfc's
  dyn_sta.py and with HEAD's (so helper sta's arc fixes count once they land), and both SDFs kept (gzip) for a later re-time.
  No GLS run, no edge.
- **v32b** is unchanged apart from v32_tc (tasks_build.txt is empty for ADOPTED = ifconv,storeonly: no v32b).
- **Found by the real a21 run (2026-12-22 23:26Z): the request's `PART=e1S exec bash ...` EXPORTS PART, and
  cells/hw/build_bench.sh reads PART as the FPGA part.** The rebuild routed (sdf b81780a4 = the arm's), then fasm2frames
  failed ("Part None not found"). v32_route.sh now takes PART and unsets it. **v32_edge.sh (and v31_edge.sh) have the same
  leak** (edge_task.sh step 1 calls board_rebuild.sh): every v32e1_* / v31 edge task would have ended REBUILD-FAILED. Neither
  was filed. The dry runs could not see it (the step was stubbed); the board_rebuild stub now records PART.
- Dry runs: stubs.diff now also stubs board_rebuild.sh (it records TC, its nextpnr sha, BQ_*, the spec and the fixture md5,
  then exits 1, so a dry v32r task ends REBUILD-FAILED with "board_rebuild: STUB" after every check passed).

**State (helper retime, 2026-12-22, times from date -u): nothing here is filed or committed.** Flow v32 = flow v30 + the x8
form (u8m, ADOPTED by research at 42f9e2f848, 15:1x UTC; section 0) + M3 (landed, fcb428e871) + the candidates named in
`ADOPTED`; its rows start from u8m's (table_u8ms.txt, 0.782), not v30's. At writing `ADOPTED` = `ifconv`.
- Research adopted ifconv at 14:0x UTC, when if_ab was done.
- **It LANDED at 72f125bf83**: helper iflanding's patch ba000541, applied unchanged. HEAD is 2283f552a7.
- **v32_check at 2283f552a7** (dryrun/records/at_2283f552a7/v32check_at_2283f552a7.txt):
  - As is, it fails on the first x8 line: "suite_x4.sh lacks 'for f in u4:x4 u8:x8 p8:p8'". That is correct, because
    the x8 form is adopted but not landed.
  - With fingerprints.txt less its x8 lines, rc=0: every ifconv, M3 and candidate line holds at the real landing.
  - With the x8 landing patches applied on top (variant h8), every body passes (section 5).
- **countnegative's and edn_fir's rows are PROVISIONAL** (provisional.txt, plan.txt, v32e1_v's header). Helper firffm found
  that auto_size.sh compares P values read on different loop levels (research/data/ffmem/firffm/REPORT.md section 3).
  - It refused a faster BDC_LINK_DEPTHS route on all 4 if_ab countnegative seeds. v32e1_v re-times those arm routes.
  - It did the same on edn_fir u4. v32 keeps v30's row for edn_fir.
  - Helper pmarker's fix (due 20:00 UTC) may move both. Nothing here is built around it.

Read from research's
commits by 14:55: divack is NOT adopted as is (b00493ce9b; helper divack3 works on it). exitmerge is undecided
(formal A107 finds it sound, and loopexit_ab's binary_search arm is at 0.831; ns_search is not back yet). Its landing patch
will add A107's two refusal checks, and helper exitwide is working on a v2, so exitmerge must be RESCANNED with whatever
lands. storeonly is undecided. ffm is not adopted (so v31 is not filed). fofall and prefetch are not in the 16-subset
scan. prefetch has been in the repo since c19292fa1c (pf_ab filed), and its one kernel, ns_search, is checked against
exitmerge in section 1. Each request draft carries `<ADOPTION COMMIT(S)>` and `PREDICTION: <research, before filing>` placeholders.

The whole campaign is generated from three inputs: `patches.tsv` (the candidates, in landing order), `ADOPTED` (one line)
and `scan/table16.tsv` (the emission of every input under every subset of the four scanned candidates). When a candidate is
decided: edit `ADOPTED`, run `python3 research/data/v32/mk_v32.py`, commit what it rewrote. Nothing else is edited by hand.

## Summary (helper retime; times from date -u)

- **The x8 form (u8m, adopted 15:1x) is folded in (section 0).**
  - No candidate, M3 or prefetch changes any x8 fixture or x8 netlist of the 9 unroll8 kernels (nor nested's, nor the
    validation's). So v32's rows for them are u8m's, and table_v32s starts from table_u8ms (0.782). assemble_v32.sh's
    self-test gives SAME against it.
  - The one interaction is ifconv x x8 on brhash, a suite kernel with no table row: it gains an x8 form only when both
    land. RTL against the C: PASS 10/10. Its negative control FAILs 3/10.
  - The landing (suite_x4.sh's loop with u8:x8, plus the 10 fixtures) is a patch in landing_u8/, with a brhash
    addendum for after ifconv.
  - No v32 task needs x2 + x4 + x8 in one 720-min task: no subset changes an x8 kernel.

- **Combination (task 1).** The four candidates apply at research HEAD alone and stacked in landing order (ifconv + formal's
  fix, divack v2, exitmerge, storeonly). Over every committed fixture of the suite and the validation (172 inputs) and every
  fixture a frontend candidate makes (125 kernels x x2 / u4 / p8 through four frontends), **no input is changed by two
  candidates, and on each of the 26 changed inputs the all-four tree emits exactly the netlist of the one candidate (or M3)
  that changes it, fixture included** (`scan/table16.tsv`, `scan/combo.md`). No kernel interacts among the four, so the RTL check had no
  subject there. Each combined netlist is byte-identical to a single-candidate A/B arm's: if_ab, divack_ab and loopexit_ab
  built and checked theirs, and so_ab has not run yet. **The real interactions are two.**
  - prefetch x exitmerge on ns_search: a new fixture and a new netlist that no A/B built. RTL against the C: PASS 13/13
    and 10/10; its negative control FAILs (section 1).
  - ifconv x the x8 form on brhash: RTL PASS 10/10; its negative control FAILs (section 0). fofall would add xbingcd x ifconv; it was not scanned.
- **Campaign (task 2), for ADOPTED = ifconv.** The 37 are unchanged, so table_v32s = table_v30s (no headline work). Four of
  the 21 change: countnegative and xbingcd (ifconv) and test_memory_10 / 18 (M3, landed after v30). All four have a 4-seed
  A/B arm that emits v32's netlist (if_ab, mt_ab), so **no v32b build is needed**. The requests are v32e1_v (8 x 4 cores,
  720 min), v32e1_s (8 x 2, 60 min) and v32d (Dynamatic on the new input, 8 x 4, 720 min): 80 cores at once. Cost for
  every other subset: `scan/subsets_cost.txt` (all four: 216 cores at once).
- **Dynamatic must rebuild the frontend candidates' kernels on the new input** (form-matched rule). This is already staged
  for ifconv at `$SHARED/dyn38/front_v32/{countnegative,xbingcd}`: answers match the C, and the exported Verilog has 0
  differing calls. **Dynamatic's estimator gains as much from ifconv as we do, or more:** countnegative cycles
  16460 -> 8270 (latency estimate x0.507; ours x0.806 in if_ab); xbingcd 1286 -> 134 (x0.385; ours x0.472). A crude
  prediction for the full-suite rows is countnegative 1.351 -> ~2.1 and xbingcd 1.031 -> ~1.26, both worse for ours.
  This is an estimate, not a measurement. Only v32d's GLS edge decides it.
- **Dry runs (task 3).** Every body passed every check at **the real ifconv landing (2283f552a7) with the x8 landing
  applied**, and the x8-related negatives failed. Before the landing, every body passed on two more heads: a local stand-in
  of the landing, and helper iflanding's staged landing (snapshot 14:30). Its 7 fixtures equal fingerprints.txt, and the specs it gives equal the
  stand-in's. Five negative controls FLOW-FAILED before the step ran. The assembly self-test gives SAME on all 4 tables
  (and DIFFERS on all 4 with neg). Fake landed rows replace v30's, a mislabelled result stops the script, and the full-suite
  draft reproduces full_v30 line for line on v30's rows. Three real rebuilds of e1 specs reproduced the arm's sdf at a v32
  head: countnegative s1 (if_ab) at the stand-in and **at the real landing with the x8 landing (h8)**, ed18d4ce both times
  (trimmed fasm 0105530b both times), and test_memory_10 s1 (mt_ab) at iflanding's staged landing, 3108217f.

## 0. The x8 form (u8m, ADOPTED at 42f9e2f848), folded in from 15:16 UTC

research adopted u8m at 15:1x UTC (research/data/unroll8/README.md "u8m RESULT"; u8m_rule.txt, table_u8ms.txt). Under it,
suite_x4.sh's forms loop gains u8 (cloud/fixtures/frontend_u8: step 4d at FE_UNROLL_N=8), tried after x4 by the same rule.
So **flow v32 = v30 + the x8 form + M3 + ADOPTED**, and the rows v32 starts from are u8m's: v30's, with the 23
(kernel, seed) where x8 ships replaced by their x8 rows, both ours and Dynamatic's on the same x8 input. The headline goes
from 0.830 (v30) to 0.782.

- **(c) Does a candidate change an x8 fixture? No** (scan/u8/; times 15:17-15:4x UTC).
  - Frontend at FE_UNROLL_N=8 for the 10 committed x8 fixtures (research/data/unroll8/fixtures: the 9 unroll8 kernels,
    plus nested, a suite kernel). Trees: HEAD (base), HEAD + ifconv (if), HEAD + exitmerge (em), HEAD + all four (all), and
    the four + prefetch (all5, FE_PREFETCH=1). Every tree remakes all 10 byte for byte (scan/u8/fe.txt, fe4.txt).
  - Their netlists (v32_emit) under bdc of v30, HEAD (M3), HEAD + divack, HEAD + storeonly and HEAD + all four are
    identical to v30's, which is u8m's (scan/u8/em.txt, em2.txt).
  - The validation x8 fixtures (crcu8, edn_fir, fibcall, matrix, test_memory_12, usqrt) are the same under every frontend
    variant and every subset (table16's u8 rows).
  - So **v32's rows for the unroll8 kernels are u8m's rows: no rebuild, no edge, no Dynamatic run.**
    `scan/u8/u8_forms.tsv` (made by scan/u8/mk_u8.py) holds all of it, and mk_v32.py reads it.
- **One interaction, ifconv x x8, on brhash** (a suite kernel; not in the 37 or the 21, so no table row changes).
  - At HEAD, brhash's x8 output is byte-identical to its x4, so brhash has no x8 form. That is fe8.sh's census:
    "brhash and nest3's x8 output is byte-identical to their x4".
  - Under ifconv, its x8 is 834c28a5 and its x4 is 6a0e83ac. So **brhash gains an x8 form only when both land**: in trees
    if, all and all5 alike (scan/u8/fe3.txt, fe4.txt).
  - None of the other 8 kernels a frontend candidate changes has one: their x8 equals their x2. nest3 has none in any tree.
  - Its netlist is 3362a4a8, the same under every bdc tree (scan/u8/em4.txt).
  - **RTL check** (research/tools/suite/rtl_bench.sh, zero wire delay; scan/u8/rtl.txt, scan/u8/rtl.sh). Vectors are
    kernels/brhash/vec.hex with vec.exp, whose 10 expected values are the C oracle's: research/data/ifconv/README.md
    "Correctness".
    - **x8 under ifconv (834c28a5): PASS 10/10**, 1806 cycles.
    - ifconv's x4 (6a0e83ac): PASS 10/10, 1834 cycles.
    - HEAD's x8, which is HEAD's x4 (13b6a97b): PASS 10/10, 2114 cycles.
    - Negative control, the x8 fixture with the else arm's xor constant 0x2545F491 +2 in both copies (a427f1b7): **FAIL 3/10**, so the harness can fail on this kernel.
    - Zero-delay cycles are a crude predictor, not speed. Whether x8 ships on brhash is suite_x4.sh's measurement.
  - ifconv landed first (72f125bf83), so the x8 landing carries it: u8_brhash_ifconv.patch, made at 2283f552a7 and
    applied after u8_landing.patch, adds the fixture and its memo row (section 7, item 7).
  - mk_v32.py writes brhash's fixture line into fingerprints.txt (want 834c28a5 when ifconv is adopted; '-' when not). So
    a v32 head that lacks it, or has it without ifconv, fails v32_check.
- **(d) Assembly from u8m's rows.**
  - assemble_v32.sh takes BASE = u8m by default (ours_u8m.tsv, dyn_u8ms.tsv, dyn_u8mbest.tsv); V32_BASE=v30 gives the
    old draft.
  - Self-test SAME against table_u8ms.txt (0.782) and table_u8mbest.txt (0.825), and against the validation table, for
    ADOPTED = ifconv and for ifconv,storeonly (16 rows of the 37 replaced).
  - neg DIFFERS on every table whose rows it doubles. With base v30 it still gives SAME against table_v30s (0.830).
  - Records: dryrun/records/assemble/asm_base_*.txt.
  - The 21 start from the validation table. Its x8 trials (fibcall / usqrt / crcu8: research/data/validation/README.md)
    join ours_val.tsv / dyn_all.tsv when they land, and v32's 21 then inherit them, because no candidate changes those
    kernels.
- **(a) The landing** (landing_u8/; NOT applied anywhere shared):
  - `u8_landing.patch` (md5 f75d0a44). It changes suite_x4.sh's loop to `for f in u4:x4 u8:x8 p8:p8` and its header
    (x8 is tried after x4; per-form tasks allowed), and adds cloud/fixtures/frontend_u8/K for the 10 fixtures fe8.sh made.
    nested is included: it is a suite kernel, and its x8 differs from its x4. The memo rows are already in cache_v11.tsv
    ("none ... unroll8", all 10).
  - `test_landed_suite_x4.sh` / `.txt`: the landed suite_x4.sh on a fake suite_one.sh. Seven cases:
    - x8 fastest ships x8;
    - x8 slower than x4, x8 FAIL, x8 faster but not rule-clean, or x8 equal to x4: each ships x4;
    - x4 BUILD-FAILED with x8 beating x2 ships x8;
    - a kernel without an x8 fixture never runs x8.
    The x8 run saw the x8 fixture (d38bf903), and the x2 fixture was restored after.
  - **What the landing breaks.** 13 committed bodies check `for f in u4:x4 p8:p8` as "flow v30's code" and refuse a head
    with the landing: the A/B bodies (if_ab, divack_ab, em_ab, ffm_ab, mt_ab, pf_ab, so_ab), u8_v30.sh / u8b_v30.sh,
    vbuild.sh, v31_code.sh, and validation/merge/listcheck.sh and suitejoin.patch. The farm checks a request out at
    submission. So **land it only after every request still waiting on those bodies has been submitted**, or they
    FLOW-FAIL. pf_ab was submitted 14:34Z at c19292fa1c, so it is not affected; refiles and any val x8 request would be.
    v32_code.sh no longer has that grep: fingerprints.txt greps for the u8 loop instead.
- **(b) Per-form tasks.**
  - Under every one of the 16 subsets, **no kernel of the 37 or the 21 that has an x8 form changes**
    (`mk_v32.py --all-subsets`, last column: only brhash is new). So v32 rebuilds no x8 kernel, and no v32 task needs
    x2 + x4 + x8 in 720 min.
  - mk_v32.py stops if an adopted set ever changes, adds or removes the x8 form of a kernel of the 37 / the 21, or if a
    changed kernel has one.
  - The parts that exist for when it does:
    - **v32_build.sh set f**: one (kernel, seed, form) per task for a headline / suite kernel (x2, u4, u8 or p8). It
      runs suite_one.sh with SUITE_TAG=F on cloud/fixtures, with cache_v11.tsv and the headline's export line, which is
      byte-equal to u8_v30.sh's. The output layout is vbuild.sh's.
      - Dry run at h8 (records/at_2283f552a7/f_t*): varshift s3 x2 / u4 / u8 lines were added by hand to the variant's
        tasks_build.txt. The step got SUITE_TAG=u8, the x8 fixture 9b6ebd23, its memo row and cache_v11.
      - A line expecting the wrong x8 netlist FLOW-FAILED ("varshift u8 emits 382be502, flow v32 emits deadbeef").
    - **mk_v32_specs.sh** picks a (kernel, seed)'s route from per-form lines by suite_x4.sh's rule: x2, then u4, u8, p8
      in that order. A form replaces the route shipping so far only if it PASSes, is strictly faster
      (lat_call_sum_ns), and is rule-clean where that route is. The last clause was x2's rule before; fixed. A form
      that ends BUILD-FAILED / TIMEOUT / FAIL does not ship. This was not run on real per-form results here.
    - v32_edge.sh takes set f routes as set h's (cloud/fixtures, MLIR=cloud/fixtures/frontend_F).
  - **Left:** mk_v32.py writing set f lines itself, in place of the stop, plus the Dynamatic x8 tasks such a change would
    need. Plan: for a kernel with an x8 form, write one line per form it has under the subset (expect = u8_forms.tsv's
    netlist for x8, table16's for the rest), each with its own farm time (3x the same form's history, cap 720). Then
    dyn_tasks.txt gets a u8 line where the x8 fixture changed.

## 1. The combination check (scan/; helper retime 2026-12-22, frontend and emission scans 13:4x-14:20 UTC)

**Do they apply?** Yes. At research HEAD 8cf1c24572 (flow code = ac009be209's: the two commits since touch no flow path),
in landing order, each with `git apply`: ifconv.patch (6f941c36, = if_ab's) + `ifconv_fix.patch` (formal A106's fix,
written here: `mm is None` tested before `mm.group(4)`, the region refused instead of a crash), divack.patch (0784f817,
= divack_ab's v2), fe_exitmerge.patch (62320410, = loopexit_ab's), storeonly.patch (a94fb573, = so_ab's). Each applies
alone and on top of the previous ones. Files: ifconv bdc/fe_ifconv.py (new) + bdc/frontend.sh (step 4f); divack
bdc/compute.py + research/tools/corner_audit.py; exitmerge bdc/fe_exitmerge.py (new) + bdc/frontend.sh (step 4h);
storeonly bdc/emit.py. Only bdc/frontend.sh is touched twice (different anchors: 4f before 4d, 4h after 4c). The A/B
checkouts (if_ab 4205b40357, divack_ab 2775b11804, loopexit_ab 27df6ef922, so_ab ddc5302c41) have HEAD's flow code
exactly (`git diff` over bdc, corner_audit.py, research/tools/suite, cells/verify, fifteen, ouredge: empty); mt_ab's arm
is v30 + mt3.patch, which emits HEAD's netlists (v31 README).

**What was run.**
- Frontend (scan/tools/fescan.sh): the 125 kernels of research/data/ifconv/scan_out.txt (cloud/fixtures' 111 + the suite list
  + the validation's 21) through bdc/frontend.sh of four trees -- HEAD (base), HEAD + ifconv + fix (if), HEAD + exitmerge
  (em), HEAD + all four (all) -- with FE_EXITMERGE=1 always (a no-op without step 4h), forms x2, u4 (FE_UNROLL_N=4),
  p8 (FE_PRED_K=8): 1500 frontend runs, Dynamatic's build /home/afpga/dynamatic (= /tmp/bot/repo/dynamatic).
- Emission (scan/tools/emscan.sh + em1.sh, v31_emit's emission: bdc/auto.py + BDC_AUTO=1 emit.py --no-top under flow v30's BDC_* knobs,
  kernel.v less line 1): the 172 committed inputs of research/data/v31/scan/fxlist.txt (cloud/fixtures frontend / _u4 /
  _p8, the validation's frontend / _u4 / _p8 / _u8, the 10 memo-rewrite MLIRs) through the bdc of flow v30 (8b5a9d81c4),
  HEAD, HEAD + divack, HEAD + storeonly, HEAD + all four; and every fixture a frontend variant makes that differs from
  HEAD's frontend output through HEAD, + divack, + storeonly, + all.
- scan/mk_table.py joins them into **scan/table16.tsv**: every (kernel, form, fixture set) under each of the 16 subsets
  of {ifconv, divack, exitmerge, storeonly} (a fixture changed by a frontend variant is that variant's output; its forms
  are gen_fx.sh's rule: x2, and u4 / p8 where they differ from that variant's x2), and each fixture's md5 per frontend
  variant.

**Results** (`scan/combo.md` is the full table: every changed input with its md5 under v30, HEAD, each candidate alone, and
all four).
- Frontend: ifconv changes exactly 7 kernels (brhash, cmpchain, countnegative, nested_conditionals_1 / 2, test_loop_free,
  xbingcd). exitmerge changes exactly 2 (binary_search 65bbea74 -> 8bd857b7, ns_search c8f42261 -> 61e2ac30). The all-four
  frontend changes their union, each with the md5 of the candidate alone (ifconv's = if_ab's / gen_fx's, and so the same as
  helper iflanding's landed frontend; exitmerge's = loopexit_ab's). So formal's fix changes no output. ifconv rewrites
  nothing in binary_search / ns_search, and exitmerge rewrites nothing in ifconv's 7. The same kernels fail in all four
  trees: complexdiv and external_integration (translate-llvm-to-std), plus "done", which is not a kernel.
- Emission: divack changes 9 inputs (digitdiv, digitsum, if_loop_3 (both fixture sets), prime, expint, divmods, divmodu,
  test_divui). storeonly changes 4 (if_convert, loop_path, nested_loop, single_loop). M3 (HEAD vs v30) changes
  test_memory_10 / 18 (both fixture sets). ifconv's and exitmerge's new fixtures emit the same under HEAD, + divack,
  + storeonly and + all. On every changed input, the all-four netlist is the single candidate's. The candidates' own cells
  confirm it: the all-four tree has divack's LUT6_2 uhold cell exactly in divack's 9 netlists, and storeonly's "store-only
  controller" exactly in its 4.
- The 10 memo-rewrite MLIRs emit the same under every subset. nested_conditionals_1 / 2 get new fixtures under ifconv but
  are refused by bdc before and after (LSQ). They are not in the 37 or the 21.
- **No interaction among the four.** The RTL check (research/tools/suite/rtl_bench.sh with answers from the C) is required
  only for a kernel whose v32 netlist no single-candidate arm built, and there is none. Each changed kernel's v32 netlist is
  its single-candidate A/B arm's (if_ab, divack_ab, loopexit_ab, so_ab; mt_ab for M3), and every arm task checks its own
  bits EQUIVALENT. if_ab and mt_ab are done, divack_ab and loopexit_ab are nearly done, and so_ab has not started.
- **prefetch x exitmerge on ns_search is a real two-candidate kernel** (scan/pf/; prefetch has been in the repo since
  c19292fa1c, and pf_ab is filed). The all-five frontend is the four plus fe_prefetch.patch e91ca190, run with
  FE_PREFETCH=1 FE_EXITMERGE=1. Against the all-four frontend it changes ns_search only. The 7 ifconv kernels and
  binary_search come out identical: prefetch refuses them by its own conditions (K0, a store or call) or rewrites nothing.
  On ns_search, 4g prefetches the inner loop (48 -> 46 instructions) and 4h then gives it one exit (46 -> 47). The fixture
  is eca61def, against e278385d for prefetch alone and 61e2ac30 for exitmerge alone (u4 / p8 = x2). The netlist is
  8a7257cc under both HEAD's bdc and the all-four bdc, against 4b0657a6 for prefetch alone and b019f77b for exitmerge
  alone. No A/B built it. **RTL check** (research/tools/suite/rtl_bench.sh with BDC_AUTO=1 and flow v30's knobs,
  RTL_OPTIN=1, zero wire delay; answers from the C): kernels/ns_search/vec.exp + vec.memexp (13 calls), and exitmerge's
  10 extreme calls (rtl/ns_ext.exp, from oracle_mem.sh):
  - **empf (both candidates, eca61def): PASS 13/13 and PASS 10/10.**
  - Each alone also passes, as does HEAD: pf (e278385d) 13/13 and 10/10, em (61e2ac30) 13/13 and 10/10, HEAD
    (c8f42261) 13/13 and 10/10.
  - The negative control empf_neg fails: FAIL 8/13 and FAIL 4/10. It is FE_PREFETCH_NEG=1 (fixture 4bf35c94), prefetch's
    own defect knob, composed with exitmerge, so the harness can fail on the composed kernel.
  - Zero-delay RTL cycles (a crude predictor, not speed), default / ext:
    - HEAD 29727 / 15671;
    - em 28196 / 14872;
    - pf 25104 / 13240;
    - empf 27426 / 14464.
  - **So at RTL, exitmerge on top of prefetch costs cycles** (+9 % / +9 % against pf alone), where alone it saves 5 %.
    Only a routed A/B of the composed kernel would say whether that holds at the edge.
  - scan/pf/rtl.txt, scan/pf/rtl.sh (ns_search's vec.exp is the C oracle's, byte for byte: research/data/exitmerge README;
    ns_ext.exp is from the C via oracle_mem.sh).
  If both are adopted, ns_search becomes a v32b build (no arm emits 8a7257cc) and Dynamatic stages eca61def. table16
  then needs a pf column; mk_v32.py refuses prefetch until it has one.
- fofall (not scanned here; its helper's census, not checked here) changes 17 of the 37 and 7 of the 21 at HEAD. These
  include digitdiv, digitsum and prime, which divack also changes (divack is not adopted as is), and xbingcd, which ifconv
  also changes. That makes **xbingcd a two-candidate kernel if fofall is adopted**: a v32b build plus the RTL check.
- Two pre-existing differences, not related to any candidate: HEAD's frontend no longer remakes sum3's x2 fixture
  (committed 2bf36dd6, HEAD 035f22aa) or cloud/fixtures' test_memory_12 (committed fdd48ac9, HEAD fe687f15 = the
  validation's copy). Helper iflanding found the same. Neither is in a v32 list.
- The trees are reproducible: scan/tools/mktrees.sh remade all seven with the same bdc fingerprints (`scan/trees.txt`).

## 2. Which kernels change, per adopted set (`python3 research/data/v32/mk_v32.py --all-subsets`; costs: scan/subsets_cost.txt)

"Builds MISSING" is none for every subset because every changed (kernel, seed) has a 4-seed arm in an A/B whose tree
emits v32's netlist (reuse.tsv). This assumes each arm task lands PASS / clean / EQUIVALENT. mk_v32_specs.sh counts only
those, and an arm task without a spec becomes a v32b build with `mk_v32.py --rebuild K:S`. divack_ab's prime and
loopexit_ab's ns_search are still running. so_ab is waiting. The last column (since u8m) is the x8 form under the subset
against u8m's: changed / new / lost x8 forms; STOP would mark a subset mk_v32.py refuses (none).

```
# subset | the 37 changed | the 21 changed | builds MISSING (no A/B arm emits v32's netlist) | Dynamatic same-input | x8 form (u8m): changed / new / lost
-              | 0: - | 2: test_memory_10 test_memory_18 | none | none | - / - / -
if             | 0: - | 4: countnegative test_memory_10 test_memory_18 xbingcd | none | countnegative xbingcd | - / brhash / -
dv             | 2: digitdiv digitsum | 4: if_loop_3 prime test_memory_10 test_memory_18 | none | none | - / - / -
em             | 1: binary_search | 3: ns_search test_memory_10 test_memory_18 | none | binary_search ns_search | - / - / -
so             | 4: if_convert loop_path nested_loop single_loop | 2: test_memory_10 test_memory_18 | none | none | - / - / -
if+dv          | 2: digitdiv digitsum | 6: countnegative if_loop_3 prime test_memory_10 test_memory_18 xbingcd | none | countnegative xbingcd | - / brhash / -
if+em          | 1: binary_search | 5: countnegative ns_search test_memory_10 test_memory_18 xbingcd | none | binary_search countnegative ns_search xbingcd | - / brhash / -
if+so          | 4: if_convert loop_path nested_loop single_loop | 4: countnegative test_memory_10 test_memory_18 xbingcd | none | countnegative xbingcd | - / brhash / -
dv+em          | 3: binary_search digitdiv digitsum | 5: if_loop_3 ns_search prime test_memory_10 test_memory_18 | none | binary_search ns_search | - / - / -
dv+so          | 6: digitdiv digitsum if_convert loop_path nested_loop single_loop | 4: if_loop_3 prime test_memory_10 test_memory_18 | none | none | - / - / -
em+so          | 5: binary_search if_convert loop_path nested_loop single_loop | 3: ns_search test_memory_10 test_memory_18 | none | binary_search ns_search | - / - / -
if+dv+em       | 3: binary_search digitdiv digitsum | 7: countnegative if_loop_3 ns_search prime test_memory_10 test_memory_18 xbingcd | none | binary_search countnegative ns_search xbingcd | - / brhash / -
if+dv+so       | 6: digitdiv digitsum if_convert loop_path nested_loop single_loop | 6: countnegative if_loop_3 prime test_memory_10 test_memory_18 xbingcd | none | countnegative xbingcd | - / brhash / -
if+em+so       | 5: binary_search if_convert loop_path nested_loop single_loop | 5: countnegative ns_search test_memory_10 test_memory_18 xbingcd | none | binary_search countnegative ns_search xbingcd | - / brhash / -
dv+em+so       | 7: binary_search digitdiv digitsum if_convert loop_path nested_loop single_loop | 5: if_loop_3 ns_search prime test_memory_10 test_memory_18 | none | binary_search ns_search | - / - / -
if+dv+em+so    | 7: binary_search digitdiv digitsum if_convert loop_path nested_loop single_loop | 7: countnegative if_loop_3 ns_search prime test_memory_10 test_memory_18 xbingcd | none | binary_search countnegative ns_search xbingcd | - / brhash / -
```

Farm cost per subset (requests, tasks x cores, time):
```
none: v32e1_s 8 x2 60min; | 16 cores at once
ifconv: v32e1_s 8 x2 60min; v32e1_v 8 x4 720min; v32d 8 x4 720min; | 80 cores at once
divack: v32e1_l 4 x2 510min; v32e1_s 12 x2 240min; v32e1_v 8 x4 720min; | 64 cores at once
exitmerge: v32e1_l 4 x2 370min; v32e1_s 8 x2 60min; v32e1_v 4 x4 720min; v32d 8 x4 330min; | 72 cores at once
storeonly: v32e1_l 8 x2 720min; v32e1_s 16 x2 200min; | 48 cores at once
ifconv,divack: v32e1_l 4 x2 510min; v32e1_s 12 x2 240min; v32e1_v 16 x4 720min; v32d 8 x4 720min; | 128 cores at once
ifconv,exitmerge: v32e1_l 4 x2 370min; v32e1_s 8 x2 60min; v32e1_v 12 x4 720min; v32d 16 x4 720min; | 136 cores at once
ifconv,storeonly: v32e1_l 8 x2 720min; v32e1_s 16 x2 200min; v32e1_v 8 x4 720min; v32d 8 x4 720min; | 112 cores at once
divack,exitmerge: v32e1_l 8 x2 510min; v32e1_s 12 x2 240min; v32e1_v 12 x4 720min; v32d 8 x4 330min; | 120 cores at once
divack,storeonly: v32e1_l 12 x2 720min; v32e1_s 20 x2 240min; v32e1_v 8 x4 720min; | 96 cores at once
exitmerge,storeonly: v32e1_l 12 x2 720min; v32e1_s 16 x2 200min; v32e1_v 4 x4 720min; v32d 8 x4 330min; | 104 cores at once
ifconv,divack,exitmerge: v32e1_l 8 x2 510min; v32e1_s 12 x2 240min; v32e1_v 20 x4 720min; v32d 16 x4 720min; | 184 cores at once
ifconv,divack,storeonly: v32e1_l 12 x2 720min; v32e1_s 20 x2 240min; v32e1_v 16 x4 720min; v32d 8 x4 720min; | 160 cores at once
ifconv,exitmerge,storeonly: v32e1_l 12 x2 720min; v32e1_s 16 x2 200min; v32e1_v 12 x4 720min; v32d 16 x4 720min; | 168 cores at once
divack,exitmerge,storeonly: v32e1_l 16 x2 720min; v32e1_s 20 x2 240min; v32e1_v 12 x4 720min; v32d 8 x4 330min; | 152 cores at once
ifconv,divack,exitmerge,storeonly: v32e1_l 16 x2 720min; v32e1_s 20 x2 240min; v32e1_v 20 x4 720min; v32d 16 x4 720min; | 216 cores at once
```

## 3. The campaign (v31's layout; files here)

| file | what | from |
|---|---|---|
| `patches.tsv`, `ADOPTED` | the candidates in landing order (kind fe / bdc / rule, patch files, scan key); the adopted list (one line) | new |
| `scan/` | the combination scan: raw outputs, `mk_table.py`, `table16.tsv` (every input under every subset) | new |
| `reuse.tsv` | the A/B requests whose arm tasks may be v32 builds (if_ab, divack_ab, loopexit_ab, so_ab, mt_ab) | new |
| `mk_v32.py` | ADOPTED + table16 + reuse + hist -> `changed.tsv`, `reuse_counts.tsv`, `tasks_build.txt`, `dyn_tasks.txt`, `edge_classes.tsv`, `fingerprints.txt`, `plan.txt`, `requests_NOT_FILED/v32*.sh`; `--all-subsets` prints the 16-row table; `--rebuild K:S,...` adds v32b builds for arm tasks that got no spec; `--no-reuse` lists every changed (kernel, seed) as a build | new |
| `v32_code.sh` | `v32_emit` (= v31_emit) and `v32_check`: flow v30's code greps (and v30's fast-fall line: no ffm), then every line of `fingerprints.txt`: emissions (M3's test_memory_10, collatz, one fixture per bdc candidate: changed if adopted, HEAD's if not), every fixture a frontend candidate changes (its output if adopted, HEAD's if not), each step / rule half present iff adopted | v31_code.sh |
| `v32_build.sh` | one v32b build (tasks_build.txt); set h = suite_x4.sh, set v = suite_one.sh per form; every form's emission = the line's; a set-h line must name every form the step tries | v31_build.sh |
| `mk_v32_specs.sh PART REQ...` | specs from landed results: counts only reuse_counts.tsv's arm tasks and v32b's "arm v32" tasks, PASS / clean / EQUIVALENT; the body / memo per request for mk_board_specs.py's `--part-env` / `--cache`; parts V / L / S from edge_classes.tsv | mk_v31_specs.sh |
| `v32_edge.sh` | one OUR-edge task (edge_tasks.txt, PART=...): v32_check, then edge_task.sh (its sdf check) | v31_edge.sh |
| `v32_dynstage.sh FORM K...` | stage Dynamatic's export of v32's input at `$SHARED/dyn38/front_v32[_F]/K` (+ input_md5.txt, manifest) | vstage.sh |
| `v32_dyn.sh` | one Dynamatic-edge task (dyn_tasks.txt): committed fixture md5 = staged input md5 = the line's, then vdyn.sh's pipeline | vdyn.sh |
| `v32_route.sh` | STATIC: one v32r task (edge_tasks.txt part e1*): v32_edge.sh's checks, v32_tc (a21), board_rebuild.sh, SAME-ROUTE / ROUTE-DIFFERS | v32_edge.sh |
| `v32_dynroute.sh` | STATIC: one v32dr task (dyn_tasks.txt): v32_dyn.sh's checks, build38.sh + gls38.sh, the five STA columns (8acc13adfc's and HEAD's dyn_sta.py) | v32_dyn.sh |
| `research/tools/headline38/assemble_v32.sh` | ours_v32 / dyn_v32{s,best} / table_v32{s,best} + val21/ + rows_v32.tsv | assemble_v31.sh + the Dynamatic rows on v32's input |
| `hist/times.tsv` | farm seconds by kind (build_h, build_v, edge_h37, edge_val, dyn) and kernel: v31's hist + the A/B requests + val_dyn_* + dynedge38_b* | new |
| `dryrun/` | dryrun.sh (v31's), mkvar.sh (the dry-run heads), run_dry.sh (every run), stubs.diff, records/ | new |
| `specs/`, `edge_tasks.txt` | part e1's specs for ADOPTED = ifconv (if_ab / mt_ab arm routes; mk_v32_specs.sh) | mk_v32_specs.sh |
| `dyn/` | front_v32.txt (front_same.sh's lines), front_v32_manifest.sha256 (the staged export at $SHARED/dyn38/front_v32) | new |
| `scan/` extras | combo.md (the verdict), subsets.txt / subsets_cost.txt (section 2), trees.txt + tools/ (mktrees.sh, fescan.sh, emscan.sh, em1.sh, inter.py, combo.py), k125.txt, em_fe_list.txt; scan/pf/ (prefetch x exitmerge: run.sh, rtl.sh, fe.txt, em.txt, fe_all5.txt, rtl.txt) | new |
| `research/tools/headline38/assemble_full_v32.sh` | the full-suite table under v32, for after suitejoin.patch (v31prep's draft, v31 -> v32) | assemble_full_v31.sh |

Stages (as v31; edges need specs, specs need landed builds):
1. **At adoption:** part e1 = edges on reused A/B arm routes: `mk_v32_specs.sh e1 <the requests of reuse_counts.tsv>`,
   commit, set each v32e1_* array to `grep -c` of its part, file. v32b (only if tasks_build.txt is non-empty) and v32d
   (only if dyn_tasks.txt is non-empty; after v32_dynstage.sh staged it) at the same time.
2. **When v32b lands:** part e2 (`mk_v32_specs.sh e2 v32b`), file v32e2_*.
3. **Assembly** whenever rows land (PARTIAL heads until all are in).

### For ADOPTED = ifconv (plan.txt; files as mk_v32.py wrote them)

| request | array | cores | time (min) | what | time basis (3x the longest run, cap 720) |
|---|---|---|---|---|---|
| v32e1_v | 1-8 | 4 (32G) | 720 | OUR GLS edge on if_ab's arm routes: countnegative, xbingcd s1-4 (x2 shipped on all 8) | countnegative 551 (val_edge_a2/13), xbingcd 763 (val_edge_b2/55) -> cap |
| v32e1_s | 1-8 | 2 (16G) | 60 | OUR GLS edge on mt_ab's arm routes: test_memory_10 / 18 s1-4 (M3) | 50 / 42 |
| v32d | 1-8 | 4 (16G) | 720 | Dynamatic's GLS edge on v32's input, countnegative / xbingcd s1-4, x2 | countnegative 815 (val_dyn_s2n/29) -> cap, xbingcd 192 |

There is no v32b, because no build is missing. The 37 do not change, so `assemble_v32.sh` gives table_v32s =
table_u8ms (geomean 0.782; since u8m's adoption the base is u8m, no longer v30's 0.830). Only val21/ moves.
**countnegative's rows are PROVISIONAL** (provisional.txt): firffm's marker flaw hit all 4 if_ab seeds, and
helper pmarker's fix may change the routes v32e1_v re-times.
- xbingcd's new p8 form (4fd7f802 -> netlist 471a52fa) exists only under ifconv. **It failed P&R (nextpnr "PNR FAILED on
  attempt 1/1") on all 4 if_ab arm tasks**, so the arm shipped x2 on every seed (result line `form=x2 p8=BUILD-FAILED`).
  v32 ships the same, and Dynamatic needs only x2. A p8 v32 route does not exist.
- Requests are filed at adoption (stage 1). The e1 specs are already here (`specs/`, `edge_tasks.txt`: 16 routes, parts
  e1V 8 / e1S 8, = the drafts' arrays). They were made by `mk_v32_specs.sh e1 if_ab mt_ab` at helper iflanding's staged
  landing. They are byte-identical to the ones made at the stand-in and at the real landing plus the x8 landing (h8,
  section 5). Re-run that command once the x8 landing is committed; it must rewrite them unchanged. v32d needs
  dyn/front_v32_manifest.sha256, which is here.

## 4. Dynamatic side: what Dynamatic must rebuild (task 2's question, decided from the rule)

The rule (research/data/dynsame/README.md, PROGRAM 2026-12-04 16:00 item 3 and 2026-12-03 20:30; headline38/README "Flow
v20's row", "Flow v29's row"): **a frontend change that Dynamatic could take as well is compared with Dynamatic built from
the SAME rewritten input** (or both without it), and the table says which. Dynamatic's side starts from OUR fixture:
research/tools/dynsame/front_same.sh runs dynamatic-opt on build/frontend/K/comp/handshake_transformed.mlir, i.e. on the
handshake our frontend made from the rewritten LLVM IR. ifconv (step 4f) and exitmerge (step 4h) rewrite that LLVM IR
(selects for a diamond; one exit per trip), a transformation Dynamatic takes as well as we do; so:

- **ifconv / exitmerge: Dynamatic must be rebuilt on the new input for every changed kernel that has a row**, at the form
  ours ships (form-matched), seeds 1-4: `dyn_tasks.txt`, body `v32_dyn.sh` (vdyn.sh's pipeline: 8acc13adfc's tools and GLS,
  image nextpnr), staged by `v32_dynstage.sh` (front_same.sh, where Dynamatic is built) at `$SHARED/dyn38/front_v32[_F]/K`.
  - ifconv: countnegative and xbingcd (the 21 only; **none of the 37**, so the headline's Dynamatic column does not move).
    Their v30 Dynamatic rows are on the old input (countnegative: 16460 cycles per call set) and must not be
    paired with ours on the new one. Both if_ab arms shipped x2 on all 4 seeds, so dyn_tasks.txt has their x2 only
    (8 tasks); xbingcd's new p8 form would need its own stage only if a v32 build shipped it.
  - exitmerge (if adopted): binary_search (**one of the 37: the headline's Dynamatic row for binary_search must be rebuilt**)
    and ns_search (the 21).
- **divack, storeonly, M3: Dynamatic rebuilds nothing.** They change bdc's emission (and divack the sizing rule), never the
  input MLIR; v30's Dynamatic rows stand (as v31 argued for ffm / M3).
- The validation table itself is not re-scored (owner 02:05): the 21 under v32 go to research/data/v32/val21/, as v31's.
- The alternative the rule allows, "both without it", means leaving ours at v30's row for these kernels. With the step
  adopted that is not v32's circuit, and the campaign as prepared does not do it. Section 7, item 1, gives what it would
  change; the choice is research's.

**Staged for ADOPTED = ifconv** (`v32_dynstage.sh x2 countnegative xbingcd`, 14:20-14:22 UTC, with V32_FX_FROM pointing at
this helper's own regeneration of the landed fixtures (md5 = fingerprints.txt = helper iflanding's staged fixtures), and
Dynamatic at /home/afpga/dynamatic): `$SHARED/dyn38/front_v32/{countnegative,xbingcd}` (input_md5.txt 92623676 / 7598a6cc),
manifest `dyn/front_v32_manifest.sha256` (102 lines), lines `dyn/front_v32.txt`. On both kernels dynamatic_est.py's answers
match the C, and dyn_vsim of the exported Verilog gives "10 calls, 0 differ" and "13 calls, 0 differ". If the landing's
fixtures differ, v32_dyn.sh refuses the staging: it checks the committed fixture md5 against the line and against the
staged input_md5.txt.

**What the rebuild will likely show.** Dynamatic's own estimator on the old input ($SHARED/dyn38/front_val) and the new one:

| kernel | Dynamatic cycles, call set (v30 GLS = est.) | on v32's input (est.) | Dynamatic latency estimate new/old | ours, if_ab arm/ctl (ship latency) | v30 row (table_vals) | crude v32 row |
|---|---|---|---|---|---|---|
| countnegative | 16460 | 8270 | 0.507 | 0.806 | 1.351 | ~2.1 |
| xbingcd | 1286 | 134 | 0.385 | 0.472 | 1.031 | ~1.26 |

The crude row is the v30 row x ours / Dynamatic. It mixes ship latency with an estimated period and is a direction, not a
number. It says that pairing ifconv's input on both sides probably makes these two rows worse for ours, and that this rule
is what makes them worse. The v30 rows are the "both without it" alternative. v32d's GLS edges measure it.

## 5. Dry runs (dryrun/: run_dry.sh lists every run; records in dryrun/records/)

Heads: private worktrees made by `dryrun/mkvar.sh` (see run_dry.sh's header). Most important is **`ifl`**: research HEAD
ac009be209 + **helper iflanding's staged landing** (git diff --cached of its worktree at 14:30 UTC, md5 3976d129, read
only, not committed by anyone). The other is `ifc`, this helper's own stand-in of the landing on 8cf1c24572. Both have
fingerprints.txt's 7 fixture md5s, and both give the same e1 specs (md5 over the 16 specs and edge_tasks.txt: equal).
stubs.diff (v31's stubs, V31 -> V32) makes suite_x4.sh / suite_one.sh / edge_task.sh record what they were handed and stop.

**At the real ifconv landing with the x8 landing applied (dryrun/run_dry_u8.sh, records/at_2283f552a7/, 15:36-15:38 UTC).**
Heads:
- `h8` = 2283f552a7 + u8_landing.patch + u8_brhash_ifconv.patch;
- `neg_hnou8` = 2283f552a7 alone;
- `neg_hnobr` = 2283f552a7 + u8_landing.patch.
Each head also carries v32 for ADOPTED = ifconv and the stubs.

Results:
- **v32_check at 2283f552a7**: as is it stops on the x8 grep (x8 not landed). Less its x8 lines, rc=0.
- **At h8**, e1 specs give 16 routes (e1V 8, e1S 8). edge_tasks.txt equals this directory's, and the specs are byte-equal
  (countnegative_s1.spec cfce8507).
- Passed every check:
  - v32e1_v task 1 (countnegative s1, SDF ed18d4ce, fixture 92623676) and task 5 (xbingcd s1);
  - v32e1_s task 1 (test_memory_10 s1);
  - v32d tasks 1 and 5: every v32 and input check passed, then toolchain.sh stopped them with TC=/nonexistent, as
    designed.
- Negatives, each FLOW-FAILED in v32_check:
  - neg_hnou8: "suite_x4.sh lacks 'for f in u4:x4 u8:x8 p8:p8'";
  - neg_hnobr: "cloud/fixtures/frontend_u8/brhash/... is -, v32's is 834c28a5".

Earlier heads (before the landing): passed every check, and the step got the right arguments:
- **v32e1_v task 1** (countnegative s1, set v x2): spec countnegative_s1.spec, SDF ed18d4ce (if_ab/1's), fixture 92623676,
  kernels/countnegative/vec.hex. **Task 5** (xbingcd s1): SDF 7b7f3213, fixture 7598a6cc. **v32e1_s task 1**
  (test_memory_10 s1): mt_ab/1's route, fixture 6f98d4ce. All at ifc and ifl.
- **v32d tasks 1 and 5** (TC=/nonexistent). The committed fixture, the manifest, the staged input_md5 and v32_check all
  pass, then toolchain.sh stops the task before 8acc13adfc's pipeline. At ifc and ifl.
- **v32b** (variants; ifconv alone needs no build): `--no-reuse` task 1 (countnegative s1 v x2, emits 39e86ae6, memo row
  "countnegative none ifconv"), task 5 (test_memory_10 s1, M3 9056abb5) and task 14 (xbingcd s1 v p8: SUITE_TAG=p8, fixture
  4fd7f802). Set h: task 9 of ADOPTED=ifconv,storeonly at a head with storeonly.patch (loop_path s1, suite_x4.sh, emits
  a69aa858, cache_v11).

Negative controls. Each FLOW-FAILED before the step was called (no stub record):
- At 8cf1c24572 with no landing: v32b 1 "bdc/frontend.sh lacks 'fe_ifconv.py'", and v32d 1 "the committed fixture ...
  countnegative ... is 1a022382, v32's input is 92623676".
- ifconv's code landed without its fixtures: "cloud/fixtures/frontend_u4/brhash ... is 13b6a97b, v32's is 6a0e83ac".
- storeonly adopted (ADOPTED) but not in the code: "if_convert ... emits e1ad4701, v32 emits 6a152fc3".
- A staged Dynamatic export that is not the manifest's (at ifl): "staged export ... differs from the manifest".

**Real rebuilds** (dryrun/records/rebuild_*.log): board_rebuild.sh of two e1 specs, with nextpnr npnr_a18
8eb763d9512916cd (toolchain.sh passed at both heads), BQ_FASM_REPORT=1 as v32_edge.sh sets it.
- countnegative s1 (if_ab/1's route), at the ifc head: "board_rebuild: countnegative seed 1 OK -- sdf ed18d4ce" (the
  spec's), trimmed fasm 0105530b, 14:27-15:01 UTC (5 sizer rounds).
- test_memory_10 s1 (mt_ab/1's route, built at v30 + mt3.patch), at the **ifl** head (iflanding's staged landing):
  "OK -- sdf 3108217f" (the spec's), trimmed fasm 43da4904, 14:37-14:56 UTC.
- **countnegative s1 again, at h8: the real ifconv landing 2283f552a7 plus the x8 landing**
  (records/at_2283f552a7/rebuild_countnegative_s1.log; toolchain.sh passed, npnr_a18 8eb763d9512916cd). "OK -- sdf
  ed18d4ce", the spec's, with trimmed fasm 0105530b, the same as at the stand-in; 15:43-16:13 UTC. The .bit md5 differs
  from the stand-in rebuild's (b028d458 vs 8d2e2caf). That is the bitstream file, not the route: the sdf and trimmed fasm
  are equal.

So, for these two routes, an A/B arm route rebuilds to the same sdf at a v32 head, which is what reusing the arms
assumes. The farm recorded no fasm, so the bits are not compared (BQ_FASM_REPORT=1: "NOT CHECKED").

## 6. Assembly (`research/tools/headline38/assemble_v32.sh`; records dryrun/records/assemble/)

The script is assemble_v31.sh with v31 -> v32, plus the Dynamatic side of a changed input. **Since u8m's adoption its
BASE is u8m's rows** (V32_BASE=u8m, the default: ours_u8m.tsv, dyn_u8ms.tsv, dyn_u8mbest.tsv). Where the text below
says v30's rows, read BASE's: self-test against table_u8ms / table_u8mbest gives SAME (records asm_base_*.txt, section 0).
The runs below were made on base v30, before u8m. Where changed.tsv says
dyn_rebuild = yes, the (kernel, seed)'s Dynamatic row is v32d's result for the form ours ships, parsed the way collect38.sh
parses it. Missing rows are MISSING, so both sides are UNPAIRED. For the faster-form table, only v32's Dynamatic rows of
that input are used, never v30's (another input). Kernels not rebuilt keep v30's Dynamatic rows. A form switch on an
unchanged input stops the script, as in v31. It does not fail when edge_tasks.txt / dyn_tasks.txt are absent (no specs
yet): every replaced row is then MISSING.
- `V32_SELFTEST=1` (v30's own rows stand in): SAME on all 4 tables (table_v30s/best: 41 lines each; table_vals/best: 19
  lines each), for ADOPTED=ifconv and for ifconv,storeonly (16 rows of the 37 replaced).
- `V32_SELFTEST=neg`: DIFFERS on all 4 for ifconv,storeonly. For ifconv alone the 37 are SAME, because no row of the 37 is
  replaced, and the 21 DIFFER.
- Drafts copied to the clone's research/cluster/requests (local), nothing landed: "replaced 0 of the 37, 16 of the 21 (16
  MISSING); 8 Dynamatic rows (8 MISSING)", with a PARTIAL head on the 21. The 37's head shows PARTIAL (1) because
  table_v30s already has it (digitsum s1 MISSING in ours_v30).
- A fake origin/claude/cluster (local commit; v32e1_v/1, v32e1_v/5 and v32d/1 with made-up numbers) replaced exactly those
  rows. countnegative s1 is paired with its v32 Dynamatic row (7000 ps x 8270 cycles), and xbingcd s1 stays UNPAIRED (no
  Dynamatic row). A result whose kernel disagrees with its line stops the script ("v32e1_v/2 is xbingcd s2, edge_tasks.txt
  says countnegative s2").
- **Full suite** (`assemble_full_v32.sh`, v31prep's assemble_full_v31.sh draft with v31 -> v32; for after suitejoin.patch).
  Tested with suitejoin.patch's research/tools/headline38 files applied, on the self-test rows. Its four group checks are
  SAME, and its full table_s / table_best equal assemble_full_v30.sh's line for line (63 lines each; full geomean 1.006
  over 50 kernels).

## 7. What could not be prepared without a decision, and what each decision changes

1. **ifconv's rows among the 21.** Adopting ifconv into v32 pairs countnegative and xbingcd with Dynamatic built on the
   if-converted input (the rule), and the estimate above says both rows probably get worse for ours (~2.1 and ~1.26, from
   1.351 and 1.031). Under the same rule the only alternative is "both without it": keep v30's rows for these two kernels.
   v32 then needs only v32e1_s (M3's two kernels; 16 cores, 60 min). mk_v32.py has no switch for that; it would mean
   dropping the two kernels' lines from changed.tsv / reuse_counts.tsv / dyn_tasks.txt by hand. That is a choice about the
   table, not about the circuit, and it is research's call. The prepared campaign does the first.
2. **Each remaining candidate** (divack, exitmerge, storeonly; later fofall / prefetch): edit `ADOPTED`, run `mk_v32.py`,
   commit what it rewrote. Section 2 lists, for each of the 16 subsets, what is re-timed, what is reused, what is built and
   what Dynamatic rebuilds. In short:
   - divack (NOT adopted as is, b00493ce9b) would add digitdiv / digitsum (the 37) and if_loop_3 / prime (the 21). A
     divack v2 (helper divack3) is a new patch and must be rescanned: its emission is not table16's S:dv.
   - exitmerge adds binary_search (the 37) and ns_search (the 21), and **Dynamatic rebuilds both**. Its landing patch
     (A107's refusal checks; maybe helper exitwide's v2) differs from the scanned fe_exitmerge.patch. Rescan with it:
     if it changes no other kernel and the same two fixtures, table16 stands; otherwise rerun mk_table.py. It is the only
     candidate that moves the headline's Dynamatic column. Its landing must make step 4h default (FE_EXITMERGE=1 is
     opt-in in the patch) and commit the two fixtures (binary_search in cloud/fixtures, ns_search in the validation's) with
     their memo rows, or every body FLOW-FAILs. binary_search and ns_search must then be staged with
     `v32_dynstage.sh x2 binary_search ns_search`. v32_dyn.sh has not been dry-run on a headline kernel.
   - storeonly adds loop_path, single_loop, nested_loop and if_convert (the 37). so_ab has not run, so whether its arms
     PASS / EQUIVALENT is unknown. A failing arm becomes a v32b build (`--rebuild K:S`).
   - fofall / prefetch are not in table16.tsv, and mk_v32.py refuses them until they are scanned. To scan one, add its
     patch as a fifth tree (scan/tools/mktrees.sh), run fescan.sh / emscan.sh, and run mk_table.py with the extra key.
     The kernels they share with divack / ifconv / exitmerge (section 1) would be the first two-candidate kernels: v32b
     builds plus the RTL check.
3. **Reusing A/B arm routes as v32's builds** (v31 did this with ffm_ab2's). An arm counts only where its tree emits v32's
   netlist and reads v32's fixtures on every form (table16.tsv), and its task landed PASS / clean / EQUIVALENT. The edge's
   rebuild must reproduce the arm's sdf at the v32 head; edge_task.sh refuses otherwise, and the real rebuild above checks
   this for one route. The alternative is to rebuild everything at the landing head. For ifconv that is 20 v32b builds
   (20 x 2 cores, 710 min; `--no-reuse`) and a day on the critical path.
4. **M3 is in v32.** It landed after v30, so test_memory_10 / 18 (the 21) are re-timed in every v32 from mt_ab's arm
   routes. No candidate touches them, so whatever is adopted these are v32's netlists (9056abb5 / 04285b92). To make v32's
   val21 differ from v30's only by the candidates, drop them by hand (not offered).
5. **The Dynamatic side of the 21** matters only for the full-suite table, i.e. once the validation kernels join the suite.
   Filing v32d now costs 8 tasks x 4 cores (countnegative's Dynamatic edges took 3.3-4.5 h on the old input). The 37 need
   no Dynamatic work unless exitmerge is adopted.
6. **divack's rule half** (research/tools/corner_audit.py) is a memo key of running flows. Landing it changes the tree id
   under every AUTO_CKPT flow in flight. v32's bodies only check that it is present when adopted (`grep def
   install_ackcut`). The argument that it re-sizes nothing else is divack's: its cut applies only where divack's uhold cell
   exists, and the scan finds that cell exactly in divack's 9 netlists. That argument was not re-routed here.

7. **The x8 form's landing (section 0), and its order with ifconv's.**
   - ifconv landed first (72f125bf83), so the landing is two patches, both applied at 2283f552a7:
     - u8_landing.patch, cut at 42f9e2f848; it applies unchanged at 2283f552a7.
     - then u8_brhash_ifconv.patch (md5 352cc13d), made AT 2283f552a7 by landing_u8/mk_brhash_addendum.sh. It adds
       brhash's x8 fixture (834c28a5) and one memo row "none ... ifconv+unroll8" in cache_v11 / cache_val / cache_em /
       cache_if / cache_pf, keeping the invariants that em_ab.sh, if_ab.sh and pf_ab.sh check.
     - v32_check fails a head with the first patch and not the second (dryrun: neg_e1v_t1_no_brhash_x8).
   - **Land them only after every waiting request whose body greps `for f in u4:x4 p8:p8` has been submitted.**
     - Otherwise that request FLOW-FAILs ("not flow v30's code").
     - pf_ab was submitted at 14:34Z at c19292fa1c, so it is not affected. A refile of any of the 13 bodies would be, and
       so would a val x8 request.
   - **Found while doing this (not about x8): at 72f125bf83 (the ifconv landing) and later,
     research/data/prefetch/cache_pf.tsv no longer starts with cache_val.tsv.**
     - iflanding's patch was cut at ac009be209, before prefetch was committed. Checked at 2283f552a7: cache_em and
       cache_if do start with cache_val, cache_pf does not.
     - pf_ab.sh line 78 therefore fails arm pf ("cache_pf.tsv does not start with cache_val.tsv") for any pf_ab task
       checked out at or after 72f125bf83. The pf_ab already submitted (c19292fa1c) is not affected.
     - u8_brhash_ifconv.patch re-bases cache_pf.tsv as the landing re-based cache_em.tsv: cache_val.tsv plus cache_pf's
       one own prefetch row. If x8 does not land, the same re-base is needed on its own.
   - **The validation's x8 trials** (fibcall / usqrt / crcu8; 12 vbuild.sh tasks with F = u8, then edges and Dynamatic at x8
     where x8 ships) are the validation item's, per its README. They are not prepared here. v32's 21 inherit them from
     ours_val.tsv / dyn_all.tsv. Until they land, v32's 21 for those kernels are v30's x2 / x4 rows, and table_val21_v32
     does not say so (the validation table does not either).
   - The per-form set-h line ("K S hf F", u8_v30.sh's body with v32's checks) is not written. No subset needs it (section 0
     (b)). mk_v32.py stops if one would.

## 8. What is NOT shown

- No v32 route, edge, Dynamatic GLS edge or table row exists. Every timing statement here is an A/B result (ship latency,
  not the GLS edge) or Dynamatic's estimator.
- The combination check is about emission and fixtures. That a byte-identical netlist routes and times the same as its
  A/B arm follows from it but was not measured here, except for one route (the real rebuild).
- fofall was not scanned. Its two-candidate kernels (xbingcd with ifconv; digitdiv / digitsum / prime with divack) had
  no RTL check. The RTL check ran only on prefetch x exitmerge's ns_search (zero wire delay, functional only).
- ifconv's landing was checked as staged (14:30 UTC) and as LANDED (2283f552a7, dryrun/records/at_2283f552a7/). The x8
  landing was checked only as the two patches applied locally on 2283f552a7. When it is committed, run `v32_check` and
  one dry run at that commit.
- The x8 rows are u8m's because the x8 fixture and its netlist are byte-identical under v32 (section 0). No x8 route was
  rebuilt at a v32 head. brhash's new x8 form under ifconv has a zero-delay RTL check only: no route, and no row in any
  table. The landed suite_x4.sh ran only against a fake suite_one.sh.
- v32_dyn.sh was not run past toolchain.sh. 8acc13adfc's pipeline on the new input runs only on the farm.
- v32_check sees a change only through fingerprints.txt (4 emissions, the scanned candidates' fixtures, their steps and
  rule half). A landed step it has no line for, such as prefetch (opt-in) or fofall, is not detected unless it changes one
  of those.
- assemble_full_v32.sh was not tested with suitejoin.patch fully applied (it conflicts with the stand-in's memo rows).
  Only its two research/tools/headline38 files were applied, and only on v30-base rows, before u8m. It reads
  assemble_v32.sh's outputs, so it now gets u8m's rows, but that was not run.
- The validation's x8 trials (fibcall / usqrt / crcu8) do not exist yet, so v32's 21 have no x8 row (section 7).
- countnegative's and edn_fir's rows carry the auto_size.sh marker flaw (firffm). Nothing here measures how much.

## Research agent's notes at commit (2026-12-22 16:2x UTC)
- research/data/prefetch/cache_pf.tsv was re-based in this commit: cache_val.tsv (with ifconv's rows) plus its one
  "prefetch" row, so a pf_ab task checked out now passes pf_ab.sh's starts-with check. As a result
  landing_u8/u8_brhash_ifconv.patch's cache_pf.tsv hunk no longer applies. At the x8 landing, apply the patch without
  that file (--exclude=research/data/prefetch/cache_pf.tsv), then re-make cache_pf.tsv the same way: the new
  cache_val.tsv plus the prefetch row. Checked: u8_landing.patch applies at this commit.
- Landing order, decided:
  - (1) gendyn_a1 / a2 / v are submitted;
  - (2) the fofall part A and divack3 A/Bs are filed, and later the pmarker A/B when ready, and submitted. Their
    bodies check the old `u4:x4 p8:p8` forms loop, and fofall_a2's kernels would gain x8 builds that do not fit 720
    min;
  - (3) the x8 landing;
  - (4) v32's requests.
- assemble_full_v32.sh is held in held_tools/ until the validation merge (suitejoin).

## storeonly adopted (helper solanding, 2026-12-22; v32_storeonly.patch on ce1dacd0f9)
- `ADOPTED` = `ifconv,storeonly`. This is mk_v32.py's output, unedited, plus `mk_v32_specs.sh e1 if_ab mt_ab so_ab`
  (V32_NOFETCH=1, origin/claude/cluster at 342552297b, so_ab done 16:21).
- **The campaign becomes 40 tasks, 112 cores at once:**

  | request | array | cores | time (min) | routes | time basis |
  |---|---|---|---|---|---|
  | v32e1_l (new) | 1-8 | 2 (16G) | 720 | loop_path s1-4, nested_loop s1-4: so_ab arm tasks 1-4, 9-12 | loop_path 717 (tfedge_arm/77) |
  | v32e1_s | 1-16 | 2 (16G) | 200 | if_convert s1-4, single_loop s1-4 (so_ab 13-16, 5-8); M3's test_memory_10 / 18 (mt_ab) | single_loop 195 (tfedge_comp4/9) |
  | v32e1_v | 1-8 | 4 (32G) | 720 | unchanged | |
  | v32d | 1-8 | 4 (16G) | 720 | unchanged | |

- There is no v32b: all 16 so_ab arm tasks are PASS / clean / EQUIVALENT, so each counts as a build.
- **Dynamatic rebuilds nothing new.** storeonly is bdc only, so dyn_tasks.txt is still countnegative / xbingcd.
- **The headline moves.** 16 rows of the 37 (4 kernels x 4 seeds) are replaced, so table_v32s is no longer
  table_u8ms. assemble_v32.sh self-test (keep/checks/d_assemble_selftest.txt): SAME on all 4 tables, neg DIFFERS on all 4.
- fingerprints.txt now pins if_convert's storeonly emission (6a152fc3).
  - The committed ifconv-only fingerprints FAIL at the landed tree ("emits 6a152fc3, v32 emits e1ad4701").
  - The new ones FAIL at a tree without the landing.
  - So **commit this together with, or right after, the storeonly landing**. v32's drafts are unfiled, so nothing filed
    breaks meanwhile.
- **Dry runs** (keep/dryrun/). The head is ce1dacd0f9 + storeonly_landing.patch + u8_landing.patch +
  u8_brhash_ifconv.patch (without its cache_pf.tsv hunk, per the research note) + this v32.
  - mk_v32.py and mk_v32_specs.sh rewrite nothing there.
  - These pass every check, with the step stubbed: v32e1_l 1 (loop_path s1, SDF 11ed4ff9, fixture f188ef01), v32e1_l 5
    (nested_loop s1), v32e1_s 1 / 5 / 9 (if_convert s1, single_loop s1, test_memory_10 s1), v32e1_v 1.
  - v32d 1 stops at toolchain.sh with TC=/nonexistent, as designed.
  - The same head without the storeonly landing: v32e1_l 1 and v32e1_v 1 FLOW-FAIL in v32_check.
- **Real rebuilds** at that head (keep/rebuild/; npnr_a18 8eb763d9512916cd, toolchain.sh OK). board_rebuild.sh of the e1
  specs gives each spec's sdf, i.e. its so_ab arm task's:
  - loop_path s1 11ed4ff9;
  - nested_loop s1 dc2034f8;
  - if_convert s1 b81780a4;
  - single_loop s1 2e882a68.
  Seeds 2-4 were not rebuilt.

## Note (research 19:06 UTC, from helper joinrecut)
- held_tools/assemble_full_v32.sh must be moved to research/tools/headline38/ before use: it resolves the repo root
  from its own path.
- If the validation join lands before the x8 landing, use landing_u8/u8_brhash_ifconv_after_join.patch in place of
  u8_brhash_ifconv.patch. See research/data/validation/merge/README.md "RE-CUT".
