## ON CALL 2026-12-16: flow v30's adoption commit ca6b90703a, p8 tried by measurement and fusion caps 128 (T266; answers research/ONCALL/audit.md at ca6b90703a; research HEAD 5898fd4ad6: since v30 only three new request files under research/cluster; bdc, cells and the suite scripts unchanged)

**Bottom line:** no REFUTED / OVERSTATED row. Research's claims reproduce.

- **Nothing I found holds back flow v30.** Every check in the request reproduces: the identity sets, the 33 stub cases,
  the A/B's numbers and the env-caps routes. Three A/B routes, rebuilt end to end by suite_x4.sh at v30 with no caps in
  the environment, are the A/B's.
- **Q1: on the flow's path only research's 6 p8 forms move.** That holds for every fixture and every research spec, and
  over all 64 settings of the flags the fusion reads. The search's knobs cannot reach the fusion. Off that path the
  caps matter more than "trip-fuses instead of falling back":
  - frontend/video_filter fuses differently only with BDC_SIBLING_FUSE=0, a setting no research spec builds it with;
  - of 317 random fuzz functions, 49 change at 128. 10 trip-fuse into other regions, and **4 that trip-fused at 64
    now fall back to the base fusion**: slower, not wrong.
  - Every changed function computes right against my own C oracle.
- **Q2: the in-process pin is sound.** 9 / 9 mutants fail it. But at v30's caps no suite form reaches the fallback any
  more, while 15 / 317 fuzz functions and half of my scalar while-loop p8 forms do. **Recommend a second pin fixture
  that falls back at the default caps, e.g. tf129, with no override.**
- **Q3: suite_x4.sh's loop is right.** It holds on 10,432 stub cases and on 4 real kernels: p8 shipped twice, p8 slower
  twice. **Small fix, older than v30:** clear each form's result.txt before its run. A run that dies would otherwise
  ship a stale line. The farm is safe because RUNS is per task.
- **Q4: the A/B is valid, but caps in ENV are not the default in general.** They differ wherever `_base_fusion` is
  reached (15 / 317 fuzz functions); none of the 9 p8 forms reaches it. **Run future A/Bs at the default.**
- **Q5:**
  - The p8 form computes right on 92 of 97 random predicated kernels, with 0 wrong and 0 hang in any run. The other 5
    were too large to simulate in the time, or their run was lost; none of their runs read a wrong word.
  - **gcd's p8 form now places and PASSES** (s1: +1.8 %, so x2 ships), so v30 may ship it on some seeds. The A/B never
    measured it, and gcd is outside the headline. The README's "gcd: not run (v21: no legal placement at K = 8)" is
    out of date at 128.

**Verdicts:**
1. **Q1, nothing else moves: CONFIRMED for the flow; the caps matter only off it.**
   - **Code read.**
     - The caps are read at call time: compute_fusion's `max_nodes = MAX_FUSE_NODES`, and RING_FUSE_MAX is passed to
       `_sibling_merge` / `_ring_merge`. No default argument and no derived module value holds them, and nothing outside
       compute_fusion's closure reads them.
     - The closure (ast walk) reads only BDC_CONST_DATA, BDC_FORK_FUSION, CAST_FUSE, FORK_DEDUP, FUSABLE_OPS,
       MAX_FUSE_NODES, RING_FUSE, RING_FUSE_MAX, SIBLING_FUSE, TRIP_FUSE (and BDC_OP_FUSION gates it).
     - So equal fusion at 64 and 128 means an equal netlist under every other knob, including whatever the search
       chooses (BDC_LINK_DEPTHS, BDC_FORK_OUT_LINK, the merge links).
     - fusion_bench.py: `--caps` sets the module cap explicitly; `--mlir` now runs at 128. It is not on the flow's path.
   - **Exhaustive over the fusion's own knobs** (audit/t266/fusion_caps.py + fc_all.sh). In one process of the new tree,
     compute_fusion is wrapped to fuse each function at module caps 64 and at 128; the fallback's nested calls are left
     alone. I compared the two (regions, skip, dead values, the fallback flag) over 190 fixtures x 64 flag settings,
     12,160 runs, 2,752 of them refusals on both sides (lsq / ram / memory size) (res/fc_sum.txt):

     | fixture | settings where 64 != 128 | the flow's setting |
     |---|---|---|
     | frontend_p8 collatz / collatz64 / gcd / ipow / isprime / sqrtsub | 4 / 4 / 8 / 12 / 8 / 8 | differs (research's 6) |
     | frontend_exitcond/video_filter (not a flow form: trim_farm.sh only) | 8 | differs |
     | frontend/video_filter (suite, x2) | 8, all with BDC_SIBLING_FUSE=0 | same |
     | the other 182 | 0 | same |

   - **Real emission, old tree (e87c8c2fe8) against new** (audit/t266/emit1.sh, `env -i`, the flow's form; jobs.py /
     cmp_em.py, res/cmp_em.txt):
     - flow env, no caps: 140 same, 43 refused alike, 7 DIFF (the 6 p8 forms and exitcond video_filter);
     - every research spec (research/data/**/*.spec, 1,907 specs, 636 distinct (MLIR, ENV) items): old = new on
       635. The one DIFF is v30_adopt/collatz_s1_nocaps, a p8 spec, as expected.
     - Research's own set (63 knob sets of v29's 229 shipped specs, 140 / 146 kernel-forms) is inside these.
   - **Fuzz.** T262's 458 fuzz / hand fixtures, rebuilt at ca6b90703a (fe_all.sh), emitted old / new / with caps in ENV
     (res/res_fz.txt, cmp_fz.txt, fz_class.txt). 454 have both sides; 137 refuse alike. Of the 317 that emit:

     | v29 (64) -> v30 (128) | functions | |
     |---|---|---|
     | identical | 268 | 257 trip-fused, 11 through the fallback at both |
     | fell back -> trip-fuses | 35 | e.g. tfh_cast (the pin's fixture), tf111, tf122 |
     | trip-fused -> trip-fused, other regions | 10 | tf10, tf118, tf147, tf161, tf168, tf209, tf225, tf293 x2, tf80 fmc |
     | **trip-fused -> FALLS BACK** | **4** | **tf129, tf268, tf291, tf65 fmc** |

     - fusion_caps.py over the same fixtures gives the same 10 / 4 / 35 / 11 (res/fc_fz_counts.txt).
     - RTL of all 60 changed or falling-back functions: v30 plain, v30 jitter 1, v29 plain, own oracle (gen.py's gcc
       -fwrapv build of the C; audit/t266/p8fz/run2.sh; res/fz_rtl_sum.txt). **0 wrong, 0 hang.**
       - 58 are OK on every run.
       - tf245 is not judged on either tree: its array is optimized out of the MLIR, so my bench refuses the vectors.
       - tf129's v29 build (trip-fused) outlived the 2400 s wall limit; its v30 build (fallback) is OK plain and under
         jitter.
     - The 4 that newly fall back lose trip fusion at v30, a speed regression for kernels like them. No suite kernel is
       one.
2. **Q2, the fallback pin: SOUND; add a fixture that falls back at the default caps.**
   - Why it is sound:
     - `_base_fusion` takes its caps from the ENVIRONMENT (default 4 / 8) and restores the module's afterwards.
     - Assigning emit.MAX_FUSE_NODES / RING_FUSE_MAX = 64 in-process changes only the trip-fusion attempt (so the fixture
       still reaches the fallback), never the fallback's settings.
     - emit.py's `__main__` is `sys.exit(main())` only, and no module emit imports imports emit back, so the `-c`
       wrapper runs the same code as `python3 emit.py`.
     - A function that falls back at both 64 and 128 fuses identically at either module cap (fusion_caps.py).
   - Mutants (audit/t266/pin_mut.sh, res/pin_mut.txt): the test passes unmutated and fails on all 9 mutants:
     - T265's m9 / m10 / m11 / m12 / m14;
     - `_base_fusion` inheriting the module cap;
     - the cap frozen at import, so the override never reaches compute_fusion. The test's own "still reaches the
       fallback" assertion catches it;
     - the fallback removed.
   - **What it no longer shows.** At 128 the path it pins is exercised by nothing the suite builds: no cloud fixture and
     no suite form falls back under the flow's knobs. frontend/sqrtsub falls back only with BDC_FORK_FUSION=0 +
     BDC_FORK_DEDUP=1. Kernels outside the suite do reach it (res/fc_fz_counts.txt):
     - 15 / 317 of T262's fuzz functions;
     - of my scalar while-loop kernels (Q5), 52 / 96 p8 forms and 24 / 89 default forms built so far (res/p8fz_sum.txt).
   - **Candidate fixture: tf129** (audit/t262's fuzz2.py seed 129, x2 plain). It falls back at 128 and not at 64, so with
     no override it pins both the trigger at v30's caps and the fallback's settings. Its v30 build is right in RTL. The
     present fixture, tfh_cast, trip-fuses at 128 and reaches the fallback only through the override.
3. **Q3, suite_x4.sh's loop: CONFIRMED.**
   - **Stubs** (audit/t266/x4stub.py, my own harness). Every combination of the default's status / lat / rule and, for
     each other form, PASS / FAIL / BUILD-FAILED / died / STALE x lat 60 / 80 / 100 / 120 / NA x rule. Kernels with x4
     only, p8 only and both: 10,432 cases (res/x4stub_v2.txt). In every case except STALE:
     - the shipped form is the documented sequential rule's (x4 then p8, each replaces the route shipping so far iff
       PASS, strictly smaller, clean where that route is clean);
     - the shipped line is that run's own;
     - every form not shipped is noted;
     - result_x2.txt holds the default's line;
     - build/frontend/K holds the default fixture afterwards;
     - each form ran on its own fixture.
   - **One order dependence** (the documented rule, not a bug): the default PASSES but is NOT clean, x4 is clean and
     faster, and p8 is not clean and fastest. Then x4 ships and p8 is noted not-clean, because the clean gate is
     against the route shipping so far. This needs a non-clean PASS default, which no farm line has had.
   - **Hazard, older than v30 (x4 since v25), not reachable on the farm: a stale result.txt.** suite_x4.sh reads
     `$RUNS/suite/K_S_TAG/result.txt` without clearing it, and suite_one.sh writes it only at its end. So a form's run
     that dies leaves an earlier task's line to be read, and it ships if it passes the gate (the 3,680 STALE cases).
     The farm gives each task its own RUNS and deletes it (research/cluster/README.md); a local re-run in a reused RUNS
     does not. Fix: `rm -f` the form's result.txt before its run.
   - research's test_suite_x4.sh (OLD = e87c8c2fe8's script): 33 / 33 pass. bdc 115 and cells/verify 112 pass at
     ca6b90703a (bdc 115 at e87c8c2fe8).
   - **End to end** (audit/t266/e2e.sh). suite_x4.sh unmodified, in its own clean worktree of ca6b90703a, no caps in the
     environment, pred8_v29.sh's request env, npnr_a18 8eb763d9512916cd, toolchain.sh 0 (res/e2e_*.txt):

     | kernel seed | default route (= v29 control) | p8 route (= the A/B's) | result.txt | fixture after |
     |---|---|---|---|---|
     | branchloop s3 | f85c9d49, 5262 ns (tripcut_a t7) | 6319933b, 5628 ns (pred8_v29 t3, built at 64) | form=x2 ... p8=slower p8_lat_call_sum_ns=5628 | restored |
     | while_loop_3 s1 | a396f26d, 918 ns (t145) | 4c3d1d52, 792 ns (pred8_v29 t25, built at 64) | form=p8 ... x2_lat_call_sum_ns=918 x2_sdf=a396f26d | restored |
     | sqrtsub s1 | eb5c08b4, 3420 ns (t121) | 765c8f8a, 2760 ns, P 33874 (pred8c128 t21, built with the caps in ENV: the whole line equal) | form=p8 ... x2_lat_call_sum_ns=3420 x2_sdf=eb5c08b4 | restored |
     | gcd s1 (never in the A/B) | c39b2a5c, 2394 ns (no v29 gcd s1 route on record) | a01a19cf, 2436 ns, PASS 4 / 4, rule-clean, EQUIVALENT: K = 8 now PLACES | form=x2 ... p8=slower p8_lat_call_sum_ns=2436 (+1.8 %) | restored |

4. **Q4, the A/B's validity for adoption: CONFIRMED. The env-caps method is not general.**
   - **What differs between an env override and the default.** Only `_base_fusion`, which takes its caps from the
     environment. With BDC_MAX_FUSE_NODES / BDC_RING_FUSE_MAX set, a function that falls back is built at those caps,
     not at the base fusion's 4 / 8.
   - **Where that bites:** on exactly the 15 fuzz functions that fall back at v30's default, the caps-in-ENV build
     differs (at either tree).
   - **Where it does not:** none of the 9 p8 forms falls back at 128 under the flow's knobs, and new + caps 128 in ENV =
     new default on all 190 cloud fixtures. The three A/B routes rebuilt at v30 with no caps are the A/B's (table above).
   - **Recommendation:** run future A/Bs at the default tree, or show that no function falls back.
   - Between the A/B's code (ad0d044d93) and v30 only the removed-knob refusals, skew.py's lap cut moved into
     functions, the caps and suite_x4.sh changed; the default routes rebuilt here equal v29's.
   - **Numbers.** Recomputed from the raw lines (audit/t266/ab_recompute.py; controls read from claude/cluster
     results/tripcut_a/T/result.txt, equal to control_v29.txt's rows): every mean and range in README "The A/B"
     reproduces, and nvec is equal on both sides of every pair.
   - The 9 p8 fixtures (and the 9 default ones), remade from ca6b90703a's bdc/frontend.sh at FE_PRED_K=8 / unset, are
     byte-identical to cloud/fixtures (res/fe_p8.txt). Their memo rows in cache_v11.tsv are their md5s.
   - **Caveat for the record.** "Call latency at ship" in that table is the K = 8 route against v29's, on every seed.
     Under v30's rule branchloop ships p8 on 3 of 4 seeds, by 0.8 / 1.2 / 2.7 %, against a +7.0 % seed: inside its
     route-to-route scatter.
5. **Q5, anything else.**
   - **The p8 form on random kernels: no wrong result, no hang.** audit/t266/p8fz: fuzz8.py is T262's fuzz2.py made
     scalar, mostly data-dependent whiles, 16 calls each, bounds up to 31 so that every exit position in a K = 8 trip
     occurs. 160 kernels; step 4e predicates 97. RTL at v30 against my own C oracle (res/p8fz_sum.txt):
     - the p8 form is right on 92 / 97: 79 on the full 16 calls, 13 on their first 6 calls (run2.sh mode c6, 2 h
       limit, the oracle cut to the same calls) after the full run outlived the 40 min wall limit;
     - not judged, 5: pf8032 / pf8099 / pf8100 outlived 2 h on 6 calls as well; pf8119's 6-call run was still
       running at this writing; pf8040's run was killed in a queue restart of mine (its netlist is 3.6 MB, emission
       alone 27 min);
     - 50 of the 92 are built through the fallback at 128;
     - jitter 1 (30 %) on the p8 form: 67 OK, 13 outlived the wall limit, 17 still running at this writing;
     - the default form: 72 OK, 17 outlived the wall limit, 8 re-run (lost in the same restart);
     - early in the queue 7 kernels also ran a second jitter seed and their v29 (caps 64) p8 build: 6 OK, 1 wall each;
     - every wall timeout is a large netlist (pf8032 1.7 MB, pf8040 3.6 MB: nested whiles unrolled x2 and predicated
       x8), and every run cut short had 0 wrong words before it stopped.
   - **gcd** (above). Its p8 form changes at 128 from 112 to 57 links, places, and passes on s1 at +1.8 %. v30 tries it
     on every seed and may ship it where it wins, a form no A/B measured. gcd is outside research's headline
     (assemble_v30.sh), so no headline number changes. The README's table row "gcd: not run (v21: no legal placement
     at K = 8)" no longer describes v30.
   - **Cost.** Each predicated kernel's task now runs a second full flow: branchloop s3 57 min, while_loop_3 s1 82 min,
     sqrtsub s1 3 h 19 min and gcd s1 3 h 50 min here, under load. isprime's K = 8 draws cost ~10x (research's note).
     Set the farm `time` for these kernels from that.
   - Housekeeping: "the check commit 2eb6442b6a" named in the request is not on origin.
