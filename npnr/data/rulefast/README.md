# The sizing rule, faster and byte-identical (rulefast.patch)

**rulefast.patch:** against claude/research 364c012d0b. It touches corner_audit.py, ca_fast.py, cells/verify/skew.py
and cells/verify/tighten.py. Every change is exact by construction, and every one is checked below.
1. corner_audit's per-fork parse finds the scaled line's pins from an index made once per route, not a regex scan of
   every pin.
2. ca_fast.changed_pins uses the same index (primed by the base run) and fills its set in the graph's order.
3. tighten.audit_fastfall's delay-element pins come from link_pins(), which CA_FAST memoizes on the topology.
4. skew.walk:
   - a pin is expanded again only if its arrival changed since its last expansion in the level (arrivals only
     improve, so the skipped expansions relax nothing);
   - the feedback-arc test only for pins with one;
   - the crossing seeds visit only storage nodes with a reached input, in `stops`' own order.
   Frontiers, tables, predecessors and seeds are the plain loop's.
5. skew.main's early_edges and binc / srcs_of / feed come through hooks. CA_FAST points them at ca_fast's side_pruned
   and incoming: the base run's objects, the changed pins re-read, fingerprints carried. srcs_of takes no insertion
   after its feed comprehension.
6. ca_fast's walk memo resumes a stale skew.walk from the base run's last valid level (`_resume`), not from level 0.
   Levels before the first one holding a changed pin, and the seeds made from the last of them, are what a fresh walk
   makes (ca_fast's own invariant).
7. tighten.main / skew.main's false-arc cut, tighten.main's reverse map and its cycle-check graph come through
   prune_dead / back_map / no_storage. CA_FAST gives a fork the base run's cut (only the cut pins re-cut), the
   reverse map's sets in a fresh dict, and the fingerprints.

Without CA_FAST, every hook is the old inline code.

**The bar (paired.txt; cmpout.sh, paths normalized):** the last round of each of the 11 desktop in-place sizing routes,
at bands 0.20 and 0.31 (22 runs; gcd s1 is round 4).
- Identical in every output file: lines.tsv, negative_sized.tsv, sizes.vh, tighten.log, skew.log, arb_fork.log,
  verify.txt, report.txt, and corner_audit's stdout.
- Standalone tighten.py and skew.py -v on bs1 / fir / test_stdint print the same text and exit with the same code.

**CPU:** each base job paired with its new job, started together, 4 at a time, on 4 cores and 8 threads. Total
5,036 -> 3,147 s, **0.62**.

| Route | Ratio |
|---|---|
| test_stdint | 0.42 |
| binary_search / bs1 | 0.57-0.59 |
| gcd s1 r4 | 0.62 (1,274 / 1,202 -> 793 / 745 s) |
| collatz, fir | 0.63-0.65 |
| xorshift | 0.65-0.68 |
| horner | 0.70-0.71 |
| memsum | 0.76 |

**Harness:**
- prep.sh: a round's inputs.
- ca2.sh: one band, in scratch/rp/run.sh's sizing environment (AUTO_GUARD_E=0.90,1.10, CA_CELL_BAND=m36,
  CA_BENCHCAP=1, CA_JOBS=1).
- batch.sh: the 22 runs.
- paired.sh: old and new side by side.
- cmpout.sh: the comparison.
