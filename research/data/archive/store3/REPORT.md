# store3: research/data archive list, round 3 (PROGRAM 5 item 1)

Written 2026-12-23T19:11:39Z by helper store3. Nothing committed, nothing touched in /tmp/bot/repo. All work in the sparse worktree
/tmp/bot/tmp/wt_store3, detached at origin/claude/research a22c8cec2d1 (the head at 18:49Z), now removed.

## Result (archive_list3.txt)
| tier | folders | tracked | removed | net in git | decision |
|---|---|---|---|---|---|
| B | 10 | 740 | 711 | 681 | apply now |
| C (store2's amendment) | 13 | 2,426 | 2,215 | 2,176 | apply now |
| C2 (optional) | 2 (+ the C2alt local line) | 152 | 148 (+78) | 142 (+78) | after the v34 wave has lfsrfind u8 routes |
| HELD | 2 | 51 | 48 | 42 | do not apply tonight |
| OTHER (list only) | 3 | 1,661 | 1,564 | 1,555 | a fresh tier-A check accepts them; not this round's call |

- Rounds 1 + 2 removed 4,525. Plus tier B: 5,236, so the 5,000 target is met with tier B alone. Plus tier C: 7,451.
- Every command was dry-run (31 runs, incl. C2alt): rc 0, the script's VERIFIED line. Its own printed `git rm` line was
  then run in the worktree: staged deletions equal its "expect N" on 31 of 31, every kept file is still tracked and on
  disk. Then it was undone.

## What changed against store2's tier B (12 folders) and why
- Accepted as store2 had them: kwin/evidence (kwin_ship_cpl / x8r, the round-2 hold reason, are DONE), judge/results,
  reaudit/starttest, memtree/pilots, dynbuf/helper_dynbuf2.
- Accepted with more files kept (-k):
  - dynbuf/helper_dynbuf3 (+3): audit t272/a4/hold_starttest.txt cites starttest_f22_670_video_filter/result.txt, and
    t272/a4/timeline.txt cites the ompb 37 / milp_edn 1 start-tests. These are NEW on origin/claude/audit since store2's
    fetch (ac9a32dfe6, 15:36Z). dynbuf4, the round-2 reason to hold, finished at 17:14Z.
  - dctl/results (+1): results2.txt, which dctl/README.md names as the campaign's table. dctl is parked.
  - pmarker/out (+7) and rommem/ev (+5): the files their READMEs cite as evidence for a decision still pending. pm_ab is
    held; rommem's patches are not applied. graphs/, records/ and the run logs go.
  - ffmem/v2 (+1): ffm2_ab.sh, which v33/README.md:133 lists as a draft body. store2 missed that line.
- HELD:
  - divack3/evidence: helper divack4 (18:52Z, final 22:30Z) re-judges the dv3-arm routes and, by its brief, finds them
    via research/data/divack3/.
  - static/holdcensus2: FOR-NPNR.md:785 (an open ask to npnr) cites it as its measurement, and npnr/data/hold/ref_hold.sh
    reproduces its tools/run_ours.sh. store2 missed both. It is only 19 files.

## Tier C (unroll8)
- The amendment holds: farm/u8b_t13 and u8b_t18 are left out, and unroll8/local gets -k u8b_t8. The rest is store2's
  -k lists, plus farm/t11 keeping auto/ca_0_0.20.txt (speed/rule/rulefast8/REPORT.md:32 cites it; rulefast8_c is a held
  item).
- Readers: none changed since store2's test (git diff 8e9feae83f..HEAD is empty for assemble_u8m.sh, collect38.sh,
  pin_spec.py, mk_dyn_routes.py, dyn_sta_check.py, restart.sh, mk_board_specs.py, mkspec.sh).
  - No in-flight request or draft reaches unroll8 (walk + varscan).
  - Re-checked here: pin_spec.py on the 35 specs (unroll8/specs, kwin/cpl/specs, suite/board/u8s1) gives byte-identical
    output after `git rm` of all 2,215 tier-C files. It is also identical to store2's before-file.
  - NEG: removing one kept task.txt (local/t1, or farm/t11) changes 1 line each.
  - mk_dyn_routes / dyn_sta_check / assemble_u8m were not re-run: store2's identical-output result carries, because the
    folders, the readers and the kept files are unchanged (mine keep a superset).
- Item 77 re-cut on the v34 refresh's seed-1 routes: this does not add anything that must stay readable, and it removes
  the main reason to keep task dirs whole.
  - The re-cut takes its specs from the refresh's own task dirs, not from unroll8/local or the farm dirs.
  - The current item-77 specs (suite/board/u8s1, unroll8/specs, u8s1_list.txt) are not archived, and pin_spec still pins
    them.
  - The v34 draft wave (wt_v34flow research/data/v34/tasks_build.txt, not yet filed) re-routes lfsrfind u8 s1-s5. So
    the old lfsrfind s2-s4 x8 routes (local/u8b_t8, farm/u8b_t13, farm/u8b_t18) will not ship, and the amendment
    protects routes that v34 replaces.
  - I kept the amendment anyway, because the wave is not filed. C2 (148 + 78 files) is ready for when it has run.
  - Consequence (store2's, unchanged): mk_board_specs.py cannot rebuild a spec from an archived task dir without
    extracting the tar first.

## Reader set (method = store2's, at the current head)
- Literal research/data paths, folder names (relpath and distinctive names) and unique basenames of 8 characters or
  more. Grepped over:
  - HEAD outside the folder, without JOURNAL.md and PROGRAM-HISTORY.md;
  - origin/claude/{audit 9afbf45f19, formal 502e86885a, npnr 29c7f99999}, outside their research/ copies;
  - cluster README;
  - drafts: other helpers' changed or untracked worktree files (dynfair, v34flow, table3, l341b, heldout5, carrydi), and
    $SHARED/helpers/{dynfair, v34flow, dynwave, synth11, racehole, carrydi, land341b, table3, ctlfix, dynbuf4, dyntool,
    divack4, ...}.
  - Matches are boundary-checked. Hits in the folder itself are dropped.
- Static call walk (readscan's method, extended to bare script names and $VAR-built paths): 434 scripts reached from:
  - 61 requests: everything not done (dynbuf_f22a, fofall_a2/a8, selab_ab8, dynbuf_ednarc/f20arc/f22arc/omarc),
    everything submitted since 12-23T00Z (incl. val_dyn_pr5, dynbuf_edn22, f20cr, selab_ab) and store2's 19;
  - 45 tree drafts (requests_NOT_FILED), including v34flow's v34b_*/v34w1* drafts;
  - 98 helper draft files.
  - Every research/data string on a non-comment line was matched against the folders (glob-expanded); variable-built
    paths too.
  - Positive control: the walk from assemble_u8m.sh / pin_spec.py / mk_dyn_routes.py / dyn_sta_check.py / restart.sh
    finds all 15 tier-C folders.
- Audit T274 C1-C5 cites validation/prime_s2_xpin, validation/merge/recut3/landing, validation/README, selab/,
  pipe/phase2/README and headline38/full_v30. None is listed. pipe/phase2 is therefore kept out of OTHER.
- Re-check between 19:10Z and 19:11Z, research e35361f191 (4 commits on, 254 files changed since a22c8cec2d), audit b8ebf1a484, npnr
  d1eb8010b9, new helpers rev2fix / divack4:
  - no listed folder changed;
  - no new request or draft;
  - no new citation (only FOR-NPNR lines already counted).

## Checks run
- Dry runs (above). Harness NEGs:
  - an already-archived folder (speed/over15) is refused ("already in ARCHIVE.tsv");
  - a folder with one modified file is refused.
- Restore round-trips: tar extracted, then diff -r against `git archive HEAD <folder>` gives rc 0 on helper_dynbuf3
  (56), pmarker/out (53), kwin/evidence (253), signoff/sosize/sofast (957) and unroll8/local amended (1,396). One byte
  appended to one extracted file gives rc 1 on each.
- pin_spec tier-C reader test with 2 NEGs (above).

## OTHER: folders over 200 files that a fresh tier-A check accepts (list only)
- signoff/sosize/sofast: removes 919 (results/ + v2/results/).
- signoff/icap: removes 204 (results/ + results_a113/; tests/ stays, station_row.py reads tests/s_credit_check.py).
- speed/gen/stage5: removes 441 (checks/ + checks_5b/).
- Checked and NOT accepted:
  - pipe/phase2: audit T274 C4.
  - dynbuf/dynbuf4: in-flight *arc requests cite its README and classify/lost_count_*.tsv.
  - signoff/R1/ixrow_v2 and benchclk: land34's tools and parts lists, and land341b.
  - signoff/v34*: fresh landing records.
  - suite/board/v16 and v20: ouredge/assemble.sh.
  - suite/board/v14s234: peers cite it.

## Not checked
- origin/claude/cluster beyond status files and README; run-time-built paths beyond the walk / varscan / greps.
- Generic basenames (result.txt, pc_slowmax.txt, ...); JOURNAL / PROGRAM-HISTORY (history).
- dynwave and synth11 had no files yet at 19:0xZ.
- No rebuild or GLS, and mk_board_specs.py was not run.

## Applying it (main session)
- Run archive_list3.txt's TIER B, then TIER C lines in order, at the repo top. Each command re-verifies at the head of
  the moment and prints its own git rm / git add lines and "expect N".
  - For C: the amended unroll8/local line, NOT C2alt.
- Leave HELD and OTHER for later:
  - divack3/evidence after divack4 finishes;
  - holdcensus2 when the npnr hold ask closes.

## Files
- archive_list3.txt: the commands, counts and evidence per folder.
- keep/cmds.txt: tier | folder | args.
- keep/dry_results.txt: one line per dry run.
- keep/requests_walked.txt and keep/drafts_walked.txt: the walk's starts.
- keep/reached.txt.
- keep/pin_spec_{before, after_tierC, neg_t1task, neg_t11task}.txt.
- keep/scratch.tar.xz:
  - bin/ (mkpats, attr, walk, match, varscan, dry, rt, recheck, mklist);
  - dry/ logs;
  - hit tables, walk paths, request states, rd/.
