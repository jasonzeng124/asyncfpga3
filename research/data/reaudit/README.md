# reaudit: re-judge every shipped route under the checkout's rule code (helper reaudit, 2026-12-23)
The main session saved this from the helper's final message (the harness refused a REPORT.md). MANIFEST.txt has the
md5s. After the copy, scratch-pool paths in the start-test records were replaced by $SHARED. starttest_full.tgz stays
in $SHARED/helpers/reaudit/keep/.

## Body (research/tools/static/rj_task.sh, rejudge_static.sh, rejudge_rule.sh, rule_code.sh)
- Rebuild each shipped route from its spec (board_rebuild.sh; SDF and FASM md5 must equal the spec's), at the spec's
  own commit when HEAD no longer builds it.
- Remake xray.sdf with the checkout's xray_delay code.
- Judge with HEAD's own rule() / race_check() at --no-size, both bands.
- Stamp the rule code: rule_code.sh hashes the memo-key files, bdc/emit.py and cells/verify. Editing any covered file
  makes every verdict stale.
- An audit that crashes is RULE-FAILED, never CLEAN.

## Start-test (local, npnr_a18 8eb763d9512916cd, base 0647ce6577), 8 routes
- CLEAN: binary_search s1, mul_example s1 (re-run on the final code too), lfsrfind s1, while_loop_3 s1 p8, memsum s1
  and loop_path s1.
  - binary_search's and memsum's verdict files are byte-identical to icap's.
  - memsum s1 and loop_path s1 were rebuilt at fa0684a471, the commit that added their specs, to the spec's SDF / FASM
    (385 s, 357 s).
- **NOT-CLEAN: share_test_2 s3, one Q row at -77 ps.**
  - Row Q is the C-element return gate at SLOW_MAX, landed in 61d6c3a6bd (12-23 02:34Z), after these routes were
    sized. The 12-11 version of the gate passes the same files (+35 ps).
  - HEAD's gate over the 33 shipped routes that have a cache entry: 3 NEG, all at SLOW_MAX: share_test_2 s3 (memory),
    branchloop s2 p8 and fold64 s1 x4 (not memory).
  - Projected about 22 of 244. The 09:49Z prediction (0-6 non-memory NOT-CLEAN) is expected to fail; the addendum is
    stamped 09:57:58Z.
- A115 (Ch = best + delta) moves no start-test verdict: the smallest Ch margin is +1808 ps, and none of the failing
  rows is C, Ch or S.

## Negative controls (neg/)
- Longest delay line cut to 1 element: NOT-CLEAN on 3 / 3 (-2951 / -2373 / -10628 ps).
- RAM DO wires stretched x2.5: S rows below 0 on both routes with DO arcs.
- xray.sdf cut in half: RULE-FAILED, not CLEAN.

## Table (kernel_table.py, mk_kernel_table.sh, collect_rejudge.py)
- CLEAN only if every seed of the pick is re-judged CLEAN under the checkout's rule code.
- Otherwise NOT-CLEAN (a failed re-judge, or a memory kernel not re-judged) or PROVISIONAL. Nothing is CLEAN by default.
- test_kernel_table_rejudge.sh: 7 / 7 ok; 0647ce6577's kernel_table.py fails 6 of the 7.
- With no wave results yet, the 7 previously CLEAN kernels show PROVISIONAL.

## Waves (requests_NOT_FILED/)
| request | tasks | mem | time |
|---|---|---|---|
| rj_ship_a | 221 | 32G | 330 (3x kwin_ship's max, 6041 s) |
| rj_ship_x8 | 23 | 32G | 540 (3x kwin_ship_x8's max, 9768 s) |

File them after A115 lands, so the verdicts carry the final rule code.

## Does NOT show
- No farm run.
- Only 2 old-commit rebuilds, both at the same commit; no x8 route was tested locally.
- The spec-adding commit may not be the code that built the route. If repro's BUILD / PIN patch lands, rj_task.sh
  should use BUILD.
- digitsum s1 has no reference and no recorded fasm, so it counts NOT-CLEAN.
