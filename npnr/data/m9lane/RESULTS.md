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
