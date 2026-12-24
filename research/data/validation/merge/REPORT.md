# suitejoin REPORT (helper of the research agent; brief BRIEF.txt)

## STATE (2026-12-22T03:44:28Z): DONE
- keep/suitejoin.patch (md5 420299de49ff, 97 files): base e22a9ab2d5, applies unchanged at c3196c55af (git apply --cached
  --check on a scratch index; no newer commit touches a patched file). Worktree $WD/wt holds it staged (not committed).
- keep/INVENTORY.txt: every list / guard / table, what changes, in-flight requests. keep/MANIFEST.txt: file -> repo path.
- keep/README_validation_merge.md: the README section (already inside the patch).
- checks (keep/checks): emitcheck.out 24/24 SAME; listcheck.out; full_v30/ (assembler on today's data), CHECKS.txt.
- running: nothing. Next (research agent): after val_dyn_pr lands, run assemble_val.sh and record the table (README +
  journal); then git apply keep/suitejoin.patch, run research/tools/headline38/assemble_full_v30.sh, commit all as one.

## Results
- Assembler on e22a9ab2d5's data (FLOW v30 data, no new route): each group's own table38.py table == the committed one
  line for line (h37 vs table_v30s/best: 0.829 / 0.840; val vs table_vals/best: 1.741 / 1.817); full suite 1.005
  form-matched, 1.027 Dynamatic's faster form, over 50 kernels with a ratio (37 + 13; prime pending). Negative controls:
  a kernel missing from suite_full.txt stops it; a changed committed ratio gives DIFFERS and exit 1.
- bdc emission (auto.py + BDC_AUTO=1 emit.py, v30's BDC_ knobs, same compile dir) of the 24 moved fixtures, old path vs
  new: 24/24 byte-identical kernel.v. With different compile dirs all 24 differ in line 1 only (emit.py's header names
  auto.mlir's path): the comparison can fail.
- Lists: run_suite.sh's list 83 (62 + 21); suite_full.txt 59 names / 58 rows (37 + 21); suite_x4.sh's forms for the 21 =
  genfx_forms.txt's KEPT lines; local_part.sh's parsing finds 59/59 on a body built from suite_full.txt.
- In flight: ffm_ab2 (waiting) would FLOW-FAIL its 6 validation tasks on a merged HEAD without the patch's ffm_ab.sh
  change; with it, same fixtures (cmp), memo and vectors (block tested + negative control). racefind_v1 / ruleval_v3
  (waiting): headline routes only, unaffected. val_dyn_pr, dynedge38_u4bc / u8ru / u8v: own commits; bodies read no
  patched file.
