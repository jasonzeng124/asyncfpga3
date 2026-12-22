# The rule (corner_audit.py) under a profiler (owner 2026-12-21 21:20 UTC, "profile corner_audit.py, move its hot loop out of Python, make it incremental")

A helper of the research agent made this, 2026-12-21 21:3x-23:0x UTC. The working copies (rounds/, chk/, bq/: 2.3 GB) are
in /tmp/bot/speed/rule/ and were not kept. Nothing in the tree was changed and nothing was adopted. Rebuilds used
npnr_a18 8eb763d9512916cd, and toolchain.sh passed.

## Already landed vs not
- In the flow since v21: CA_FAST, rulefast, walkc, rule3-5 and rule6.
- Not landed: npnr's two levers from 12-07, a fork-local front cache (~5 %) and several sensitivity runs per fork (up to
  15 %).
- Nothing carries work from one sizer round to the next.

## Profile (prof/)
- usqrt s1 round 1, band 0.31, old code, 72 s CPU:
  - the parent spends 83 % of its wall in wait3;
  - verify forks run one at a time whatever CA_JOBS is (35 % of child time in round 1);
  - **45 % of all fork time is one generator in rule A'`s foreign()**: the same lookup repeated once per peer, 8.95 M
    lookups.
- horner s2 x8, sampled on 15 forks: check_bundled 20 % (not memoized, ~100 calls a fork), foreign() 14 %, median_hop
  6 %.

## Repeat across sizer rounds (repeat/repeat.txt)
| rounds | corner-SDF arcs identical | constraint rows identical | per-line sensitivity identical |
|---|---|---|---|
| r1 -> r2 | 98-99 % | 6-10 % | 0-2 % |
| r2 -> r3 | >= 99.4 % | 68-72 % | 58-68 % |
| r3 -> r4 | >= 99.9 % | 72-77 % | 74-83 % |
| r4 -> r5 (horner) | 99.98 % | 98 % | 99.5 % |

Each round still costs the same: horner takes 929-1378 s a round. Reuse across rounds is not a quick change:
- ca_fast's memo keys fingerprint the whole graph, so no entry survives a round;
- forks record no read sets;
- tighten.main's rule sections, about half of a fork, are not memoized per constraint.

## Prototype rulefast7 v3 (rulefast7_v3.patch, sha256 04acc999c5263bdf; corner_audit.py + ca_fast.py only; applies to 306cab2d5e)
1. foreign() and the A'm list look each walk table up once per source instead of once per peer.
2. check / check_bundled become memo composites, as upstream_data_lag already is.
3. Each cell's output-pin list is built once per graph topology, instead of rescanning every pin at each site in each
   fork.

**Check (ruleval.sh's comparison on each round's own rule inputs; results.tsv, chk_outs.txt):**
- SAME (9 files + stdout) at both bands on all 5 inputs: usqrt r1 / r3, fibcall r1 / r3, horner x8 r4.
- Also SAME with CA_JOBS=2.
- The rerun of the old code reproduces the sizer's own outputs byte for byte.
- Negative control (negctl_memokey.patch, the memo key collapsed): DIFFERENT on 7 files.

**CPU (user + sys) before -> after:**

| route | before | after | ratio |
|---|---|---|---|
| usqrt | 246 s | 158 s | 0.60-0.67 |
| fibcall | 467 s | 380 s | 0.77-0.85 |
| horner x8 | 1954 s | 1287 s | 0.66 |
| total | 2667 s | 1825 s | **0.684** |

Wall is noise here (load 60-88), so CPU is the measure.

## What this does not show, and next
- Not checked on the 61 routes plus the x4 / x8 routes, or in the knife-edge environment: that is the bar before landing
  (ruleval.sh on every route).
- Expected task-wall saving: ~5-14 %, because the rule is 14-41 % of task wall. The rule alone cannot give 2-3x on a task.
- Next levers, in the helper's order:
  - tighten.walk to C, as walkc did for skew.walk: after v3, horner's serial base run is ~30 % of rule CPU, and
    tighten.walk is ~60 % of that;
  - skew.path_to in rule A'j (18 % of fork time after v3);
  - an exact incremental median_hop;
  - reuse across rounds: content-addressed memo keys with per-pin validity, plus read sets in forks. Late rounds would
    then recompute only around the 0.05-0.2 % of pins that change.

## rule_walk (2026-12-22, helper; walk/README.md): tighten.walk's longest walks without re-expansions -- exact, but small
- Brief: rule_inc's side finding (longest walks 8x their shortest twins, 65 of 89.5 s of horner x8's walk CPU) was
  measured when tighten.walk was Python. On v3 + rulefast8_c (C) the re-expansion is still there (8.0 expansions a pin on
  horner r4's confined longest walks) but costs 1.3-1.5 s a horner x8 round, ~0.3 % of the rule.
- walk/rule_walk.patch (sha256 a6da174ac5990357, _walkc.c only, after rulefast8_c): a longest twalk is made by one
  breadth-first pass (the table's order) and one topological pass (its values) when its graph is acyclic (arcs back into
  a stop start handled as the loop does); the old loop otherwise. Measured per call (self-check build, 6 inputs, 41 116
  longest twalks, 0 differing pins): horner x8 -0.86 to -0.88 s a round; usqrt -4 to -14 ms; fibcall +41 ms.
- Check: bar rows walk/rows/ (every file + stdout, OLD = v3 + c vs NEW, 11 kept rounds x 2 bands; knife-edge on 8 rounds;
  local farm task 5 SAME); unit tests 64 000 random walks 0 bad; negative controls fail (+1 ps: DIFFERENT end to end).
- Not done: skew.walk's longest levels (13 s a horner round): their predecessor tie-break depends on the loop's whole
  order of work; the exact version (only tie-free levels) is a net loss (walk/dropped/). The walks' real cost now is
  building skew.walk's per-level dicts in the forks (62 s of 441 s on horner r4 0.31). Request walk ->
  research/cluster/requests/ruleval_walk.sh prepared, NOT filed.
