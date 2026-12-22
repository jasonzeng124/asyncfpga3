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
