Both A117 fixes are done and delivered to `$SHARED/helpers/sosize/keep/v2/` (MANIFEST md5s check out). The patch is `sosize_v2.patch` on top of `sosize.patch`, with `sosize_combined.patch` as a single-patch alternative. Both apply cleanly on f3a4c34af4 and on 5aa3ff670c. Toolchain was npnr_a18 8eb763d9512916cd (toolchain.sh rc 0), on CPUs 25 and 32 only; no route was built. Every number below comes from the delivered code.

1. **Pair minimum (Q-SOS1a):** done as specified, including formal's prune (CAP 500), the flag and the shared `b_value` path. Rows whose (b) changed versus head, SLOW/FAST:
   - lfsr_s1 0/0, mul_s1 0/0, collatz_s1 0/0: formal's prediction of 0 holds.
   - gather_s4 1/0: the rule B row `umem_controller2_uport.umem0.uram` at SLOW moved from +1200 to +1136. Another pair binds (FCLKCLK0 to DIADI15). The row is far from 0, so no gating count changed.
   - No row was flagged on any route at either corner.
2. **Tests (head FAIL, fixed PASS, NEG FAIL for each):**
   - The overstates case reads +200 at head and -50 fixed.
   - In the ships case, head stops at L=100 with a true slack of -290; the fix stops at L=390 with a slack of 0.
   - test_equal passes at both corners on lfsr_s1 (119 rows) and mul_s1 (114 rows), with 0 rows differing; the NEG fails with 19 and 31 rows differing.
   - Phase 1's test_fork_eq also passes on mul FAST and on gather SLOW, the case where the other pair binds; its NEG fails.
3. **CPU:** one FAST sizer base run costs +2% on lfsr and +13% on mul. I predicted +5..40% for lfsr, so that part of the prediction was wrong; the rest matched.
4. **Join dip (Q-SOS1b): implemented.**
   - Each sizer base run now writes the inputs signoff_joindip needs.
   - A new `signoff_size.py --dip-gate` marks a round short for every A'j row that fails B's (b) - dip, or fails closed. If joindip doesn't run, it adds an unfixable row.
   - `size_step.sh` applies the gate and carries the dip into the next round, so the sizer pads for it. The pad target is one round behind; the gate always uses the current round.
   - `auto_size.sh rule()` only gates: a route with a nonzero dip ends NOT CLEAN there instead of being padded. signoff_joindip.py is added to ck_tools.
5. **No nonzero dip on any of the four routes** (lfsr 6 A'j rows, mul 3, collatz 3, gather 4, all 0). On lfsr and mul, the joindip computed from the sizer's own runs matches the verdict's exactly.
6. **Bugs caught on the real routes:** the dip gate failed on a relative path and would have counted some short rows twice. Both are fixed; a new test case covers the double count and fails on the earlier code.
7. **Not shown:** no route was re-sized or rebuilt with v2. The nonzero-dip path is covered only by the constructed test, and the dip carry was never run inside nextpnr. One seed per route.
8. **Landing:** land it together with `sosize.patch`, between AUTO_CKPT flows, because it changes rck_key. A cached twin run from older code gives check() rows no credit (pessimistic).

Worktrees and `/tmp/bot/tmp/ss` are removed, including the leftover ss2 lane worktree.
