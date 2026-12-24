(b) RANDOM VECTORS -- helper boardtool, 2026-12-23 (times from date -u). Runs at research 0d4af59b0d + the patch.

WHAT: research/tools/suite/randvec.py K OUTDIR [--n 100] [--seed S] [--nruns 64] (new; in keep/ab_board_tools.patch),
and board_suite.sh's BQ_NRUNS / BQ_VEC_DIR (same patch; unset = unchanged). Every route of a board item can get
nruns=64 and 100+ random vectors; the expected values are computed from the kernel's C by board_suite.sh's own oracle
call (suite_one.sh's case block: oracle.sh / kernel_oracle.sh / oracle_mem.sh), compiled natively, never taken from a
run or from the generator (its K.exp is used only to refuse degenerate draws). Checked: board_suite.sh's own oracle call
in the 114-route dry run (keep/c_dryrun_mock.txt) wrote exp.txt files identical to randvec's K.exp on all 114 routes
(memory kernels at their nruns), and the RTL demo's scalar oracle output is identical too.

HOW THE SUITE'S VECTORS ARE MADE TODAY (read before writing this):
- scalar kernels: kernels/K/vec.hex (10-24 hand-picked vectors at the edges of the kernel's INPUT RANGE, its C header) or
  research/data/eventgraph/gate/*.hex (xorshift / collatz / collatz64 / ipow) or research/data/suite/vec/K.hex
  (Dynamatic's tests); rules in kernels/SUITE.md and research/tools/suite/veclint.py (<= 256 vectors, no two consecutive
  answers equal, at most a quarter 0).
- memory kernels: research/tools/suite/memvec.py writes the v2 "// benchvec" format; each call's comment records its
  operand words and per-array spec (rand:LO,HI / const / seq / list, with @I=V overrides); 1-8 calls per kernel.
- the board ran them at nruns=2 (xsdb_bench_vec.tcl's default, as bench_gate.sh's GATE_NRUNS).

DOMAIN (respected, not guessed):
- scalar: DOMAIN[K] in randvec.py, one line per kernel, each from the kernel's own C header "INPUT RANGE" or SUITE.md's
  table (Dynamatic's iterative_division / iterative_sqrt), and the bench masks of cells/hw/gen_bench.py
  DOMAIN_RESTRICTIONS for collatz (n & 0xFFFF, positive), collatz64 (high word 0, positive), xorshift (rounds & 0xFFF).
  Trip-count arguments draw 85 % inside the declared bound, 10 % its edges, 5 % negative (= 0 trips, defined in the C).
  lfsrfind's key is drawn as the LFSR state k = 0..255 steps after the seed (the C's own step, taps 0xB400) 80 % of the
  time, so the loop leaves by its `break` (the loop-exit race item 61 failed on), not by LIMIT; 20 % random keys.
  iterative_division: |dividend| / |divisor| <= 256, neither INT_MIN, 3 % divisor 0. A kernel with no entry is REFUSED.
- memory: the kernel's own vector file's calls first (their specs; random arrays re-drawn), then 100 random calls, each a
  copy of one of the file's RANDOM calls (some array rand:LO,HI, or left to memvec.py's default rand over the file's range)
  with every random array drawn afresh (memvec.py --seed): the domain is exactly the one the file's author wrote per call
  (e.g. gather's b = rand:0,31 indices, dot2's +-8191, binary_search's patterns with @I=V keys). A file with no random
  call (fir: const + seq; sumi3_mem: const + list) takes MEMDOMAIN[K]: the random calls the file's author first wrote for
  it (e387b26841: fir di, idx = rand:-1465,1465, a 1000-term dot product inside int32; sumi3_mem a = rand:-129,129 and
  rand:0,9, a sum of 1000 cubes inside int32), removed in 19254a66db only because 1000-word fills are slow in the gate.
  A memory kernel with neither is REFUSED.
  FOUND AND FIXED here: the first version drew from ALL the file's calls, so a const / seq call came back unchanged: fir's
  102 calls were 2 distinct, sumi3_mem's 103 were 3 (mul_example 36 / 103, share_test_2 41 / 103). Now every memory
  file of the 38 kernels has 100 % distinct calls (keep/b_randvec_all.txt).

DEGENERATE VECTORS (the right answer equal to a failure value) are refused while drawing:
- scalar: no answer equal to the previous call's (a result stream one call behind would pass); at most a quarter of the
  answers 0 (a dead datapath), at most a quarter equal to the first operand word (a pass-through, a zero-trip loop), at
  most a quarter equal to any one value (e.g. lfsrfind's LIMIT 256 = never found); then veclint.py must pass.
- memory: runstable.sh at the file's nruns (a call whose return changes between runs would fail a right route);
  nondegeneracy as suite_one.sh's SUITE_NRUNS_NONDEGEN: if some call's arrays after nruns transactions equal its fill
  although one transaction changes them (an involution such as image_resize's a = c - a at an EVEN count), nruns goes
  up by one; K.nruns records the count board_suite.sh then uses for K (oracle and bench alike).
- size: a scalar file is <= 256 vectors (the GLS / RTL bench's vmem); a memory file is capped at 262144 words (the bench's
  VBIG), so kernels with 3000 words per call (loop_path, nested_loop, single_loop, sumi3_mem) get 87 calls, not 100 --
  the board's xsdb has no such limit, but the board and the GLS must read the same file (a FAIL is re-run in GLS on it).

DEMO (keep/b_demo_rtl.txt): the (c) item's own random files of three kernels through the existing RTL bench
(research/tools/suite/rtl_bench.sh = the RTL of the bench each route is built from, BDC_AUTO=1, the form's MLIR via
RTL_MLIR, judged by bench_gate.sh's verdict code), expected values from the C computed in the script:
- lfsrfind, x4 form (cloud/fixtures/frontend_u4): the early exit by `break` (the loop-exit race kind): 110 / 110 at
  nruns 2 (300 s), 12 / 12 at nruns 64 (693 s);
- countloop, x8 form (research/data/unroll8/fixtures/countloop.mlir): 110 / 110 at nruns 2 (760 s), 12 / 12 at 64 (1103 s);
- memsum (x2, a load in a loop, 32-word array): 105 / 105 at nruns 2 (55 s), a 9-call randvec file 9 / 9 at 64 (120 s).
RTL runs ~1 us of circuit time per wall second here, so the whole files ran at the bench default (2) and a prefix at 64.
NEG: the SAME run.log judged with ONE expected word flipped (memsum: also one word of one call's expected array): each
FAILS exactly that call, and the board's own judge names it ("FAIL 109/110 | 53: odata 000000c2, the C says 000000c3";
"... | 37: array 0 after the call differs from the C's"); the unflipped files PASS. The same four negatives on the
board path, mock bench, 114 routes: keep/c_dryrun_mock.txt.

ALL 38 KERNELS OF THE (c) ITEM: keep/b_randvec_all.txt (per kernel: calls, distinct calls, distinct answers, nruns, every
check's line, the md5s a regeneration must reproduce; randvec.py is seeded: collatz and fir regenerated byte-identical).
loop_path, nested_loop, single_loop (87 calls) and video_filter (97) stay under 100: the bench's VBIG cap (above).

NOT SHOWN:
- RTL is functional (cell arcs, zero wire delay): it shows the vectors, the oracle and the judge work together (whole
  files at 2 runs, prefixes at 64), not that any route is fast enough on them. Routed GLS on random vectors was not run here (minutes to hours per
  route at 64 runs); the board item runs them on silicon.
- The board's time is not measured: every array word is written and read back over JTAG per call (up to 3000 words per
  call); keep/c_board_time.txt counts 19.0 M accesses for the 114 routes, 5.3 h at 1 ms per access, 52.7 h at 10 ms.
- Random vectors do not replace the edge vectors (kept first) nor a static check: inputs choose the work, never a delay
  (owner 2026-12-22 22:38).
