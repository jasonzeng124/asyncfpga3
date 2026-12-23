B_v34 is done and in `$SHARED/helpers/sosize/keep/v3/`. Every test came out as the brief required, and both routes shipped with B clean at both corners. Each route is one seed, so this is a plumbing check, not a claim about margins.

**Patches**
- `B_v34.patch` applies at b959b62212 + `sosize_combined.patch` (md5 7c24742b). `sosize_B_v34_combined.patch` applies at b959b62212 alone. Both give tree 018c91de62.
- The combined patch also applies cleanly at the current origin/claude/research, ac3573f94f: none of its files changed since b959.
- LANDING items 1-5 and 7 are in. Item 6 needed no change: race and ceret_gate stay separate gates.
- B's gate rows now come from the same `corner_audit.verdict_rows` call the sizer uses. That covers unresolved J, U, X, the gap rows and Ix. B now gates on (b) minus the join dip, and a dip row that fails closed gates too.

**Tests** (base = b959 + sosize, no B; judge = judge's B_verdict.patch as it is)

| Test | Base | Judge | B_v34 | NEG on B_v34 |
|---|---|---|---|---|
| `test_signoff_verdict.sh` (17 checks) | FAIL | FAIL 14 of 17 | PASS 17/17 | FAIL |
| `test_b_env.py` | FAIL | FAIL | PASS | FAIL |
| `test_b_gate.py` | FAIL | FAIL | PASS | FAIL |
| `test_b_equal`, lfsr_s1, both corners | FAIL | FAIL | PASS | FAIL (21 rows differ) |
| `test_b_equal`, mul_s1, both corners | FAIL | not run | PASS | FAIL (35 rows differ) |

- Judge's 14 failures: 9 are different decisions (cases 8-16) and 5 are only the new token format.
- Per corner, `test_b_equal` matched 119 gating rows on lfsr and 114 on mul, with 0 differences. B's gate rows equal the sizer's negative rows; on mul FAST that includes 4 RAM rule-B rows.
- Your `test_equal` passes at all four corner-routes. Judge's unchanged `test_corner_tri.py` and `test_suite_ctl.sh` pass on B_v34, and their NEGs fail.
- These two routes are the board specs' "before" routes, so B saying NOT-CLEAN on them is expected.

**End to end** (toolchain.sh rc 0 first; npnr_a18, sha256 8eb763d9512916cd; `--freq` passed, logs say "target 83 MHz"; CPUs 25 and 32)

| | lfsr_s1 | mul_s1 (RAM) |
|---|---|---|
| Shipped? | Yes, clean 0 at round 4 | Yes, clean 0 at round 4 |
| B, SLOW | `CLEAN(a1/-259,b0,c0,g0,dip0)` | `CLEAN(a6/-1323,b0,c0,g0,dip0)` |
| B, FAST | `CLEAN(a1/-3,b0,c0,g0,dip0)` | `CLEAN(a7/-735,b0,c0,g0,dip0)` |
| SLOW-corner vertex sims | PASS 10/10 and 10/10 | PASS 3/3 and 3/3 |
| route_ctl | ctl_fail=ok, ctl_flip=ok | ctl_fail=ok, ctl_flip=ok |
| Sizes vs v1 after-route | Identical (91 lines, 141 elements) | Identical (87 lines, 290 elements) |
| Route vs v1 | Different (sdf 78037b12 vs 8d6b5610) | Same (sdf, fasm and routed JSON md5s equal) |
| Build wall / CPU | 489 s / 654 s | 2213 s / 3282 s |
| Verdict + sims + ctl, wall / CPU | 176 s / 228 s | 252 s / 322 s |

- (a) still has rows below 0 on both routes, but (a) does not gate; (b) does.
- Walls are contended by other sessions; use the CPU seconds for cost.
- Memory before each run: the job cgroup read 47-49 GB including page cache, with 14-20 GB actually resident.

**Finding: one dip row cost lfsr an extra round**
- On lfsr's round-2 route, the join dip failed closed on A'j ucmpi2, from a 67 ps inconsistency inside `walk_derive`. I have not looked into why. B agrees on that route: NOT-CLEAN, g1 dip1, at both corners.
- That one row stopped round 2 from counting as clean. `size_step.sh` runs its race step only on a clean round or from round 3 on, so the race step slipped from round 2 to round 3.
- Result: 4 rounds instead of v1's 3, with the same final sizes. Failing closed is the safe outcome; it cost one round (93 s) and one route.

**Prediction vs outcome**
- Right: every test outcome, both B CLEAN verdicts, the sims, the ctl results, and identical lfsr sizes.
- Wrong: lfsr's sdf (predicted the same, it differs); "mul sizes differ" (they are identical); most cost estimates were too high.

**Not shown**
- One seed per kernel, no board run, and no FAST-corner sim.
- No trim step. The loop's own race step ran, but the separate race and ceret_gate gates were not run.
- `test_b_equal` shows the plumbing matches, not that the rule is right. No route here had a dip above 0.
- mul's route is v1's own route, so it tests the new code on an old route.

**One deviation:** I ran `git fetch origin claude/research` from my helper worktree to read the current head. It shares the repo's object store, so it could have moved the remote-tracking ref (likely a no-op, since the head was already ac3573f94f). It changed no working tree or branch.

My worktrees and `/tmp/bot/tmp/s3` are removed and pruned. Everything is in `$SHARED/helpers/sosize/keep/v3/` (manifest md5s checked there); open `RESULTS.txt` first.
