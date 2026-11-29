# npnr journal (branch claude/npnr)

Append-only. Newest entries at the bottom; keep "State of play" below current.

## State of play

- 2026-11-30 00:5x UTC (session 20261129T224449Z-1). Baseline tc/base (5d295050dc255e6c) reproduces farm v14_1b
  routes byte for byte (binary_search, if_loop_2, mul_example, test_stdint: sdf and trimmed fasm = the specs'), and
  their event graphs give the recorded P to the ps.
- **The lever: nextpnr times the circuit's own cycles** (npnr/patches/npnr-async-timing.patch = npnr-dev e79c6b16..
  HEAD; NEXTPNR_ASYNC_GRAPH=template from mk_template.py). **First GLS results, fixed sizes (the spec's sizes, seed,
  trims; trimmed bits remade; bits EQUIVALENT): mul_example s1 55289 -> 50026 ps (-9.5 %), test_stdint s1 47616 ->
  42456 (-10.8 %)** with toolchain a2 (sha256 9ef142467b4222d3); latency per call falls alike (464 -> 420, 400 -> 357
  cycles). Memory arrays not checked in this setting. binary_search s1 (a2) and the first variant's retime pending.
- Toolchains (~/dev2/proj/afpga-npnr/tc): base, dev (36dba713a52923ae, first calibration), a2 (arc calibration), a3
  (50f6e1b050ebbc6c, + NEXTPNR_ASYNC_REFINE pass), a4 (a2e2d8acb318f532, + data-path criticality both ends).
- Next: binary_search's GLS; if_loop_2 (template ready); the flow (local_part.sh, sizes follow the route), with and
  without NEXTPNR_ASYNC_DATA; then a farm plan (templates for the suite, then the A/B against v14's seeds).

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

### 2026-11-30 00:2x UTC: where binary_search s1's cycle goes, and the cycle-time timing in nextpnr
- **The critical cycle, hop by hop** (npnr/tools/hops.py on the route's own event graph, P 31176 = the farm's): 62
  arcs, **wire 27186 ps, cells 3990 ps -- 87 % of the cycle is wire.** Inside matched delays 11094 ps over 32 hops
  (a delay line is mostly wire too: 62 ps per LUT, 263-616 ps per hop); between instances 8512 (16 hops, mean 532);
  inside instances 7580 (14 hops, mean 541). By placement distance: same slice 263-354 ps, same CLB 323-461, 1-2
  CLBs 360-445, 3-5 ~520, 6-10 616-932, beyond 10 rows 811-885. Four hops of 6-21 rows cost 3.4 ns (11 % of P);
  three of them enter a trimmed delay line deep inside it (joined -> ucmpi0.udly.chain.g[3], n16_req ->
  ucmpi1...g[3], m_req -> usetup...g[5]): bd_delay's side taps make the line's input net fan out to every element,
  so the trimmed entry is wherever g[k] landed, and router2 reaches it through the shared tree.
- **The judge's wire delay vs placement** (npnr/tools/fit_wire.py, 17032 slice-to-slice connections of the route):
  ~360 ps in one CLB, +45-50 ps per row, +25-90 per CLB column, +100-200 on nets of fanout > 8; a linear fit with
  fanout gives r = 0.888 (rms 231 ps). nextpnr's own routed delays track the judge closely: r = 0.983 over 21737
  connections (judge at the flow column = 0.94 x nextpnr - 69 ps). So nextpnr can time the cycle in the judge's units
  from its placement (the fit) or its route (the linear map).
- **What nextpnr optimises today:** only the harness clock is timed; the kernel is placed by wirelength, router2's
  cost here is the old one where criticality changes nothing but ordering (critical sinks share the net's tree via
  the source_uses discount, and pay congestion like any other arc).
- **Built:** npnr-dev 03601c87 (npnr/patches/npnr-async-timing.patch): common/async_timing.cc (template loader;
  arcs mapped to (net, sink cell) -- all 541 of binary_search's map; max cycle ratio by cycle improvement over
  Bellman-Ford; reduced costs; per-arc worst-cycle slack by a Dijkstra from every arc's head; criticality
  1 - s / (0.15 P)), hooked into get_criticalities() (HeAP every iteration, the SA refiner, router2 every iteration);
  Arch::predictDelay in the judge's units when a template is set; router2 crit_weight = max(0.05, 1 - crit^2) on
  congestion, history and the own-tree discount. The period is logged after placement and after routing.

### 2026-11-30 00:5x UTC: first fixed-size results, and a trap in research's variant tool
- **rebuild_variant.sh times the untrimmed circuit:** it trims the json and the fasm but not the .bit, and the full
  stack decodes the .bit (VERDICT NOT EQUIVALENT, the 8 trimmed LUTs). My first run's P 35953 was untrimmed: against
  the baseline's untrimmed 38575 (farm log) that is -6.8 %. fixed_ab.sh / retime.sh now remake the bit from the
  trimmed fasm. Told research in FOR-RESEARCH (it may reverse the crit file's fixed-size "+7 %").
- **Model calibration:** the in-nextpnr period after routing, with a routed-delay map fitted on all 21737
  connections, read binary_search's own route 16 % short (26267 vs 31176): long harness nets rule that fit. Refitted
  on the event graph's arcs (judge = 0.645 x nextpnr + 128 ps; placement fit 173 + 46 dx + 16 dy + ... , r 0.85):
  the route's model is then 31772 (+1.9 %). By that model a2 gives binary_search 29465 (-7.3 %); its after-placement
  estimate (26978) is optimistic -- the placer optimises against an estimate with ~105 ps rms per arc, and the worst
  cycle after routing collects the arcs that came out slow (long hops into the memory port's arbiter and the RLOC'd
  controllers remain: 750-970 ps).
- **Screening** (npnr/tools/screen.sh: nextpnr alone on the saved pre-placement json + the model, 1.5 min; the
  baseline toolchain reproduces the flow's route, model 31772): a3's refine pass makes 13 moves (26978 -> 26621 by
  placement, 29453 routed: no gain); HeAP crit exponent 3 / weight 30 is worse (29909).
- **GLS at fixed sizes (a2):** mul_example s1 55289 -> 50026 (-9.5 %), test_stdint s1 47616 -> 42456 (-10.8 %), both
  EQUIVALENT, every call completed, no illegal transition; the model had predicted ~0 to -3 % for them, so it is
  conservative there (one calibration kernel).

