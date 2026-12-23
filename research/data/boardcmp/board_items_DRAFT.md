# BOARD-QUEUE drafts from helper boardcmp (DRAFT TEXT ONLY: nothing is filed; the main session decides)

Written 2026-12-23T14:37:27Z (date -u), before any run they predict. Basis: keep/data/kwin_board.tsv (84 routes with a
per-call model figure: items 73 / 73b / 75 / 79 part 1 against the kwin re-time of the same sdf + trimmed fasm).
State after item 79 part 1 (claude/board d77866d776): 32 of the 43 kernels with a pick in today's table have at least one
picked route on silicon; 11 have none (never_on_silicon.tsv): all 11 are validation kernels. horner's x8 pick ran in 79.
Dynamatic: no table route has ever been on silicon; its only silicon evidence is item 64 (collatz x2, 6e5d, 4 seeds).

Ranked by kernels newly covered per board route:
1. **Item 80 (draft)**: the 11 validation kernels' picked routes at seed 1 -- 11 routes, 11 kernels never on silicon.
2. **Item 81 (draft)**: Dynamatic's scalar kernels in the board wrapper on npnr_a21, FCLK1 edge sweep -- ~17 routes,
   the first Dynamatic model error beyond collatz-on-6e5d.
3. **Item 79c amendment (draft, before it is filed)**: the GLS's call set first in two kernels' vector files --
   0 extra routes, 2 kernels get 3 more model-error samples they would otherwise not get.

## Finding that shapes all three: random vectors give no model error for memory kernels
Item 79's vectors (research/data/suite/board/v32s234/vec/K.hex, randvec.py --seed 1) start with the kernel's edge
vectors, so for every SCALAR kernel the first N calls are exactly the GLS call set (kernels/K/vec.hex or suite_one.sh's
gate file): 10-19 of 10-19 calls identical. For MEMORY kernels the call recipes are the same but the arrays are drawn
with another seed (suite files: seed 135; item 79: seed 1), so only calls with deterministic arrays match:
binary_search 1 / 7, gather 1 / 9, dot2 / if_loop_1 / if_loop_2 3 / 8, mul_example / share_test_2 2 / 3, while_loop_3 2 / 7,
fill 0 / 5, memsum 0 / 5, if_convert 0 / 3. **Item 79b (filed, 13 routes) will give per-call model error on NONE of its
calls:** iir 0 / 1, image_resize 0 / 2, vector_rescale 0 / 2 identical (loop_path, nested_loop: no kwin re-time anyway).
79c: fir 2 / 2, sumi3_mem 3 / 3 identical; share_test_1 0 / 1, video_filter 0 / 1. (Counted position by position over
the filed vec files at origin/claude/research 926dc7528f; the check is in keep/py/cmp_kwin.py, board_vec().)
Options for 79b, which is filed: leave it (it checks correctness, which is its purpose), or have the farm run the kwin
re-time on the first calls of 79b's own vector files (no board change). Not a reason to delay 79b.

---

## Item 80 (DRAFT) -- the validation kernels' shipped routes on silicon: 11 routes at seed 1, judged bits, nruns 64, the GLS call set first then 100+ random vectors

**Why:** none of the 21 validation kernels has ever run on silicon. 11 of them have a pick in today's table (the other
10 are NO-REQUEST / REFUSED rows with no figure of ours). One route per kernel is the cheapest way to give each a
model-error sample; seeds 2-4 follow if any route reads outside the prediction.

**Routes** (today's pick, seed 1; spec, SDF; the kwin re-time that gives the model figure):

| kernel | form | spec | SDF | kwin result |
|---|---|---|---|---|
| bit_count | p8 | research/data/validation/specs/p8/bit_count_s1.spec | a13625e0 | kwin_ship/173 |
| crc32buf | x2 | research/data/validation/specs/x2/crc32buf_s1.spec | f105b66c | kwin_ship/166 |
| crcu8 | u4 | research/data/validation/specs/u4/crcu8_s1.spec | 1a3a305f | kwin_ship/177 |
| edn_fir | u4 | research/data/validation/specs/u4/edn_fir_s1.spec | 65a3f6df | kwin_ship/156 |
| fibcall | u4 | research/data/validation/specs/u4/fibcall_s1.spec | 48b7d9e7 | kwin_ship/181 |
| if_loop_3 | x2 | research/data/validation/specs/x2/if_loop_3_s1.spec | b00a7679 | kwin_ship/169 |
| ns_search | x2 | research/data/validation/specs/x2/ns_search_s1.spec | e1f9d8ae | kwin_ship/159 |
| test_memory_12 | x2 | research/data/validation/specs/x2/test_memory_12_s1.spec | 36c65f86 | kwin_ship/193 |
| usqrt | u4 | research/data/validation/specs/u4/usqrt_s1.spec | 6d20a03b | kwin_ship/201 |
| modul64 | x2 | research/data/validation/specs/x2/modul64_s1.spec | 25442327 | kwin_ship/185 |
| prime | x2 | research/data/validation/specs/x2/prime_s1.spec | 8a83762f | kwin_ship/152 |

(never_on_silicon.tsv rows; the kwin result is the one research/tools/static/mk_kernel_table.sh reads.) u4 (x4) and p8
forms have run on silicon before (items 73, 75, 79); the validation kernels' circuits have not.

**Before filing (research, as for item 79):**
- Ship the judged bits (research/tools/suite/ship_bit.sh request on the farm), attach them with attach_bits.py
  (BIT=, BITCFG=, NEXTPNR=), pin BUILD= / PIN= (pin_spec.py). One route rebuilt on the desk as the sample.
- Vectors: **the GLS call set first, unchanged** (the file suite_one.sh reads for K: kernels/K/vec.hex or
  research/data/suite/vec/K.hex, arrays included), then randvec.py's 100+ draws. Without the first part a memory
  kernel gives no per-call model error (finding above). veclint / runstable / MD5SUMS as item 79.
- JTAG time: est_board.py on the specs and the new vec dir at item 79 part 1's measured 5.6 ms per access; split by
  array words as 79 was (edn_fir, ns_search, crc32buf and if_loop_3 are the memory-heavy candidates; not estimated
  here). prime and edn_fir have the longest calls (kwin SLOW_MAX ~1.04 ms and ~0.82 ms per call set).
- Check randvec.py / board_suite.sh's oracle cover each of the 11 C sources (not checked here).

**Pass:** board_suite: 11 of 11 PASS, every call right at nruns 64, ring before / after (and FCLK0 as item 78).

**PREDICTION (written 2026-12-23T14:37:27Z, before any run):**
- 11 / 11 PASS.
- Per route, silicon kernel-only time (board latmin x 12 ns less the GLS's bench share per call) / kwin_meas over the
  GLS call set: 0.94-1.01, geomean of the 11 in 0.965-0.990 (today's 84 routes: 0.979, range 0.930-1.008).
- Per route, the same / kwin_smax (the table's SLOW_MAX headline): 0.47-0.53 (today 0.504, 0.475-0.521).
- No call slower on silicon than its SLOW_MAX GLS (bench-inclusive, 12 ns resolution).
- Decision rule: any call slower than SLOW_MAX = the static column is not an upper bound for that route: the table
  marks the kernel and research finds the cell before the table ships. A route above 1.01 / kwin_meas beyond the bench's
  resolution is a lead on the RAMB18 read path (sumi3_mem s1 reads 1.008 today), not a failure.

---

## Item 81 (DRAFT) -- Dynamatic's scalar kernels at their edge on silicon: one board-wrapper route per kernel on npnr_a21, item 64's bench

**Why:** PROGRAM 4.2: "Report each side's model error beside the headline". Dynamatic's latency on silicon at a period
P is cycles x P exactly (item 64's bench checks every call's cycle count against the estimator: xsdb_dynedge.tcl line
276), so its model error is about the PERIOD: silicon's edge period against dyn_sta's. The only measurement is item 64:
collatz x2, nextpnr 6e5d, 4 seeds: edge / STA at the measured band 0.669-0.759, edge / STA at SLOW_MAX 0.368-0.416,
edge / GLS edge 0.833-0.949 (model_error.tsv, side dynamatic). None of today's Dynamatic routes (npnr_a21, 196 picked
routes) has run.

**Routes:** for each scalar kernel (research/data/dynsil/k38.txt: branchloop, collatz, collatz64, countloop, digitdiv,
digitsum, fold64, horner, ipow, iterative_division, iterative_sqrt, lfsrfind, quadrec, sqrtsub, twoloops, varshift,
xorshift; plus the validation kernels board_wrap.py accepts: at most 2 argument words, at most 1 data output, no
memories -- research checks which), the SAME form and front as today's Dynamatic pick (kernel_table.tsv dyn_form, e.g.
collatz p8/front_p8, xorshift u8/front_u8b), exported and wrapped by research/tools/dynsil/board/board_wrap.py, routed
with npnr_a21 (e5015ac1c00ecc25, the table's binary), seed 1. On the SAME routed bits research runs dyn_sta.py (SLOW_MAX
ideal clock, the sign-off with CRPR + U, the measured band) and the GLS edge sweep (as research/data/dynsil/board/
edges.tsv). The table's own Dynamatic routes are the dyn export inside another top, so these are a sample of the model
on the same kernel / form / front / binary, not the table's bits: say so in the column.

**Bench / commands:** item 64's (research/tools/dynsil/board: rebuild.sh or the shipped bits, xsdb_dynedge.tcl, its
vector file per kernel from gen_vec_tcl.py, the negative control once), FCLK1 swept over the PS7 divisor grid
85-170 MHz (extend the grid upward if the predicted edge is near 166.67 MHz), ring before / after and FCLK0 counted.
~5 min per kernel in item 64 (wall_s 279-343): ~1.5-2 h for 17 routes plus programming.

**Pass:** DYNEDGE_PASS for every kernel (the reference frequency all right before and after the sweep), the negative
control fails on its flipped call only.

**PREDICTION (written 2026-12-23T14:37:27Z, before any route is built):**
- Every kernel all right at its dyn_sta SLOW_MAX period and at its sign-off period (both are > 2x the edge on collatz).
- Edge period / dyn_sta SLOW_MAX: 0.33-0.45 per kernel; / dyn_sta at the measured band: 0.62-0.80; / GLS edge at the
  measured band: 0.80-0.98. First failures hangs, not wrong answers, on most kernels.
- Decision rule: a kernel failing at or above its SLOW_MAX / sign-off period = Dynamatic's static period is not safe on
  silicon for it: flag the row, find the path. Edge / STA_meas above 0.95 on any kernel = the measured-band column is
  not conservative for Dynamatic on that kernel.

---

## Item 79c amendment (DRAFT, for research before 79c is filed)
In research/data/suite/board/v32s234/vec/, prepend to share_test_1.hex and video_filter.hex the call(s) of the GLS call
set (research/data/suite/vec/share_test_1.hex: 1 call; video_filter.hex: 1 call; arrays included, exactly as the GLS
read them), regenerate MD5SUMS / .exp / .why (veclint, runstable), and note it in 79c's section. Cost: one call per
route (of ~100). Effect: share_test_1 (s3, s4; s2 is LEFT_OUT) and video_filter (s2; s3 / s4 are LEFT_OUT), today one
model-error sample each (item 75 seed 1), get 2 and 1 more. fir and sumi3_mem already start with their GLS call set; single_loop has no kwin re-time (v32's own route).
Prediction: per route kernel-only / kwin_meas 0.97-1.01 (item 75: share_test_1 0.996, video_filter 0.992).

---

## Lower priority (one paragraph, not drafted): the 37's remaining picks
18 picked routes of the 37 are in no item (never_on_silicon.tsv, "none filed"): seed 1 of the p8 / x8 picks (collatz,
iterative_division, sqrtsub, while_loop_3 p8; countloop, quadrec, twoloops, varshift, xorshift x8; horner x8 s1 / s3),
lfsrfind x4 s1, and the x2 complement picks (branchloop s2 / s4, ipow s4, iterative_sqrt s1-3). They add no new kernel;
they raise n per kernel to 4. 12 more picks are item 79 LEFT_OUT (NOT-SHIPPED: the farm rebuild missed the judged sdf, so
no bits; fold64 s2 left out for its SLOW_MAX FAIL) and cannot run until their bits exist.
