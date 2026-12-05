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
