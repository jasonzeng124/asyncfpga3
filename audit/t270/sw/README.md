# T270 helper sw: ONCALL items 4 and 5 (the switch chain; the generator's bar)

Tree under test: my own worktree /tmp/bot/t270/sw/wt = origin/claude/research 08a7630309 (still the head at 23:30 UTC),
plus the six re-cut patches applied with `git apply --index` in CHAIN_recut.md order. Final tree a215cab0f9 (the same
as the main auditor's apply check). Nothing committed. build/frontend was copied from cloud/fixtures, as
cloud/setup-toolchain.sh does on the farm. Farm data: origin/claude/cluster b2f1031cd6 (23:07 UTC), extracted read-only.
Scripts in scripts/, outputs in out/, the bar table in bar/ (made by a sub-helper; I spot-checked it, see D).

## Summary table

| # | question | verdict | evidence | note |
|---|---|---|---|---|
| 4a | Do the six patches apply at current HEAD? | CONFIRMED | (main auditor) + my own apply in wt | Same six trees, final a215cab0f9. |
| 4b | Only one deliberate behaviour change (dg_task missing image) | CONFIRMED | out/recut_vs_held_mine.txt | Held patches taken from 58f809b309. The +/- lines are the same in 5 of 6 patches. gensim_switch differs in 13 lines: 2 comments and the dg_task missing-image hunk. |
| A | "A missing vvp image can never give SAME" | CONFIRMED | out/negctl_dg_noimg/summary.tsv; dg_task.sh status block | See A below. Code and a stub run agree: 16 controls, none SAME. |
| A2 | Re-cut comment: a missing image fails "after ... DIFFERS or ... FAILED, never before them" | OVERSTATED | same | DIFFERS from rows / edge still wins. But a generator failure AT a fresh-vvp period (crash, short rc-0 log, unnamed rc 4) comes out TOOL-FAILED, not FAILED, because cmprun checks the vvp side first. 3 controls show this. It is a label problem, not a hole. |
| A3 | The held hunk was worse | CONFIRMED | chaincut/recut_vs_held.txt, my diff | The held line did `fin NO-CHECK` right after the rows / edge compare. That would hide a DIFFERS or a FAILED found there. |
| B | Is anything in the chain a knob that should not be? | PARTLY (see B) | out/knob_lines.txt | No knob can move a verdict word or an edge. GATE_STOP_FIRST is a literal opt-in flag in the shipped flow. GENSIM_OPT and GENSIM_DUMP_OPT are leftover A/B knobs. The 12-03 rule says flags like these should go. None of them is a blocker. vars_added.txt missed GENSIM_VCD and GENSIM_VCD_XMR (single-quoted os.environ.get). |
| B1 | DYN38_STOP: can an early stop change an edge or a verdict? | CONFIRMED: no | out/stop_ab_dot2.txt, out/stop_ab_dot2_rows.txt, out/stop_ab_gather.txt, out/stoprule_stub.txt | Shown by code, by a stub, and by a real run. Real run on dot2 s1 x2: the shipped path was run with the stop on and off on one build. 19 runs stopped. Edge rows are identical except wall time. All 63 (period, META, verdict) rows are identical. The 43 PASS logs are byte-identical. The 19 stopped logs are exact prefixes of the full logs. EDGE 6885 / FIRST_FAIL 6860 = the farm's gendyn_a2/92. Only 3 FAIL rows changed their counts. |
| B1b | GATE_STOP_FIRST (ours): same question on the real shipped judge path | CONFIRMED: no | out/stop_ab_ours.txt, scripts/stop_ab_ours.sh | memsum s1 x2 was rebuilt (sdf cf4c536b = spec). Rungs were made by mkrung from the reference's trims (fasm = the reference's). margin_gate.sh meas -> bench_gate.sh -> gensim, as edge_task's judge() runs it. ke1 (FIRST_FAIL): stop on gives "FAIL 0/5 ... RAMB18 timing events 60 \| stopped at batch 0"; stop off gives "FAIL 0/5 ... RAMB18 timing events 229", the reference's line. ke (EDGE): PASS 5/5 cycles 394 both ways, and the BENCHRES lines are identical. Same verdict words, so the same edge. Only the FAIL text changes. |
| B2 | Can the stop-rule check catch a wrong stop? | CONFIRMED | out/stoprule_stub.txt, out/stoprule_ours_stub.txt | Dynamatic (judge38): a stop at a right call gives "GENSIM-FAILED stop rule", rc 2, and edge38 stops. A right stop gives FAIL, and the full run is also FAIL. Ours (bench_gate verdict code): a wrong stop exits 3, a right stop gives FAIL 4/10, and the full run gives FAIL 9/10. Limit: the bar's comparisons (gs_task, dg_task) run with the stop OFF. The stop path's own evidence is earlystop's controls plus my checks here. |
| C1 | bash -n / py_compile on the touched files | CONFIRMED | out/syntax.txt | 55 .sh and 13 .py files: 0 failures. |
| C2 | dg_task v2 negative controls | CONFIRMED | out/negctl_dg/summary.tsv | Byte-identical to the recorded suite/dyn/v2/negctl_dg/summary.tsv (16 controls + the documented limit). 11 s. |
| C3 | gs_task v2 negative controls | CONFIRMED | out/negctl_gs/summary.tsv | 38 of 38 as expected. Byte-identical to the recorded x2/evidence/negctl_v2/summary.tsv. The harness cuts the verdict code from the chain's bench_gate.sh. |
| C4 | pin38 | CONFIRMED | out/pin38_check.txt | The final values are accepted only on the final tree. They are refused on 08a7630309, on 8acc13adfc and on every earlier stage tree. PIN38_GEN off by one digit is refused. Tag g481dfbbf. pin38_commit / pin38_show could not be tested: there is no commit. |
| C5 | gen_annot gate controls (my own, on gather s1's gls files) | CONFIRMED | out/annot_ctl.txt | Clean run: GENANNOT DONE, rc 0. Each defect is REFUSED, rc 1, with the right class: ICBUF D +1 ps, a negative SDF IOPATH, an ICBUF removed. The helper's 30-defect set is on another node and was not re-run. |
| C6 | e2e Dynamatic (dg_task v2 on the chain tree) | CONFIRMED | out/e2e_dg_a107.txt, out/e2e_dg_a92.txt | single_loop s1 x2: SAME, rows 38/38, edge, flip and vvp 2/2 identical, trace identical. dot2 s1 x2: SAME, rows 63/63, edge, flip and vvp 2/2 identical, trace identical. Both match the farm's gendyn_a2 lines. The re-cut block compiled run_baked.vvp. About 2.3 min each. |
| C7 | e2e ours (gs_task v2 on the chain tree), memsum s1 x2 (DSP48E1 BCASC; farm x2r 34) | CONFIRMED | out/e2e_gs_memsum.txt | status=SAME, runs 5/5 (ship PASS 5/5, ke1 FAIL 0/5 MEMORY wrong + 229 RAMB18 events, ke PASS x3), edge ke / first fail ke1 same, traces 2/2 IDENTICAL, rebuilt sdf cf4c536b = spec. Generator gen_md5 aadbb125 = the chain's (the farm's x2r 34 ran 195dfdd5: also SAME). 16.8 min wall. |
| C8 | Extra: dg_task v2 on the chain tree for 6 Dynamatic (kernel, form) pairs the farm had not reached | CONFIRMED (seed 1 only) | out/e2e_dg_uncovered.txt | All 6 SAME: gather (rows 49/49), memsum (35/35), loop_path (44/44), if_loop_1 (28/28), if_loop_2 (31/31), nested_loop (27/27, route=ok-names). Each also had edge, flip and vvp 2/2 the same and the trace identical, on the chain's generator 81c0ba4c. 2-3 min each. |
| 5 | Are NO-CHECK and REFUSED honest (not hiding DIFFERS)? | CONFIRMED, with gaps | bar/notes.md, bar/table.tsv, bar/summary.tsv | In every NO-CHECK / REFUSED task, everything that was compared agreed. Both bodies decide DIFFERS before anything else. No SAME line hides a refused, failed or skipped run. Gaps are listed under D. The bar ran generators 184db0e5 / 195dfdd5 (ours) and 48771fde (Dyn), not the chain's (aadbb125 / 81c0ba4c); the chain's generator is shown only on my 9 e2e routes (1 ours, 8 Dyn) and chaincut's 2. |
| 5a | "No DIFFERS on either side so far" (genbar BAR.md, 21:56Z verdict) | OVERSTATED | bar/notes.md sections 4f and 8 | The farm has 4 DIFFERS lines (gensuite_c 5, 6, 13, 14). All 4 come from vvp references killed by hand (cut_short.tsv). The generator's first k batches equal the stored ones. None has been re-judged yet: 2 are REF-CUT-SHORT in x2c and 2 are still running. quadrec s1 u8 d5_m0 is the route's FIRST_FAIL rung, and vvp printed only 3 passing batches. It is open until x2c 8 lands. |
| 5b | Census: "every route is covered" (owner 22:20, from census.tsv) | REFUTED | bar/notes.md 4c, 5; census.tsv | census.tsv marks all 350 rows OK. The farm says otherwise. Ours share_test_2 x2 s1-s4 are REFUSED at generate time (DSP48E1 DPORT=1). Dynamatic edn_fir x2 / x4 (8 routes, not in the census) are REFUSED (DSP48E1 MREG=1). |

## A. The missing-image path (dg_task.sh, re-cut)
- **What SAME requires.** The code (status block, end of dg_task.sh) gives SAME only if all of these hold:
  - no DIFFERS: rows, rowset, edge, flip, vvp and trace all agree;
  - no FAILED: GFL, RGF and VVF are all empty or 0;
  - no TOOL-FAILED: VVT=0 and the trace ran;
  - no NO-CHECK: VVN >= 1, the trace is IDENTICAL, and nothing is refused or uncompared.
- **What happens when the image is missing.** vrun runs `vvp -n run_baked.vvp`, which exits 255 with "Unable to open input file". So the log has no `$finish` and no DYNSUMMARY. cmprun checks the vvp side first and returns 3 (TOOL-FAILED) for every vvp period. So VVT >= 1 whenever VVN >= 1. If there is no vvp period at all, VVN = 0 and the task is NO-CHECK.
- **A stale image cannot slip in.** The build dir is `rm -rf`'d at the start, and gls38.sh on the switched tree no longer builds the image.
- **The compiled image is the old one.** The image dg_task now compiles uses gls38.sh's old command. The only difference is `${DYN38_IVL_DEFS:-}`, which is empty by default and which gls38.sh now refuses.
- **Stub run.** scripts/cmpstep_dg.sh is the recorded harness plus CTL_NOIMG=1. That setting swaps the vvp stub for dg_task's own vrun, with no image present. Results (v2 column with the stub, then with no image):
  - clean: SAME -> TOOL-FAILED;
  - srow, search_refused_rowdiff: DIFFERS -> DIFFERS;
  - log_per, judge_per, vvpline, mem_per, gen_refused_lines: DIFFERS -> TOOL-FAILED (only the vvp compare sees these);
  - gen_crash, gen_rc0_short, gen_rc4_unnamed: FAILED -> TOOL-FAILED (this is A2);
  - edge_rc, search_failed: FAILED -> FAILED;
  - gen_refused, search_refused: NO-CHECK -> TOOL-FAILED.
  
  None of the 16 is SAME.

## B. The env vars the chain's added lines read
Classes:
- (i) a test or diagnostic hook: fine.
- (ii) a check-path or infrastructure setting that its caller pins.
- (iii) a behaviour knob that the 12-03 18:30 rule forbids.

"Old" means there was a live reader at 08a7630309.

| var | new? | read / set where | class | changes a shipped / published result? |
|---|---|---|---|---|
| DYN38_STOP | new in the flow | sweep38.sh, default 1. Only dg_task.sh sets 0. | (ii). An opt-out kept for the check body: references are full runs. | Edge, FIRST_FAIL, negctl, flip and verdict words: no (B1). Sweep rows of stopped FAIL runs: yes, the counts cover only the calls run and wall time is shorter. Re-pinned Dynamatic results will carry such rows. |
| GATE_STOP_FIRST | new in the flow | bench_gate.sh, off by default. Only edge_task.sh's judge() sets 1. | Border of (ii) and (iii). It is a per-call setting in bench_gate's env interface (like GATE_TBATCH), and exactly one caller sets it. But it is literally "=1 to enable", which the 12-03 rule names. The reason given: trim_shrink.sh, the suite tables and gs_task read a failing draw's k/n. | Edge and verdict word: no. The rows.tsv text (k/n, cycles) and latsum of failing rungs: yes. |
| GENSIM_OPT | new in a flow tool | gensim.sh, default -O1. Only gs_task passes it (GS_OPT, default -O1). | (iii)-lite. "Another level, e.g. for a timing study": a leftover A/B knob, dormant in the flow. | Claimed no: outputs are identical at -O0 / -O1 / -O2. It is part of the cache key. |
| GENSIM_DUMP_OPT | new | gensim_dump.sh, default -O0. Set by the vcd queue scripts. | (i) / (iii)-lite. A/B hook of the VCD study. | No: dumps only. |
| GENSIM_CACHE | new | gensim.sh. edge_task.sh sets $O/gensim_cache. | (ii), a location. | No. The key covers net_gen.c, rt.c, rt_ext.c, bench.c, bench_dyn.c, the gcc version and the options. The structure hash is checked when the binary loads. |
| GENSIM_VCD, GENSIM_VCD_XMR (missing from vars_added.txt) | new | gen_sim.py. Set by gensim_dump.sh only. | (i) | No. They add the VCD writer, which gives a different code key. |
| GENSIM_VCD_SHOWN | new | rt.c, the VCD header name | (i) | No |
| GATE_PLUSARGS, GATE_TBATCH, GATE_NRUNS, GATE_MEMEXP | old, moved to the gensim run line | bench_gate.sh | (ii) | No change |
| PS_RUNTS, PS_MON_GEN, PS_BUNDLE | old | bench_gate.sh monitors. gs_task unsets them. | (i) | On a switched tree a monitor the generator does not cover is REFUSED, and there is no vvp fallback. |
| DYN38_IVL_DEFS | old | gls38.sh now refuses it | (i), a dead negative-control hook | The iverilog-define controls cannot run on a switched tree. |
| DYN38_RESUME, DYN38_SEED_ROWS, DYN38_SEED_STA | old | resume wrappers, edge38_cache_gensim.patch | (ii), the resume cache | No. Rows of another pin are refused through sim.txt. |
| PIN38_TAG | new value | pin38.sh (computed) | (ii) | Names resume state only |
| VR_TAG | old | vdynr.sh local test name | (i) | No |
| DG_PAR | old | dg_task.sh parallelism | (ii) | No |

Beside the knobs: the six patches have no vvp fallback and no simulator stamp.
- gensim.sh says "There is no fallback to vvp". bench_gate.sh says "never a fallback to vvp".
- The owner's 22:12 section asks for both: refused routes run vvp and say so, and every result is stamped.
- On the six alone, every flow on ours share_test_2 x2 and Dynamatic edn_fir ends GENSIM-REFUSED.
- genbar is drafting a seventh patch (switch_land) for the fallback, the stamps and the 1-in-20 shadow.
- Also on a switched tree, gs_task GS_LADDER=1 refuses itself (NO-CHECK). So rows-only references cannot be re-checked from it.
- earlystop's README says references made after landing will hold stopped FAIL runs, and mkref should record which kind each is. That is not done yet.

## D. The bar (item 5): my table (sub-helper, bar/; spot-checked)
Per part (task lines; my class REFUSED = a NO-CHECK whose reason names a generator refusal):

| part | side | tasks | SAME | DIFFERS | NO-CHECK | REFUSED | REF-CUT-SHORT | missing | generator gen_md5 |
|---|---|---|---|---|---|---|---|---|---|
| gensuite_a | ours | 89 | 73 | 0 | 0 | 14 (@ANE) | 0 | 2 (rerun SAME in x2a) | 184db0e5 |
| gensuite_c | ours | 38 | 28 (weak: verdict line + ship only) | 4 (cut-short refs) | 1 | 5 (@ANE) | 0 | 0 | 184db0e5 |
| gensuite_x2a | ours | 21 | 18 | 0 | 3 (never-judged rung) | 0 | 0 | 0 | 195dfdd5 |
| gensuite_x2c | ours | 40 | 34 | 0 | 1 (never-judged rung) | 0 | 2 (GS_NOREF) | 3 (7 died; 8, 15 running) | 195dfdd5 |
| gensuite_x2r | ours | 36 | 32 | 0 | 0 | 4 (DPORT=1) | 0 | 0 | 195dfdd5 |
| gendyn_a1 | Dyn | 75 | 68 | 0 | 7 (5 jref-none, 2 result-line-only ref) | 0 | 0 | 0 | 48771fde |
| gendyn_a2 | Dyn | 76 | 31 | 0 | 2 (result-line-only ref) | 0 | 0 | 43 (109 died; 110-151 not started) | 48771fde |
| gendyn_v | Dyn | 75 | 65 | 0 | 0 | 8 (MREG=1) | 0 | 2 running | 48771fde |

There are no FAILED or TOOL-FAILED lines. My own tally of the status= words (`grep -oP '^status=\S+'` on each part's
result.txt) agrees with every part.

Could a DIFFERS hide behind a NO-CHECK / REFUSED row? Item by item:
- **@ANE (x-merged DONE/HANG) refusals, 37 runs.** These were the v1 parts on 184db0e5. Every one was rerun on 195dfdd5 with gs_task v2 and is SAME there. Nothing is hidden now.
- **Rung of a never-judged run (x2a 18, 19, 20; x2c 1).** Every judged run is SAME, the edge is the same, and traces are 2/2 IDENTICAL. The extra rung is one the vvp search never judged. This is honest and conservative.
- **DPORT=1 (ours share_test_2 x2 s1-s4) and MREG=1 (Dynamatic edn_fir, 8 routes).** Nothing was simulated, so nothing is hidden. Both kernels have no check at all.
- **REF-CUT-SHORT (x2c 6 horner s2 d8_m0, x2c 16 digitdiv s1 d6_m0).** vvp was never run for these two runs. Their per-call lines are not compared. horner's d8 is its FIRST_FAIL rung.
- **Dynamatic jref-none (collatz64 p8 s1-s4, iterative_division s1).** Every reference row is SAME, and edge, flip, vvp 2/2 and trace agree. But the generator judged 178 rows that no vvp ever ran.
- **Dynamatic share_test_2 x2 s1-s4.** The reference is one result line. EDGE, FIRST_FAIL, runs, negctl, flip, vvp 2/2 and trace agree, but none of the per-run rows were compared.
- **Latent label gaps in dg_task (they did not occur).**
  - A gen_sim.py exit without a traceback (for example an OOM kill) is read as a "refusal", i.e. NO-CHECK, not FAILED.
  - A2 above.

Coverage. Our side has 65 (kernel, form) pairs; 63 have a SAME route.
- Ours with no SAME at all: share_test_2 x2 (refused) and iterative_sqrt u8 (only the never-judged-rung NO-CHECK).
- 137 of ours' SAME routes were checked only on the older generator 184db0e5.
- No bar task ran the chain's own generator (aadbb125 gs formula / 81c0ba4c dg formula). That generator is checked only by the e2e routes here (9) and in chaincut (2).

Dynamatic has 63 pairs; 50 have a SAME route.
- Only NO-CHECK: collatz64 p8 and share_test_2 x2.
- Only REFUSED: edn_fir x2 and x4.
- Nine pairs have not run yet on the farm: gather, if_loop_1, if_loop_2, lfsrfind (x2 and x4), loop_path, memsum, nested_loop and while_loop_3 p8.
  - I ran six of them locally at seed 1 on the chain tree, and all are SAME (C8).
  - lfsrfind s1 x2 is chaincut's e2e.
  - Left: lfsrfind x4 and while_loop_3 p8.

References (bar/notes.md section 7):
- **Ours.** On 288 of 289 tasks the spec sdf, the rebuilt sdf and the reference sdf agree. All 1996 rungs have the reference's fasm md5. 1696 of 1705 reference run md5s were recomputed from the edge tasks' own farm files and match; the other 9 are never-judged STOPPED runs. In x2c every run.log is byte-identical to a fresh vvp.
- **Dynamatic.** The route check is weaker. It compares route.txt without the bit, sta.txt and the gls provenance lines; it has no netlist or fasm hash. 14 tasks pass as route=ok-names.

My spot checks of the sub-helper:
- The per-part counts match my own tally.
- out/same_holes_check.txt is my own field test of every SAME line. All 84 x2 lines and all 164 Dynamatic lines have no holes. x2 lines: runs k/k, refused, failed, toolfail, refcut, skipped and rungs_nocheck all 0, edge_same=yes, traces 2/2, level=full. Dynamatic lines: rowset, edge and flip same, vvp 2/2, trace identical, replay=full. x2c's stored-row record: differs:0 on every line.
- The gensuite_c 6 quadrec s1 d5_m0 generator benchres shows batch 3 completed=0 (a HANG) and a MISMATCH in batch 8. The killed vvp printed batches 0-2 only. So the d5 verdict rests on batches vvp never reached.
- census.tsv says OK for all 175 ours and 175 Dynamatic rows, share_test_2 included. edn_fir is not in it.

BAR.md (genbar keep/BAR.md, counts at 22:30Z) against my table:
- "No DIFFERS on either side so far" never names the 4 gensuite_c DIFFERS (5a).
- It does not mention the 178 generator-only Dynamatic rows.
- Its x2r text contradicts its own table.
- (The sub-helper also flagged BAR.md's "cols 1-12" against dg_task's 3-12. I drop that: columns 1-2 are the row key, so it is the same thing.)
- The other count differences come from its earlier snapshot.

## Not shown
- No farm run and no commit. pin38_commit / pin38_show, and the repin bodies that check out the pin commit, were not run.
- gen_vcd's VCD controls, gen_annot's 30-defect set, and earlystop's real-binary N1 / N1b / N2 were not re-run. Their inputs live on another node. I did stub, real-run and gate checks in their place (B1, B2, C5).
- The ours stop path was run on one route (2 rungs, META 0) through margin_gate / bench_gate, not through a whole edge_task.sh.
- e2e: one ours route (C7) and eight Dynamatic routes (C6, C8), all at seed 1 and form x2.

## Files
- scripts/:
  - cmpstep_dg.sh: the recorded harness plus CTL_NOIMG.
  - negctl_dg.sh, negctl_v2.sh, cmpstep_v2.sh: the recorded harnesses with my work dirs.
  - stop_ab.sh: the shipped Dynamatic path with the stop on and off.
  - stop_ab_ours.sh: our shipped judge path (margin_gate meas) with GATE_STOP_FIRST on and off.
- The scripts expect the chain tree at /tmp/bot/t270/sw/wt, which was removed at the end (383 MB). To recreate it: `git -C /tmp/bot/repo worktree add --detach /tmp/bot/t270/sw/wt 08a7630309`, then `git apply --index` the six patches in CHAIN_recut.md order, then copy cloud/fixtures/frontend into build/frontend.
- tmp/ was deleted at the end. To redo D, re-extract the farm files with `git -C /tmp/bot/repo archive b2f1031cd6 results/gensuite_* results/gendyn_* | tar -x -C DIR`.
  Then run the bar/ scripts on DIR/results (bar/notes.md gives the order).

## Side effects to know
- I created and removed worktrees in the shared repo's git dir:
  - my worktree /tmp/bot/t270/sw/wt, removed at the end;
  - board_rebuild / lane2.sh's lane worktrees (bq/wt/gs, bq/wt/gsab).
- gs_task.sh's own fin() ran `git worktree prune`. That drops only entries whose directory is gone.
- No commit, checkout or push.
- out/: every output named above.
- bar/: the bar table, the scripts and notes.md.
