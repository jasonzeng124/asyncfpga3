# rule3: three more exact speed-ups of the sizing rule, on top of walkc

## The change
- `rule3.patch` (sha256 c85ec373c75bcca2), against research ac68a55a1b + `npnr/data/walkc/walkc.patch`.
- It touches:
  - `cells/verify/_walkc.c`
  - `research/tools/ca_fast.py`
  - `research/tools/corner_audit.py`
  - `cells/verify/tighten.py`
- Order on research's head: walkc.patch, rule3.patch, then the two task patches (corner_audit_padstall,
  gls_rule_portb). Checked: all four apply, and the files equal the checked tree's.
- No switch: the old code goes.

## Why: where the rule's time went after walkc
py-spy, 40 Hz, one band (0.31), CA_JOBS=1, on the 61-route check's rebuilt inputs:

| Self time | gcd s1 | nest3 s2 | What it is |
|---|---|---|---|
| walk() (the C loop, its output dicts) | 11.3 % | 17.3 % | unchanged here |
| ca_fast `_ed` incremental + tighten's line that frees its result | ~15 % | ~11 % | change 1 |
| corner_audit `walk_floor` | 7.7 % | 5.0 % | change 2 |
| tighten `upstream_data_lag` | 4.8 % | 3.0 % | change 3 |

v18's longest rules are nest3 (4929 s) and gcd (4241 s); `../ruleprof/v18_phases.md` has v18's time by phase.

## The three changes, and why each is exact
1. **ca_fast `_ed`, the incremental case** (a forked run whose every scaled line is at a factor <= 1).
   - **Before:** it copied the base run's `best` and `near` dicts on every call, and tighten freed the copy on the
     next call. It also built a 6-tuple key per labelled node to test it against `stale_keys()`.
   - **Now:**
     - The dicts are copied on the first write only.
     - If neither changes, the base run's own dicts are returned and the base run's `hit` stands. That hit was
       computed from exactly those dicts.
     - `best` is read only for membership (tighten line 2051's `reached`: `s in reached`). Nothing writes to it.
     - `near` is read only for the hit.
     - The stale test reads an index built once per run from `stale_keys()`'s `twalk` entries:
       `{(fp_graph, fp_set): {start pin}}`. The index is built with the same `==` the tuple membership used, and
       the nodes are tested in `best0`'s own order.
   - **The labels are the same:** the same `changed` list, the same relaxation, and the same writes.
2. **corner_audit `walk_floor` runs in walkc's C loop.** It is skew.walk's loop with two differences: `req_only`
   (on the earliest walk, a link C node is seeded from its request pin alone) and a `floor` without fhit.
   - **The C** takes `req_only` as one more argument. In the non-AND seeding branch, it skips every input but that
     pin, exactly as walk_floor's test does.
   - **The floor** is passed as skew.walk's `{node: (t, None)}`. walk_floor's seed `max(reached, floor.get(o,
     reached))` and skew.walk's "floor wins when it is later" give the same value and the same predecessor. The
     fhit it fills is thrown away.
   - **Cache slots:** the C keeps one cache of the storage nodes and their `binc` rows per caller (slot 0 skew.walk,
     slot 1 walk_floor). walk_floor's binc is a different dict from skew's, so with one cache each call would
     re-read every row.
   - **Resume:** ca_fast's `memo_levels` now resumes walk_floor in a forked run from its last unchanged level, as it
     already did skew.walk. The level argument is the same.
   - **The Python loop** stays for what the C hands back. It ignores `_resume` and remakes those levels, which are
     the same.
3. **tighten `upstream_data_lag`.**
   - **Before:** it scanned every pin of `timing.edges` once per latch pin, to find the latch's input pins.
   - **Now:** it indexes the pins by instance once per call, in `timing.edges`' order, and takes the same filtered
     list.
   - **Why it's the same:** nothing in the call adds a pin to `timing.edges`. `dc_node` and the walks only read it.

## Checks (desktop, gcc 13, Python 3.12, v18's rule env; harness in `../walkc/` and `scratch/prof`)
- **ca_fast's self-check** (`CA_FAST_SELFCHECK=1`: tighten's own earliest_disturbance beside every `_ed` call,
  stopping on any difference), xorshift 0.31: passes.
- **Shadow (temporary code, never shipped):**
  - Both loops run on every call. `../walkc/shadow.py` covers skew.walk, and `shadow_wf.py` covers walk_floor.
  - The routes were 11 sized routes' last rounds × both bands.
  - **skew.walk:** 44,196 calls, all same.
  - **walk_floor:** 6,242 calls, all same, 0 handed back.
    - 4,688 resumed from a level in a forked run.
    - 5,884 with `req_only`; 92 with a floor and `req_only`; 266 with neither.
- **The same 22 runs without the shadow:** every output file is identical to walkc's. ca.txt differs only in the
  module's file name (its hash covers the C source).
- **Unit tests:** test_skew_walk.py passes.
- **Running:**
  - research's ruleval.sh on all 61 routes, at both bands. The old tree is research's head plus the task patches;
    the new tree is the same plus walkc and rule3.
  - The knife-edge environment (ke_rule.sh, 4 rounds), research's head vs head + walkc + rule3 + rule4
    (`../rule4/kecheck4.sh`): one run covers both patches.
  - 12-04 11:20 UTC: the 61-route check is at 44 / 44 SAME at both bands, wall 0.488 of the old tree.

## Speed (CPU, paired: each walkc job started with its rule3 job, 6 at a time)
- **22 band runs: 0.859 of walkc** (3120 -> 2681 s).

  | Route | Ratio |
  |---|---|
  | gcd | 0.81-0.85 |
  | collatz | 0.71-0.80 |
  | xorshift | 0.80-0.82 |
  | memsum | 0.80-0.88 |
  | horner | 0.78-0.94 |
  | fir | 0.90 |
  | binary_search | 0.87-1.01 |
  | bs1 | 0.96-0.99 |
  | test_stdint | 0.99-1.07 |

- **Step 1 alone** (changes 1 and 3): 0.906.
