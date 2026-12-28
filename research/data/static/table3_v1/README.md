# table3 patch v1: LANDED 12-23 18:55Z (main session); helper table3 continues (v2: dedupe rule for assemble, audit C1-11 / C1-14)

table3.patch (md5 bbfe67e6e1f8b53c107d2fb2116cc994) applied at d74c5485da. 8 files: kernel_table.py, mk_kernel_table.sh,
collect_dyn_routes.py, new research/tools/dynbuf/supersede.py, tests, research/data/dynbuf/README_all.md pass 2.
No rule-code path, memo key or dynsta patch-set file: rule_code stays 38b998c0e8d1, code_dirty=0 after applying.

## What it changes (helper table3's words, shortened)
- kernel_table.py: a seed with no verdict under the landed rule code makes the kernel NOT-CLEAN, memory or not (not
  judged, or judged under an older code; the older verdict is quoted). This closes the PROVISIONAL leak: at HEAD a
  rule-code move turned 13+ NOT-CLEAN kernels into PROVISIONAL, and so into the geomean.
- Headline = ours SLOW_MAX / Dynamatic slow sign-off; Dynamatic's form picked on its sign-off; SLOW_MAX at an ideal
  clock kept as the conservative column. Fewer than 4 seeds: flagged, out of the geomean; each value with [min..max].
- A4-5: hold flag "needs repair" with the capture-pin classes; --dyn-repaired column "not measured" until a repair exists.
- --v34 mode reads collect_v34.py's routes (seed-1 pick, seeds 2-5 reported); refuses --ours (exit 2), so pre- and
  post-landing kwin rows never mix.
- collect_dyn_routes.py: hold_pins column. mk_kernel_table.sh: once filed v34_build.sh requests have results, only those.
- supersede.py: one task dir per (routes file, row) from the LAST results dir given; refuses a result naming another
  route than its routes row. collect_cols.py (applied at task time by the dynsta set) is untouched.

## Checks (main session, d74c5485da)
- tests/main_v34_HEAD_d74c5485da.out: test_kernel_table_v34.sh at HEAD: rc 1, 14 FAIL / 1 ok.
- tests/main_v34_patched.out: patched rc 0, 0 FAIL (15 / 15).
- tests/main_rejudge_patched.out: test_kernel_table_rejudge.sh patched rc 0 (3 expectations moved by design: plainB,
  plainE, memG now NOT-CLEAN).
- tests/main_supersede_patched.out: test_supersede.sh patched rc 0, both NEGs refuse (rc 1). At HEAD the tool is absent.
- Readers: only finished requests' bodies call these tools (dynsta_cmp, kwin_ship_*, rj_ship_*); farm requests run at
  their own submission commit.

## Helper's dry run (dryrun/, same inputs, 82 rows, at 38b998c0e8d1)
- HEAD tool: CLEAN 0, PROVISIONAL 20, NOT-CLEAN 21; its "headline geomean" 0.830 over 20 kernels, none signed off.
- Patched: CLEAN 0, PROVISIONAL 0, NOT-CLEAN 41, WAITING 2, NO-REQUEST 8, NO-ROUTE 24, REFUSED 7; headline: none.
- At the old code 6ad3: no figure moves; lfsrfind PROVISIONAL -> NOT-CLEAN; collatz64, iterative_division and
  while_loop_3 leave the geomean (n < 4).
- supersede.py on the real 1745 dynbuf rows: every result matches its routes row; with no rerun results yet, its cols
  output equals the direct one.

## Not shown
- No table is published from this: no route is CLEAN under 38b998c0e8d1 until the v34.x refresh.
- audit T274 C1-11 (assemble_full_v30 lets a duplicate (kernel, seed) row win silently) and C1-14 (label: corner,
  CLEAN fraction, model error) are sent to table3 for v2.
