# ixrow v2 (helper ixrow, 2026-12-23): saved by the main session from the helper's final message

I've built and checked ixrow v2. It turns every HEAD Ix failure in the shipped corpus into a pass except one shape: prime's `n_index_31` / `n_index_29` rows. Those stay negative, so prime s1-4 remain NOT-CLEAN 4/4. Please save this message as `$SHARED/helpers/ixrow/REPORT.md` (v2 section, keep v1's text); I'm blocked from writing it.

**Patch:** `keep/v2/ixrow_v2.patch` (md5 c9c2969f0ffc95e348ce13ae939a94eb). It touches `corner_audit.py` and adds `research/data/signoff/tests/ix_onedge_test.py`.
- `git apply --check` passes on 5d295773a7, 3570d28031 and the current head 990f17e0a7.
- At 990f17e0a7 it applies in your R1 order: 1, 2, 3, rulefast `combined_at_R1.patch` (b7e561b9), v2, then `benchclk.patch`. The unit test passes on that full stack.
- Both of A116's changes are in: `.udone` is no longer skipped, and each leg's chain must wait at every step, else that leg falls back to the old walk (fail closed) and the row text says so.
- I read "never through done" as p_req's done pin. The INIT test rejects it; a chain through a udone output is allowed.

**Checks on R1 stack 1-3 + rulefast:**
- **Unit test:** passes with v2 and fails without it (every case except ACK). On v1, the new udone case (a) and the s / c_next cases (b) fail.
- **8 mutants** of the check: all fail.
- **R1's constructed tests** give the same 30 exit codes as R1's own run.
- **Real-route negative control** (sqrtsub, ack leg treated as a forward rise): still rejected at n13's c_next.
- **Exactness, 7 shipped routes × 2 bands:**
  - The stack's verdict files are byte-identical to HEAD's, and the stack + v2 to HEAD + v2.
  - Reports differ only in rule Ch lines, which come from a115_raw.
  - v2 changes no non-Ix row.

**Corpus, worst Ix row per route, HEAD → v2 (ps, 0.20 / 0.31).** HEAD reproduced the farm's numbers exactly on every route. In the re-judge rows, both arms read the same route (corner SDF and routed json md5 equal).

| route (nextpnr) | row | HEAD | v2 |
|---|---|---|---|
| rj 136 digitdiv s1 (a18 8eb763d9512916cd) | n24 ×3 | -64416 / -73043 | +26738 / +18272, CLEAN |
| rj 97 if_loop_3 s1 (a18) | n_trueResult_26 | -89223 / -101411 | +18393 / +6297, CLEAN (rise leg fell back) |
| | n_falseResult_27, n30 | -79824 / -90968, -63389 / -72210 | +23452 / +11872, +47282 / +38232 |
| rj 179 sqrtsub s2 p8 (a18) | n139_folink | -16751 / -19098 | +5898 / +3618, CLEAN |
| rj 155 ipow s4 p8 (a18) | n159_folink | -2377 / -2997 | +35585 / +35037, CLEAN |
| rj 210-213 prime s1-4 (a18) | n46 | -52.8..-65.8 ns | +33.8..+49.7 ns |
| | n_index_31 | -79.6..-101.4 ns | **unchanged, NOT-CLEAN** |
| | n_index_29 | -622..-1146 | **unchanged** |
| v33b prime s1 (a21 e5015ac1c00ecc25) | n38 | -59404 / -67912 | +41054 / +32706, CLEAN |
| fofall_a2 170 prime s1 (a21) | n46 | -59553 / -68064 | +44044 / +35655 |
| | n_index_31 | -87321 / -99868 | **unchanged** |
| fofall_a1 106 / 178 / 66 / 42 (a21) | worst row | -6746 / -4796 / -902 / -67.7 ns at 0.31 | all CLEAN |

**Why HEAD's large negatives are loose bounds, not real failures (no GLS or board run was made):**
- **Gate tap:** HEAD's rise leg passes a FASTFALL / gated-line side tap that carries only the fall, skipping the matched line. This covers digitdiv/digitsum n24, prime n38 and n46, sqrtsub p8, ipow p8 and the fofall samples.
- **if_loop_3:** HEAD's walk crosses link controller n27 and enters n_trueResult_26's controller through c_next, via umux1's shared ack. That is the other branch's token on an inverted pin. Close to your "walk crosses the loop" guess, but no datum is compared with another lap's close. The real request path is 117 ns against 114 ns of data.

**Why prime's rows stay:** the request chain runs into a control_merge arbiter (`ustate`, R0). The cheap check doesn't take formal's arbiter fact, so both legs fall back to the loose walk. Without that rejection the walk gives +33440 (`n_index_31`) and +9628 (`n_index_29`) at 0.31 on s1, and +31820 on fofall 170. These are the check failing closed, not real failures: adding formal's arbiter-R0 and mux OR-rise facts to the check would clear them.

**Data-side premises (reported, not fixed):**
- (ii) request-derived data: every divider row that v2 passes depends on it (digitdiv/digitsum n24, prime n38 and n46, if_loop_3 n30).
- (i) time borrowing: bounds are below the margin everywhere except if_loop_3 `n_falseResult_15` (+5117). Its bound uses the fallen-back walk; with the OR-rise fact the borrow is below 0.

**Decision needed before R1 lands.** On rulefast's two R1-built divider routes (not shipped), two rows per route stay at -92..-105 ns under the stack with or without v2:
- The request lines really are short there: umux3 has 6 elements (441 on the shipped route), and prime's ucmpi4 has 50 (420 on the shipped one).
- HEAD's rule on the same routes reports a sized row that R1's rule no longer reports: `A'm umux3 -110194` and `A'j ucmpi4 -91372`. Under R1 the sizer therefore leaves those lines short.
- Rule I's data leg still runs up's ack → the divider's uhold → its tap chain → up's latch. That is the path rulefast reports divack_recut's ack cut takes.
- So divack_recut and rule I disagree about that path. Either Ix's data leg takes the cut (a formal question, premise (ii)) or the cut shortens a line rule I needs. This decides whether divider kernels can come out CLEAN after R1 + flow v34; v2 doesn't change it either way.

**Not done:** fold64 s3 x4 (rj 146, -7 ps). Its rebuild takes about 55 minutes and was stopped twice by the 57-minute background limit (once by the harness, once by me when it could not finish), so I have no route and no result.

**Predictions** (keep/prediction.txt, addenda 5-11):
- Right: P6-P9, P12-P15, P17, P18.
- Wrong: P10. The if_loop_3 cause was the n27 / c_next crossing, not a gate tap, and the two rows whose rise leg fell back still passed on the fall leg.
- Not measured: P11 (fold64).

**Housekeeping:**
- CPUs used: 54-55 until 14:11Z, 19-21, and 16-18 before 17:00Z.
- All worktrees are removed and pruned, run trees deleted, and the `$SHARED` folder is down to `keep/` plus the old `REPORT.md`.
- Early in this session I ran `git fetch origin claude/cluster` once in `/tmp/bot/repo`. It only updates remote refs, but it was a git command there.

Files are in `$SHARED/helpers/ixrow/keep/`; `MANIFEST.txt` has 287 entries:
- `v2/ixrow_v2.patch`
- `v2/ix_onedge_test.py`
- `v2/data/v2_corpus_table.txt` (per-route rows with causes)
- `v2/data/v2_checks_on_R1stack4.txt`
- `v2/data/v2_R1stack4_routes_summary.txt`
- `v2/data/v2_stack_check_990f17e0a7.txt`
