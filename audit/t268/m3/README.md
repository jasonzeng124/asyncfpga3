# T268 / M3 audit (tree-port latch on one-block L..L S chains, fcb428e871)

## Plan
Assume the claim is wrong until reproduced. (1) Arms/controls: read every results/mt_ab/<task>/ record on the
cluster branch (built_from.txt, lane head, toklink counts, sdf/fasm md5, latency), check the arm lane contains
fcb428e871 (or mt3.patch), find the v30 farm records the controls cite and compare md5s/latency byte-for-byte,
and recompute ratios/ranges/geomean with my own script (no use of ab_judge.py except as a comparison).
(2) Scope: run bdc emission at fcb428e871^, fcb428e871 and HEAD 40cb99c87a over every fixture dir/form the
flow uses (found by reading the flow scripts, not research's 128-list) and diff. (3) Soundness: read the A104
Lean statement and the landed emit.py condition, look for a kernel that passes the condition but breaks the
premise (cross-iteration RAW/WAR, aliasing, ordering), and if found emit it at HEAD and run RTL vs. my own C
oracle; check the Lean build / #print axioms if time allows. Verdicts below are updated as findings land.

## Verdicts (final, 10:41 UTC)
| # | question | verdict |
|---|---|---|
| 1 | arms built the arm at a checkout = M3 as landed; controls are the spec-named v30 records; ctl reproduces; numbers | **CONFIRMED** (fasm md5 UNVERIFIED: never recorded; "ctl reproduces" is seed 1 only) |
| 2 | only test_memory_10 / 18 change; no flow form missing from the scan | **CONFIRMED** (668 handshake files incl. u4/p8/u8/unroll8/autorw/ifconv; the only other changed file is research's own deps-stripped negative control, which the flow cannot build) |
| 3 | landed condition = A104's premise; "ordered" = program order; cross-iteration hazards; counterexample; Lean builds, axioms | **CONFIRMED with stated residual trust** (condition = StoreLast + one-block chain + Dynamatic marks; Kept, operand order and the marks' truth are assumed, not proved -- operand order checked empirically on 575 controllers; 8 RAW probe kernels all went to LSQ; no counterexample; Lean compiles, positive theorems use only propext + Quot.sound) |

Unverified / not done: fasm md5 (no data); the seed 2-4 controls were never re-run by anyone (same code as the
reproduced seed 1, by diff); routes / GLS not re-run by me (farm records + my own zero-delay RTL); Dynamatic's
MemDepAnalysis soundness in general (only probed with 8 kernels); liveness of the latched tree (not in A104; RTL/GLS
pass on tm10/18 only).


### Q1 Arms / controls / numbers: CONFIRMED (with two caveats below)
Evidence: `ab_recompute.tsv` (my script `scripts/recompute_ab.py`, reads only farm result.txt/task.txt and the spec
headers; research's judge and control_v30.tsv not used).
- Farm request mt_ab ran at commit 17e4f2fe68 (results/mt_ab/status.txt). The arm body applies research/data/memtree/mt3.patch
  (md5 3980253384..., the same at 17e4f2fe68 and HEAD) and commits it in a private worktree; every arm task.txt says
  "HEAD^ + mt3.patch 39802533" and built_from.txt shows lane head "<hash> mt3.patch (local only)", emit.py tree_tl-lines 9
  (ctl tasks 9/10: lane head 17e4f2fe6, tree_tl-lines 0).
- 17e4f2fe68:bdc/emit.py + mt3.patch == fcb428e871:bdc/emit.py except one comment block (lines 4718-4722: "HYPOTHESIS" ->
  the A104 citation). No other commit touches bdc/ between 17e4f2fe68 and fcb428e871, nor between fcb428e871 and HEAD
  40cb99c87a (git log -- bdc/). So the arm built exactly what landed.
- Expected-place difference: every arm's final sizing (auto/su/sizes_final.vh) sizes BD_SZ_..._ULINK_ULOAD1_TOKLINK (tm10) /
  _ULOAD2_TOKLINK (tm18), 3 lines each in tasks 1-8, none in ctl 9/10; every arm shipped netlist has `toklink` 1 (ctl 0), same slt_ count as ctl (93 / 71), compile log
  adds BDC_STORE_OPLINK (2 stages) and BDC_MEM_TOKLINK on uload1 (tm10) / uload2 (tm18) -- the last load of the chain.
- Controls: each spec header (research/data/validation/specs/x2/<K>_s<S>.spec line 1) names part_x2/val_build_sN_T; I read
  those farm records myself: val_build_s1/13, s2/30, s3/47, s4m/64 (tm10), s1/15, s2/32, s3/49, s4m/66 (tm18). sdf and
  lat_call_sum_ns equal control_v30.tsv for all 8, and each spec's own SDF= line equals its farm record's sdf. fasm md5:
  UNVERIFIED -- not recorded anywhere (no fasm field in any farm record; every one of the 8 specs has the placeholder
  FASM=00000000), so only the 8-hex sdf md5 prefix and the latency could be compared.
- ctl tasks 9/10 reproduce val_build_s1/13 and s1/15: identical result line (sdf 0fbdbc2d / fdf6632d, luts, ceret, lat),
  identical benchres_*, draw_*, draws, equiv, exp, memexp, runstable and every auto/ file except log.txt / sizer_0.txt,
  which differ only in timestamps, head hash and wall seconds.
- v30 builds were at 00e44cfee (s1-s3) and 2282b7de9 (s4m); git diff to 17e4f2fe68 over bdc/ cells/ research/tools/ kernels/
  research/data/suite and the validation fixtures/autorw/vec adds only unused new files (cells/hw/pulse_width/*, dyn38c and
  oestop patches, rulefast/ruleval_any.sh). So controls for seeds 2-4 are like-for-like code, though not re-run.
- Recomputed: tm10 ratios 0.9467 0.9639 0.9755 0.9458, geomean 0.9579, range 0.946-0.975; tm18 0.9500 0.9500 0.8810 0.9500,
  geomean 0.9322, range 0.881-0.950. All 8 arm tasks PASS 4/4, EQUIVALENT, rule clean, form x2. Matches ab_result.txt and the
  commit message exactly.
- The GLS memory reference is right: my own oracle from the C (`scripts/oracle_tm.py`, 32-bit wrap, over
  research/data/suite/vec/test_memory_{10,18}.hex) equals the farm's memexp_r0/r1/r2(/r3).txt and memexp.txt in all 10
  tasks (`oracle_cmp.txt`). Research's judge, run only for comparison, prints exactly the committed ab_result.txt.
- The arm's emission differs from the control's exactly where expected (`emdiff_test_memory_{10,18}_base_vs_m3.txt`):
  the last load's z fork now feeds a bd_pipe N=2 `ulink_uload1_toklink` / `ulink_uload2_toklink` into the store's chain
  token, the store's address and data get 2-stage bd_pipe links, plus the sim-only order monitor; nothing else.
- Caveats: (a) "ctl reproduces" is seed 1 only (2 of 8 controls re-run); (b) n=4 seeds per kernel; tm18's geomean is pulled
  by one seed (0.881) -- three of four seeds are 0.950. tm10/18 have no u4/p8 validation fixtures, so "forms all" = x2 only.

### Q2 Scope: CONFIRMED (re-derived over 668 files, not 128); nothing the flow ships changes besides tm10 / tm18
Evidence: `scripts/em_one.sh` (emits one fixture with bdc at fcb428e871^ = 920108c0fd, fcb428e871 and HEAD 40cb99c87a,
flow v30 BDC env -- identical in mt_ab.sh, vbuild.sh and u8_v30.sh -- and suite_one.sh:88's own auto.py + emit.py
commands), `em_fixtures.txt` (input list = EVERY git-tracked .mlir at 40cb99c87a containing `handshake.func`: 668 files),
`em_all.raw` (idx md5_base md5_m3 md5_head toklink_b/m3/head status), `scripts/classify.py` ->
`emission_scan_summary.txt`, `em_fail_reasons.txt`.
- 402 emit on all three sides, 266 fail on all three (no file fails on one side only). md5(fcb428e871) == md5(HEAD) for
  all 668: nothing after the landing changed emission (git log fcb428e871..40cb99c87a -- bdc/ is empty, too).
- Changed (base != M3): exactly 5 files = cloud/fixtures/frontend/test_memory_10 and _18, research/data/validation/
  fixtures/frontend/test_memory_10 and _18 (same MLIR; research-format md5 42281b4c->9056abb5 and 1917ed9f->04285b92,
  equal to emdiff_mt3_head.txt), and research/data/memtree/n16/tm5_n16_nodeps.mlir -- research's own deps-STRIPPED
  negative-control fixture (test_memory_5 at N=16, RAW across trips), not in any memo table, so the flow cannot build
  it (suite_one.sh refuses a fixture whose md5 is not in the AUTO_PROVED_RW cache).
- Forms beyond research's 128 that I scanned and found SAME: cloud/fixtures/frontend_u4 (12), frontend_p8 (9),
  frontend_unroll2 (21), frontend_exitcond (37), validation frontend_u4 (6) / _p8 (1) / _u8 (6), research/data/unroll8/
  fixtures (10, the u8m x8 forms u8_v30.sh reads), unroll4 (12), every proved-rewrite output the memos name
  (research/data/autorw/*.mlir, autorw/u2: 12), ifconv fixtures_x2/_u4/_p8 (if_ab, not landed), pred8, unrollmem,
  memorder, tree, rawphi, unrw, etc. (full table in emission_scan_summary.txt).
- Memo coverage (what the flow can build at all): every input md5 in cache_v11.tsv (128 rows) and cache_val.tsv (155)
  that matches a committed file emits SAME except test_memory_10 / 18; 21 rows per table name md5s no committed file has
  (stale rows of older fixture versions of xorshift, fill, sobel, ...), which the farm cannot build (no Dynamatic, fresh
  checkout).
- The 43 cloud x2 fixtures that fail (38 lsq etc., as research says) fail identically on all sides; the other fails are
  pre-transform handshake.mlir copies under comp/ and bdc/hs/corpus, not flow inputs.
- Note: the commit says "128 fixtures"; research's earlier emdiff.txt (mt.patch, 162 fixtures) did include the
  u4/p8/u8 forms. Neither scanned unroll8/fixtures or the autorw outputs; both are SAME, so the claim stands.

### Q3 Soundness: CONFIRMED as far as checkable -- the landed condition is the theorem's structural premise for the chain bdc builds; the other two premises are trusted, not checked (as the Lean file itself says); no counterexample found
**What A104 proves (formal 200f9d9463, formal/lean/Formal/Rewrite/MemOrderChain.lean), in plain words.** Model: ONE
controller whose n accessors all sit in one block's chain, executed for iterations k = 0, 1, 2, ... (every execution of
the block in the call, so pipelining across iterations IS in the model -- not one iteration). Each access (p, k) is served
at the port at time t p k. Hypotheses (`Acc.Kept`): (1) each station serves its iterations in order; (2) accessor p+1 of
iteration k is served after accessor p of iteration k; (3) the port serves one access at a time. Nothing about latch
depth, so TOKLINK at DEPTH=2 and OPLINK are covered. Results: `only_reorder` -- the only possible swaps are an
earlier-in-block accessor of a later iteration passing a later-in-block accessor of an earlier iteration;
`loads_sequential_storeLast` / `final_sequential_storeLast` -- if the chain's only store is its last accessor
(`StoreLast`) and no load of iteration k reads a word the store of an earlier iteration j < k writes (`NoRAWLast`), every
load reads the sequential program's value and the array after any number of iterations is the sequential one;
`loadsFirst_noSwapDep` -- Dynamatic's marks (no RAW, no WAW, in program order: `DynNoDeps`) imply the premise for any
L..L S..S chain. Negative controls: L S L with DynNoDeps breaks (`war_storeNotLast`), L L S with a cross-iteration RAW
breaks (`raw_reorders_chain`), dropping the chain breaks (`nochain_reorders`). Explicitly NOT shown (file header): that
bdc's stations satisfy Kept; that the controller's operand order is program order; that Dynamatic's MC/no-deps marks are
true (i.e. imply NoRAWLast); liveness; timing; host accesses between calls.

**Landed condition vs premise** (bdc/emit.py at fcb428e871, `tree_tl` block): tree and not xb and bank is None and
TREE_NEG != nochain, `len(tchains) == 1 and tchains[0][1] == list(range(n))` (every accessor of the controller is in one
block chain -> the model's "only these n accessors touch the array"), n >= 3, op list in operand order ==
["load"]*(n-1)+["store"] (-> StoreLast for the chain bdc emits: the chain is built in the same `ordered` order;
`groups` is an insertion-ordered dict filled from `ordered`, `seen` is a set used only for membership), every accessor
`_mc_marked` (MC and NO key ending in "deps", so even an inactive deps list excludes it -> DynNoDeps, trusted). So the
condition is exactly StoreLast + "one chain holds all accessors" + Dynamatic's marks; Kept is the circuit's (checked
only by the new `ifndef SYNTHESIS` order monitor in simulation).

**Is `ordered` program order?** Trusted by both bdc and A104, so I checked it empirically: `scripts/mc_order.py`
(text-level parse, independent of bdc) over all 668 files -> `mc_order.txt`: 575 mem_controllers, 0 where the operand
order inside a block disagrees with Dynamatic's IR-order numbering of handshake.name; `scripts/mc_lineorder.py` ->
`mc_lineorder.txt`: 644 blocks, textual op order == name order in all real fixtures (4 mismatches, all in bdc/hs/corpus
unit-test files with repeated names). The same parse finds exactly 5 M3-shaped controllers = the 5 changed files of Q2
(tm10 / tm18 x2 copies + research's deps-stripped n16 control), so the condition fires nowhere else. bdc/auto.py does
not touch mem_controller operands.
**Cross-iteration hazards.** In the model: WAR across iterations is kept (the store is the largest index, so it can never
pass an earlier iteration's load); RAW across iterations is the one swap allowed and is excluded only by NoRAWLast.
tm10 (a[i] = a[i] + a[i+1] + 5, n <= 4 in every vector of research/data/suite/vec/test_memory_10.hex) and tm18
(x[i] = x[i]*y[i] + x[0], i >= 1): I re-derived from the C that no store of trip j is read by a load of a later trip
(tm10: the store writes a[j], later loads read a[k], a[k+1] with k > j; tm18: the store writes x[j], j >= 1, loads read
x[k], x[0]). Two arrays -> two controllers / two RAMs, never one chain.
**Counterexample search (Dynamatic at /home/afpga/dynamatic, HEAD's bdc/frontend.sh):** 8 C kernels, each a single-block
L..L S loop with a REAL cross-iteration RAW in shapes Polly might not model -- non-affine bound (m3p1), doubling index
(m3p2), parametric stride (m3p3), indirect index (m3p4), data-dependent do-while (m3p5), select-chosen load (m3p6),
parametric distance (m3p8), data-dependent step (m3p9) (`probes/*.c`, `probes/marks.txt`). Every one got the array on an
LSQ with deps lists; bdc refuses them ("no width rule for handshake op 'lsq'"), so M3 never applies. I found no kernel
that passes the landed condition while violating the premise. Research's own hand-stripped fixture (tm5_n16_nodeps) is
the only file in the repo that does; research's RTL (memtree/rtl/results_n16.txt) and mine (table below) show it fails
only when links are slowed -- i.e. the protection is the marks, not the circuit.
**Residual risks (not refutations):** the soundness rests on (a) Dynamatic's Polly-based MemDepAnalysis being right
(unproved; my probes found it conservative), (b) Kept (bdc/mem.py design; RTL monitor only), (c) the kernel finishing
its last store before the host reads the array (outside the model; covered only by the GLS memory checks).

**Own RTL with own oracle (no counterexample was found, so this is a positive check plus a replication of research's
negative control).** `scripts/rtl_own.sh` uses research/tools/suite/rtl_bench.sh only as the simulator harness (bdc
emit + gen_bench + iverilog/vvp over cells/, flow v30 BDC env, +MEMDUMP=1); the verdict is mine: the BENCHMEM lines
(arrays read back after each call) against `scripts/oracle_tm.py` (`scripts/benchmem_cmp.py`). Results in
`rtl_results.txt`, per-call lines in `rtl/*_mine.txt`:
| run | latch | my verdict | harness |
|---|---|---|---|
| tm10 HEAD 0 ps / 500 ps / token latch slowed 400 el. / store oplinks slowed 400 el. | yes | PASS 7/7 each | PASS |
| tm10 fcb428e871^ 0 ps | no | PASS 7/7 | PASS |
| tm18 HEAD 0 / 500 / token slowed / oplinks slowed | yes | PASS 8/8 arrays (4 calls x 2) each | PASS 4/4 |
| tm18 fcb428e871^ 0 ps | no | PASS 8/8 | PASS |
| tm5 N=16 deps kept (research n16/tm5_n16_deps.mlir), 0 ps and with the latch define (absent: no-op) | no | PASS 4/4 | PASS |
| tm5 N=16 deps stripped (tm5_n16_nodeps.mlir), 0 ps | yes | PASS 4/4 | PASS |
| tm5 N=16 deps stripped, token latch slowed 400 el. | yes | **FAIL 0/4** (call 0 a[4] = ffffe29d, C gives 0000e4cb) | FAIL 0/4 |
So: the landed circuits compute the C's arrays even when the decoupled links are slowed, and the reorder M3 gives up is
real -- it corrupts the array exactly when the cross-iteration-RAW premise is false; the only thing keeping it off
such a kernel is the `_mc_marked` test (Dynamatic's deps list).

**Lean check: CONFIRMED.** formal/lean/Formal/Rewrite/MemOrderChain.lean at 200f9d9463 (no imports; grep finds no
sorry / admit / axiom / native_decide / implemented_by / extern / unsafe) compiled standalone with Lean 4.35.0 (the
installed toolchain, its Init copied to local disk because /home/afpga is NFS and `lean` stalled in D state loading it)
with `#print axioms` appended (`lean/appended_print_axioms.lean`): no error, no warning; loads_sequential_storeLast,
final_sequential_storeLast, storeLast_noSwapDep, loadsFirst_noSwapDep, loads/final_sequential_loadsFirst, only_reorder,
no_collision_storeLast depend on [propext, Quot.sound] only; the three negative controls on [propext, Classical.choice,
Quot.sound] (`lean/axioms_positive.txt`, `lean/axioms_full.txt`). I did not build the rest of formal (lake / mathlib):
not needed, the module has no imports.
