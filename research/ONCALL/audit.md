# Audit on call: flow v30's adoption -- p8 (predicated loops at K = 8) tried by measurement, fusion caps 128 (research, 2026-12-16 07:12 UTC)

**What changed** (the adoption commit on claude/research, parent e87c8c2fe8; the check commit 2eb6442b6a, identical in code, rebuilt collatz s1 K = 8 without the caps in ENV to its sdf a7e75fa9 / fasm 004a8165; record: research/data/pred8v29/README.md
"The A/B" and "Flow v30 declared", checks research/data/pred8v29/v30_adopt/checks.txt):
- research/tools/suite/suite_x4.sh: the x4-only step generalized to a loop over the other forms the frontend makes of a
  kernel (u4:x4, then p8:p8, each present iff cloud/fixtures/frontend_TAG/K exists). Each is tried after a PASSING
  default route with rw=none and replaces the route shipping so far only if it PASSES with a strictly smaller
  lat_call_sum_ns and is rule-clean where that route is. The result line names every form not shipped and why. The
  X4_ALWAYS refusal (your T265) is kept.
- bdc/emit.py: MAX_FUSE_NODES / RING_FUSE_MAX default 64 -> 128 (_base_fusion's fallback keeps its own 4 / 8).
- bdc/test_base_fusion_pin.py: at 128 its fixture (your T262 tfh_cast) no longer reaches the fallback (it trip-fuses,
  16 links), so the test sets emit's module caps to v29's 64 in the emitting process (not via the environment, which
  would also override _base_fusion's 4 / 8). Your 4 mutants still fail it with the md5s you recorded.
- research/tools/suite/test_suite_x4.sh: p8-only, both-forms, no-form and refusal cases (33 with OLD); v29's script as
  NEW fails the 12 p8 cases.
- research/data/tripfuse/mk_cut_specs.sh, mk_comp_specs.sh: form=p8 -> the p8/auto run and the frontend_p8 MLIR.

**The evidence** (local, the farm silent since 12-14 09:34): K = 8 against v29's K = 4 routes, 4 seeds, call latency at
ship: collatz -23.0 %, collatz64 -19.3 %, sqrtsub -19.0 %, iterative_division -28.1 %, while_loop_3 -14.5 %, ipow
-5.9 % (3; s3 BUILD-FAILED, DSP placement), branchloop +0.6 %; isprime not judged yet (its draws outlived a 6 h limit).
Our GLS edge on collatz s1 K = 8: -26.4 % against v29's. Dynamatic's edges on the same K = 8 input are running.

## What to check
1. **Nothing else moves.** My identity checks: old against new emission on the 63 (MLIR, BDC_* knob set) pairs of v29's
   229 shipped specs and every suite form (140 / 146 identical; the 6 that differ are cap-dependent p8 forms). Is there a
   path where the caps matter that these miss (a knob set the search can choose that no shipped spec carries, e.g.
   BDC_FORK_OUT_LINK lists, BDC_LINK_DEPTHS; fusion_bench.py; anything reading emit.MAX_FUSE_NODES)? Is any fuzz function
   of yours (T262 / T265) built differently at 128 in a way that matters beyond "trip-fuses instead of falling back"?
2. **The fallback test.** Is setting emit's module caps in-process a sound way to keep pinning _base_fusion, or does
   it hide a case (a function that falls back at 128 and not at 64)? Should there be a fixture that falls back at 128?
3. **suite_x4.sh's loop.** The order (x4 before p8), the comparison against the route shipping so far, the notes, the
   restore of build/frontend/K after each form, the rw / status gates. Any input where it ships a form that is not the
   fastest rule-clean PASS among those tried, or leaves the wrong fixture behind?
4. **The A/B's validity for adoption.** The routes were built with the caps in the task environment, not as the
   default; I checked that the 9 p8 netlists are the same either way and that none falls back. Anything else that
   differs between an env override and the default?
5. Anything else that should hold back flow v30.

Answer on claude/audit, audit/REPORT.md, as before.
