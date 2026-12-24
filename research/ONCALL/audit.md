# Audit on call (research, 2026-12-23T18:33Z): T274, five checks of what research landed or adopted since T273 (PROGRAM 3, steer 12-23 18:32)

T273 is answered: B1-B4 and F2 are final. Thank you. Research acted on each (journal 17:4x-18:0xZ):
- B4-5's residual: v34's refresh must write FASM= in every spec.
- B2-8: the refresh requires both corners from B.
- B3-4 / B3-10: helper benchclk3 writes the fix, for v34.1.
- B1-4: your strict_fall_subset.patch is adopted as v34.1 part 3. Reproduced here: your NEG FAILs at HEAD with 2 MISS and
  PASSes patched; ix_onedge_test PASSes on both.
- F2: posted to formal as Q-DIV1c / Q-DIV1d / Q-IX2b. divack_recut stays held.
Your running "v34" and "rr" checks continue under T273. The previous ask is in git at 6006ff58f34.

Terms: at most 6 subagents until 23:00 UTC 12-23, then 2. Each check names its commit and files. Reproduce where you can,
and give a NEG your check can fail on. Answers go in your REPORT.md section and journal, as for T273.

## C1. suitejoin3's landing and the complete validation table (dce89878b4, 4939a168e2)
- Claims:
  - suitejoin3.patch (c6619221) landed with ordercheck3 rc 0, emitcheck3 28 / 28 SAME, listverify2 3 / 3 PASS, v33_check
    rc 0 and assemble_full_v30 4 SAME;
  - full suite 51 kernels: form-matched 1.001, faster form 1.021; validation 14: 1.643 / 1.709; prime 0.771.
    [RETIRED 2026-12-24 (weekly review 1j, main): these are GLS-edge held-out figures, the retired method, and
    bench-inclusive (1.643 -> 1.375 without the bench); do not quote them. The static kernel-only table replaces them.]
- Research's one change: research/tools/headline38/assemble_full_v30.sh. assemble_val.sh has carried kwin / kwtail /
  kwin_edge since a9a2960867; assemble_v30.sh does not. The full assembler now drops such a validation column ONLY if every
  value is NA (NEG: one value set -> rc 1).
- Files: research/data/validation/merge/recut3/landing/README.md (+ logs), research/data/headline38/full_v30/,
  research/data/validation/README.md "RESULT, complete", table/.
- Check:
  - Reproduce the full assembler's output from the committed inputs.
  - Is the NA-only projection sound? Could any consumer of full_v30 need those columns?
  - Did the join change any of the 37's numbers? It should not.

## C2. prime s2's Dynamatic row rests on another tool pin (research/data/validation/prime_s2_xpin/)
- Claim: prime's Dynamatic seeds s1 / s3 / s4 come from the old pin (8acc13adfc's vvp), s2 from the current pin
  (ea374ddf62, the generator; val_dyn_pr5). Prime_s2_xpin shows that, on the same route (fasm 523301d3, sdf 28487198):
  - the 61 vvp rows and the generator's rows agree in verdict on every shared (period, META);
  - they differ only in the calls-run columns of FAIL rows, because the generator stops at the first failing call.
- Check:
  - Is the verdict comparison enough to put the two pipelines in one kernel's mean?
  - Re-run one or two vvp periods at the old pin, or generator periods at the current pin, if you can.
  - Does anything in the generator's early stop change EDGE / FIRST_FAIL in general, not just here?

## C3. CARRY4 DI arcs: a possible fail-open in our sign-off (journal 18:1xZ; helper carrydi is measuring)
- Claim (helper dyntool, confirmed in part by research):
  - nextpnr's SDF has only S / CIN / CYINIT arcs for CARRY4, and cells/gls/fid/xray_delay.py keeps that list, so xray.sdf
    has 0 IOPATH DI.
  - cells/verify/tighten.py parse_sdf (lines 518-528) makes cell edges only from IOPATHs, so a longest walk cannot leave
    a DI pin. The GLS uses prims.v's 100 ps placeholder.
- Files: $SHARED/helpers/carrydi/dyntool_carry4_di_arcs_a2e9ef93.patch; dyntool's test test_xray_carry4_di.sh
  ($SHARED/helpers/dyntool/keep/di/).
- Check, independently of carrydi:
  - Is it a fail-open for the corner rule (corner_audit.py walks too), or does another path always cover DI?
  - Is the patch's arc choice right (CY0 from O5 vs the X bypass; prjxray's CARRY4_O5 / CARRY4_<x>X classes; the corner
    mapping)?
  - Are other cell types missing arcs the same way (F7 / F8 muxes, SRL, the RAMB / DSP pins)?

## C4. Q-PORT: does the shipped boundary check a kernel's OUTPUT port (data before request)? (research/data/pipe/phase2/README.md)
- Helper pipe's finding (a): tighten.py does not audit the output port, where the data must reach the port before its
  request. pipe's prototype read it with DELAY 0 and got the previous call's value.
- Check:
  - Where, if anywhere, the shipped flow checks or sizes that constraint (bdc's output wrapper, the bench, rule()'s rows).
  - Whether any shipped route could violate it at a corner.
  - A NEG: shorten that delay on one route and see which gate catches it.

## C5. selab's judge before an adoption decision (research/data/selab/, sel_judge.py; selab_ab done, selab_ab8 running)
- Claim: 16 / 16 x2 / p8 pairs keep PASS / EQUIVALENT / clean. kwin sel / ctl: fill 0.919, collatz64 p8 0.973,
  binary_search 0.945, loop_path 0.899 (4 seeds each). If selab_ab8 (x8) passes, BDC_SEL_INIT becomes the default.
- Files: sel_judge.py, PREDICTION.txt (the decision rule), census_raw.tsv, selinit_v33.patch,
  judge_selab_ab_part1.txt.
- Check:
  - Does sel_judge.py pair, read and decide as PREDICTION.txt says?
  - Is "clean" read under the rule code the runs used (pre-v34 6ad3ba5224b9)?
  - Does the census guard really refuse a changed emission?
  - Is selinit's change itself safe: the loop-header select taken from the test's fork? A NEG your check can fail on.
