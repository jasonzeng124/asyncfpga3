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
