# rule6: make the rule's per-line forks cost what their line changes (npnr, 2026-12-05)

Why: on flow v19 the rule is 42 % of a task. Its per-line forks are 84 % of a late round, at a flat ~1.25 s each,
though a line moves 0-5 of 620 constraints (`../v19rule/README.md`). The plan's steps (6a-6d) are listed there.

## rule6b: skew.main's rule E, memoized per gate (`rule6b.patch`, against flow v19 0b57fd3642)
- **skew.py:**
  - The per-gate loop body becomes `one_check(kind, parent, cell, rp, sp)`. It returns its effects (the row or orphan,
    `floored` / `ej_rows`, and the (5) / (6) counter deltas), and the loop applies them in gate order as before.
  - `_CHECK_MEMO` / `_NOTE` are hooks, None without CA_FAST.
  - steer_self_site notes `J` (its `early_edges[J]` read), and self_request_floor notes the inputs of `J` (its
    `binc[J]` arcs).
- **ca_fast.py:**
  - install() sets the hooks.
  - A gate is a composite like corner_audit's per-site rows (`call()`). Its key is the topology, AND_NODES, K, the
    guards, STRICT_LAPS, STEER_SELF and AND_JOIN, plus the gate. Its read set is what its walks noted, plus the
    direct reads above.
  - It is handed out as a deep copy.
  - No memo when E_JOIN or EJ_DEBUG is set: ej_raise reads more than the walks note.
- **Why it is exact:**
  - The loop body read nothing but its gate, the topology-derived sets, the switches in the key, the walks (noted
    per level by `_Walk.touch`) and the two direct arc reads (noted).
  - Its only effects are the ones it now returns.
  - The LRU `cache` of walks holds results only. A reuse changes which walk calls are made, not what they return.
- **Smoke** (`smoke.sh`, collatz_s1 0.31): outputs SAME as v19; shadow 0 mismatches over 198 reused gates. CPU
  unchanged (28.6 s vs 27.9 s): on collatz only 23 % of gates are reused, because a walk's read set is its whole
  levels.
- **Stale gates** (`stale.sh`, check tree `rule6b_shadow.diff`):

  | Run | Reused per fork | Stale per fork | Stale gates that came out the same |
  |---|---|---|---|
  | gcd_s1 0.31 | 87.6 | 36.4 | 96.2 % |
  | collatz_s1 0.20 | 4.1 | 13.9 | 91.9 % |

  0 mismatches over 23,064 reused gates. So 6a (read sets per pin, checked by value) would take the reuse to ~99 %.
- **Running:** `bat6b.sh`, the 38 band runs of the rule5 check, with the shadow and paired CPU against v19.

## rule6a: walk reads per pin, checked by value (`rule6ab.patch` = 6b + 6a, against v19 0b57fd3642)
- **skew.py:** every per-pin read of a walk's tables goes through three module functions: `level_at` (main()'s
  `at()`, and self_request_floor's two loops), `level_get` (path_to's predecessor reads) and `level_item`
  (divergence's arrival read). They behave exactly as the code they replace.
- **ca_fast.py:**
  - install() replaces the three with versions that note `{walk key: {pin: deepest level read}}` into the innermost
    composite (`M.facc`, beside the pin read sets) instead of every pin of levels 0..k. Every other read of a walk
    still notes whole levels.
  - Entries store these fine reads as `e[4]`.
  - In a forked run, `_valid` adds `_fine_ok`. For each walk read, levels below its first level holding a changed pin
    are the base run's own. For a pin read at or past that level, this run's walk must give the same arrival and
    predecessor at every level up to the deepest read.
  - If the forked run has not asked for that walk yet, the entry counts as stale. Only memo_levels has this run's
    arcs to make the walk on; the composite's recomputation asks for it, and later composites compare against it.
  - memo_levels' forked-run walk is made in one place (`_fork_walk`) and remembers the base walk it replaces.
- **Smoke** (`smoke6a.sh`; check tree `rule6ab_shadow.diff`, which recomputes every reused gate and site in
  `call()`):
  - collatz_s1 0.31: SAME as v19. gcd_s1 0.31: r6a SAME as its check tree.
  - Shadow: 0 mismatches over 47,406 reused entries recomputed (35,057 of them reused through fine reads).

  | Run | Gates reused / stale per fork (6b alone) | Sites reused / stale per fork |
  |---|---|---|
  | gcd 0.31 | 116.4 / 7.6 (87.6 / 36.4) | 60.5 / 3.3 |
  | collatz 0.31 | 13.8 / 4.2 (4.1 / 13.9) | 11.8 / 3.9 |

  - Its CPU times are not comparable: 8 processes ran on the desktop's 4 physical cores (2 threads each).
- **bat6b** (6b alone, stopped after 3 pairs): r6 / v19 CPU 1.04 / 1.04 on spmv's two bands, 0.99 on divmods 0.31.
  So 6b alone does not pay where its gates go stale.
- **Running:** `bat6a.sh`, v19 vs r6a paired on the 38 band runs (4 processes), with the r6as shadow.

## Where the rule's time goes, by route (`shares.txt`; py-spy of v19 at 0.31, CA_JOBS=1; `sample.sh`, `share.py`)
- Forks are 68-85 % on every route but divmods (24 %).
- tighten's own walk (tighten.walk, Python) is 0.2-2 % on the others, but **72 % of divmods**, in its base run.
- skew's gate loop is 13-36 %. rule_a's rows are 19-35 % (overlapping: they call tighten's walk).

## rule6t: tighten.py, two exact speed-ups (`rule6t.patch`, against v19; check tree `rule6t_shadow.diff`)
- **tighten.walk:**
  - `inside()` is decided once per pin per walk, and skipped when there is no confine.
  - The comparison is inlined.
  - A pin is expanded again only if its arrival changed since its last expansion. Expanding it at the same value
    relaxes nothing: no insertion, no change, the same `nxt`. So the table, its key order and the pass count are the
    plain loop's.
  - The check tree runs flow v19's loop beside every walk and compares items in order.
- **Section I's scan:** each (controller, upstream) pair asked `timing.early(up)` through the memo and rebuilt `up`'s
  latch-instance set per feeder. Both are now kept per run from the first ask; the same call returns the same table
  within a run.
- **divmods 0.31** (`smoke6t.sh`, walk change only): SAME, no shadow difference. CPU 588 -> 414 s (0.705). Prediction
  0.55-0.75.

## bat6a so far (v19 vs r6a = 6a + 6b, paired CPU)
- spmv 0.89 / 0.91; isprime 0.90 / 0.89.
- divmods 1.03 / 0.96: tighten's walk, untouched by 6a / 6b.
- collatz, xorshift, collatz64, ipow, straight: 0.95-1.02.
- **Why 6a + 6b give less than their reuse suggested:** a reused gate must still have the walks it read redone in
  the forked run, to compare their pins (`_fine_ok`). The C walk redo stays, and only the gate's Python goes.
- **What would lift it:** 6d, a redo of only the changed fanout, which would make that check cheap too.

## The rule-bound case: twoloops s1 on v19u (research FOR-NPNR 12:25 12-05; the farm task's rule was 81.6 % of 6 h)
- **Route (`tl_build.sh`):** flow v19 0b57fd3642, the unrolled fixture, the farm task's start_0.vh (325 lines),
  a18 source (my tc/x34), no sizer. This is the in-place sizer's round-1 route.
- **One rule call at 0.31, CA_JOBS=1 (`pftl.sh`, py-spy):**
  - CPU: v19 744 s, v19 + 6ab + 6t 689 s (0.925). Outputs SAME.
  - Where v19's samples go:

    | Part of the call | Share | Per fork |
    |---|---|---|
    | 246 sensitivity forks | 59 % | |
    | 14 verify forks | 29 % | 8.6x a sensitivity fork |
    | Base run | 9 % | |

  - **What makes verify forks expensive:** section H's `earliest_disturbance` (a Dijkstra over the state nodes) is
    55 % of their time. A verify run pads some lines (factor > 1), so ca_fast's decrease-only incremental update does
    not apply. Every call is then made in full: 176 calls per fork, ~3,683 pops each.
  - **Only ~8 % of those pops have a table the fork recomputes** (`edx` counters: 310.6 / 3683.1 per call).
- **rule6e (`rule6e.patch`, ca_fast.py; on v19 + 6ab + 6t):**
  - The base run keeps each node's early_any table and its stop entries.
  - A verify fork's full Dijkstra takes them for every non-stale node (its walk read no changed pin, so the fork's
    table is the base's own object), with that node's nearest target from the base call of the same key. The pops,
    pushes and labels are the plain loop's, in its order.
  - **Twoloops 0.31 (`smoke6e.sh`):** SAME; CA_FAST_SELFCHECK=1 clean (tighten's own function beside every call).
    CPU 6ab+6t 590 s -> 540 s (0.916). Prediction 0.88-0.93.
  - `rule6abte_combined.patch` is the whole of rule6 against v19.
- **What is left in the sensitivity forks (with 6ab + 6t):**
  - skew's compiled walk, redone from the first stale level: 23.5 %. This is rule6d's target.
  - The per-site / echeck memo calls: 40 % inclusive.
- **Why that call was 6 h on the farm (`tl_inplace.sh`, running):**
  - On the farm, twoloops s2-s4 (v19u_2..4) took 5-6 rounds of 250-1050 s each, with no re-place.
  - s1's 17,828 s of rule wall is ~35 such rounds. a18 re-places, up to 8 attempts of up to 7 evaluations, when the
    bench clock ends below --freq (83 MHz); s2-s4 ended at 83-96 MHz.
  - The local in-place run is to show whether s1 is re-placing, and how often.

## bat6c: 6ab + 6t against v19, all 38 band runs, paired (`bat6c.sh`, `b6c_pairs.txt`)
- **CPU:** v19 6,503 s, rule6 5,710 s (**0.878**).
  - divmods 0.68 / 0.72, digitsum 0.78 / 0.85, isprime 0.83, gcd and spmv ~0.9.
  - The small routes (20-50 s) are 0.95-1.2, which is noise at that size.
- **Outputs:** 114 / 114 SAME after normalization: rule6's own, bat6a's check tree and bat6t's check tree, each
  against v19's outputs from the same batch.
- **rule6e** (on top of these), `bat6e.sh` (`bat6e_summary.txt`): r6e under CA_FAST_SELFCHECK=1 (tighten's own
  earliest_disturbance beside every call; a difference stops the run) on the 38 runs: no difference, and **38 / 38
  outputs SAME** as v19's from bat6c.

## rule6w: walkc's graph cache (`rule6w.patch`, cells/verify/_walkc.c; on v19 + 6ab + 6t + 6e)
- **Where walkc's time went** (perf, -O2 -g with frame pointers, twoloops 0.31; `../xr7`-style diagnosis tree):
  - walkc is ~23 % of the samples.
  - 41.5 % of that was rows_for, keeping its cached graph rows matched to the dict it is called with; 12.1 % was
    binc_sync. Only ~39 % was the walk and its output dicts.
- **Counters per fork:** ~21 calls on ~5 graph dicts, 4.1 cache copies, 182 k rows compared, **116 k rows re-read**
  (of 53 k). A new dict started from the latest-used cached graph with as many keys, usually another of the walk's
  graphs, so most rows differed. Every call also looked up every storage node's input list (77 k lookups per fork).
- **Fixes:**
  - (a) A synced dict is watched (Python 3.12 dict watchers). A call on the same unmodified dict skips the scan that
    would find every row, and every storage node's input list, as it left them.
  - (b) A new dict starts from the cached graph whose rows match it best on ~64 sampled positions.
  - (c) In a fork, a graph the parent cached is taken over rather than copied. A parent graph that is let go keeps
    its references (no copy-on-write fault per object page; forks are one job each).
  - (d) 16 slots instead of 8.
  - Before 3.12, (a) is off and every call scans as before.
- **Twoloops 0.31 (`smoke6w.sh`):** SAME. The check tree (`rule6w_check.diff`) runs every skipped sync anyway and
  stops if anything differs: no error. CPU r6e 535 s -> r6w 492 s (**0.920**). Prediction 0.88-0.94.
- **On this route, v19 -> all of rule6 is ~0.77.**
- `rule6_combined_w.patch` is all of rule6 (6ab + 6t + 6e + 6w) against v19.
- **bat6w** (`bat6w.sh`, `bat6w_summary.txt`; v19, r6w and the check tree r6ws per job, the 38 band runs):
  - CPU v19 6,959 s -> r6w 6,000 s (**0.862**).
  - **76 / 76 outputs SAME** (r6w and r6ws against v19), and no check-tree error.
  - Per route: divmods 0.74, digitsum 0.82, isprime 0.83, gcd 0.86, nest3 0.90, spmv 0.94.
  - READY to research (FOR-RESEARCH, 12-05).

## rule6x: the SDF's delay-element cost, measured once per process (`rule6x.patch`, on all of rule6 through 6w)
- tighten.py's sections H and the recommendation, and skew.py's main, each read the whole SDF and scanned it for the
  delay element's cost (`measure_delay_element`, ~0.3 s on twoloops' 14 MB SDF) at every call.
  `tighten.sdf_delay_element(path)` does it once per process for each version of the file (key: path, size, mtime;
  corner_audit never writes the SDF it audits). Forks inherit the parent's answer.
- **Twoloops 0.31 (`smoke6x.sh`):** SAME. CPU r6w 573 s -> r6x 567 s (0.989), within run noise. Prediction was
  0.95-0.985; the profile's "3 % of a call" was an overestimate.
- Kept because it is exact and removes repeated work. `rule6_combined_x.patch` is all of rule6 (6ab + 6t + 6e + 6w +
  6x) against v19.
