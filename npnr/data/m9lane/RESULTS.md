# m9's first nextpnr lane under the corner sign-off (12-23)
test_memory_10 s2 (the board spec), research c100d8aad5 (runs/m9/res1a, a clean worktree + build/frontend from runs/m5b/resR1),
tc/m9c 79120653a28420e9 (npnr-m9 56bf4b35, -DRULEC_PY_COMPAT=ON), NEXTPNR_SIZER_INPROC=1; script run_m9lane.sh / lane_m9.sh.
Against M5d's tm_pQ: the same spec and research commit, tc/m5d af4c829c, research's Python size_step.sh every round.

| | tm_m9c (C++ round) | tm_pQ (Python step) |
|---|---|---|
| rounds | 4 ok in-process, 0 fell back | 4 (Python) |
| short | 3 / 1 / 6 / clean 0 | 3 / 1 / 6 / clean 0 |
| up / down / added / removed per round | 3/55/7/118, 1/13/1/15, 2/0/2/0, 0/0/0/0 | the same |
| sizer seconds per round | 10.0 / 10.3 / 10.0 / 9.8 (in-process total 35.7 s) | 395 / 357 / 323 / 272 |
| lane wall (build only, /usr/bin/time) | 179 s (268 s user) | 1547 s (2564 s user) |
| final sdf / fasm | 174ccc1f / 591d6be4 | 174ccc1f / 591d6be4 |
| routed JSON | 57b1bc89; 523ffb8d with tm_pQ's creator line put back | 523ffb8d |

Each round's in-process time splits as: xray SDF 0.3-1.0 s; the rule 8.2-8.8 s wall (the two corners at once, 7.5-8.6 s each, engine CPU
2.2-2.6 s each); race 0.4 s (rounds 3-4); everything else 0.3 s.

cmp_round.py against tm_pQ's round dirs: chains.tsv, status.txt, sizes.vh, sizer.log, negative_sized.tsv, race.txt, racek.txt,
race_pad.txt, specs/, race_lines.txt and summary.txt equal on every round. Its 12 differences:
- 8 are tm_pQ's pruned routed.json / arcs.tsv ("only in B").
- 4 are ca/rule/sizes.vh. Its size lines are identical, but the two header comments name the corner "b1_c1_i0.20" where research's
  corner_audit.py under the sign-off writes "b1_c0_i0" (and the run's path). That is a label slip in the C++ sign-off's header text,
  to fix in the next merge.

## Predictions (PREDICT.txt), scored
- L1 4 ok, 0 fell back: held.
- L2 the same rounds and counts: held.
- L3 the final route byte for byte: held for sdf and fasm. The routed JSON is equal apart from its creator line (the binary's version).
- L4 cmp_round SAME on every readable file: wrong in one file's header text (ca/rule/sizes.vh's corner label); the sizes are equal.
- L5 sizer under 30 s a round (held: about 10 s, 27-40x less), and the lane under 1000 s (held: 179 s, 8.6x less than tm_pQ's).

## What it does not show
One route, one seed, one kernel, compat build. There was no A'j sibling credit on this route, the flow build was not laned, and horner
(the owner's "about a minute" target) has not been run under the sign-off.

# The horner lane: the owner's "about a minute or less" round, met (12-23 22:25-22:35Z)
horner x8 s2 (research's u8s1/horner_s2.spec), research c100d8aad5 (runs/m9/res1a), tc/m9 ff2ee9e35fb32808 (the FLOW build: full precision,
canonical order; its first routed design), NEXTPNR_SIZER_INPROC=1; script run_m9hn.sh, log hn.log.
- **rc 0, 5 ok in-process, 0 fell back.** Rounds: short 60 / 17 / 22 / 2 / clean 0. The final round's verdict is CLEAN at both corners;
  the earlier rounds' NOT CLEAN verdicts are the sized rows those rounds then lengthened.
- **The in-process round:**

| round | total | rule (both corners at once) | slow corner (engine cpu) | fast corner (engine cpu) | xray SDF | race |
|---|---|---|---|---|---|---|
| 1 | 57.1 s | 56.6 s (cpu 109.8) | 52.0 s (41.1) | 55.2 s (43.7) | 2.9 s | - |
| 2 | 46.2 s | 45.6 s | 42.8 s (32.4) | 44.3 s (32.6) | 2.3 s | - |
| 3 | 46.0 s | 43.7 s | 42.5 s (31.5) | 42.1 s (31.6) | 1.8 s | 1.7 s |
| 4 | 47.2 s | 44.9 s | 43.6 s (33.0) | 43.2 s (32.1) | 1.7 s | 1.8 s |
| 5 | 47.7 s | 45.3 s | 43.6 s (32.5) | 44.0 s (32.6) | 1.6 s | 1.8 s |

- **The lane:** 567 s wall (871 s user) for synthesis, five place-and-route passes and five rounds. Final sdf 2b433cc1, fasm d8fe3629,
  bench clock 83.47 MHz.
- **For scale:** M7b's band round (research a3cb05fa07, one corner rule, tc/m7bc) on the same spec took 32-51 s a round. The sign-off,
  with two corners and C / Ch / S, adds about 25 %. Research's Python sign-off step was not run on horner; on countloop it takes about
  800 s a corner.
- **Where the time goes:** per corner about 32 s of engine CPU (sensitivities 28 s) and about 11 s outside the engine. The two corners
  run on two cores; on one core the round would take about 90 s.
- **Predictions:**
  - H1 held.
  - H2 held: 46-57 s, inside 30-90 s.
  - H3: no sized row below slack in the final round, as predicted. The residue count does not apply: m9 does not have v34b's tolerance yet
    (it comes with the v34b merge).
- **Not shown:** no Python reference on this route at c100d8aad5, so its sizes are judged only by its own verdicts. One seed.
