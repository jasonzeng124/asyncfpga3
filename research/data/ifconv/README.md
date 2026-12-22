# ifconv: if-converting a loop body's if/else diamond in the frontend (valslow M7; helper ifconv, 2026-12-22): prepared,
NOT applied

ifconv.patch (adds bdc/fe_ifconv.py and bdc/frontend.sh step 4f, before 4d / 4e; no knob; FE_IFCONV_NEG=1 is the
negative control) applies at HEAD. REPORT.md is the helper's report; MANIFEST.txt maps the files.

## Why the diamond survives today (measured with opt variants on Dynamatic's LLVM 18)
- **if_loop_1 / if_loop_2 have no diamond**: LLVM already folds them into a select (fixtures: 3 blocks, 1 select).
  valslow's M7 attribution of their 1.16 / 1.04 to this shape is wrong.
- if_loop_3 keeps its branch because an arm divides by `dist`, which can be 0: rightly kept.
- countnegative keeps it for two reasons, either sufficient: each arm reloads Array[o][i] (the frontend's pass list has
  no CSE and no dereferenceability, so LLVM can neither reuse nor speculate the load); and its join has 4 phis while
  SimplifyCFG folds at most 3 at any -two-entry-phi-node-folding-threshold, so no opt flag fixes it.

## The condition (fe_ifconv.py's docstring is exact)
A two-armed diamond or a triangle becomes selects only if every arm instruction is a pure integer op or a reload of an
address the branching block already loaded with no store, call or fence after that load. Refused: stores, calls,
dividers, any other load. No memory access is speculated: reloads are removed, never added. Joins shared with an
enclosing if/else are handled.

## Scan (125 kernels: 111 fixtures + the suite list + the validation's 21; x2 form; scan_out.txt)
7 change: countnegative (4 selects, loads per element 3 -> 1), xbingcd (its loop then predicated x4 by step 4e),
cmpchain, brhash, test_loop_free, nested_conditionals_1 / _2 (LSQ before and after: bdc emits neither). 15 refused
(a divide: if_loop_3, complexdiv; a store: 11; a call: wrap_if; a load the branching block never made: kmp,
test_memory_8). **None of the headline 37 changes**; if_loop_1, if_loop_3, kmp rebuilt with step 4f are byte-identical
to the committed fixtures (identity.txt).

## Correctness (zero-delay RTL; expected values recomputed from the C, = the committed vec.exp)
countnegative 10/10, brhash 10/10, cmpchain 17/17, xbingcd 13/13, test_loop_free 8/8 PASS. IR-level differential
(converted IR compiled vs the C on random inputs): countnegative 0 / 5000 mismatches; a nested shared-join test 0 / 20000,
its control (one select's operands swapped) 19998 / 20000. Negative control kernel ifneg (a store in the if-arm,
negctl/): refused and PASS 6/6; under FE_IFCONV_NEG=1 FAIL 1/6 (memory wrong in 5 batches).
RTL bench cycles at 500 ps per arc, new / base (a crude predictor, not speed): countnegative 0.78, brhash 0.88, cmpchain
0.73, xbingcd 0.71 (x4 predication included).

## Not shown / next
No route, GLS or edge for any changed kernel (valslow's ESTIMATE, countnegative 38 -> 15-20 ns per element, untested);
x2 form only (u4 / p8 not regenerated); formal not asked. The condition bounds safety, not cost: brhash's arms are
unequal (one multiplies), so every trip now waits for the longer arm -- only a route shows whether that loses.
Next: an A/B on the emitted changed kernels (countnegative, xbingcd, cmpchain, brhash, test_loop_free), x2, seeds 1-4,
with a PREDICTION, in the ffm_ab2 style (patch committed in a private worktree, fixtures regenerated there).

## The A/B (helper ifab, 2026-12-22 ~05:00 UTC; PREPARED, not filed): if_ab.sh, tasks.txt, gen_fx.sh

**PREDICTION and design written before any arm result** (the local pilot below started after this section was written).

- **Kernels:** the five bdc emits whose fixture step 4f changes (scan_out.txt): countnegative, xbingcd (validation; set v),
  brhash, cmpchain, test_loop_free (suite kernels outside the 37; set s). Not a sample: all of them (owner 02:00: time only
  what a change changes). None of the headline 37 changes, so the 37 need no timing.
- **Arm (if):** flow v30's per-kernel step (suite_x4.sh: x2, then each other form, the faster PASSING one ships) on the
  fixtures HEAD's frontend + ifconv.patch makes, seeds 1-4: 20 tasks. The patch and the arm's fixtures are committed in a
  private worktree of the task (ffm_ab.sh's pattern), so the lanes build them; built_from.txt shows the lane's head, the
  fixture each form compiled, and the selects in bdc's input and in the netlists.
- **The farm has no Dynamatic** (cloud/setup-toolchain.sh), so no task can run the frontend. gen_fx.sh made every form
  here (gen_fx.txt): each kernel's x2 is fixtures_x2/K byte for byte; the other forms are kept where they differ from x2
  (as cloud/fixtures/frontend_u4 / _p8): **brhash u4** (fixtures_u4/brhash) and **xbingcd p8** (fixtures_p8/xbingcd, new: the
  if-converted loop is one block, so step 4e predicates it, x4 by default and x8 as the p8 form); countnegative, cmpchain,
  test_loop_free have no other form. HEAD's frontend WITHOUT the patch remakes every control fixture of the five (x2, and
  brhash's u4; no other forms, as the control has none) byte for byte, so arm and control differ by step 4f alone.
- **Form changes to know when reading:** countnegative's control x2 has its inner loop unrolled x2 (58 -> 82 instructions);
  the arm's is ROLLED (4d's criterion C refuses the unrolled select form: unroll.txt), so its trip is one element.
  xbingcd's control is the rolled loop (no form); the arm ships K = 4 predication or K = 8.
- **Memo:** arm tasks read cache_if.tsv = cache_val.tsv (itself cache_v11.tsv + the validation rows) + one row
  "none ... ifconv" per arm fixture (7): no proved rewrite, the fixture as it is, as the unroll4 / pred8 / unroll8 rows.
  The control's rows for these five kernels (x2 and brhash u4) are all none, so no rewrite differs between the arms.
- **Control (amended 08:23 UTC, see below):** every arm task's ctl task, the same (kernel, seed) at the same checkout,
  without the patch: tasks 21-40 = tasks 1-20 + 20. 40 tasks in all. v30's val_build records of countnegative / xbingcd
  (research/data/validation/specs/routes.tsv: countnegative 170244 / 167748 / 161328 / 166038, xbingcd 12756 / 13032 /
  12462 / 12828 ns) are only a reproduction reference for their ctl tasks while the head has no ffm.
- **Amended 2026-12-22 08:23 UTC (the local pilot still running; its intermediate lines seen, see the disclosure under the PREDICTION):** the first design
  (34 tasks) used v30's val_build records as the control of countnegative / xbingcd and ctl tasks only for the three
  kernels without a v30 record. The research session warned that ffm (research/data/ffmem: link / mux fast fall on memory
  kernels too) will likely land before this is filed, and an arm at that head would include it. Emission check
  (emission.txt, em.sh: bdc of v30 ba914fe9e3, of HEAD 6e2970cb5e with M3, and of HEAD + ffm.patch, on all 13 fixtures
  the A/B builds): HEAD = v30 on all 13; **ffm changes countnegative only** (control and arm fixture), the other four are
  scalar kernels and byte-identical. So every arm task now has its same-checkout ctl task, and if_ab.sh no longer requires
  v30's fast-fall line: it names the checkout's (v30 or ffm) in task.txt. ifconv changes none of if_loop_1 / 2 / 3
  (if_loop_1 / 2 have no diamond, if_loop_3 is refused for its divide; identity.txt), so none of them is in this A/B.

### PREDICTION (ratio = arm / control lat_call_sum_ns of the shipped route, per kernel the geomean over 4 seeds)

Priors: the RTL bench at 500 ps per arc (a crude predictor, not speed: countnegative 0.78, brhash 0.88, cmpchain 0.73,
xbingcd 0.71 with 4e's x4); valslow's ESTIMATE for countnegative, 38.7 -> ~15-20 ns per element (0.39-0.52; it assumes
trips overlap once the index ring leaves load -> test -> branch -> join, bounded by the load port, ~14 ns with its return).

| kernel | central (range) | why |
|---|---|---|
| countnegative | 0.65 (0.45-0.85) | the join's control_merge + mux and the if/else steer leave the element's cycle (valslow: ~21 of 38 ns are such parts); the 4 accumulators now ring through add -> select, which waits for the element's load -> compare; the load (10.8 ns) stays on every element, and the arm's trip is one element where the control's is two (rolled), so less than valslow's bound |
| xbingcd | 0.75 (0.55-0.95) | the diamond goes, and the now one-block loop is predicated (K = 4, or 8 if p8 ships); RTL 0.71 |
| brhash | 0.88 (0.72-1.05) | each trip loses a steer + join but pays the LONGER arm (the mul-by-17 arm, h + (h << 4)) where the control pays the taken one (h & 1: about half the trips); RTL 0.88. **Named risk: unequal arms** -- above 1.03 would mean the select's wait for the long arm costs more than the control it removes; the condition bounds safety, not cost |
| cmpchain | 0.75 (0.55-0.95) | straight line: the if / else-if ladder's 4 remaining triangles (LLVM had made 2 selects) become selects, so the tests run in parallel and a chain of selects replaces the steered path; RTL 0.73 |
| test_loop_free | 0.92 (0.75-1.05) | straight line: its one remaining diamond (a > 0 ? b + c + d : the select LLVM already made) becomes a select, so the function has no branch; the call is short, little to remove |

**Against an ffm control (restated 08:23 UTC):** only countnegative's emission changes under ffm (both arms), and ffm_ab2
measured countnegative at 1.013 of v30 under ffm, so the control barely moves: the prediction stays **countnegative 0.65
(0.45-0.85)**; the other four are byte-identical under ffm, so theirs stand as above. Disclosed: this restatement was
written after the local pilot's intermediate lines were seen (task 1: shipped route period 31657 ps against the v30
control spec's P=40512; four draws PASS 10/10 at 20760-22940 bench cycles); it changes no number of the 04:59 UTC table.

Correctness, every task: status PASS, bits EQUIVALENT, rule clean wherever the control is.

**Decision rule (fixed now):** adopt step 4f (ifconv.patch, no knob) as the next flow version's frontend if (1) no
(kernel, seed) loses PASS, EQUIVALENT or a clean rule against its control, and (2) no kernel's 4-seed geomean ratio is above
1.03. A gain is not required (owner 02:00: it removes a cost the circuit should not pay -- steering every value through
the arms and merging it back -- with nothing speculated that could fault). If only brhash is above 1.03, the step is
adopted with a cost bound on unequal arms (brhash's shape refused) only after that bound is checked on brhash; it is not
adopted as is. On adoption the fixtures are regenerated with the step (the five kernels' x2, brhash u4, the new xbingcd p8)
and their memo rows added; the validation table is not re-scored (owner 02:05).

**Local pilot (task 1: countnegative s1, arm if), run as the farm would:** a fresh worktree at ba914fe9e3 with the
deliverables committed locally (no build/frontend; TASK / OUT / RUNS / SHARED set, JOBS=2, TMPDIR on /tmp), through the
first body (its arm path is the amended body's), 04:59:40 -> 08:29:02 UTC = **3 h 29 min** wall on the shared node
(val_build_s1/12, the control, took 2 h 18 min on the farm); nextpnr 8eb763d9512916cd (task.txt). Result: **PASS, draws
4/4 (10/10 each), rule clean (it 0), bits EQUIVALENT**, ffmux-clean, rw=none(memo@ifconv), form x2, sdf ed18d4ce, P 31657 ps
(v30 control 40512), LUTs 2705 (3542), **lat_call_sum_ns 129360 against v30's val_build_s1/12 170244 (sdf c8d6cb40): 0.760**
on one seed -- a pilot, not the result (PREDICTION 0.65, range 0.45-0.85). built_from.txt: the lane's head is the local
ifconv commit (7d5c34318e) with bdc/fe_ifconv.py, its fixture is the arm's (92623676), the compile read 4 selects, and all 6
routes' netlists carry the 4 selects in a fused region (the control fixture has none). Text files: pilot/ (helper keep).
Dry runs of the amended body with a stubbed step (tasks 1 / 9 / 21 / 29 at HEAD 6e2970cb5e, M3 in, and 1 / 21 with ffm.patch
committed on top): every arm reads its fixtures, forms and memo rows at the local ifconv head, every ctl the control's, and
task.txt names the fast fall (v30 / ffm).

## Formal A106 (2026-12-22, origin/claude/formal 200f9d9463): sound
Lean Formal/Rewrite/IfConv.lean (region theorem for diamond / both triangles with poison or garbage on the side not
taken; the reload key lemma; trace lemmas; 4 negative controls). Differential: 4000 random kernels x 1000 inputs, 0
mismatches, 5 / 5 mutants caught. bdc RTL: 70 / 70 converted kernels PASS. To take at landing: try_convert should
test `mm is None` before `mm.group(4)` (refuse instead of crash), checked to change no fixture's output; keep
formal/tools-A/ifconv/run.sh as the regression test. Adoption now waits on if_ab only.

## RESULT (if_ab done, 2026-12-22 13:49 UTC; ab_result_if_ab.txt = ab_judge.py's output; same-checkout ctl ratios below): ADOPTED
- 40 / 40 PASS / EQUIVALENT / clean rule; every ctl task of a kernel with a v30 record REPRODUCES it (sdf).
- Per kernel, arm / same-checkout ctl lat_call_sum_ns, geomean over s1-s4 (range):
  - countnegative 0.806 (0.760-0.843). PREDICTION 0.65 (0.45-0.85): inside the range, above the centre.
  - xbingcd 0.472 (0.449-0.496), x2 shipped on every seed. PREDICTION 0.75 (0.55-0.95): better than the range.
  - brhash 0.443 (0.430-0.467), x4. PREDICTION 0.88 (0.72-1.05): far better; the named "unequal arms" risk did not happen.
  - cmpchain 0.680 on every seed (1020 / 1500 ns). PREDICTION 0.75 (0.55-0.95).
  - test_loop_free 0.833 on every seed (600 / 720 ns). PREDICTION 0.92 (0.75-1.05).
- Decision rule (fixed before any arm result): (1) nothing lost; (2) no kernel above 1.03. Both hold, so step 4f is
  adopted, with formal A106's `mm is None` fix. The landing (fixtures regenerated, memo rows, regression test) is
  prepared by helper iflanding as one checked patch. The validation table is not re-scored (owner 02:05).
- NOT shown: the edge (these are ship-route figures); none of the headline 37 changes, so the headline does not move.
## LANDED (2026-12-22, helper iflanding; ifconv_landing.patch on ac009be209 -> tree d82dc15f)
- bdc/fe_ifconv.py + bdc/frontend.sh step 4f, ON, no knob (FE_IFCONV_NEG=1 stays the negative control), with formal
  A106's fix: try_convert refuses a join phi its regex cannot parse (`mm is None` tested before `mm.group(4)`).
  research/data/ifconv/fe_ifconv.py and ifconv.patch stay as the A/B measured them.
- Regression test: research/data/ifconv/regress/ (formal/tools-A/ifconv at 200f9d9463, verbatim; how to run: its README).
  On the landed fe_ifconv.py: `run.sh 1 4000 1000` MISMATCH 0 ERR 0, 2913 kernels converted, every per-seed line identical
  to formal's run of the unfixed file (4000 / 4000); its swap mutant, seeds 1-60 x 300 inputs: MISMATCH 49 / 60.
- Fixtures regenerated with the landed frontend (Dynamatic /home/afpga/dynamatic, this node), where the flow reads them:
  cloud/fixtures/frontend/{brhash,cmpchain,test_loop_free}/comp (all 6 files each) and frontend_u4/brhash;
  research/data/validation/fixtures/frontend/{countnegative,xbingcd} (whole comp/ + ifconv.txt + frontend.log, as
  genfx.sh lays them out) and the NEW frontend_p8/xbingcd (handshake + log, as the other form dirs); genfx_x2.txt /
  genfx_forms.txt lines of the two. Also cloud/fixtures/frontend/nested_conditionals_1 / _2: 4f converts them too (LSQ;
  bdc refuses both before and after with the same EmitError), so their fixtures are the landed frontend's as well.
  The 7 handshakes the flow builds are byte-identical to the if_ab arm's (research/data/ifconv/fixtures_*), and to the
  md5s every farm arm task 1-20 recorded (task.txt / built_from.txt).
- Memo rows "none - - ifconv": 4 appended to cache_v11.tsv (brhash x2 / u4, cmpchain, test_loop_free), the same 4 placed
  in cache_val.tsv right after cache_v11's rows plus 3 appended (countnegative, xbingcd x2 / p8); cache_em.tsv and
  cache_if.tsv re-based, so every "starts with" invariant holds (em_ab.sh checks one).
- Check, all 125 kernels x {x2,u4,p8} (+u8 for the validation 17), landed frontend vs HEAD's without the landing: only
  the 7 kernels differ (every form), plus the new step line ifconv.txt; landed fixtures = landed frontend wherever HEAD's
  fixtures = HEAD's frontend. Pre-existing, untouched: cloud sum3 / test_memory_12 x2 differ from HEAD's frontend; 15
  u4 forms differ from x2 with no frontend_u4 dir; clang.opt.ll line 1 names a random temp dir.
- NOT shown / not done: no route, GLS or edge of the landed fixtures (if_ab's routes are the arm's, same fixtures); the
  validation table is not re-scored; Dynamatic's side of these 7 was staged from the pre-4f input and is not re-staged
  (re-staging would give Dynamatic the if-conversion too); suitejoin.patch must be re-cut (it no longer applies and
  carries pre-4f countnegative / xbingcd fixtures); v30 specs of the 5 kernels no longer rebuild at HEAD (REBUILD-FAILED).
