# boardcmp: silicon against our model and Dynamatic's, per route that ran on the board (PROGRAM 5 items 3 and 9)

Helper boardcmp, written 2026-12-23T14:39:03Z (date -u). Read-only work: python and git reads on CPU 55. No build, no GLS, no
git write in /tmp/bot/repo. Refs read: origin/claude/board d77866d776 (item 79 part 1 included), origin/claude/cluster
519587430b, origin/claude/research 926dc7528f (specs, routes files, vectors); the kernel table was rebuilt at
519587430b with research/tools/static/mk_kernel_table.sh minus its `git fetch` (keep/py/mk_kernel_table_nf.sh;
keep/data/inputs.txt, kernel_table.tsv). All refs are in keep/data/refs.txt.

nextpnr: our routes were routed by a18 8eb763d9512916cd (spec PIN, kwin result lines `nextpnr=`); item 79's if_convert
s2-4 by a21 e5015ac1c00ecc25. The desk rebuilt / checked them with its x34 build of the same patch set, sha256
21819bff7136bf7c (items 73-79 toolchain.txt): same sdf + trimmed fasm (73 / 75) or same BITCFG (79). Item 64's Dynamatic
routes: 6e5d224472232d5d (desk 6460a0773a673b7d). The kwin GLS figures: claude/cluster results/<req>/<task>/kwin_meas.tsv,
kwin_smax.tsv (per call: kernel window of run 1, and latmin x 12 ns).

## 1. Matching board runs to routes (matches.tsv, 1336 rows)
Every directory on claude/board with a board.log (1331) plus item 64's 4 Dynamatic routes:
- **97 kwin-route** (the table's own re-timed routes): the board's rebuild.txt sdf / trimmed fasm (items 73, 73b, 75)
  or, for item 79, the shipped bits' BITCFG checked on the desk -> SHIPPED.tsv's sdf / fasm, equal to the kwin spec's
  SDF AND to the kwin task's own rebuild (sdf + trimmed fasm). Confidence: exact md5 identity (digitdiv / digitsum specs
  carry FASM=00000000; there the kwin rebuild's trimmed fasm is the one compared). 35 from items 73 / 73b / 75,
  62 from item 79 part 1 (xorshift s2 sits in two kwin files: one row each, the merged one counts).
- **1129 farm-judge**: sdf equal to a claude/cluster result.txt `sdf=` (trimmed fasm not in result.txt): older routes,
  plus item 79's if_convert s2-4 (v32's own, no kwin re-time).
- 6 md5 only, 99 without md5 (ladder rungs of items 54 / 55 / 61 / 65, wide-vector reruns of the same bits, hand runs).
- 4 Dynamatic (item 64): fasm + bit md5 from its README / sS/md5.txt.
Negative controls (keep/py/test_negctl.sh, keep/data/test_negctl.txt): one sdf hex digit changed -> no match; one op0
changed -> 7 calls become 6; another route's calls -> 0 common calls. The unmodified inputs reproduce kwin_board.tsv
byte for byte. My kwin scan reproduces the table builder's 248 ours rows (status and kwin_meas) with 0 differences.

## 2. Model error, ours (model_error.tsv; per call, same inputs on both sides)
Per call: silicon kernel-only estimate = board latmin x 12 ns - (GLS latmin x 12 - GLS kernel window). Error bound:
+-12 ns per call (the bench's aclk), shown as ratio_lo / ratio_hi. Only calls whose inputs are identical on board and
GLS count (batch, op0, op1, and the vector file's call block with its arrays). Ratio = silicon / model.

| basis (model_error.tsv summary line) | n routes | geomean | range |
|---|---|---|---|
| kernel-only / kwin_meas, all (1768) | 84 | 0.979 | 0.930-1.008 |
| kernel-only / kwin_meas, today's picks (1769) | 73 runs (71 routes) | 0.980 | 0.930-1.008 |
| kernel-only / kwin_smax = the table's SLOW_MAX headline, picks (1771) | 73 runs (71 routes) | 0.504 | 0.475-0.521 |
| bench-incl. board / GLS meas, picks (1765) | 73 runs (71 routes) | 0.982 | 0.953-1.008 |
| older routes: board / edge SHIP rung at meas, bench-incl. (1762; boardtool rows) | 228 | 0.983 | 0.950-1.010 |
| older: board / smax_ours SHIP rung, bench-incl. (1763) | 83 | 0.523 | 0.494-0.577 |
| older: item 63 v16 / item 62 v14 board / GLS meas (1773 / 1772) | 207 / 168 | 0.989 / 0.982 | 0.930-1.015 / 0.946-1.011 |

- **Forms on silicon for the first time (item 79 part 1, all PASS):** p8 13 routes with a figure: k-only / meas 0.981
  [0.952-1.000], / SLOW_MAX 0.502 [0.485-0.516]; x8 14 routes: 0.972 [0.949-0.986], / SLOW_MAX 0.506 [0.496-0.521];
  v32 store-only x2 (if_convert s2-4, a21): PASS 103 / 103 each, NO model figure (no kwin re-time; the table row is
  NO-REQUEST). Marked in matches.tsv / model_error.tsv `form_note`.
- **Per kernel** (today's picks; keep/data/column_preview.md, the column as it would print): 32 kernels have >= 1 picked
  route with a figure, e.g. collatz p8 0.989 (3) [0.986-0.990] / SLOW_MAX 0.504; xorshift x8 0.977 (3); digitdiv x2 0.984
  (9 runs, incl. digitsum); binary_search 0.977 (4). 13 kernels have n = 1 (one sample each): fill, fir, fold64, iir,
  image_resize, iterative_division, iterative_sqrt, memsum, quadrec, share_test_1, sumi3_mem, vector_rescale,
  video_filter.
- **Silicon never slower than SLOW_MAX on any call** (max board / smax per call 1.000, on 6 zero-trip calls at the
  bench's 72 ns floor). Slower than the meas GLS: sumi3_mem s1 3 / 3 calls (+0.7-1.0 %, RAMB18 read path not timed on
  silicon, as boardtool flagged), branchloop s3 2 / 14 and twoloops s2 1 / 11 by one 12 ns cycle.
- Unresolved by the bench: short calls (ipow ~100 ns, while_loop_3, countloop ~190 ns per call): ipow s1 k-only 0.930
  with bound 0.81-1.05; while_loop_3 p8 1.000 with bound 0.69-1.31. Their bench-inclusive ratio is the robust one.

**Route vs die (keep/data/decomp.txt, repeats.tsv):** log-ratio split into a common offset, a kernel share and a
route share (seeds of one kernel and form):
- the same bits in two sessions (186 pairs, items 44-79): sd 0.31 %, range 0.986-1.014;
- route share (includes that session noise): 0.96 % (kwin basis, bench-incl., 13 kernels with >= 2 seeds, 26 dof),
  0.81 % (older edge basis, 107 dof), 0.97 % (item 63, 152 dof), 0.91 % (item 62, 110 dof);
- kernel share: 0.68 % / 0.89 % / 0.85 % / 1.12 %;
- common offset 0.978-0.989 on every basis: the measured band is 1-2 % slow for THIS die at the items' operating point
  (ring 0.9243-0.9253 vs the 0.9229 night it was fitted on). That offset is the die and the model together: with one board
  they cannot be separated, and die-to-die variation is not measured at all.
- item 79 takes latmin over 64 runs (73 / 75 over 2): the same digitdiv_s2 / digitsum_s2 bits read 0.997 / 0.995 of
  item 73b's, inside the session scatter.

## 2b. Model error, Dynamatic (model_error.tsv lines 1758-1760, route rows above them)
Dynamatic's latency at a period P is cycles x P exactly on silicon (item 64's bench counts every call's cycles against
the estimator: research/tools/dynsil/board/xsdb_dynedge.tcl:276), so its model error is the period: silicon's edge period
(highest all-right grid point; true edge between it and the lowest fail) over dyn_sta's. Only item 64: collatz x2, board
wrapper, 6e5d, seeds 1-4 (claude/board results/2026-12-03-item64-dynamatic-collatz-edge/seedS/dynb_sS.log
DYNEDGE_SUMMARY lines 49 / 61 / 55 / 61; research/data/dynsil/board/edges.tsv lines 2-5):
edge / dyn_sta SLOW_MAX 0.395 [0.368-0.416]; / dyn_sta at the measured band 0.719 [0.669-0.759]; / GLS edge 0.895
[0.833-0.949]. n = 4 routes of ONE kernel, OLDER routes (today's Dynamatic collatz pick is p8/front_p8 on a21).
Not like for like with ours: ours runs as shipped (margins inside its lines), Dynamatic is read at its edge. The
margin analog for ours is item 65 (v16 collatz knife edge: edge rung 0.92 / 0.84 of ship on s1 / s2; s3 / s4 failed).

## 3. Shipped or older
- Today's picks with a board run: 77 routes (never_on_silicon.tsv on_silicon = YES), 71 with a per-call figure
  (fill / memsum s2-4 and others ran only random arrays). They come from items 73 / 73b (digitdiv / digitsum), 75 (seed 1,
  19 picks) and 79 part 1 (seeds 2-4).
- kwin routes on silicon that are not picks: item 75's countloop / iterative_sqrt / twoloops / varshift / xorshift x4,
  lfsrfind x2; item 79's branchloop / ipow p8, quadrec x8 s4 etc. (table picks another form); NO-CHECK kwin rows
  (horner s1 x4, if_convert, loop_path, nested_loop, share_test_2 s1 / s2, sqrtsub s4).
- Everything else on the board (1129 + 105 routes) is an older route (flows v10-v28, tripfuse, older forms), and
  item 64 is an older Dynamatic route.

## 4. Never on silicon (never_on_silicon.tsv)
- Ours: 11 kernels have a pick and no picked route on silicon: all validation kernels (bit_count, crc32buf, crcu8,
  edn_fir, fibcall, if_loop_3, ns_search, test_memory_12, usqrt, modul64, prime: 44 routes). Of the 37's picks, 17 wait
  for item 79 part 2 (79b filed / 79c draft), 12 are LEFT_OUT (no bits), 18 are in no item.
- Dynamatic: all 196 picked a21 routes.
- **Random vectors give no model error for memory kernels**: item 79's arrays come from another seed than the GLS call
  set, so only calls with deterministic arrays compare (fill, memsum, if_convert: 0 calls). Item 79b (filed) gives 0
  comparable calls on iir, image_resize, vector_rescale. Drafts in board_items_DRAFT.md: **item 80** (11 validation
  routes, seed 1: 11 new kernels), **item 81** (Dynamatic's ~17 scalar kernels in the board wrapper on a21, edge sweep),
  **79c amendment** (GLS call set first for share_test_1 / video_filter). Predictions written before any run.

## 5. Proposed model-error column (one per side, beside each corner column)
- **Ours, "silicon / model"**: per picked route that ran, sum over the calls with identical inputs of (board latmin x 12
  ns - the GLS's per-call bench share) over the sum of kwin windows, at SLOW_MAX (headline) and at meas (typical). Per
  kernel: geomean over its picked routes that ran, printed `0.504 (3)`, `*` when n = 1 ("one sample"), the bench
  bound printed when wider than +-2 %. No board run: `-`, with the suite prior in the header: SLOW_MAX 0.504
  [0.475-0.521], meas 0.980 [0.930-1.008], n = 71 picked routes (73 runs), one board. Never fill a cell from another route, form or flow
  (older evidence is a footnote). Flag `SLOWER` when silicon is slower than that column's model on any call.
- **Dynamatic, "silicon edge / model period"**: per kernel with an edge sweep on a route of the same kernel, form, front
  and nextpnr: edge period / dyn_sta period at SLOW_MAX and at meas, bracketed [lowest fail, highest all-right];
  latency at P = model by construction (cycles verified on silicon). No sweep: `-`, footnote "collatz x2 on 6e5d only
  (item 64), n = 4: SLOW_MAX 0.395 [0.368-0.416], meas 0.719 [0.669-0.759]".
- Header line: "Silicon checks the model, never sets the figure (PROGRAM 4.2). One board, one die (ring 0.924-0.925);
  die-to-die variation not measured. Ours: shipped circuits' latency; Dynamatic: its edge period."

## What this does NOT show
- No die-to-die figure (one board); the 1-2 % offset at meas is this die's. No temperature / voltage sweep.
- One board run per route (two for digitdiv / digitsum s2): a per-route ratio is one sample (session sd 0.3 %); 13
  kernels have n = 1 among the picks.
- Kernel-only silicon time is an estimate (bench share taken from the GLS; +-12 ns per call); short-call kernels are
  unresolved at meas.
- Memory kernels in item 79 compare on 0-3 calls only; v32's own routes (if_convert, loop_path, nested_loop,
  single_loop) have no model figure until the v32 re-time exists.
- Dynamatic: one kernel, older nextpnr, board-wrapper top, not the table's bits. Nothing about Dynamatic's fast-corner
  hold failures (132 of its 188 picked routes, research/JOURNAL.md ~line 23936) can be read from one die at typical.
- No prediction was written for this reading: it re-reads results that already existed (item 79 part 1 landed while
  I worked; its own prediction 0.95-1.01 holds within rounding: 54 routes with a figure, k-only 0.949-1.000).

## Files
Top: model_error.tsv (long format: route / kernel / summary rows, each with its source file and line), matches.tsv,
never_on_silicon.tsv, board_items_DRAFT.md, this REPORT.md, MANIFEST.txt. keep/py: the scripts (paths are hard-wired to
/tmp/bot/tmp/boardcmp and /tmp/bot/repo; run order scan_board, scan_ours, cmp_kwin, assemble, decomp, repeats,
column_preview; test_negctl.sh). keep/data: kwin_board.tsv (the per-route comparison), repeats.tsv, decomp.txt,
column_preview.md, board_routes.tsv, ours_routes.tsv, the table inputs.

## For the main session
- Nothing to land in code. To add the column: kernel_table.py reads keep/data/kwin_board.tsv-style rows (or runs
  cmp_kwin.py's logic) and prints section 5's two columns; re-run after every board item.
- Decide on the drafts; at least put the GLS call set first in every future vector file (finding in section 4).
