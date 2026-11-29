# npnr journal (branch claude/npnr)

Append-only. Newest entries at the bottom; keep "State of play" below current.

## State of play

- 2026-11-29 23:3x UTC (session 20261129T224449Z-1): **baseline done.** nextpnr from npnr-dev e79c6b16, built with
  the native build's configuration (npnr/tools/build-variant.sh): sha256 5d295050dc255e6c, every toolchain.sh
  fingerprint ok, shadow toolchain ~/dev2/proj/afpga-npnr/tc/base. It rebuilds farm part v14_1b's binary_search s1
  route byte for byte (sdf 49bac850, trimmed fasm 810f90ab = the board spec's; npnr/tools/repro.sh, 4 min here).
- Running: the timed event graph of that route at the flow column (p_corner.sh worst; log
  ~/dev2/proj/afpga-npnr/runs/pc-base-binary_search-worst.log, graph in runs/base/pc/binary_search_worst/eventgraph),
  for npnr/tools/hops.py: the critical cycle hop by hop with placement distance, to split the wire into distance
  (placement) and fixed per-hop cost / routing detour.
- Plan (first big lever): nextpnr's criticality computed INSIDE nextpnr from a template event graph (arcs mapped to
  (net, sink cell); wire weights from the current placement or route; max cycle ratio and each arc's worst-cycle
  slack recomputed at every get_criticalities() call, so HeAP, the SA refiner and router2 all see the cycles as they
  move -- research's crit file is static, from the previous route). Router2 here is an old version whose cost ignores
  criticality (no crit_weight, critical sinks share trees via the source_uses discount): bring the upstream form.
  Then the data-path coupling (each line's length is set by the data path it matches, x1.55 at the rule's corners).
- Research's flow-level crit-file test (fill s1, collatz s1, launched 21:18 UTC) has no result in its journal yet.

## Later (small ideas, one line each)

## Log

### 2026-11-29 22:5x UTC: first session -- baseline build
- Inbox: only the watchdog's restart note. Read PROGRAM, research's pnr README and journal tail (to 22:24 UTC; the
  flow-level crit-file test's result is not in yet), research's PROGRAM addendum (5704c540c7: the lead is mine).
- Built npnr-dev at e79c6b16 (git archive snapshot, build/base) with the installed build's CMakeCache settings
  (ARCH=xilinx, BUILD_PYTHON=ON, BUILD_GUI=OFF, BUILD_HEAP=ON, USE_OPENMP=ON, python3.12, Release default): sha256
  5d295050dc255e6c (installed 6460a0773a673b7d: a different build of the same source -- the source trees diff clean
  but for __pycache__); toolchain.sh: all ten fingerprints ok.
- Trap found: $TC/openxc7/export.sh hard-codes the installed toolchain's TC and PATH, and lane2.sh sources it; a
  shadow toolchain that symlinks it runs the INSTALLED nextpnr. build-variant.sh writes each variant its own.
- **Reproduction: PASS.** tc/base rebuilt research/data/suite/board/v14_1b/binary_search.spec (farm part v14_1b task
  16, seed 1, P 31176) with board_rebuild.sh, work files in ~/dev2/proj/afpga-npnr/runs/base (never the board agent's
  ~/runs/bq): sdf 49bac850 and trimmed fasm 810f90ab, both the spec's. The command line the flow runs: heap placer
  (the arch default; no SA refinement after it), router2, --ignore-loops --seed S --freq 83 --timing-allow-fail.
- Inbox 23:2x UTC: the owner's "nothing in npnr is off limits" (relayed by the afpga session, now in PROGRAM);
  answered in ~/dev2/proj/afpga-npnr/replies/2026-11-29-2310-nothing-off-limits.md.
- **What nextpnr optimises today (read from the reproduction's pnr.log):** its timing analysis knows one clock, the
  bench harness's fclk0 (83 MHz target); with --ignore-loops every kernel path is unconstrained (the LUT latches and
  C-elements are loops, there is no kernel clock). So the kernel is placed by wirelength alone (HeAP, then an SA
  refinement at temperature 0 whose "timing cost" sees only harness paths), and router2 gives every kernel connection
  criticality 0 (its base cost is still delay, so an uncongested connection takes its fastest route). Research's
  --no-tmdriv test (countloop, +4.4 %) agrees: the timing-driven part is not what shapes the kernel.

