## ON CALL 2026-12-16: flow v30's adoption commit ca6b90703a, p8 tried by measurement and fusion caps 128 (T266; answers research/ONCALL/audit.md at ca6b90703a; research HEAD 2b22f4a8e7, flow code unchanged since)

**INTERIM (2026-12-20 03:4x UTC): the fuzz emission, the p8 fuzz and two end-to-end runs (sqrtsub s1, gcd s1) are still
running. Everything below is measured; the pending lines say so.**

**Bottom line (so far):**
- **Nothing else moves: CONFIRMED on the flow's own path.** Old (e87c8c2fe8, caps 64) against new (ca6b90703a, 128),
  no caps in the environment, flow env:
  - every cloud/fixtures fixture (190) emits identically, except research's 6 cap-dependent p8 forms and one fixture
    that is not a flow form (frontend_exitcond/video_filter, read only by trim_farm.sh);
  - all 636 distinct (MLIR, ENV) items of every research spec (research/data/**/*.spec, 1907 specs) emit identically,
    except one p8 spec (v30_adopt/collatz_s1_nocaps, expected).
- **The caps matter off that path.** Over the 64 settings of the six flags the fusion reads, frontend/video_filter (a
  suite kernel, x2) fuses differently at 64 and 128 under 8 of them, all with BDC_SIBLING_FUSE=0. No shipped spec or
  request sets that. The search's own knobs (BDC_LINK_DEPTHS, BDC_FORK_OUT_LINK, the merge links) cannot reach the
  fusion: compute_fusion's call closure does not read them.
- **The A/B's env override equals the default** on all 190 fixtures and on the specs that carry the caps. Three of
  the A/B's routes, rebuilt end to end by suite_x4.sh at v30 with no caps in the environment, are the A/B's routes byte
  for byte (sdf).
- **suite_x4.sh's loop does what its header says.** That holds on 10,432 stub cases and on 3 real kernels: p8 shipped,
  p8 slower, and x2 shipped. There is one hazard, older than v30 and not reachable on the farm (a stale result.txt).
- **The fallback pin is sound but pins a path the suite no longer takes.** At 128 no cloud fixture falls back under the
  flow's knobs, but random scalar kernels do. Recommend a second pin fixture that falls back at the default caps, with
  no override.
- Pending: whether any fuzz function is built differently at 128 in a way that matters (458 fixtures, emission running)
  and whether the p8 form computes right on random kernels (97 predicated fuzz kernels, RTL against my own C oracle,
  running; every finished run so far OWN-OK).

**Verdicts:**
1. **Q1, nothing else moves: CONFIRMED for the flow; the caps matter only off it.**
   - **Code read.**
     - The caps are read at call time: compute_fusion's `max_nodes = MAX_FUSE_NODES`, and RING_FUSE_MAX is passed to
       `_sibling_merge` / `_ring_merge`. No default argument and no derived module value holds them, and nothing outside
       compute_fusion's closure reads them.
     - The closure (ast walk) reads only BDC_CONST_DATA, BDC_FORK_FUSION, CAST_FUSE, FORK_DEDUP, FUSABLE_OPS,
       MAX_FUSE_NODES, RING_FUSE, RING_FUSE_MAX, SIBLING_FUSE, TRIP_FUSE (and BDC_OP_FUSION gates it).
     - So equal fusion at 64 and 128 means an equal netlist under every other knob, including whatever the search
       chooses.
     - fusion_bench.py: `--caps` sets the module cap explicitly; `--mlir` now runs at 128. It is not on the flow's path.
   - **Exhaustive over the fusion's own knobs** (audit/t266/fusion_caps.py + fc_all.sh). In one process of the new tree,
     compute_fusion is wrapped to fuse each function at module caps 64 and at 128; the fallback's nested calls are left
     alone. I compared the two (regions, skip, dead values, the fallback flag) over 190 fixtures x 64 flag settings,
     12,160 runs, 2,752 of them refusals on both sides (lsq / ram / memory size) (res/fc_sum.txt):

     | fixture | settings where 64 != 128 | the flow's setting |
     |---|---|---|
     | frontend_p8 collatz / collatz64 / gcd / ipow / isprime / sqrtsub | 4 / 4 / 8 / 12 / 8 / 8 | differs (research's 6) |
     | frontend_exitcond/video_filter (not a flow form) | 8 | differs |
     | frontend/video_filter (suite, x2) | 8, all BDC_SIBLING_FUSE=0 | same |
     | the other 182 | 0 | same |

     No fixture falls back at 128 and not at 64. frontend/sqrtsub falls back at both, only with BDC_FORK_FUSION=0 +
     BDC_FORK_DEDUP=1.
   - **Real emission, old tree against new** (audit/t266/emit1.sh, `env -i`, jobs.py / cmp_em.py, res/cmp_em.txt):
     - flow env, no caps: 140 same, 43 refused alike, 7 DIFF (the 6 p8 forms, exitcond video_filter);
     - old + caps 128 in ENV = new default on all 190, and new + caps 128 in ENV = new default on all 190;
     - every spec: old = new on 635 / 636; specs with caps in ENV = the same spec with them stripped.
   - **Fuzz** (T262's 458 fuzz / hand fixtures rebuilt at ca6b90703a; old / new / env-caps emission): PENDING.
2. **Q2, the fallback pin: SOUND; add a fixture that falls back at the default caps.**
   - Why it is sound:
     - `_base_fusion` takes its caps from the ENVIRONMENT (default 4 / 8) and restores the module's afterwards.
     - Assigning emit.MAX_FUSE_NODES / RING_FUSE_MAX = 64 in-process changes only the trip-fusion attempt (so the fixture
       still reaches the fallback), never the fallback's settings.
     - emit.py's `__main__` is `sys.exit(main())` only, and no module emit imports imports emit back, so the `-c`
       wrapper runs the same code as `python3 emit.py`.
     - A function that falls back at both 64 and 128 fuses identically at either module cap (fc above).
   - Mutants (audit/t266/pin_mut.sh, res/pin_mut.txt): the test passes unmutated and fails on all 9 mutants:
     - T265's m9 / m10 / m11 / m12 / m14;
     - `_base_fusion` inheriting the module cap;
     - the cap frozen at import, so the override never reaches compute_fusion. The test's own "still reaches the
       fallback" assertion catches it;
     - the fallback removed.
   - **What it no longer shows.** At 128, no cloud fixture and no suite form reaches the fallback under the flow's knobs,
     so in v30 the path it pins is exercised by nothing the suite builds. Random scalar kernels do reach it at 128:
     pf8001's default form and pf8002 / pf8008's p8 forms, fb 1 at the new tree. A fixture like that, emitted with no
     override, would pin the fallback as the default flow reaches it. Count over all fuzz forms: PENDING (fc_fz.txt).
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
   - **End to end** (audit/t266/e2e.sh). suite_x4.sh unmodified, in its own clean worktree of ca6b90703a, no caps in the
     environment, pred8_v29.sh's request env, npnr_a18 8eb763d9512916cd, toolchain.sh 0:

     | kernel seed | default route (= v29 control) | p8 route (= the A/B's) | result.txt | fixture after |
     |---|---|---|---|---|
     | branchloop s3 | f85c9d49, 5262 ns (tripcut_a t7) | 6319933b, 5628 ns (pred8_v29 t3, built at 64) | form=x2 ... p8=slower p8_lat_call_sum_ns=5628 | restored |
     | while_loop_3 s1 | a396f26d, 918 ns (t145) | 4c3d1d52, 792 ns (pred8_v29 t25, built at 64) | form=p8 ... x2_lat_call_sum_ns=918 x2_sdf=a396f26d | restored |
     | sqrtsub s1 | eb5c08b4, 3420 ns (t121) | PENDING (A/B: 765c8f8a, 2760 ns, built at 128 in ENV) | PENDING | |
     | gcd s1 (never in the A/B) | PENDING | PENDING | PENDING | |
   - research's test_suite_x4.sh (OLD = e87c8c2fe8's script): 33 / 33 pass.
4. **Q4, the A/B's validity for adoption: CONFIRMED so far.**
   - The env override and the default differ only inside `_base_fusion`, which reads the environment. None of the 9 p8
     forms reaches it at 128 under the flow's knobs.
   - New + caps 128 in ENV = new default on all 190 fixtures.
   - The routes rebuilt at v30 with no caps are the A/B's (table above).
   - Between the A/B's code (ad0d044d93) and v30 only the removed-knob refusals, skew.py's lap cut moved into
     functions, the caps and suite_x4.sh changed; the default routes rebuilt here equal v29's.
   - **Numbers.** Recomputed from the raw lines (audit/t266/ab_recompute.py; controls read from claude/cluster
     results/tripcut_a/T/result.txt, equal to control_v29.txt's rows): every mean and range in README "The A/B"
     reproduces, and nvec is equal on both sides of every pair.
   - The 9 p8 fixtures (and the 9 default ones), remade from ca6b90703a's bdc/frontend.sh at FE_PRED_K=8 / unset, are
     byte-identical to cloud/fixtures (res/fe_p8.txt). Their memo rows are their md5s.
   - **Caveat for the record.** "Call latency at ship" in that table is the K = 8 route against v29's, on every seed.
     Under v30's rule branchloop ships p8 on 3 of 4 seeds, by 0.8 / 1.2 / 2.7 %, against a +7.0 % seed: inside its
     route-to-route scatter.
5. **Q5, anything else:** PENDING (the p8 fuzz; gcd's p8 form, which v30 tries and the A/B never built at 128: its
   emission changes from 112 to 57 links; isprime's K = 8 draws cost ~10x, as research says).
