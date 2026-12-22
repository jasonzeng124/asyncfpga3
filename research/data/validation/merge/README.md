# The validation kernels joining the suite (owner 2026-12-22 02:05 UTC): the prepared merge, NOT applied

Prepared by the suitejoin helper (REPORT.md, INVENTORY.txt); committed here unapplied because the owner's order is:
first finish the held-out table and record it (prime's Dynamatic side, val_dyn_pr, is the last row), never re-score it
after the merge; then the 21 join the suite beside the 37.

To apply, after val_dyn_pr lands and research/data/validation/assemble_val.sh's table is recorded (README + journal):
`git apply research/data/validation/merge/suitejoin.patch`, run `research/tools/headline38/assemble_full_v30.sh`, and
commit everything as one commit. The patch (md5 in MANIFEST.txt; base e22a9ab2d5, checked to apply at c3196c55af) moves
fixtures into cloud/fixtures, appends the validation memo rows to cache_v11.tsv, lists the 21 (refusals included) in
kernels.txt and suite_full.txt, removes the "is a suite kernel" guards (vbuild.sh, vedge.sh, ffm_ab.sh), and adds the
full-suite assembler.

Checks (checks/): emission of the 24 moved fixtures old path vs new 24/24 byte-identical (can fail: other compile dirs
differ in line 1); list dry runs (run_suite 83, suite_full 59 names / 58 rows, local_part 59/59); the assembler on v30's
data reproduces each group's committed table line for line (37: 0.829 / 0.840; validation: 1.741 / 1.817) and gives the
full suite **1.005 form-matched, 1.027 against Dynamatic's faster form, over 50 kernels with a ratio (prime pending)**,
with two negative controls. No route, GLS or timing was run for the merge.

Not done: Dynamatic's side of the 21 runs only through the validation scripts (vdyn.sh), not research/tools/dyn38;
matvec and test_constant_array have fixtures but no memo row (their refusal rows read "no memo").

## RE-CUT (helper joinrecut, 2026-12-22; committed by research 19:06 UTC): suitejoin2.patch replaces suitejoin.patch
- **suitejoin2.patch** (98 files, md5 86981aa6) applies at HEAD.
  - suitejoin.patch failed on cache_v11.tsv (ifconv's 4 rows).
  - It also carried stale inputs: the pre-ifconv countnegative / xbingcd fixtures, and no frontend_p8/xbingcd.
  - Full account: RECUT.txt.
- **Checks** (checks2/), each with negative controls that fail:
  - emission: 25/25 byte-identical;
  - lists: 83 / 59 / 58 / 59-of-59;
  - assembler: reproduces each group's committed table. The 37 read 0.830 / 0.841, the validation set 1.741 / 1.817,
    and the full suite 1.006 / 1.027 over 50 kernels (prime pending).
  - listcheck.sh passes silently after the x8 landing; use listcheck2.sh.
- **Order with the x8 landing.** Both orders end at the same tree.
  - Join first: suitejoin2.patch, then u8_landing.patch, then
    research/data/v32/landing_u8/u8_brhash_ifconv_after_join.patch, then re-make cache_pf.tsv.
  - x8 first: u8_landing.patch, then u8_brhash_ifconv.patch less cache_pf.tsv, then re-make cache_pf.tsv, then
    suitejoin2_after_x8.patch.
- **With the join, also apply suitejoin2_abguards.patch.** Without it, held fofall_a1 / a2 / b1 / b2 (120 validation-set
  tasks) and divack3_ab (25) FLOW-FAIL "is a suite kernel" if filed after the join. With it, the dry-run records match
  today's head. Waiting requests (ruleval_v3 / v8, racefind_v1, gensuite_x2r, gendyn_a2 / v) are unaffected.
  Submitted ones (loopexit2_ab, pf_ab) run at their own commits.
- **u8val_after_both.patch (research's decision: APPLY, after both landings).** It gives fibcall, usqrt and crcu8 their
  x8 fixtures in cloud/fixtures/frontend_u8. Owner 02:05: once the 21 join, suite_x4.sh's per-kernel choices include
  them. Without it, the suite would never try x8 on them.
- **v32:** held_tools/assemble_full_v32.sh must move to research/tools/headline38/ before use: it resolves the repo
  root from its own path. After the join it reproduces the full-suite table on v30's self-test rows. v32_check,
  mk_v32.py and mk_v32_specs.sh are unchanged by the join.
- Not shown: no timing; emission only under today's bdc; dry runs stop at the flow step.
