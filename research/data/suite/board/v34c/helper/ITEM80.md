## 2026-12-25: item 80 -- flow v34.1c's reported routes on silicon, from the bits the farm judged (196 routes, 50 kernels; forms x2 / p8 / u4 / u8), with nruns 64, 100+ random vectors from the C per route, and board vs static per route: six parts of ~6-10 h each (part 1: 158 routes; parts 2-6: the memory-heavy kernels)

Drafted by helper board80 on 2026-12-25 and FILED the same day by research, after ship_v34c / ship_v34cx8 returned. attach.sh:
196 ATTACHED, 0 NOT-SHIPPED, 196 routes in 6 parts, 0 check failures (research/data/suite/board/v34c/attach.log).

**Why:** goal 1 (works on hardware).
- The last flow whose routes ran on silicon is v32 (items 79 / 79b / 79c / 79d).
- The re-based table reports flow v34.1c routes: the v34c re-run, with the corner sizer, npnr m13 9bddef0ae9102339,
  rule code f21ecea3e632 and flow code c8694ee0c33b. None of them has been on the board.
- This item puts the routes the table reports for ours on silicon, from the bits the farm judged. The method is
  item 79's: the shipped bits are programmed, ONE route per part is rebuilt as the reproducibility sample, every call
  runs nruns 64, and the vectors are 100+ random calls per route with the kernel's edge vectors first.
- It also gives the table its model-error column per shipped route (PROGRAM open work 9: board vs static per shipped
  route). research/tools/suite/board_vs_static.py reads it in one command (below).
- **New on silicon:**
  - the v34 corner sizer's routes (all 196);
  - forms u4 (23 routes) and u8 (28). Item 79 ran x4 / x8;
  - 14 kernels that item 79 did not have: bit_count, countnegative, crc32buf, crcu8, edn_fir, fibcall, fold64
    (item 79 left it out), if_loop_3, modul64, test_memory_10, test_memory_12, test_memory_18, usqrt, xbingcd.

**Routes** (research/data/suite/board/v34c/: README.txt, ROUTES.tsv, LEFT_OUT.tsv, src/ specs, PART1-6.plan, and after
attach SHIPPED.tsv, K_sS.spec and PART<n>.txt):
- **Which rows are reported.** The table was made at 522afa5ac30 (the v34.1c rule code f21ecea3e632; the head's v34.1d
  rule code counts no v34.1c route) against claude/cluster 4a7ee47e4ae. A one-form kernel reports its seeds 1-4; a
  multi-form kernel reports its picked form's seeds 2-5. That is 212 rows.
- **In: 196 CLEAN routes over 50 kernels.**
  - By form: x2 113, p8 32, u4 23, u8 28.
  - BUILD 31767cc1c3 for 189 routes (v34c1_* / v34c2_*), 99c53e1ce5 for 7 (v34c3_s / v34c3_x8).
- **Left out: 16 rows** (LEFT_OUT.tsv):
  - 13 NOT-CLEAN: iir s1-4, prime s1-4, ns_search s1-4, crcu8 s5.
  - 3 WAITING when the ship was filed: countnegative s4, video_filter s2, video_filter s4 (v34c1_l tasks 127 / 113 / 115).
    Their resumes v34c1_l_r3 / _r2 / _r1 have since come back PASS CLEAN; they will ship in a later part, not in this item.
  - Every route the ship does not return (NOT SHIPPED, or refused by attach_bits.py) is added to LEFT_OUT.tsv by
    attach.sh, with its line, and never reaches the board. Number after attach: 0.
- **Spec per route** (research/tools/suite/mk_v34_specs.py, from the farm task that judged the route):
  - SEED = auto/seed_I.txt; SIZES = auto/start_I.vh; TRIMS = auto/trim_I.txt, at the iteration I of result.txt `it=`,
    which must equal auto/result.txt's last `CLEAN it=I`;
  - MLIR = the form's fixture (cloud/fixtures/frontend_F/K; x2: frontend/K) read AT BUILD;
  - ENV = rj/spec.txt's ENV + the CLEAN line's search ENV;
  - BUILD = the request's status.txt commit, which equals task.txt's "refresh at";
  - then research/tools/suite/pin_spec.py --write (BUILD= / PIN=), with the npnr pin removed as in item 79.

**Checks they have passed:**
- **On the farm, all 196:** status=PASS, clean=CLEAN, rj=CLEAN, rule=clean, so_slow and so_fast CLEAN, verdict_smax
  AND verdict_meas PASS 2/2, bits EQUIVALENT, ffmux-clean, rule_code f21ecea3e632, code_dirty=0, flow_dirty=0, nextpnr
  9bddef0ae9102339.
- **Spec inputs, checked against the farm task (mk_v34_specs.py):**
  - the table row, result.txt, auto/ (CLEAN it, seed_I, start_I, trim_I or its SKIPPED.txt "(0)" entry);
  - rj/spec.txt's SDF / FASM / TRIMS, and rj/trims.txt's md5.
- **Emission:** the spec's MLIR at BUILD, emitted by BUILD's bdc (research/tools/suite/v34_emit_check.sh), equals
  task.txt's `emits F:md5` for 50 / 50 (kernel, form) pairs. NEG: the x2 emission fed for edn_fir u4 gives
  4 / 4 SPEC-REFUSED.
- **The ship (ship_v34c / ship_v34cx8):** each route rebuilt at its BUILD on m13 must hit the spec's sdf AND trimmed
  fasm, or it is NOT SHIPPED.
- **The vector files:**
  - veclint.py ok on 20 / 20 scalar files;
  - runstable ok at K.nruns on every memory file that writes its arrays (test_memory_18 and image_resize: 65,
    nondegeneracy);
  - each file's checks are in vec/K.why, and vec/MD5SUMS pins all 200 files;
  - the 36 kernels item 79 had reuse v32s234/vec byte for byte (same MD5SUMS lines);
  - weak: if_loop_3 gives 13 distinct answers in 110 calls. Its C (`sum /= dist`) collapses to a few values; the
    arrays are the file's own templates.

**Toolchain:**
- **What made the bits.** The farm's npnr m13, sha256 9bddef0ae9102339: a21 legaliser + the corner sizer's in-process
  rule round + rule W + divack4. ship.txt records segbits d2da37c18c381f99.
- **What the desk needs.** A toolchain is needed ONLY for each part's rebuild sample, and it must be an m13 build.
- **Why not tc/x34.** The desk's tc/x34 is a18 (sha256 21819bff7136bf7c) and cannot rebuild an m13 route:
  - a21's legaliser / column compaction is not in a18, so placement differs;
  - BUILD's sizer calls m13's in-process rule round;
  - `BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh` fails on x34 by design.
- **The desk's m13 (npnr, FOR-RESEARCH 12-25 13:36 UTC): `$HOME/dev2/proj/afpga-npnr/tc/m13`, nextpnr sha256/16
  9bddef0ae9102339 -- the farm's binary byte for byte (the farm copy was made from it; npnr/data/m13/DELIVERY.txt), not a
  rebuild.** `BD_NPNR_REQUIRE=a21 TC=~/dev2/proj/afpga-npnr/tc/m13 cells/verify/toolchain.sh` gives rc 0, 10 ok (npnr,
  12-25 13:4x). npnr keeps tc/m13 untouched until research says item 80 is done.
- **No npnr pin.** As in item 79, the specs pin no npnr: board_rebuild.sh would refuse the desk's own build before
  building. The sample's sdf, trimmed fasm and BITCFG checks compare the two binaries.
- **Tree:** the commit that adds item 80's bits. `git log -1 --format=%h -- research/data/suite/board/v34c/SHIPPED.tsv`
  prints it; a later commit that changes only research/BOARD-QUEUE.md or the journal is the same tree for this item.
  - The bits are in the tree: research/data/boardtool/bits/item80/K_sS.bit.xz.
  - build/frontend and dynamatic as item 79.
  - The clone must hold BUILD 31767cc1c38079340292d986ee59cdf857d3fc4b, which builds every part's sample.

**Parts** (research/data/suite/board/v34c/mk_parts.py; est.tsv has the estimate of every route):
- **How the estimate is made:**
  - kernels item 79 ran with the same vector file: the largest time.txt of that kernel's PASS routes in
    items 79 / 79b / 79c;
  - the other kernels: est_board.py's accesses x the largest ms per access measured in the same band (3.8 ms with no
    arrays, 8.0 ms up to 1000 words per call, 11.4 ms above), + 20 s.
- Total: 21184 calls x 64 = 1.36 M transactions, 23 M JTAG accesses, ~53 h.
- Times are for samples rebuilt by research (board_rebuild.sh at BUILD 31767cc1c3, TC = the farm's m13, toolchain.sh
  rc 0, empty rcache, 2 CPUs).
- The sample BITCFG is board_rebuild's, which is the shipped BITCFG if the ship hit the same fasm.

| part | routes (kernels) | est | rebuild sample (form) | its sdf / trimmed fasm | research's rebuild |
|---|---|---|---|---|---|
| 1 | 158 (40 light kernels: <= 404 array words per call) | 5.8 h | collatz_s2 (p8) | c7f3f57c / 8f6b8c41 | REPRODUCED, BITCFG 62c42b51, 175 s |
| 2 | 8 (fir s1-4, vector_rescale s1-4) | 9.9 h | vector_rescale_s4 (x2) | 7c633b79 / 00a468f7 | REPRODUCED, BITCFG 770b662f, 214 s |
| 3 | 8 (image_resize s1-4, share_test_1 s1-4) | 9.7 h | share_test_1_s4 (x2) | 3cab8f31 / 4b54bc86 | REPRODUCED, BITCFG d541c524, 225 s |
| 4 | 8 (nested_loop s1-4, sumi3_mem s1-4) | 10.2 h | sumi3_mem_s4 (x2) | 999155d3 / 29fdd701 | REPRODUCED, BITCFG e9b259b1, 202 s |
| 5 | 8 (crc32buf s1-4, single_loop s1-4) | 7.1 h | single_loop_s4 (x2) | 8821c28d / fa112516 | REPRODUCED, BITCFG 8fc8aea5, 184 s |
| 6 | 6 (loop_path s1-4, video_filter s1 / s3) | 10.3 h | loop_path_s1 (x2) | 701d30fd / c7ecf844 | REPRODUCED, BITCFG dcf77ad3, 148 s |

- Run order: part 1 first, since it holds most kernels, all four forms and every new kernel. Parts 2-6 in any order
  after it.
- A part none of whose routes shipped has no PART<n>.txt (attach.sh says EMPTY): do not file it.
- If a sample route did not ship, choose another route of the part as its sample. It must be rebuilt here with
  board_rebuild.sh first.

80 part 1 (parts 2-6: the same command with PART<n>.txt, BQ_OUT=$HOME/runs/bq_v34c_p<n>, ~/board_suite_v34c_p<n>.log
and BQ_SAMPLE from the table). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/m13 BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v34c/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e 31767cc1c38079340292d986ee59cdf857d3fc4b^{commit} && echo "BUILD commit OK"       # the samples' BUILD; must print BUILD commit OK
        RS=$(grep -v '^#' research/data/suite/board/v34c/PART1.txt); [ -n "$RS" ] && \
        TC=$HOME/dev2/proj/afpga-npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_OUT=$HOME/runs/bq_v34c_p1 BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v34c/vec BQ_SAMPLE=collatz_s2 \
          research/tools/suite/board_suite.sh research/data/suite/board/v34c $RS \
          2>&1 | tee ~/board_suite_v34c_p1.log; echo "exit ${PIPESTATUS[0]}"

    **Rings, in the same session, before and after the run:** as item 79.
    - The August ring route (`ring`, RO_FORCE=1).
    - Item 78's `F()` on the FCLK0 ring route: `ring before; F p<n>a`, the run, `ring after; F p<n>b`.
    - Paste beside the result: the two August ratios, and the two `timebase fclk: ... host / FCLK0 median X` lines.

    **Pass: the last line is `board_suite: N of N kernels PASS`, with N = `grep -vc '^#' PART<n>.txt`; the line before
    it is `board_suite: rebuild sample: REPRODUCED <the part's sample>`; the exit code is 0.**
    - If a part is still running after 14 h, stop it and send what exists. Every route with a judge.txt is a result;
      research re-files the rest.
    - Please send back:
      - ~/board_suite_v34c_p<n>.log;
      - $HOME/runs/bq_v34c_p<n>/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
      - the ring logs.
    - Other last lines mean what item 79's list says (NOT RUN: shipped bits refused / vectors refused; rebuild sample
      NOT REPRODUCED and its three cases), with this part's sample and BUILD 31767cc1c3.
    - One addition: a sample whose rebuild.txt says the toolchain is not a21 / not m13 means the desk's TC is wrong.
      It is not a silicon result.

**PREDICTION** (written by helper board80; in git at bb53cedbec5, 13:34:07Z 12-25, the commit that filed the ship requests, before any ship or board result):
- **Correctness: every part N of N PASS, 21184 calls x 64 transactions, every answer and array the C's, no
  disagreeing runs, no hang.** Range: 194-196 of 196 PASS.
  - Basis: items 79 / 79b / 79c / 79d passed every route that ran.
  - Each of the 196 passed GLS 2 / 2 at SLOW_MAX and at the measured band, bits EQUIVALENT.
  - The 2 routes of slack are for what is new here: the corner sizer's margins, the u4 / u8 forms and the 14 new
    kernels.
- **Board vs static** (board_vs_static.py, per route, calls with identical inputs on both sides):
  - k-only / kwin_meas: geomean 0.98, routes 0.93-1.01. This is helper boardcmp's v32 figure: 0.979, 0.930-1.008,
    71 routes.
  - k-only / kwin_smax (the table's SLOW_MAX column): geomean 0.50, routes 0.47-0.54. That is 0.979 x this item's GLS
    meas / SLOW_MAX: 0.515, routes 0.502-0.531.
  - No call slower than its SLOW_MAX window (beyond the 12 ns bound) on any route.
  - Memory routes whose first calls re-draw their arrays have fewer common calls (test_memory_12: 2 of the GLS's 3).
- **Time:** each part within 0.8-1.2x its estimate for the measured kernels. The 14 new kernels and video_filter are
  estimates from the access count alone.

**What a FAIL means:** as item 79.
- A wrong answer on a random call is a silicon counterexample on an input the gate never had. On an edge call it is
  the race kind that nruns 64 exists for.
- Send the route's directory. Research runs the measured-band GLS of the shipped route with the same vector file and
  nruns.
- FAILs confined to u4 / u8, or to the corner sizer's smallest margins (the farm task's auto/ sizes), point there
  before the flow.
- A route slower than SLOW_MAX on silicon (board_vs_static.py `slower-than-SLOW_MAX` > 0) means the table's headline
  column is not a bound on that route. That is a model failure even if the route PASSES.

**Reading it (research):** for each part's results dir on claude/board,
`git archive origin/claude/board results/<dir>/kernels | tar -x -C $T`, then

        python3 research/tools/suite/board_vs_static.py research/data/suite/board/v34c/ROUTES.tsv \
          research/data/suite/board/v34c/vec $T/results/<dir1>/kernels [$T/results/<dir2>/kernels ...] --out board_vs_static_v34c.tsv

- It prints one line per route: n common calls, k-only / meas [bound], k-only / SLOW_MAX, bench / meas,
  slower-than-SLOW_MAX. Then a geomean summary.
- Check: test_board_vs_static.sh, ALL PASS. On synthetic logs made from the farm's own GLS numbers the control gives
  exactly 1.0000 / 1.0000, and the NEGs are caught: latmin doubled, op0 changed, another vector file. On item 79 part 1's
  real board logs it equals helper boardcmp's model_error.tsv on 162 of 162 ratios.

**Dry run here (helper board80, b80_st = 98ec5b0f1ee + this item's files):**
- **Ship start test:** ship_v34c task 4 (test_memory_12_s2, x2) and ship_v34cx8 task 3 (lfsrfind_s2, u8) both SHIPPED
  at the farm rows' sdf / fasm. Resume and NEG (FASM one digit off: NOT SHIPPED) behave as specified.
- **Attach:** attach.sh on those two outputs gives 2 ATTACHED and 194 NOT-SHIPPED; PART1.txt holds the 2 routes;
  0 check failures.
  - test_attach.sh: POS + 4 NEG, ALL PASS. The NEGs are a second run, a NOT SHIPPED task, a .b64 changed in transport
    and a changed MD5SUMS.
- **Board side:** BQ_MOCK=1 BQ_SKIP_REBUILD=1 board_suite.sh on PART1.txt with BQ_VEC_DIR gives 2 of 2 PASS (110 / 110,
  103 / 103). Both "run the SHIPPED bits (BITCFG checked)".
- **Real-sample dry run.** Part 1's command exactly (toolchain.sh, vec files OK, BUILD commit OK, board_suite.sh) with
  BQ_MOCK=1 and BQ_SAMPLE=test_memory_12_s2, TC = the farm's m13, an empty rcache:
  - `board_suite: rebuild sample: REPRODUCED test_memory_12_s2` (BITCFG db73d847 = the shipped);
  - `board_suite: 2 of 2 kernels PASS`, exit 0, 147 s.
  - NEG (the sample's SIZES file changed): "NOT RUN (rebuild sample: board_rebuild: REFUSED: SIZES ... md5 93988be3,
    the spec pins f6e748f7 ...)", `rebuild sample: NOT REPRODUCED test_memory_12_s2`, `1 of 2 kernels PASS`, exit 1.
- **Toolchain gate:** `BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh` gives rc 1 on a18 8eb763d9512916cd (MISSING
  a21) and rc 0 on m13. The desk's x34 (a18) would stop at the first command.
- **All six samples REPRODUCED here** (the table above): collatz_s2, vector_rescale_s4, share_test_1_s4,
  sumi3_mem_s4, single_loop_s4 and loop_path_s1, each at its spec's sdf / trimmed fasm, 148-225 s each.

**Waiting rows:** if v34c1_l_r1 / _r2 / _r3 finish CLEAN, their 3 routes (video_filter s2 / s4, countnegative s4, ~5.3 h)
become a part 7. Steps:
1. Re-run mk_specs.sh into a scratch tree. Copy those 3 src/ specs.
2. Write a one-task list `ship_v34cw_list.txt`. Copy ship_v34c.sh's body with RQ=ship_v34cw and file it.
3. Run attach_bits.py by hand on its output.
4. Make PART7.txt with sample video_filter_s2 (rebuild it here first).

**Order:** after item 79d. Part 1 first.
