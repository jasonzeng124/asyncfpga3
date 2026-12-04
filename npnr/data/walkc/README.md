# walkc: skew.walk()'s loop compiled, byte-identical

## The change
- `walkc.patch` against research e7ff2f5458 (rulefast landed). It touches `cells/verify/_walkc.c` (new; a copy is
  here) and `cells/verify/skew.py`.
- walk() calls the compiled loop first. It runs its own Python loop for what the C cannot represent, or when the C
  cannot be built. There is no switch.

## Why
After rulefast, walk() is the rule's largest single cost. A per-call log on the rulefast tree:

| Band run | walk() | Rule CPU | Calls | Table entries per call |
|---|---|---|---|---|
| bs1 0.31 | 32.3 s | 75 s | 2,524 (2,204 resumed from a level) | ~12,800 |
| test_stdint 0.31 | 2.0 s | 12.3 s | 505 | ~3,900 |

That is about 1 us per table entry, all of it in the Python loop.

## Why it is exact
- It runs the same FIFO label-correcting loop over the same arcs in the same order:
  - the same frontier rounds, with duplicates and the "expanded at this arrival already" skip;
  - the same strict-improvement rule, so the same one of two equal arrivals is kept;
  - the same `d in seeded`, stop and `term` tests;
  - the same cap.
- **Crossing seeds:** the C visits every storage node in `stops`' iteration order. walk() visits only those with an
  input in the level's table, sorted by that same order. The others seed nothing, so the seeds and their order are
  the same.
- **AND nodes:** the earliest walk seeds them from their latest reached input, as walk() does. A `floor` sets the
  same `fhit` entries.
- **Output:** tables and predecessors come back as dicts in walk()'s insertion order.
- **Arithmetic:** weights and arrivals are Python ints within ±2^40, or the C hands the call back. Within that range,
  int64 arithmetic gives the same numbers.
- **The graph is kept between calls.**
  - `walked_edges`, and `binc` for the storage nodes, are read into arrays once.
  - A later call compares each row's list object and re-reads only the rows whose list changed. A new list with the
    same arcs keeps its arcs without fresh lookups.
  - This rests on one rule: every change to an arc list after it is built assigns a new list, and no list is edited
    in place. tighten's prune_dead, corner_audit's link scaling, and ca_fast's forked side_pruned / incoming all
    assign new lists. In-place appends happen only while a fresh dict is built, before any walk. ca_fast's
    fingerprints already rest on the same rule.
  - The kept list objects are held, so their identities cannot be reused.
- **When it hands back to the Python loop:**
  - a graph that is not a dict;
  - a pin that is not a str;
  - a weight, arrival or floor that is not an int;
  - a walk that does not settle within the cap (the Python loop then raises CombinationalCycle itself).

## Build
- **When and where:** at first use (skew's import), into `cells/verify/__pycache__/` (gitignored). The file is
  `_walkc-<16 hex of sha256(source, Python version, EXT_SUFFIX)><EXT_SUFFIX>`.
- **Command:** `cc -O2 -shared -fPIC -I <this Python's include dir>`, using $CC, else the compiler Python was built
  with, else gcc, else cc.
- **Concurrency:** it builds to a temp file and renames, so the two bands starting together are safe.
- **Fallback:** if no compiler or `Python.h` is found, walk() runs in Python.
- **The log line:** one line on stderr says which walk runs, either
  - `skew: walk() compiled (_walkc-....so)`, or
  - `skew: walk() in Python (<reason>)`.
- **For ruleval.sh:** this line lands in stdout_$b.txt (`2>&1`). Its norm() needs `-e '/^skew: walk() /d'`, as for
  the WALL line. Every other file is byte-identical.
- **Farm probe:** `npnr/cluster/requests/np_probe_walkc.sh`, one core. It builds this C into a task's own checkout,
  loads it, and walks a 4-pin graph.

## Checks (desktop, gcc 13, Python 3.12)
- **Shadow (`shadow.py`, temporary code, never shipped):** both loops run on every call. Tables, predecessors and fhit
  are compared as ordered item lists. The test set is 11 sized routes' last rounds × both bands, under v18's rule
  environment (scratch harness: `v2check.sh`, `../rulefast/batch.sh`).
  - v1: **44,196 calls, all same, 0 fallbacks**.
  - v2 (the patch): **44,196 calls, all same, 0 fallbacks**.
  - All 22 band runs give every output file identical to the baseline. ca.txt differs only by the new line.
- **Unit tests:** `cells/verify/test_skew_walk.py` (5 tests) passes compiled, and with no compiler on PATH
  (`walk() in Python (RuntimeError: no C compiler ...)`).
- **The knife-edge environment:** research's ke_rule.sh (one band 0.2305, guards off, CA_TRIM=1, CA_JOBS=2) on 4
  rounds, research's head vs head + walkc (`kecheck.sh`): **4 / 4 SAME**, every rule file and ca.txt.
  - The rule edits each round: collatz, fir, xorshift and bs1 move 5 / 9 / 4 / 5 lines, with 0 short rows.
  - Wall 0.82-0.87 of old, run side by side.
- **Task patches:** the patch applies on the head after `corner_audit_padstall.patch`. `gls_rule_portb.patch` touches
  other files (tighten.py, cells/gls).

## Speed (CPU, paired: each old job started with its new job, 4 at a time)
- **v1, rulefast vs rulefast + walkc, 22 band runs (`paired_v1.txt`):** total **0.745** (3185 -> 2373 s).

  | Route | Ratio |
  |---|---|
  | horner | 0.66 |
  | bs1 / binary_search s2-s4 | 0.70-0.71 |
  | fir | 0.72-0.73 |
  | xorshift | 0.74-0.76 |
  | gcd | 0.76-0.77 |
  | memsum | 0.77 |
  | collatz | 0.79-0.80 |
  | test_stdint | 0.95-0.97 |

- **v2 against v1:** identity-only row validation and predecessor tuples made once per (level, pin). bs1 0.31:
  59.5 -> 55.4 s, **0.93**.
- **Where v1's C time went (bs1 0.31, 117 processes):**

  | Phase | Time |
  |---|---|
  | Building the output dicts | 4.34 s |
  | Row validation and re-reads | 3.65 s |
  | Full reads | 1.0 s |
  | Copies of the base run's rows in forks | 0.95 s |
  | The relaxation itself | 0.69 s |

  v2 cut the validation and the tuples. What remains is mostly the dicts the callers read.
