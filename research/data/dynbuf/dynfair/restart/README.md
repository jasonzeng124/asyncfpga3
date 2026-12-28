# dynfair (restart after the 19:32Z requeue): audit T272 A4 follow-ups on the v34.1b stack, drafted and not filed

Helper dynfair, cluster-research-34200543-1, 2026-12-23. (REPORT.md was refused by the harness; this README is the
report.) STATUS: INTERIM (2026-12-23T20:47:39Z): all done except the re-check on land341b's FINAL landing.patch (expected ~22:20Z).

Every route used **npnr_a21 e5015ac1c00ecc25**. cells/verify/toolchain.sh with BD_NPNR_REQUIRE=a21 gave rc 0
(toolchain_a21.txt), and every route body ran it again. Predictions are in ../PREDICTION.txt (append-only). The restart
entries are stamped 19:53:40Z, 20:01:28Z and 20:08:06Z, each before the start-tests it predicts. The milp_r 10 / l3600b /
omra 36 start-tests were predicted by the pre-restart entries.

## 1. Base and patches (patches/, APPLY_ORDER.txt)
- **Base:** origin/claude/research 9a80d2e7fe. The code is the same at 2fa02a000f and at 754cda21975 (lock, journal,
  rev2fix record). On top of it, land341b's stacks/n6 landing.patch a916bd82 (v34.1b, rule code ff9d9f9cd8f1, dynsta set
  902edb1d502b).
- **Apply order** (plain git apply):
  1. n6;
  2. **item1_rolled_r2 f4b6b7d6**;
  3. **item5_cbc d7671a19**;
  4. **item7_body_guards e60a53bb**;
  5. **item2_pball 09a08c3e**.

  Applied in a fresh tree, this reproduces my test tree byte for byte (53 paths). item7 and item2 also apply without items
  1 and 5; item7 and item1_r2 also apply at HEAD without n6. None of them touches a memo-key file.
- **The pre-restart keep/ copies were the 19:09Z rebased versions after all.** They apply on n6 with offsets only:
  - item5 is delivered unchanged;
  - item1_r2 = item1 + v34.1b header text: the rolled waves' headers get the guards / LC_ALL / collect paragraph; omrpb
    collects next to dynrj341b_4ompb; header_common's COLLECT line follows dynwave's pass-2 rule; om TIME is 3 x 2213 s;
  - patches/as_starttested/ holds the versions the start-tests applied. They differ only in comment and header-var
    lines, and the request bodies are identical.
- **Items 3 / 4 / 2 (tools) LANDED at 57e5edfc96c.** Nothing to rebase (superseded/ keeps the patches).
- **item7 (NEW, the "reuse dynwave's body" part).** dynwave's guards existed only in its 16 drafts (mkdrafts.py), not in
  mkreq.py's template. item7 copies the four lines byte for byte into research/tools/dynbuf/req/route_body.sh, after the
  patch loop. Every request mkreq generates (rolled, port B, the later pick wave) therefore refuses without the fasm2net
  fix, the clock band, the DI arcs or READ_FIRST. The template's guard lines are checked against dynwave's drafts, so they
  are not a fork.

## 2. Tests (tests/; base = the tree without the item)
| item | base result | patched | NEG |
|---|---|---|---|
| 1 test_rolled_scope | HEAD+n6: rc 1, 5 FAIL (S1 M1-M4) | 6 / 6 | M4: C-order set 902edb1d502b vs en_US order 759b9957b020, so it tells the two apart; S2 refuses ipow on both trees |
| 5 test_cbc_resolve | HEAD+n6: rc 1, 6 FAIL | 6 / 6 | N2: --top 3 fails C2's check |
| 7 req/test_body_guards | HEAD+n6+1+5: rc 1, 5 FAIL (G0-G4) | 6 / 6 | N1: a template without guard 3 fails G0; G2: each token deleted alone gives its own reason, 4 / 4 |
| 3 test_pick_refused | 2f6cb8163e: rc 1, 6 FAIL | 8 / 8 | as landed |
| 4 test_pick_edge | 2f6cb8163e: rc 1, 6 FAIL | 8 / 8 | as landed |
| 2 test_pick_portb | 2f6cb8163e: rc 1, 5 FAIL | 7 / 7 | as landed |
| dynwave test_body_locale.sh on the generated dynbuf_omra.sh | - | PASS: PMD5 902edb1d502b, same order under C and en_US | - |

- **Item 3 and the dynsta collect_cols.patch:** on the full stack, the body's patch loop applies 9 / 9 (set
  902edb1d502b). collect_cols.py takes collect_cols.patch (+3 / -2) and compiles. test_pick_refused / edge / portb /
  supersede pass on that post-loop tree.
- All six scripts pass again on the final chain (*__final_chain.txt).

## 3. Start-tests (starttests/; tools/st_dynfair.sh = dynwave's st.sh)
**Harness:** a full fresh worktree at 2fa02a000f, the stack applied with git apply, the request unmodified, LC_ALL=C,
JOBS=2. MILP bodies get a scratch SHARED (inputs symlinked, an empty milp_out*), so nothing is written to the farm's
output.

**Route rows, all of them:** patch loop 9 applied, patches=902edb1d502b, npnr_a21 e5015ac1c00ecc25, ANNOTATE_DONE with 0
SDF warnings, ctl_neg ok, ctl_flip ok. Route walls are on CPUs 57,121 (core 57 + its sibling).

| request | row | result | wall / maxrss | vs PREDICTION |
|---|---|---|---|---|
| milp_r | 10 fill rolled fpl22 | OK, 11 / 11 ok, 0 infeasible, 0 time-limited | 7:03 / 44 MB | OK; wall BELOW 10-60 min |
| milp_r | 36 twoloops rolled fpl22 | OK, 11 / 11, 0 time-limited | 1:23 / 44 MB | OK; wall BELOW (rolled MILPs are small; 0 / 22 arms time-limited vs predicted 25-60 %) |
| milp_l3600b | 103 iterative_sqrt@front_u4 fpl22 CP 100 (n_T 1), CPU 51, 1 core | OK; stopped on the 3600 s limit again (3600.3 CPU s, 42886 nodes, the same objective 0.02446701, gap -0.10 vs -0.11); hw 354bc881, cycles 669 = the 300 s arm's | 1:00:44 / 299 MB | MATCH (55-65 min, limit again) |
| omra | 36 horner s1 | OK, sta_meas 7668.2 (7690.5 without the clock band), so_slow 14070.0, hold PASS | 3:06 / 1.79 GB | OK; wall below 5-25 min |
| omra | 21 fill s1, default wrapper | OK, RTL collision 0, so_slow 15703.0 | 1:07 / 1.79 GB | OK |
| omrpba | 1 fill s1, port B | OK, so_slow 15008.0 | 2:20 / 1.79 GB | OK; wall just below 3-25 min |
| pballa | 131 iir x2 front_milp/front__fpl22_5, port B | OK, sta_meas 5522.4, **so_slow 9525.0**, DI arcs 256, READ_FIRST in the netlist | 2:18 / 1.79 GB | MATCH (0.5x-2x of farm 142 s) |
| pballa | 179 matrix x2 front_val__fpga20_16, VAL,WRAP38_PORTB=1 | OK, so_slow 17186.0 | 2:05 / 1.80 GB | MATCH (farm 154 s) |
| pballb | 268 test_memory_12 front_val seed 5 (on-merges), VAL + port B | OK, so_slow 9561.0, hold PASS | 0:56 / 1.80 GB | MATCH (ompb 52-55 s) |
| NEG | omra 36 at HEAD without v34.1b | FLOW-FAILED dynsta-clock-band-not-in-patch-set | 0.7 s | as designed |

- **pball 131 against its twin.** dynwave's S1 is the same placement on the default wrapper at v34.1b: sta_meas 5972.5,
  so_slow 10838.0. Port B is 12 % lower. This is one route (seed 1), not an estimate.
- **Manifests** (starttests/manifest_checks.txt):
  - rolled fronts: 912 / 912 OK; NEG with one character changed -> 1 FAILED, rc 1;
  - the pball rows' fronts: 15998 lines OK;
  - milp_in_rolled: 69 / 69 OK.
- **Three walls fell below their predicted ranges.** The time limits therefore stay history-based (3x), not based on these
  walls.

## 4. Requests (requests_NOT_FILED/, FILE_ORDER.txt), generated on the stack
| order | request | tasks | cores | mem | time= | basis (3 x history) | est. farm |
|---|---|---|---|---|---|---|---|
| 1 | dynbuf_milp_r | 46 | 2 | 4G | 190 | 3641 s twoloops front_u8b (dynbuf_milp) | 5-19 task-h (start-tests 1-7 min per task) |
| 2 | dynbuf_omra | 115 | 2 | 16G | 120 | 2213 s, slowest controlled non-u8 row of these 23 kernels | 6-10 task-h |
| 3 | dynbuf_omrpba | 30 | 2 | 16G | 120 | as omra | 1.5-2.5 task-h |
| 4 | dynbuf_pballa | 240 | 2 | 16G | 195 | 3835 s, matrix fpl22_2.5 (f22c 448) | 13.4 task-h |
| 4 | dynbuf_pballb | 94 | 2 | 16G | 75 | 1382 s, share_test_2 port B (ompb 50) | 3.2 task-h |
| 5 | dynbuf_milp_l3600b | 95 | 1 | 4G | 200 | worst case 3922 s (CBC bound) | <= 94 CPU-h |
| 5 | dynbuf_milp_l3600a | 8 | 1 | 4G | 545 | worst case 10859 s | <= 20 CPU-h |

**Totals:** 628 tasks, ~30-50 task-h at 2 cores plus <= 114 CPU-h at 1 core (~180-215 core-h).

**WHEN:** only after every dynrj341b_* request and v34flow's refresh wave 1 show "submitted". Waiting requests run in
file-name order, and dynbuf_* sorts before dynrj341b_* and v34*. l3600a / b go last and only after 1-4 are submitted
(their names sort before milp_r). If the landed dynsta set is not 902edb1d502b, regenerate the 4 route requests with the
commands in FILE_ORDER.txt.

**Item 2 is scheme (a), "pball": 334 rows** (313 default-wrapper store placements seed 1 + 21 on-merges seed 5). It is
not the landed --portb-next rule (c) (within 20 % of the kernel's best).
- At v34.1b every pass-1 figure is re-judged by dynwave's wave, so (c) can only be computed after that wave.
- (c) on the PRE-v34.1b pass 1 gives 85 rows (64 MILP + 21 om; item2_c_vs_a/), every one of them in (a): 4.9 task-h
  against 16.5. So (a) costs about +11.6 task-h, needs no figure, and does not rest on the 20 % bound.
- Main decides. (c) stays available after dynwave's wave: `pick.py ... --portb-next`, then `mkreq.py pb`.

## 5. What each item changes in the table
- **1 (rolled C).** The 23 headline kernels scope_all lacks get Dynamatic candidates on the rolled form:
  - an on-merges baseline (omra);
  - port B on the 6 rolled store fronts (omrpba);
  - MILP placements (milp_r, then f20r / f22r, not drafted).

  The seed-1 pick, om_used and the factor can move on those 23 kernels.
- **2.** Every store placement's port-B twin becomes a candidate. The pick can move on the 18 store kernels (predicted
  <= 4).
- **5.** No change by itself. A re-solved best arm that differs on a picked kernel/front triggers a pick wave (not
  drafted). The one arm tested kept its placement.
- **7.** No table change.
- **Dynamatic P column.** Only items 1 and 2 can move it, and only through NEW routes. No landed row is re-judged.

## 6. What this does NOT show
- No farm result exists. There is one to three start-test rows per request kind, on local CPUs.
- l3600a (n_T 2-3) is not start-tested; it has the same body as l3600b.
- f20r / f22r are not drafted. They need milp_r's output, stage2 and an rtl_scan of the rolled store fronts.
- The pick over the joined scope_all + rolled placements / arms is untested (README_all says so).
- The guards check source tokens, not behaviour.
- The port-B gains seen (pball 131 -12 %, omrpba 1 vs omra 21 -4 %) are single routes, within the routing scatter.

## 7. Files
- patches/, tests/, starttests/, requests_NOT_FILED/, tools/ (st_dynfair.sh, mkpatch.sh, recheck_final.sh, mkmanifest.sh),
  item2_c_vs_a/, toolchain_a21.txt.
- superseded/ (pre-restart): item1 76ca62b0; items 2 / 3 / 4 (landed); the old drafts milp_r and pba (58 rows, (c) on
  interim data); the 17:04 / 17:19Z NEG record.
- item6/, rolled/rolled_stage.sh, f22a_harness_error.txt, item2_portb_scheme.txt: pre-restart records, still valid.

**MAIN MUST:**
1. After v34.1b lands, apply the 4 patches in APPLY_ORDER.
2. Re-run test_rolled_scope / test_cbc_resolve / req/test_body_guards.
3. Copy requests_NOT_FILED/*.sh into research/cluster/requests at the time in section 4.
4. Commit keep/ (the record) under research/data/dynbuf/dynfair/.

## 8. Re-check on land341b's FINAL landing.patch
PENDING. On n6 (a916bd82) at 754cda21975, tools/recheck_final.sh: the 4 patches apply; the 6 test scripts rc 0 (6 / 6 / 6 / 8 / 8 / 7); dynsta loop 9 applied, set 902edb1d502b; collect_cols.py compiles; pick tests rc 0 after the loop; the 4 route requests name 902edb1d502b and carry 4 guard lines.
