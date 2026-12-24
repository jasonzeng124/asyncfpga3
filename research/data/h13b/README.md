# h13b (PROGRAM open work 13 b): what a stage split can buy; where the return-to-zero and re-arm time goes

Helper h13b of cluster-research-34200543-1, 2026-12-24 (BRIEF.txt; report REPORT.md, written 21:35Z-21:55Z;
prediction PREDICTION.txt, written 20:11:30Z before any decomposition). Landed by main after the checks below.

## Layout

- This directory holds the helper's keep/ (loops/, pipe4/, PREDICTION.txt, PROGRESS.txt, MANIFEST.txt), REPORT.md and
  BRIEF.txt.
- keep/scripts/ is research/tools/h13b/. Run the scripts from the top of a checkout: their `--tools` / `--prims`
  defaults are repo-relative.
- **MANIFEST.txt paths:** `keep/X` = research/data/h13b/X; `keep/scripts/X` = research/tools/h13b/X. To check, from
  this directory:
  `sed 's|  keep/scripts/|  ../../tools/h13b/|; s|  keep/|  |' MANIFEST.txt | md5sum -c` (0 failures at landing).
- **kernel.v:** the 32 graph directories held 5 distinct files. Each later copy of a file is now a relative symlink to
  its first copy (27 links); md5sum follows the links.

## Checks by main before landing (2026-12-24T22:00-22:20Z, CPUs 21-23)

Reproduced from the kept inputs, byte for byte:
- **Splits:** eg_split.py --hops on the 32 kept graphs gives the 8 `loops/*_split_{max,flow}.txt`.
- **Bounds:** eg_bounds.py gives the 8 `loops/*_bounds_*.txt`. These cover A (helper dctl's edit on every link
  stage, both BROAD modes), B, Cw, Cw1 and 2P. memsum flow is over s1, s3, s4.
- **Loop NEG:** negctl_loops.sh on all 32 graphs gives the same lines as loops/negctl.txt, in another order. Unplanted:
  28 PASS, plus the 4 graphs whose eventgraph check fails (dot2 max s1 / s2 / s4, memsum flow s2). Planted drop and
  +1 ns offset: 32 / 32 FAIL each.
- **pipe4:** hs_an.py gives split_max.txt (s1-s4) and split_min_s1.txt; hs_hops.py gives hops_max.txt and
  hops_min_s1.txt; hs_an.py --plant drop / offset gives negctl_drop.txt and negctl_offset.txt (FAIL 5 / 5 each). All
  run on the kept traces.
- **Provenance against the farm:** the graph's flow-column P equals P= in the farm task's own auto/result.txt on the
  same sdf.
  - countloop u8 s1: v34c1_x8/1, sdf a4ab2155, P 25214.
  - varshift u4 s2: v34c2_l/13, P 26716.
  - memsum x2 s1: v34c1_l/24, P 23918.

Not re-done here:
- the 16 local rebuilds (board_rebuild.sh; the helper reports sdf and trimmed fasm equal to the farm's on all 16);
- the graph dumps (q_stack2.sh: lane2_run.sh for the flow column, p_corner.sh for SLOW_MAX);
- the pipe4 routes and GLS traces (repro.sh, hs_trace.py).

Helper h13d re-ran the flow's own search (--all-sites --buildable-only --wire 1000) on h13b's dot2 graphs. Its output
matched the farm's auto/search.txt byte for byte on 4 / 4, an independent partial check of those graphs.

## Result (REPORT.md section 0; simulation with prjxray delays, not silicon)

- **The binding cycle** is one channel's own four-phase loop on 17 of 20 routes (pipe4 4/4, countloop 4/4, varshift
  4/4, dot2 4/4, memsum 1/4; memsum's other 3 couple the condition channel through the steer).
- **The handshake (non-rise) part** is 40-60 % of P, and 86-92 % of it is wire between one channel's control cells.
  Those cells sit 10-41 slices apart (pipe4).
- **Whole-graph bounds,** SLOW_MAX, mean over 4 seeds:
  - A (item 14's decoupled controller): 0 on every route.
  - B (fast fall in memory kernels): dot2 -0.9 % (flow column), memsum -1.2 %.
  - C (free handshake wire at the median chain hop, an ESTIMATE): countloop -14.6 %, varshift -11.8 %, memsum -4.4 %,
    dot2 -4.1 %. Boxing only the binding channel (Cw1) gets ~80 % of that.
  - Ceiling: every return-to-zero-side option is capped by a mostly-rising cycle just below, the same place two-phase
    signalling would bind (2P: countloop -14.7 %, varshift -12.3 %).
- **The prediction got the wire share wrong:** 60-75 % predicted, ~90 % measured.
