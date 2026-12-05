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
