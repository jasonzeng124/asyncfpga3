(e) BOARD AGAINST THE MODEL -- helper boardtool (fork e), 2026-12-23 00:20-00:35 UTC (date -u)

WHAT: research/tools/suite/board_vs_gls_suite.py gains an --items mode (keep/e_board_vs_model.patch: changes
research/tools/suite/board_vs_gls_suite.py, adds research/data/boardtool/board_items.tsv; the old 3-argument mode is
untouched: its item 67 s1 rows reproduce research/data/suite/board/item67_s1_board_vs_gls.txt IDENTICALLY,
keep/e_old_mode_regression.txt). Run (from a checkout; specs are read with git show at --spec-ref, default HEAD):
  research/tools/suite/board_vs_gls_suite.py --items research/data/boardtool/board_items.tsv > rows.txt
Output: keep/e_board_vs_model_rows.txt (specs at d165cef4ab, claude/board 16f37a2b8c, claude/cluster 8422d589c5).
Items: 67 s1 and s2 (continuity), 68a, 68b, 69, 71 (the 5 routes run), 73, 73b seed 2, 74, 75 = 337 routes.
70b / 70: no board results exist yet (RUN ORDER NOW puts them next). 76: a pulse experiment, not a kernel route.
No simulation, no build: everything is read from git (claude/board, claude/cluster, research HEAD). nextpnr of the
routes: as each item recorded (x34 tree = a18 8eb763d9512916cd for 68a-75; item 67's x34 tree).

ROUTE IDENTITY: every route is found by its spec's SDF md5, never by the farm path in the spec header (several headers
name a local copy, e.g. "part28/150", "cutpart2/t13", "v22f_res/1": the old mode could not read those).
- board side: the board's rebuild.txt sdf / trimmed fasm = the spec's SDF / FASM on all 337 (no ROUTE? row);
- edge ship rungs: the edge task's rebuild.txt rebuilt the same sdf AND its ship rung's fasm (rows.tsv) = the spec's FASM;
- per call, the board and the edge GLS must have the same batches with the same op0 / op1 (else NA). Vector files of
  the flagged memory kernels are unchanged since 2026-11-30, before every item and edge task.

COLUMNS (all sums over the calls the board completed, latmin x 12 ns, latmin = the min over the bench's 2 runs on
board and GLS alike):
- draws: the farm judge of the route (suite_one.sh result line with sdf=SDF: per vector the median over the flow's
  m50 / band draws). This is the item 67 method.
- meas: the SHIP rung of an edge task (ouredge38_* / tfedge_* / smax_ours 149) at the board's MEASURED band
  (margin_gate.sh meas, band 0.2305) -- the best GLS prediction of silicon that exists per route.
- smax: smax_ours tasks 1-148, the same ship rung with every arc at prjxray SLOW_MAX (the conservative static figure).
- static: helper sta's static table (research/data/static/table37*, $SHARED/helpers/sta/keep, read only) takes OUR
  side from research/data/headline38/ours_u8m.tsv's lat_ship = the shipped route's meas-band GLS. That is the per-route
  "static prediction" of ours today; it is the same quantity as meas (and equal to it on the 24 + 3 routes matched).
  Our static sign-off figure (owner 22:47) and kwin's kernel window per route do not exist yet for these routes.

KERNEL-ONLY: silicon's kernel-only time per call is NOT measurable from board.log: the PL bench counts 12 ns aclk
cycles from its request to its done, so latmin x 12 ns includes the bench's handshake (36 ns per call) and the round-up
to 12 ns. Like with like (owner 22:34: "Report the bench's own share beside them"): every column above is the SAME
bench's count, on silicon and in the GLS. The k-only column removes the fixed 36 ns per call from both sides
((board - 36 n) / (meas - 36 n); suffix d = against draws where no meas exists); the round-up (0-12 ns per call) stays
in both. kwin's evidence (quadrec s1 d1, an edge rung) puts the GLS bench share at 46.3 ns per call (36 + round-up).

RESULTS (keep/e_board_vs_model_rows.txt):
- board / draws (the farm judge): geomean 0.957 over 334 routes, max 1.000; silicon is never slower than the judge.
- board / meas (measured-band GLS, ship rung): geomean 0.983 over 228 routes, range 0.950 .. 1.010; k-only 0.982.
- board / smax (SLOW_MAX): geomean 0.523 over 83 routes, max 0.577; silicon never slower (by ~2x).
- board / static (sta's per-route input): 0.952 .. 1.008 over 27 routes (75: 24, 73: 1, 73b s2: 2).
- per item, board / meas geomean: 67s1 0.983, 67s2 0.981, 68a 0.985, 69 0.997, 71 0.980, 73 0.983, 73b-s2 0.980,
  74 0.985, 75 0.983 (68b: no edge task for the arbiter-tree routes; draws only, 0.966).

FLAGGED: silicon SLOWER than a prediction -- 15 routes, ALL against the meas GLS (and sumi3_mem_s1 of item 75 against
sta's static input too, which is the same number); none against draws or SLOW_MAX:
- on the call-set sum, by 0.1-1.0 %: 67s1 if_loop_1_s1 1.002, mul_example_s1 1.004, share_test_1_s1 1.008; 67s2
  image_resize_s2 1.010, mul_example_s2 1.006; 68a mul_example_s2 1.008, sumi3_mem_s1 1.001, sumi3_mem_s2 1.001;
  69 video_filter_s1 1.003; 73 video_filter_s1 1.001; 75 sumi3_mem_s1 1.008 (= static);
- on single calls only (one cycle, +12 ns, the bench's resolution): 73 if_convert_s1, if_loop_1_s1; 73b-s2 if_loop_2_s2
  (2 calls of 5 -> 6 cycles); 74 collatz64_s2.
- Beyond one cycle per call (not resolution): share_test_1_s1 (67s1) +28 cycles on a 3461-cycle call (+0.8 %);
  image_resize_s2 (67s2) +16 / +20 (+0.9 / +1.2 %); sumi3_mem_s1 (75) +8 / +10 / +11 (+0.7-0.9 %); video_filter_s1
  (69) +4; sumi3_mem_s2 (68a) +3; mul_example_s2 (67s2) +2; sumi3_mem_s1 (68a) +2. Every one is a memory kernel or
  mul_example (DSP): the RAMB18 READ path has never been timed on silicon (BOARD-QUEUE item 75: item 50 timed CLK -> DO on
  the write-first path only) and the GLS models the DSP with a nominal clock-to-out (helper sta, HOLE 1). A lead, NOT
  shown: which cell is slow is not measured here.
- Context for the size: the board's ring ratio in these sessions was 0.9239-0.9257 (each item README), against the
  0.9229 night the measured band was fitted on; a die up to ~0.3 % slower explains part of a 1 % excess, not +28 cycles.

NOT SHOWN / NA:
- No kernel-only time on silicon (see above); no per-route static sign-off figure for ours (it does not exist yet).
- meas is NA on 109 routes (no edge task matched by sdf + ship fasm): 67 s1 / s2 24 each and 68a 20 (the non-headline
  kernels: divmods, test_*, sobel, stencil_2d, ...), 68b all 32 (arbiter-tree routes), 73 binary_search_s1 /
  digitdiv_s1 / digitsum_s1 / single_loop_s1, 73b lfsrfind_s2 / loop_path_s2 / single_loop_s2, 75 fold64_s1 (x4) and
  if_convert_s1 (no edge task rebuilt that sdf with that ship fasm; not checked why).
- draws is NA on 3 routes: no judge line carrying the route's sdf with a lat_call_sum_ns (68a fill_s1 / fill_s2,
  73b loop_path_s2). Elsewhere the judge's nvec equals the board's call count.
- smax exists only for routes that smax_ours ran (flow v25's routes: v20 / v22 / v24 / u4 ones here).
- One board run per route (2 runs per call): silicon scatter between sessions is not measured here; the board/meas
  flags of 0.1-0.4 % are within what one more session could move. The draws comparison samples band corners, not the
  board's band, so it is a model offset, not a pass criterion (as item 67's).
