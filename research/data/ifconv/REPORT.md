# ifconv helper REPORT (M7: if-conversion of safe diamonds in the frontend)

## STATE (times from date -u)
- 04:27 UTC: FINISHED for this job (tasks 1-4 done; task 5 not started). Nothing of mine is running.
  Scratch tree /tmp/bot/tmp/ifconv/fe (lost when the job ends) held the builds; everything needed is in $WD/keep
  (MANIFEST.txt). Worktree $WD/wt (detached at 965616baaa) is unused; `git apply --check keep/ifconv.patch` passes there
  (if a new job's clone breaks it: `rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune`).
- The step was extended at 04:17 to SHARED joins (J may have other predecessors: a nested if / else whose inner join
  simplifycfg folded into the outer one; J's phis then take one entry from B) and drops a select whose two sides carry
  the same value. Rescan with it (keep/scan_out.txt): cmpchain converts too; the other 6 rebuild byte for byte as with
  the first version (handshake cmp), so their checks stand; the FE_IFCONV_NEG ifneg build is also byte-identical. The
  scratch builds ran the final code (keep/fe_ifconv.py differs from the scratch copy only in its docstring).
- Next (successor): (a) task 5's route (recipe below); (b) the cost question: brhash's arms are unequal (a mul arm);
  only a route says whether every trip paying the long arm costs more than the control it removes; (c) the u4 / p8 forms
  of the 7 kernels were not regenerated.

## Findings
1. Why the diamond survives (LLVM 18.0.0git of dynamatic/build/llvm-project; step 4's pass list has no CSE / GVN; clang
   -O0 makes every C access its own load):
   - if_loop_1 and if_loop_2 have NO diamond: after step 4 each loop is one block with a select (clang.opt.ll); the
     shipped fixtures cloud/fixtures/frontend/if_loop_{1,2} have 3 basic blocks and 1 select. valslow's M7 attribution of
     their 1.16 / 1.04 to a diamond is WRONG.
   - if_loop_3: triangle kept because its arm is `sdiv %sum, %dist` and dist >= 0 includes 0 (a fault): correctly kept.
   - countnegative: kept for two independent reasons, each sufficient (opt variants):
     a) each arm reloads Array[o][i] (zext, zext, gep, load); a load through a pointer argument is not speculatable (no
        dereferenceable) and nothing reuses the header's load: a 2-phi reload diamond (scratch C) is not folded even at
        -two-entry-phi-node-folding-threshold=100;
     b) the join has 4 phis: with the reload removed (early-cse<memssa> or gvn after mem2reg) and threshold 100 it is
        still kept; scratch C with the load hoisted: 2 and 3 join phis fold, 4 do not at any threshold (simplifycfg's
        fixed phi limit in FoldTwoEntryPHINode; no cl::opt). So no opt flag does it.
2. The step: bdc/fe_ifconv.py = frontend.sh step 4f (after 4 / 4b, before 4d / 4e). No knob. Condition (docstring):
   B ends `br i1 %c, X, Y`, X != Y; diamond: X, Y each have only pred B, no phi, end `br label %J`, J's preds exactly
   {X, Y}; triangle: J is one successor, the arm's only pred is B, J's preds exactly {B, arm}. Every arm instruction is a
   pure integer op (add sub mul shl lshr ashr and or xor icmp select zext sext trunc getelementptr; no div / rem) or a
   non-volatile load of an address B itself loaded (same type, same pure address expression up to flags) with no
   store / call / fence after it in B (reload -> B's load). Anything else leaves the pattern. Form: arms into B, one
   select per J phi, J appended; to a fixpoint. opt verify must pass; nothing converted = IR passed through byte for byte.
   Not implemented: "provably dereferenceable" loads. FE_IFCONV_NEG=1 = negative control (stores accepted).
3. Scan, 125 kernels (cloud/fixtures/frontend's 111 + suite kernels.txt + validation's 21; steps 1-4f, x2):
   CONVERTED 7 (final script): cmpchain (suite kernels.txt: if / else-if ladder, 4 triangles on one shared join ->
   a chain of selects, straight line); countnegative (4 phis, 2 reloads; rolled select form: 4d's x2 is made again rolled because criterion C
   fails on the 4-store result controller; handshake control_merge 7->4, mux 19->12, cond_br 22->14, loads 3->1);
   xbingcd (2 phis; then one-block pure loop -> 4e predicates it x4); brhash (1 phi; LLVM refused it on COST: arms of 7 / 6
   dependent ops, one with a mul; then 4d unrolls x2); test_loop_free (straight line); nested_conditionals_1 / _2 (LSQ
   before and after: bdc emits neither).
   REFUSED 15: sdiv (if_loop_3, complexdiv); store (path_profiling, test_memory_3/7/12/13/14/15/16/17, threshold);
   call (wrap_if); load not loaded in B (kmp, test_memory_8). No candidate: 104, incl. all of the headline 38.
   Open: the condition bounds safety, not cost (brhash: every trip now pays the mul arm). Measure or ask the owner.
4. Correctness, zero-delay RTL, expected values from the C:
   - countnegative rtl_bench (BDC_AUTO=1, arrays): new PASS 10/10 (cycles 19840), base PASS 10/10 (25218); expected
     recomputed by oracle_mem.sh ORACLE_RUNS=2 = kernels/countnegative/vec.exp / vec.memexp byte for byte.
   - cmpchain simcheck --c-oracle 17 vectors PASS; brhash simcheck --c-oracle 10 vectors PASS; xbingcd (with x4 predication) --c-oracle 13 vectors PASS;
     test_loop_free simcheck REFS 8 vectors PASS.
   - Negative control ifneg (scratch kernel: if-arm `b[i] = x; cnt++`): normal REFUSED, PASS 6/6; FE_IFCONV_NEG=1
     converted, FAIL 1/6 (MEMORY wrong in batches 0,1,2,3,5; batch 4 stores everywhere, the designed agreeing call).
   - IR-level differential (the converted LLVM IR compiled with clang against the C, random inputs): countnegative
     0 mismatches / 5000 matrices; t1 (scratch: nested if / else, shared join, reloads, 4 accumulators) 0 / 20000, and
     its negative control (one select's operands swapped) 19998 / 20000 mismatches. Refusals checked on scratch C:
     a store in B between the load and the branch makes the arm's reload refused; a divide in an arm refused.
   - Unchanged kernels: if_loop_1, if_loop_3, kmp rebuilt with 4f = the committed fixtures byte for byte (and by
     construction: nothing converted = IR passed through unchanged).
   - No memory access is speculated by the step: arms with a store or an un-reloaded load are refused, and a reload is
     REMOVED (reuses B's load), so memory ordering only loses accesses; only pure integer ops run off the path.
   - Crude predictor only (rtl_bench total cycles, NOT speed; BDC_AUTO=1, unsized emitted delays), new vs base x2 fixture:
     | kernel | 0 ps/arc | 500 ps/arc (RTL_ROUTE_PS) |
     |---|---|---|
     | countnegative | 19840 vs 25218 (latmin/call 987 vs 1255-1257) | 94400 vs 121117 (0.78) |
     | brhash | - | 8912 vs 10095 (0.88) |
     | cmpchain | - | 544 vs 746 (0.73) |
     | xbingcd (+ 4e's x4) | - | 8028 vs 11249 (0.71) |
     All of these runs are also PASS (10/10, 10/10, 17/17, 13/13) against expected values recomputed from the C
     (oracle.sh / oracle_mem.sh), identical to the committed vec.exp.

## What is NOT shown
- No route / GLS / edge / event-graph estimate for any changed kernel; valslow's ESTIMATE (38 -> 15-20 ns) untested.
- x2 form only (u4 / p8 / u8 fixtures not regenerated). Formal not asked. brhash may be slower (not measured).

## Next: task 5 recipe
1. Private worktree at HEAD; `git apply -p1 keep/ifconv.patch`; commit locally only (as ffm_ab.sh's arm ffm); check the
   lane's head (lane2.sh) carries bdc/fe_ifconv.py.
2. Regenerate research/data/validation/fixtures/frontend/countnegative there (genfx.sh's recipe; u4 / p8 too if they
   differ), commit; run v30's per-kernel step for (countnegative, s1) as ffm_ab.sh's set v (TC=npnr_a18, toolchain.sh).
3. Compare with val_build_s1 task 12 (su_countnegative_1_0: PASS, rule CLEAN, bits EQUIVALENT, lat 170244 in
   specs/routes.tsv). Seed 1 is a pilot; >= 4 seeds for a claim.
