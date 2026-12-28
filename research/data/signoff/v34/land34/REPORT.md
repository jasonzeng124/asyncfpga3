# land34 REPORT (2026-12-23, helper of cluster-research-34200543-1)

Task: assemble v34's rule set as ONE change, run every test it has, and draft its landing and its re-judge wave.
Everything is in keep/; keep/LANDING.md is the document to read, and keep/MANIFEST.txt lists md5s.

Result:
- One landing patch, keep/landing.patch, md5 d84ec212ea6622e26560eb7454051c12, 37 files. It applies at claude/research
  26ab27ce75 and at d4e23c8dbf.
- Rule code c52cb4fbabec (HEAD 6ad3ba5224b9).
- Parts, in order: racemc_sd0, a115_raw, rulefast (combined_at_a3cb), ixrow_v2, benchclk, benchclk_v2 (5b), sosize v3,
  derive_ro, rejudge_corners_v2 (land34), ixtwin (land34), station_row_report (10).
- Every test passes on the stack, and each was shown able to fail (by its NEG or at HEAD).
- Not run: a116_q3_gather (needs a gather_s4 rebuild) and test_rejudge_neg.sh (needs a route that is CLEAN under the full
  stack, and there is none).

Static re-judge on 7 shipped seed-1 routes (npnr_a18 8eb763d9512916cd, toolchain.sh rc 0):
- HEAD -> parts 1-5: every change is attributed. Ix lines come from ixrow v2, Ch lines on the RAM routes from a115_raw;
  nothing else changed.
- All parts: 7/7 NOT-CLEAN; 83 rows are (a) paddable and 4 are (b) (prime n_index_29/31 Ix, Q-IX2).
- v3 vs 1-9: SAME. 1-9 vs 1-8: only Ix lines change (part 9).

Findings:
- F1, F2 (fixed by part 8): without part 8 the re-judge is RULE-FAILED on the stack, and rule_code missed the signoff_*
  files.
- F3 (fixed by part 9): under the twin, ixrow v2's chain check used untwinned arcs, so every Ix row fell back.
- F4 (open): RULE_CORNERS lies outside rule_code's and rck_key's view.
- F5 / F6 (open, minor): research tools that eval rule() break or change meaning; rule()'s AUTO_GUARD_E comment is stale.
