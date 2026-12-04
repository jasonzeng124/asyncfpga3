# rule5: five more exact speed-ups of the sizing rule, on top of rule4

## The change
- `rule5.patch` (sha256 ae2e2f1c9114038b). It touches:
  - `research/tools/ca_fast.py`
  - `cells/verify/skew.py`
  - `cells/verify/tighten.py`
- **Order** on research's head ac68a55a1b: `../walkc/walkc.patch`, `../rule3/rule3.patch`, `../rule4/rule4.patch`, the
  two task patches (corner_audit_padstall, gls_rule_portb), then rule5.patch.
  - rule5 goes after the task patches: change 5 edits lines that gls_rule_portb adds.
  - Checked: the five apply in this order, and the tree equals the checked one exactly.
- No switch: the old code goes.
- **Split for landing** (research, FOR-NPNR 14:44; the task patches are not in research's branch):
  - `rule5a.patch` (sha256 eeaeaebdc404ad8c) = changes 1-4 (ca_fast.py, skew.py). It applies to head + walkc + rule3 +
    rule4 without the task patches.
  - `rule5b.patch` (sha256 5280b2dadf9d44be) = change 5 (tighten.py). A third task patch, after gls_rule_portb.
  - Checked: head + walkc + rule3 + rule4 + rule5a + task patches + rule5b = the checked tree.

## Why: what the profiles showed on the rule4 tree (py-spy, 0.31)
- **divmods:** it gained least of the 61's longest routes (0.62).
  - 33 % is `_note` in forked runs: every memo hit notes a whole walk table into the open read set.
  - 39 % is tighten's Python walk in the base run.
- **factorial and spmv** (v18's 3rd and 4th longest rules):
  - The skew walk's C call takes 17-23 %, as on gcd.
  - spmv also spends 11 % in the RAM payload scan: all of `back` scanned once per RAM port.
- **gcd and nest3:**
  - `set(br) & set(bs)` per check takes 5-8 %.
  - `_ed`'s incremental changed list scans all of best0 (2.9 %).
  - GC is 3.7 % (perf), and collects nothing.

## The five changes, and why each is exact
1. **A forked run keeps no read sets** (`_FORK_RS`). Nothing reads them:
   - `_valid` takes a forked run's own entry as valid on `e[0] != 0` before it looks at the set;
   - `stale_keys()` / `_stale_twalk()` read base-run entries only;
   - a read set noted into an enclosing composite only becomes another forked-run entry's read set.

   The fork stores read set None (also valid to `_valid`). Pool.run empties the accumulator stack it inherits, so
   `_note` and `_Walk.touch`'s noting are no-ops there.
2. **No GC in a forked run.** Its collections find nothing (gcd 0.31: 0 objects in 261 runs), `os._exit` ends it, and
   no result depends on when a collection runs.
3. **skew's launch candidates come from the smaller table**, each node looked up in the other. They are the same
   nodes as `set(br) & set(bs)`, and `sorted()` fixes the order by a key unique per node.
4. **`_ed` incremental's changed list is read from the smaller side** (sf, or best0 as before). The same nodes; their
   order reaches no result:
   - the heap pops its distinct (label, node) entries in one order, so `best` gets the same writes in the same order;
   - `hit` is a minimum.
5. **The RAM ports' payload pins come from one pass over `back`**, grouped by instance, instead of one pass per port.
   Nothing in the loop adds to `back`, and the set is sorted as before.

## Checks (desktop, gcc 13, Python 3.12, v18's rule env; scripts here and in `scratch/prof`)
- **Check tree (temporary code, never shipped):**
  - `poison8.py`: a forked run's read sets raise on any read.
  - `shadow7.py` + `shadow9.py`: changes 3, 4 and 5 run beside the old expressions and raise on any difference.
  - Routes: spmv, divmods, digitsum and the 16 routes of rule4's check, × both bands: 38 band runs, 3,487 processes.
  - 235,164 candidate lists (with the RAM payloads) and 304,937 changed lists compared, all equal. No poisoned read.
- **Outputs:** rule4 and rule5 started together on the same 38 band runs. Every output file and stdout of rule5, and
  of the check tree, matched rule4's (76 comparisons).
- **Knife-edge environment** (`kecheck5.sh`, ke_rule.sh as is, 4 rounds).
  - Old: research's head + task patches. New: the same + walkc + rule3 + rule4 + rule5.
  - **4 / 4 SAME** in every rule file and ca.txt (5, 9, 4, 5 lines moved), walk compiled in all 4.
  - Wall 332 -> 223 s.

## Speed (CPU user + sys, rule4 = 1, the two started together, one pair at a time)
- **38 band runs: 0.822** (5746 -> 4724 s). The 32 band runs of rule4's check alone: 0.933.

  | Route | rule5 / rule4 |
  |---|---|
  | digitsum | 0.525-0.544 |
  | divmods | 0.668-0.674 |
  | spmv | 0.869-0.870 |
  | isprime | 0.920 |
  | gcd | 0.917-0.921 |
  | nest3 | 0.923-0.924 |
  | quadrec | 0.948-0.952 |
  | the other 12 routes | 0.947-0.965 |
