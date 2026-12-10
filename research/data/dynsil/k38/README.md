# Dynamatic's GLS edge on the 38 kernels of the v16 headline: the pipeline, proved locally on 3, and the farm request

(research helper "dyn38", 2026-12-03; tools research/tools/dyn38/, scratch /tmp/bot/runs/dyn38/; owner's task in
research/PROGRAM.md, 2026-12-03 20:30 "the Dynamatic comparison")

**What this is.** research/data/dynsil/ measured Dynamatic's GLS edge (the shortest clock period at which every call is
right, in our back-annotated GLS at the measured band) on collatz and xorshift. This generalizes that pipeline to every
kernel of the v16 headline's 38 (research/data/dynsil/k38.txt: 15 scalar, 2 scalar with a divider, 9 memory load-only,
12 memory with stores), proves it locally on 3 kernels by running the farm request files themselves, and drafts the
farm request (three parts) that measures all 38 x 4 placer seeds. No headline number changes here: the farm results are the measurement.

## Local results (the request files run on this node, seed 1; nextpnr 6e5d224472232d5d, cells/verify/toolchain.sh passed)

| kernel (request task) | class | nextpnr ps | STA meas, dyn_corner ps | STA GLS band ps | EDGE ps | FIRST_FAIL ps | edge / STA | GLS runs | sim s | controls |
|---|---|---|---|---|---|---|---|---|---|---|
| collatz (a 5) | scalar | 15121.7 | 10288.2 | 10322.8 | 7455 | 7430 | 0.722 | 47 | 816 | 0.5 x STA FAIL, flip ok |
| iterative_sqrt (a 33) | scalar | 19361.1 | 13449.1 | 13486.4 | 10915 | 10890 | 0.809 | 41 | 1185 | 0.5 x STA FAIL, flip ok |
| mul_example (b 49) | memory-store | 7230.1 | 5258.5 | 5293.1 | 4945 | 4920 | 0.934 | 34 | 833 | 0.5 x STA FAIL, flip ok |

Every task: toolchain.sh passed, RTL check PASS, fasm_equiv EQUIVALENT, ANNOTATE_DONE with 0 SDF warnings, nocell 0
and lost arcs 0. Run with /tmp/bot/runs/dyn38/runreq.sh (TASK / JOBS / OUT / RUNS as a farm task sees them; JOBS 1, 1
and 2: 4 cores) on a node loaded ~2x; outputs /tmp/bot/runs/dyn38/req/, the TSV (collect38.sh)
/tmp/bot/runs/dyn38/local3.tsv. Two earlier drafts of edge38.sh gave the same EDGE / FIRST_FAIL on the same routes
(/tmp/bot/runs/dyn38/req_proof1/, req_proof2/).

- **collatz s1 reproduces research/data/dynsil/ exactly**: the route is byte-identical to dynsil's seed 1 (FASM md5
  7bc070d2, SDF d69c1436: wrap38.py's output equals dynsil_wrap.py's but for its header comment), the four STA columns
  equal dynsil's to the digit, and EDGE / FIRST_FAIL are 7455 / 7430 ps as published (README.md table, seed 1). The
  refinement ran exactly edge.sh's (period, META_SEED) set; 47 GLS runs where edge.sh ran 54
  (research/data/dynsil/collatz/s1/edge_suite_sweep.tsv: the ladder below 7430 is not run). The .bit md5 differs from
  dynsil's because the bitstream header holds the frames file's path; the FASM is identical.
- **mul_example (memory, load and store on one array, void: the array is the answer)**: failures below the edge are
  wrong arrays and wrong cycle counts (4760 ps: element [60] of call 1 wrong, 1012 cycles against 1002), hangs further
  down. Between FIRST_FAIL and the ladder's last pass META_SEED decides (4785-4920 pass at META 0, fail at META 1 or
  2), as dynsil saw.
- **iterative_sqrt (scalar, a 4-cycle multiplier, a select with antitokens, several loop exits)**: below EDGE the
  answers go wrong by early loop exits (10890 ps: call 4, isqrt(99) = 4 after 56 cycles against 9 after 72), more of
  them as the period falls (4 of 12 at 10790 ps). It is one of the three kernels whose zero-delay RTL check needs the
  always_comb copy (below); the GLS runs the netlist and passed at EDGE at all three META_SEEDs.
- Negative controls on every run (the request does them on every task): 0.5 x STA FAILs; judge38.py --flip J on the
  EDGE run fails exactly call J (for a void kernel the flip goes to element 0 of its first expected array).

## What was built (research/tools/dyn38/; dynsil's tools and every frozen tree untouched)

| file | what |
|---|---|
| k38.sh | the 38 (research/data/dynsil/k38.txt) derived from v16final_corner_namefix.md minus corner_table.py's --no-ratio, with each kernel's class |
| front.sh | dyn_all.sh's Dynamatic steps for any kernels (dynamatic-opt x4, hw.mlir md5 = the headline's record, dyn_export.py, dynamatic_est.py on the suite vectors, dyn_vsim.py clean), plus shape.py. All 38: md5 equal, dyn_vsim 0 differ (results, arrays, cycles) |
| shape.py | a kernel's interface: data / control channels, memrefs (size, width), stores, calls, cycles |
| exp38.py | the host's argument words; expected results from the C (dynsil's oracle.sh for scalar kernels, oracle_mem via dynamatic_est for memory kernels), cross-checked against est.txt's C column (exit 1 if they differ); expected arrays; per-call HANG bounds (estimator cycles + 1/8 + 64); the argument order checked against the estimator's |
| wrap38.py | dynsil_wrap.py + memories (below) + an argument register for kernels with no scalar argument (the plumbing echo). Scalar kernels: dynsil_wrap.py's output but for the header line |
| host38.py | gen_host.py + the memory backdoor calls, per-call HANG bounds, the run ends at its first HANG (a failing period costs little) |
| memmap38.py | the backdoor module: each wrapper RAMB18 -> nextpnr's BEL -> gen.py's names.map -> the decoded cell; $readmemh / $writememh of its array |
| judge38.py | judge.py + void kernels, arrays (16-bit slices recombined, x never matches), the collision flag, aborted runs |
| build38.sh | build.sh from the staged export (no Dynamatic needed; its copies are made writable): toolchain.sh, exp38, wrapper, zero-delay RTL check (must PASS), dyn_route.sh's yosys / nextpnr flags, fasm_audit, bitstream |
| gls38.sh | gls_build.sh + the backdoor module; same gates: sanitize_names.py and the nocell / lost-arc gate, fasm_equiv EQUIVALENT, ANNOTATE_DONE with 0 SDF warnings |
| sweep38.sh, edge38.sh | sweep.sh / edge.sh with the same grid, definitions and refinement loop, and fewer runs: the grid runs JOBS periods at a time from the top and stops after the first batch with a failure; in the refinement a step that has failed is not run at the later META_SEEDs. This ends at edge.sh's EDGE / FIRST_FAIL (argument in edge38.sh's header). 0.5 x STA and --flip controls on every task |
| edge38_eqtest.py | replays edge.sh's and edge38.sh's searches on random deterministic pass maps (META-dependent, non-monotone): 0 of 60000 differ. Its negative control is an earlier draft of edge38.sh that recomputed the window between META_SEEDs; that draft differs on 14016 of 20000 maps. (The draft's flaw showed in the mul_example proof: META_SEED 2 ran the window first, EDGE dropped, and 4970 / 4980 were never run at META_SEED 1. The result there happened to be right.) |
| run38.sh | one (kernel, seed) end to end, phase times, one result.txt status line |
| collect38.sh | the farm results (or a local root) -> one TSV: kernel, seed, status, sta_ps, edge_ps, first_fail_ps, ratio, cycles, ... |

**All 38 pass the zero-delay RTL harness check** (wrapper + export + host + backdoor: every result, cycle count and
array right; /tmp/bot/runs/dyn38/rtltest/), so every kernel class is supported; none is left out.

### Memories (21 kernels)

- Each memref (at most 1000 x 32 bits here) is two RAMB18E1 side by side in the ONE configuration the GLS models
  (bd_mem's: TDP, port A x18 = 1024 x 18, port B off, WRITE_FIRST; prims.v / fasm2net.py refuse any other). Port A
  serves the kernel: EN = loadEn | storeEn, WE = storeEn, ADDR = storeEn ? storeAddr : loadAddr, DI = storeData,
  DO -> loadData -- dyn_vsim.py's one-cycle read. Dynamatic's read_data_signals uses loadData only in the cycle after
  the load and registers it there, so WRITE_FIRST's DO change on a later store is never seen.
- **One port for load and store is right only if no cycle has both on one memref.** dyn_vsim.py's runs of every store
  kernel's calls: 0 such cycles (fill 80 stores, image_resize 1800 loads + 1800 stores, video_filter 2700 + 2700, ...).
  The wrapper keeps a sticky COLLISION flag per call (STATUS bit 8) that judge38.py counts as a wrong call.
- **Cost against Dynamatic's two-port BRAM:** one LUT (the address mux / the EN OR) on the kernel's paths into a stored
  memory's address / enable pins; none on a load-only memory after synthesis (storeEn is a constant 0).
- **The host fills and reads the arrays through a SIMULATION BACKDOOR** ($readmemh / $writememh on the decoded RAMB18
  cells' arrays, with the kernel held in rst), so no host mux sits on the kernel's pins. On a board this needs a host
  port and its mux. Because nothing in the netlist reads the arrays, the RAMB18s carry (* keep *): without it yosys
  deleted a void kernel's memories and with them its whole store path (mul_example lost its RAMB18s and its multiplier
  -- caught because the build counts RAMB18 cells).
- Expected arrays and results: research/tools/suite/oracle_mem.sh (the C, arrays refilled from the v2 file before each
  call), the same oracle dyn_vsim.py and our suite use.

### A zero-delay RTL artifact (not in the GLS)

digitdiv, digitsum and iterative_sqrt hang in the zero-delay RTL check of this wrapper but not in dyn_vsim.py's
testbench: iverilog runs Dynamatic's `always @(*)` / `always @(ins_valid)` blocks (merge, mux, join, control_merge)
only when an input changes, never at time 0; this wrapper's inputs are set by declaration initializers (no time-0
event), so the control merges' outputs stay x until a token reaches them. The RTL check compiles a copy of the export
with those blocks as always_comb (all 38 then pass); synthesis reads the export unchanged. The GLS runs the netlist and
does not have it (iterative_sqrt: see the table).

## The farm request

research/cluster/requests/dynedge38_a.sh (15 scalar kernels x seeds 1-4 = 60 tasks), dynedge38_b.sh (21 memory
kernels x 4 = 84 tasks) and dynedge38_c.sh (digitdiv and digitsum x 4 = 8 tasks: a GLS run of their 35-cycle divider
costs ~12 min, so they get their own time limit), one task per (kernel, seed), 4 cores each (DYN38_J = JOBS parallel
GLS runs). The task index is (kernel's place in its class in k38.txt - 1) x 4 + seed (collatz s1 = a 5,
iterative_sqrt s1 = a 33, mul_example s1 = b 49). A task reads the
staged export at $SHARED/dyn38/front/K/ (checked against front_manifest.sha256 here; farm tasks have no Dynamatic),
runs cells/verify/toolchain.sh, then run38.sh, and leaves result.txt (one status line), edge.txt, sta.txt (dyn_sta's
critical path), sweep_sorted.tsv, flip.judge, route.txt, gls_provenance.txt, phases.txt, toolchain.txt.

| part | kernels | tasks x cores | time limit | longest task (est.) | core-h (est.; high) |
|---|---|---|---|---|---|
| a | 15 scalar | 60 x 4 | 90 min | collatz64 ~21 min | ~29; 56 |
| b | 21 memory | 84 x 4 | 240 min | sumi3_mem ~71 min | ~100; 216 |
| c | digitdiv, digitsum | 8 x 4 | 540 min | ~170 min | ~90; 177 |

The model behind it: a task = build + GLS build (1-2 min; 3.5 for the divider kernels) + ~14 sequential sweep batches
(11-14 for the three proofs replayed at JOBS=4) x one GLS run. A run costs ~2-4e-5 s x cycles x LUTs (measured:
collatz 17 s, mul_example 25 s, iterative_sqrt 29 s, sumi3_mem 282 s, digitdiv 722 s; the divider and multiplier
kernels sit at the top of that range). "High" = every run 1.5 x slower and 21 batches. The time limits are ~3 x the
longest central estimate (research/cluster/README.md); PROGRAM.md's limit is 720 min (README.md still says 240). At
4 cores a task, the 200-core cap runs 50 tasks at a time.

Read with `research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_a
origin/claude/cluster:results/dynedge38_b origin/claude/cluster:results/dynedge38_c > dynedge38.tsv`.

**Staged on $SHARED** (`$SHARED/dyn38/front/`, 9.2 MB, 38 directories): per kernel front.sh's v/ (the exported
Verilog), hw.mlir, export.mlir, est.txt, vsim.txt, vec.hex, vec.src, shape.txt; sha256 of every file in
research/data/dynsil/k38/front_manifest.sha256 (1536 files). Remade by `research/tools/dyn38/front.sh OUTROOT $(grep -v
'^#' research/data/dynsil/k38.txt | cut -d' ' -f1)` on a node with $HOME/dynamatic (18 s for all 38 on 4 cores).

## What it does not show

- **Not the headline's routes.** Each kernel is re-routed in this functional wrapper (as dynsil did); the transferable
  number is edge / STA on one route. nextpnr's period here vs the headline's dyn_wrap.py routes: collatz +11 %
  (dynsil), iterative_sqrt +8 % (19.36 ns, seed 1, against the headline's 178.68 ns / 9.98 cycles = 17.90 ns). Memory kernels' headline routes had no BRAM at all (dyn_wrap.py drove the
  memory ports from registers); here the RAMB18 is on the paths, as it would be in a real deployment.
- **No margin of any kind** (dynsil's caveats hold: one band for every arc, no within-die scatter, no jitter, setup /
  hold as nextpnr's chipdb numbers, the fid flop's aperture noise decides FIRST_FAIL within ~100 ps).
- **The operating mode**: one call at a time, outputs always ready, rst between calls. Back-pressure would make other
  paths live.
- **Thin call sets**: the edge is the edge for the calls run. iir, loop_path, nested_loop, share_test_1, single_loop and
  video_filter have ONE call (the suite's own vector files: big arrays), fir / image_resize / vector_rescale two.
- **The ladder stops early**: periods below the first failing batch are not simulated, so "passes below FIRST_FAIL"
  counts only what was run (edge.sh ran the whole grid to 0.5 x STA). EDGE's definition does not depend on them, and
  a route whose edge is above 1.0 x STA is found by the ladder's upward steps (1.1 .. 3.0 x STA).
- **The single-port memory** costs Dynamatic one LUT on stored memories' address / enable paths (above); a two-port
  model would need prims.v / fasm2net.py / gen.py to model port B (frozen trees: not done).

## Open problems

- The RTL-check artifact (always_comb copy) is a harness workaround, stated above; the GLS is the measurement.
- Our side's edges on the same 38 (research/data/ouredge/'s method) are not part of this request.
- The board version (dynsil README "A board version would need"), plus a real host port for the arrays.
