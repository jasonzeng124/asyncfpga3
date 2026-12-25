# h13d (PROGRAM open work 13 d, first step): what storage buys on the memory loops, what binds after it, the memory-port fixes

Helper h13d of cluster-research-34200543-1, 2026-12-24/25 (BRIEF.txt; report REPORT.md, final 2026-12-25T02:29:26Z;
predictions keep/PREDICTION.txt, 21:03:56Z, before any search result, and PREDICTION_AB.txt, each A/B's prediction
written before its knob arm was built). Landed by main after the checks below.

## Layout

- **This directory:** the helper's keep/ (analyses/, logs/, specs/, tables/, PREDICTION*.txt, PROGRESS.txt,
  MANIFEST.txt), REPORT.md and BRIEF.txt.
- **Scripts:** keep/scripts/ is research/tools/h13d/ (h13d_tools.patch applied: the 21 files equal the kept scripts).
  They read the eventgraph tools from $EG (default: the helper's worktree path; set EG=research/tools/eventgraph).
  s13d_storage.py is the model; s13d_port.py holds the P1 / P2 rows and s13d_new.py the pipeline split.
- **MANIFEST.txt paths:** `keep/X` = X here; `keep/scripts/X` = research/tools/h13d/X.

## Checks by main before landing (2026-12-25T02:30-02:50Z)

- **MANIFEST:** md5 of all 417 listed files equal (the tab-separated manifest, read as `md5  file`).
- **Reproduced byte for byte:** s13d_storage.py on dot2 s2 gives analyses/dot2_s2.s13d.txt and .json; only the graph
  path differs. It ran on HEAD's research/tools/eventgraph, which is unchanged since the helper's base 10019777289, with
  research/data/h13b/loops/graphs/dot2_s2_flow (helper h13b's graph of the same route) and the farm row's own
  auto/sizes_0.vh (v34c1_l/59). The line includes "farm-search REPRODUCED": the model's flow row equals the farm's own
  auto/search.txt.
- **Re-computed split_all0** (the recurrence split + storage bound) with main's script s13x.py: equal to h13d's on
  all 7 dot2 / memsum graphs (below).
- **The A/B log** (logs/ab.log), read:
  - The dot2 arms are untrimmed rebuilds (board_rebuild.sh refused the trimmed bits on both seeds, as the log says);
    base and knob arms print the same 7 odata values.
  - share_test_2 s3's base arm is the farm route (sdf 67d2e2ba, trimmed fasm b7bfd99d, OK), P 35847; the knob arm
    P 24431 (1.467x).
  - **share_test_2 is a void kernel, so odata = 0 on both arms.** Its knob arm's output (memory) and its audit gates
    were not checked: 1.467x is a period, not a judged route.

Not re-done here: the 31 rebuilds, the graph dumps of the 7 non-h13b kernels (the helper's run tree is deleted), the P1
/ P2 / pipeline-split rows.

## Result (REPORT.md "Answer"; event-graph model on routed timed graphs with prjxray delays; npnr m13 9bddef0ae9102339)

- **Buildable storage:**
  - the flow's search predicts 1.028x over the 6 main memory kernels;
  - with a pair look-ahead, 1.075x (share_test_2 s1 / s3 1.49 / 1.41, crc32buf 1.14);
  - the storage bound (wire 0, NEEDS-BDC sites, FIFO slots) is 1.150x.
- **After storage, the binding cycle is structural:**
  - fir / sumi3_mem: two reads on one arbitrated port;
  - gather: the dependent load's address setup;
  - dot2 / memsum / share_test_1: the multiply fused into the accumulator region;
  - share_test_2: the store-value region.
- **Modelled new emission, each with the split + storage bound at wire 0:**
  - recurrence split: dot2 1.25, memsum 1.21, gather 1.23;
  - with P1 (decoupled load port): dot2 1.31, gather 1.35, memsum 1.29;
  - with P2 (two loads on bd_mem2p): fir 1.41, sumi3_mem 1.58.
  - None of them needs a cells/rtl change.
- **Iterations in flight:** 1.3-2.6 after the best modelled edits, against Dynamatic's pick 2-10 (h13a).

## Main's extra rows: the recurrence split at a realistic stage wire (main_split/, research/tools/h13d/s13x.py)

h13d's table has the split with buildable storage at wire 1000 (split_b1000) and with the storage bound at wire 0
(split_all0: every site incl. NEEDS-BDC, FIFO slots). REPORT.md's split, P1 and P2 figures (1.21-1.58) are the wire-0
bound. The row that decides whether new emission pays at a realistic wire was missing. s13x.py calls h13d's own
functions, unmodified (fused_on_ring, ring_keep, unfuse, bound, greedy, cands_of), on h13b's dot2 / memsum graphs. Each
uses the farm row's sizes (main_split/sizes_md5.txt; memsum s1 / s4 folded with fold_stride.py, as h13d did).
research/tools/h13d/s13x_run.sh K S reproduces each out_K_sS.txt; memsum s1 was re-run through it: same rows.

| row | dot2 s1 | s2 | s3 | s4 | mean | memsum s1 | s3 | s4 | mean |
|---|---|---|---|---|---|---|---|---|---|
| split_all0 (h13d's; wire 0, all sites, FIFO slots) | 1.281 | 1.268 | 1.206 | 1.251 | 1.251 | 1.093 | 1.279 | 1.251 | 1.208 |
| **split_a1000f** (wire 1000, all sites, FIFO slots: the same bound procedure) | 1.139 | 1.116 | 1.162 | 1.074 | **1.123** | 1.093 | 1.144 | 1.266 | **1.168** |
| split_a1000 (wire 1000, all sites, pair-greedy search, no FIFO) | 1.068 | 1.064 | 1.052 | 1.074 | 1.065 | 1.081 | 1.071 | 1.100 | 1.084 |
| split_b0 (buildable sites only, wire 0, pair-greedy search) | 1.126 | 1.121 | 1.140 | 1.133 | 1.130 | 1.081 | 1.129 | 1.100 | 1.103 |

- split_all0 here equals h13d's on all 7 graphs: the script reproduces the helper's row.
- **At wire 1000 the split + storage keeps about half of the wire-0 gain:** dot2 1.12, memsum 1.17. The greedy pair
  search finds less (1.07 / 1.08) than the bound procedure, which adds stages and FIFO slots in rounds.
- So REPORT.md's ranking figures for (b)-(d) are upper bounds. A build's prediction should use the wire-1000 row. The
  dot2 A/Bs measured 1.027 / 1.120 against predicted 1.072 / 1.071: about +-5 % of scatter on top.
- P1 / P2 were not re-run at wire 1000 (s13d_port.py needs the helper's graphs of fir / sumi3_mem / gather, deleted with
  its run tree).
