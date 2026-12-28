# selab (helper selab, 2026-12-23): saved by the main session from the helper's final message

The A/B is drafted and ready to file, but the start-test split. fill improved as predicted; twoloops x4 came out 2.7% slower, against a predicted 5-22% gain. I filed nothing, committed nothing, and touched no git in /tmp/bot/repo apart from one ref fetch at the start. The harness refused REPORT.md, so this message is the report. Everything else is in `$SHARED/helpers/selab/keep/`, with `MANIFEST.txt` (225 files, md5s).

1. **Patch:** `keep/selinit_v33.patch` (md5 a723aec2) applies at 1bc7e86ca7. Since 4h merged binary_search's exits, both its loop headers now convert, so the test's break case moved to lfsrfind and a test for the conversion was added. bdc/emit.py had not changed since selfork's base, contrary to the brief. Tests:
   - pytest bdc: 151 passed, 3 skipped (they need Dynamatic's build).
   - cells/verify: 116 passed.
   - test_rst_latch: 4 passed; all 4 fail against HEAD's tighten.py, as they should.
2. **Census** (build/frontend matched the fixtures first):
   - Knob off is byte-identical to HEAD on 189 of 189 fixtures.
   - Knob on changes 155; 246 headers convert and 43 are refused (iterative_sqrt, lfsrfind, crcu8/modul64/usqrt, 3- and 4-operand headers).
   - Shipped routes that change: headline 144 of 152, validation 48 of 60.
3. **PREDICTION.txt** was stamped 11:10:23Z, before any build, and not edited afterwards.
4. **Start-test** (nextpnr npnr_a21 e5015ac1c00ecc25), kwin sel/ctl on one seed each:

| Pair | kwin sel/ctl | Predicted |
|---|---|---|
| fill x2 s1 | 0.918 | 0.78-0.95 (inside) |
| twoloops x4 s1 | 1.027 | 0.78-0.95 (outside, slow side) |

   - All 4 routes PASS routed GLS at SLOW_MAX and FAST_MIN, with ANNOTATE_DONE and 0 runts.
   - Each routed netlist has the init-link count the census predicts.
   - NEG (only the init links' reset bits inverted) FAILs at both corners: fill 1/5 with wrong memory, twoloops 2/11 hung.
5. **Why twoloops did not gain:**
   - Per vector, loop 2 alone (255 trips) is 0.994; vectors dominated by loop 1 are 1.045-1.080.
   - A cycle decomposition of loop 2's critical ring shows the control merge left it as intended, but the ring closed again through the 4-way select fork's acknowledges (14271 vs 14333 ps).
   - Loop 1's extra cost is not traced, and one seed cannot separate structure from placement.
   - Zero-delay RTL had already said the gain would be small (twoloops x4 -1.4%, x8 -1.5%, countloop x8 -1.0%). I did not weigh that in the prediction.
   - twoloops x8 may therefore land near the 1.03 limit in the decision rule. An untested idea: a 2-stage select link per mux (extra capacity, not a delay).
6. **Annotation-gate fault outside the brief:** HEAD's `annot_gate.py` rejects every SDF line carrying the `/* FAST_MAX n */` comment that 0647ce6577 added. It reports 153-179 false SDF warnings on every route; the simulation itself reads the delays fine. `keep/annot_gate_fastmax.patch` brings that to 0 warnings, and its NEG still gives 4. Landing it invalidates rcache's Dynamatic key.
7. **Draft request** (in `keep/research_data_selab/requests_NOT_FILED/`), 6 kernels x 4 seeds x 2 arms, each at its v33 shipped form:
   - `selab_ab`: tasks 1-32 (fill, binary_search, loop_path x2; collatz64 p8), 16G, time 300.
   - `selab_ab8`: tasks 33-48 (twoloops, countloop x8), 32G, time 720. 720 is the cap; twoloops x8 has run up to 6:45.
   - Read the results with `sel_judge.py`, now grouped by kernel and form; its NEGs were rerun after that change.
8. **Before you file:**
   - Commit `keep/research_data_selab/` as `research/data/selab/`.
   - Check the head still passes v33_check and the patch still applies there; otherwise every task refuses.
   - Copy the two request files into the farm's requests directory.
9. **Not shown:** no x8 or p8 task ran locally, only one seed per kernel, no farm run.

Cleanup is done: all 10 of my worktrees are removed and pruned, /tmp/bot/tmp/selab (7.5 GB) is deleted, and /tmp/bot/repo's working tree is clean.
