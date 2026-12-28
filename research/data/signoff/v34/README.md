# v34 rule set: LANDED 2026-12-23 (one commit; see research/JOURNAL.md)

The sign-off moves from the band rule (0.20 / 0.31 nominal bands with a guard) to the prjxray corners (SLOW and FAST, MIN /
MAX spread). PROGRAM 126-137: "what ships is what is signed off". Helper land34 built and tested the stack; its material
is in land34/ (LANDING.md is the document, REPORT.md the summary). The re-judge outputs there have their ceret*.tsv
tables removed (2.6 MB; derivable from the route), and files over 200 KB are not copied except the two patches.

## What landed
- land34/landing.patch (md5 d84ec212ea6622e26560eb7454051c12, 37 files). It is 11 parts, in order:
  1. racemc_sd0
  2. a115_raw
  3. rulefast combined_at_a3cb
  4. ixrow_v2
  5. benchclk
  5b. benchclk_v2
  6. sosize v3 (sosize_B_v34_combined)
  7. derive_ro
  8. rejudge_corners_v2
  9. ixtwin
  10. station_row_report
- Three additions by the main session, on land34's open findings:
  - **F4:** rule_code.sh hashes the `RULE_CORNERS=` line with rule() and race_check(). rck_key (auto_size.sh) echoes
    RULE_CORNERS's value. Before, a change of RULE_CORNERS alone moved neither the rule code nor the memo key.
    - Test: with RULE_CORNERS flipped from "slow fast" to "slow", HEAD's rule_code.sh gives the same code twice
      (782ee5c78773 / 782ee5c78773), while the patched one gives two codes (800ac9215629 / 5eae85a7e3ac).
  - **F5:** research/tools/corner/rule_static.sh refuses (exit 2) when auto_size.sh has the v34 rule (a `RULE_CORNERS=`
    line). Evaluated alone, rule() would run no corner. rule_static_route.sh calls it, so it refuses too.
    research/tools/twophase/flowtrim4p.sh already fails loudly. Neither is used by any request.
  - **F6:** rule()'s stale AUTO_GUARD_E comment is replaced. rule() now prints a stderr warning when AUTO_GUARD_E is set,
    because the corner rule does not read it. fofall_ab.sh, sel_ab.sh, single_loop/* and twophase/build2.sh export it, so a
    knob A/B cannot straddle the landing unnoticed.
- **Rule code: 8775aff33888** (HEAD before the landing: 6ad3ba5224b9; land34's v3 without F4-F6: c52cb4fbabec).

## Checks at landing (main session, on 9a1333c2b2 + landing.patch + F4-F6)
- landing.patch applies at 9a1333c2b2. rule_code.sh before F4-F6 gives c52cb4fbabec, as land34 reported.
- land34's run_unit.sh (45 tests, including every NEG): exit codes identical to land34's v3 run, 45 / 45
  (land34/results/unit_final_main.txt). The tests left the tree unchanged.
- bash -n on auto_size.sh, rule_code.sh and rule_static.sh.
- land34's own evidence (LANDING.md):
  - every part's test fails at HEAD or by its NEG and passes on the stack;
  - test_halfread 11/11 with its NEG at 7/11;
  - test_bc2 TEST PASS;
  - part 10 changes no number;
  - part 9 fixes the twin's untwinned chain search (every Ix row fell back; digitdiv -118597 ps);
  - the 7-route re-judge reproduces the farm's verdicts at HEAD, and every HEAD -> 1-5 change is attributed.

## What it means for shipped routes
- All 7 sampled shipped routes are NOT-CLEAN under the corner rule. They were sized to the bands.
  - Gating rows: 83 are class (a) (a line the corner sizer would pad); 4 are class (b) (prime s1's n_index_29 / 31 Ix
    rows, formal Q-IX2); 0 are class (c), a tool failure.
  - 3 link-hold (H) rows on prime and 1 on xorshift carry PAD targets and are counted as (a).
- Every existing re-judge row carries rule code 6ad3ba5224b9. kernel_table.py counts CLEAN only under THIS rule code, so no
  shipped route is CLEAN until it is re-signed off. v34's refresh pays that: a re-route with the corner sizer; seed-1
  pick, seeds 2-5 reported on multi-form kernels (dynfair item 6).
- The re-judge wave drafts (land34/draft/: rj_v34_a 224 tasks, rj_v34_x8 25; about 105 core-h) are NOT filed. Their
  expected output is NOT-CLEAN almost everywhere (0 of 8 sampled). File them only if the per-route PAD targets or the (b)
  list are needed before the refresh. If filed, set their expected rule code to 8775aff33888 first: they were
  start-tested at c52cb4fbabec.

## Memo keys
- Every AUTO_CKPT memo key class moves with this landing (LANDING.md sec. 6). Precondition held: no local AUTO_CKPT flow
  on a worktree tracking HEAD, and no pending resume part.
- Farm requests in flight run at their own submission commits: fofall_a2 / a8 / a8l at 63b6bca298, selab_ab / ab8 at
  2f6cb8163e, kwin_ship_x8r at f2c1e29f89, dynbuf_f20cr at 9a1333c2b2.
- kwin_ship_x8r uses bench_gate.sh / kwin_sum.py (part 5). Do not mix kwin rows measured before and after the landing in
  one table.

## Not shown
- a116_q3_gather (needs a gather_s4 rebuild).
- test_rejudge_neg.sh (no route is CLEAN under the corner rule).
- The x8 re-judge body's start-test.
- No GLS and no board: everything is static.
