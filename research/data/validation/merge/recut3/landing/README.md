# suitejoin3 LANDED (main session, 2026-12-23 18:13Z, on 21c894e919)

The steps are RE-CUT 3's in ../../README.md, run in order:
- ordercheck3.sh at 21c894e919 (scratch indexes) rc 0: cache_v11 == cache_val (168 rows); cache_if / cache_em / cache_pf start
  with cache_val; 110 validation fixtures have a byte-identical cloud copy; x8 copies exactly for crcu8 / fibcall / usqrt;
  37 v33 fixture fingerprint lines hold. "FAILS (as is)" refers to the old kit patch, as expected.
- `git apply suitejoin3.patch` (c6619221): rc 0, no conflict. Only whitespace warnings: blank lines at EOF in the fixtures.
- **assemble_full_v30.sh FAILED first** (rc 1, "headers differ between the 37's and the validation's TSVs").
  - Cause: assemble_val.sh writes kwin / kwtail / kwin_edge into ours_val.tsv since the kwin landing (a9a2960867, 12-22).
    assemble_v30.sh does not. joinrecut3's checks ran on a table assembled before that.
  - Today's re-assembly with prime (research/data/validation/README.md "RESULT, complete") carries the three columns.
    They are NA on all 60 rows.
  - **Fix (main):** assemble_full_v30.sh drops a validation column that the 37's header lacks, ONLY if every value in
    it is NA; anything else still fails the assert.
  - NEG (neg.log): with one kwin set to 123456 it refuses, rc 1, "column kwin is not all NA". The file was restored
    (cmp).
- assemble_full_v30.sh then rc 0, with **4 SAME** in research/data/headline38/full_v30/CHECKS.txt (h37 s / best against the
  committed v30 tables; val s / best against table/table_val{s,best}.txt).
  - **Full suite: 51 kernels, form-matched 1.001** (median 1.115, ours faster 21 / slower 30). At Dynamatic's faster form
    1.021.
  - The 37: 0.830 / 0.841. Validation: 1.643 / 1.709 over 14.
  - joinrecut3's 13:11Z figure was 1.006 / 1.027 over 50, before prime.
- emitcheck3.sh: 28 / 28 SAME (25 kit fixtures + 3 x8), rc 0.
- listcheck2.sh rc 0; listverify2.sh WANT_U8=1: 3 PASS, 0 FAIL (run_suite 83 with all 21 and all 59; local_part 59 / 59;
  the 21's forms).
- v33_check rc 0.
- No memo re-make (no RULE_PATHS or memo-key path is touched). Farm requests in flight keep their own commits.
- Not shown: any timing; any emission beyond today's bdc.
