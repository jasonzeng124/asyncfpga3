# 13 d build step (a): the pair look-ahead in the flow's storage search (search_pairs.patch, NOT LANDED)

main, cluster-research-34200543-1, 2026-12-25. research/tools/eventgraph/search.py is a memo-key file and on the v34 flow's
path: the patch lands with the next flow change after the v34c re-run, not before.

- **What:** when no single candidate gains 300 ps, search.py tries every pair (A, B), where A moves the critical cycle
  and B is any modelled candidate, and takes the best pair if it gains 300 ps. --steps defaults to 8 (was 4): h13d's
  share_test_2 s1 row needs 5 steps.
- **Why:** helper h13d (research/data/h13d) found that a fork's branches often need two stages at once.
  - On the shipped v34c routes the flow's search predicts 1.028x over the 6 main memory kernels; with pairs, 1.075x
    (share_test_2 s1 / s3 1.49 / 1.41, crc32buf 1.14).
  - The share_test_2 s3 A/B built 1.467x. That is a period only: void kernel, odata 0 on both arms, gates not run.
- **Reference:** research/tools/h13d/s13d_storage.py greedy(pairs=True), the same ordering and the same tie rule
  (first strictly smaller).
- **Test:** research/tools/h13d/test_search_pairs.sh [SEARCH_PY]. It runs search.py as auto_size.sh runs it (--all-sites
  --buildable-only --wire 1000) on helper h13b's graphs of dot2 s1-4 / memsum s1, s3, s4 with each farm row's sizes
  (sizes/). The chosen edits and the period must equal h13d's pair_b1000 row.
  - Patched: 7 / 7 equal.
  - NEG, the unpatched search.py: 4 / 7 (dot2 s1 / s2 / s4 differ: no single edit gains there and a pair does), rc 1.
  - The unpatched search.py reproduces the farm's own auto/search.txt on the 6 it-0 routes. The patched one equals the
    unpatched one wherever no pair gains (dot2 s3, memsum s1 / s3 / s4).
- **Not shown:**
  - the graphs where pairs gain most (share_test_2, crc32buf): h13d's run tree is gone and only h13b's dot2 / memsum
    graphs are kept;
  - what the flow ships with it: the search phase builds and measures the structure and ships it only if its measured
    P is lower;
  - farm time: more searched routes, at most AUTO_SEARCH_MAXIT;
  - the non-memory kernels.
- **Prediction for the landing's farm re-run** (written before it runs): over the 9 memory kernels of h13d,
  per-kernel mean kwin gain 1.00-1.10 (geomean 1.03-1.05). No kernel slower than its v34c route beyond seed scatter,
  since the flow keeps the first route when the searched one is not faster. Other kernels unchanged within scatter.
