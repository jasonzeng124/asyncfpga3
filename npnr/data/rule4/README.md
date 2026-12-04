# rule4: two more exact speed-ups of the sizing rule, on top of rule3

## The change
- `rule4.patch` (sha256 61bf117941beec41), against research ac68a55a1b + `../walkc/walkc.patch` + `../rule3/rule3.patch`.
  It touches `research/tools/ca_fast.py` only.
- Order on research's head: walkc.patch, rule3.patch, rule4.patch, then the two task patches (corner_audit_padstall,
  gls_rule_portb). Checked: all five apply, and the tree equals the checked one exactly.
- No switch: the old code goes.

## Why: where the rule's time went after rule3
`../ruleprof/after_rule3.md` (py-spy), and perf (user + kernel, forks inherited, interpreter symbols from
python3.12-dbg) of gcd s1 at 0.31:
- 87 % of the samples are in forked runs (gcd: 261 forks).
- `_Walk.touch` + `_note`, the read-set bookkeeping, are 16 % of collatz (4 % of gcd, nest3).
- `set_dealloc` is 9.5 % of gcd's CPU. A fork that recomputes a stale memo entry frees the base run's entry when it
  stores the new one, read set included. That memory is the parent's, so every count the free writes costs a
  copy-on-write fault.

## The two changes, and why each is exact
1. **Read-set notes go to the innermost open composite only.**
   - **Before:** every note went to every composite on the stack, and every `_Walk.touch(k)` re-built the union of
     levels 0..k.
   - **Now:** each composite hands its whole read set to the one around it when it ends:
     - the `_note` after it, normally;
     - `_pop`, on an exception.
   - **Levels noted once:** a walk remembers, per composite (by a serial), the deepest level already noted to it, and
     adds only the new levels.
   - **Same sets:** each composite still ends with every pin noted while it was open, its children's sets included. A
     read set only grows, and a walk's tables change only by its redo, which resets the memory.
2. **A forked run keeps the base-run entries it replaces (`_put`, `M.kept`) instead of freeing them.**
   - Only object lifetimes change. Nothing reads `M.kept`.
   - The id-keyed caches (`_cached`, `_SA`) check identity before they use an entry, so ids that are not reused
     change no lookup.
   - Memory: the kept entries are the parent's, alive before the fork, and `os._exit` frees nothing either way.

## Checks (desktop, gcc 13, Python 3.12, v18's rule env; harness in `scratch/prof`)
- **Shadow (temporary code, never shipped):** `shadow_acc.py` runs the old accumulators beside the new ones, and
  compares every composite's read set when it ends.
  - 16 finished routes of the 61-route check × both bands: 32 band runs, 3,027 processes.
  - 46,315,730 read sets compared, all equal.
- **Outputs:** `bat6.sh` ran rule3, rule3 + change 1, and rule3 + changes 1-2 started together on the same 32 band
  runs. Every output file and stdout matched rule3 (96 comparisons, the shadow runs included).
- **Knife-edge environment** (`kecheck4.sh`, ke_rule.sh as is, 4 rounds): research's head vs head + walkc + rule3 +
  rule4. **4 / 4 SAME** in every rule file and ca.txt (5, 9, 4, 5 lines moved), walk compiled in all 4. Wall 0.67.

## Speed (CPU user + sys, rule3 = 1; the three trees started together, one band run at a time)
- **32 band runs: change 1 0.869, changes 1-2 0.837** (6533 -> 5466 s).

  | Route | Changes 1-2 |
  |---|---|
  | gcd | 0.888-0.897 |
  | nest3 | 0.918-0.923 |
  | isprime | 0.845-0.887 |
  | quadrec | 0.750-0.768 |
  | collatz | 0.820-0.840 |
  | ipow | 0.667-0.693 |
  | collatz64 | 0.583-0.613 |
  | fold64 | 0.545-0.552 |
  | straight | 0.508-0.668 |
  | xorshift, lfsrfind | 0.92-0.94 |

- gcd and nest3 (v18's longest rules) gain from change 2. The smaller routes gain from change 1.
