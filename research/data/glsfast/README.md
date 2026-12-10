# The faster GLS: same verdict, same per-call results, less time (owner 2026-12-03 20:35, "make the simulation fast")

`glsfast.patch` applies on HEAD + the flow's two task patches (research/data/twoport/gls_rule_portb.patch,
research/data/padstall/corner_audit_padstall.patch). It is carried as a patch while flow v18's parts wait for the farm
(cells/gls is a memo key of the flows in flight) and until research/cluster/requests/glsval_61.sh has compared it with
today's GLS on one route of every kernel. Then it goes into cells/gls with no switch, and the old path goes.

Where the time went (research/JOURNAL.md 2026-12-03, "where the time goes"; research/tools/prof/phase_prof.py):
a collatz task is 65 % GLS (42 % simulation, 24 % rebuilding per draw what is the same for every draw of a route),
27 % the sizing rule, 3 % nextpnr; inside the simulation the clocked bench harness (1922 slice FFs, 3812 LUTs at
83 MHz) costs more than the kernel (1221 LUTs, no FF).

What the patch changes, each exact by construction (no event moves in time):
- prims.v / fid_core.vh: a LUT builds only the output it drives (gen.py writes `.OUSE(6|5)`; nextpnr's SLICE_LUTX bel
  drives one of O5 / O6), and its mux tree is continuous `?:` assigns instead of a function call (the same vector `?:`,
  so the same x behaviour; zero-time glitches between the levels are filtered by the 1 ps sampler that already
  filters those between two pins of one step);
- prims.v, the fid slice FF: `newgen` and `launch` inline (a task call is a forked thread in vvp), and the runt tests'
  cheap terms first (nested ifs), the same statements in the same order;
- cells/gls/ps/gls_cache.sh: xray_delay.py's SDF, fasm2net.py's decoded netlist and fasm_equiv.py's verdict made once
  per route, filed under the md5 of their inputs, the tool and its environment; build_ps.sh no longer compiles gate.vvp
  (bench_gate.sh with GATE_ANNOTATE=1 and fid/bram/memport_gate.sh compile the one they run).

Local check (one m50 draw, old tree against new twice, 2026-12-03 22:07 UTC; nextpnr routes of the profiled local tasks):

| route | verdict and BENCH / RUNT / MEMPORT / RAMB18 lines | draw wall old -> new (cache made) -> new (cache read) |
|---|---|---|
| collatz s1 (17 calls) | identical, identical | 555 -> 474 -> 431 s |
| xorshift s1 (19 calls) | identical, identical | 626 -> 639 -> 448 s |
| test_memory_1 s4 (6 calls, arrays) | identical, identical | 228 -> 314 -> 177 s |

(old and new1 ran at the same time on one node under load 30-50, so the middle column is noisy.) The model edits
alone, on collatz s1's first 4 calls with the netlist compiled once: vvp 113.5 -> 90.3 s, output md5 equal.

## The farm check: glsval_61, PASSED 2026-12-04 18:4x UTC (61 / 61 IDENTICAL twice); it lands with the task patches
- **Request:** research/cluster/requests/glsval_61.sh, at commit e94544eb60. One route of every kernel; the rows are in `glsval61_rows.tsv`.
  - Each route is rebuilt with research/tools/rebuild_prefix.sh, then judged by the measured-band gate three times on the same route: old (this tree), new1 (+ glsfast.patch, which makes the GLS cache), new2 (reads the cache).
- **Same verdict and per-call times, every kernel:** new1 and new2 both IDENTICAL to old on all 61. Compared: the verdict line and every BENCH / RUNT / MEMPORT / RAMB18 line (per-call results, cycles, latencies, runts, arrays, the RAM checks). All 61 verdicts PASS.
- **Before / after, the gate's wall summed over the 61 routes** (old, new1, new2 run one after another on a shared farm node):

  | run | wall (s) | / old |
  |---|---|---|
  | old | 89292 | 1 |
  | new1 (cache made) | 79583 | 0.891 |
  | new2 (cache read; a flow's later draws of a route) | 75849 | **0.849** |

  - Per route, new2 / old: median 0.790, range 0.422 (dot2) to 1.539 (while_loop_3). Six routes are above 1 (spmv, nest3 s2, test_divui, fir, gcd, while_loop_3).
  - The three runs did not run side by side, so node load moves single routes. The sum is the number to read.
  - This is less than the local draws (collatz 0.78, xorshift 0.72, test_memory_1 0.78).
- **Where the time goes in these tasks** (phase_prof over all 61, all three runs; wall s):

  | phase | wall s | % |
  |---|---|---|
  | gls-sim | 213566 | 84.0 |
  | gls-compile | 13425 | 5.3 |
  | gls-gen | 8662 | 3.4 |
  | gls-delaycalc | 6772 | 2.7 |
  | nextpnr | 4258 | 1.7 |
  | bitstream | 3052 | 1.2 |
  | gls-equiv | 1896 | 0.7 |
  | gls-decode | 1882 | 0.7 |
  | python-other | 773 | 0.3 |

  GLS simulation is two thirds, and the patch's model edits act only inside it. The cache removes most of gen / delaycalc / decode / equiv from a route's later draws.
- **Landing:** glsfast.patch applies on HEAD + the two task patches (it edits cells/gls lines that gls_rule_portb adds), and cells/gls is a memo key (draw and stack memos) of v18's parts and resumes.
  - It lands with the task patches, when v18 becomes the flow. Until then it is applied as a patch: the old path goes then, with no switch.

## Compile cost (2026-12-05): glsfast's FID_LUT6 made iverilog ~3x slower; a generate-free form gets it back, same simulation

**Why looked:** v19x on the farm (4 of 8 tasks, unpaired against v18's): gls-compile (iverilog) ROSE on gcd 570 -> 921 s
and spmv 492 -> 1440 s while nextpnr (unchanged code) moved only +20-35 %. Local A/B on one node (v18 8f5696121 vs v19,
spmv / gcd s1 side by side, an iverilog wrapper logging every call): the eventgraph dump's full-netlist compile (run.vvp,
netlist_baked.v) cost 38-50 s CPU on v18 and 84-209 s on v19, on the same route at the same load.

**Where (one route, spmv s1 sdf ef4ac9a1, fullstack_dump.sh's compile, CPU s; node load ~20 on 16 cores, so read pairs run
back to back):**

| netlist from | cells/gls | compile |
|---|---|---|
| v18 | v18 | 35.6 |
| v18 | v19 | 262 |
| v19 | v19 | 131 / 100 / 79 (three runs) |
| v19 | v19 + v18's mux FUNCTION in FID_LUT6 (OUSE generates kept) | 104 |
| v19 | v19 + v18's whole FID_LUT6 (no OUSE) | 41 |
| v19 | v19 + FID_LUT6 as three generate-free modules (both / O6 only / O5 only) chosen by ONE generate in SLICE_LUTX | **32 / 34** (v19 alone back to back: 100 / 79) |

So the cost is glsfast's 15 per-LUT generate scopes (OUSE: 11 pin-delay blocks, 2 samplers, 2 resolvers), ~63 s here,
plus its vector mux chain, ~27 s; not the netlist. The three-module form keeps every process glsfast built (the mux chain,
the unused half pruned) and puts one generate per LUT, as v18 had none for OUSE.

**Same simulation:** the baked spmv netlist through both (spmv.hex, +NRUNS=2): run logs identical once the source paths
the warnings print are normalised (4 calls: cycles, latencies, signatures, odata; BENCHSUMMARY t_end 50587032); vvp 181 ->
165 s (not slower). Not yet: the 61-route check.

**Also:** build_ps.sh compiles run_baked.vvp (the split bench on v19) for fullstack_dump.sh and fullstack_bands.sh, which
delete it unrun: up to ~100 s per route build. The patch gives build_ps.sh PS_NO_RUN=1 (stop after gen.py), set by
those two callers.

**`lutvar.patch`** (this directory): both changes. It touches cells/gls and research/tools/eventgraph (memo keys of every
flow in flight), so it lands with a flow version, after a glsval-style farm check (61 routes, every verdict / BENCH / RUNT
/ MEMPORT / RAMB18 line identical, old vs new). A path printed from inside FID_LUT6 (%m) changes (u.g_r6.r6 -> g_lut.u.r6);
none appears in a flow's compared lines on this route. cells/gls/fid/f3/tb_f3_arbtie.v's u.r6 paths are v18's again.

## lutvar's 61-route check: lutval_61_r1 (filed 2026-12-05 11:28 UTC at 14a4d09461, done 13:3x)
glsval.sh per route on flow v18's seed-1 in-place routes of all 61 kernels (research/data/suite/board/v18s1, rebuilt by
board_rebuild.sh to their sdf and trimmed fasm on npnr_a18), one m50 draw (K = 10000 + 100 * seed + 1, GATE_RUNTS=1):
old = HEAD (flow v20's GLS), new1 / new2 = HEAD + lutvar.patch. Rows: lutval61_rows.tsv.
- **61 / 61 IDENTICAL on both new1 and new2** (the verdict line and every BENCH* / RUNT* / MEMPORT* / RAMB18 line); every
  verdict PASS. Predicted 61 / 61.
- **Draw wall new2 / old: 0.765 summed** (18271 / 23881 s; predicted 0.70-0.95); per route median 0.649, p10 0.484, p90
  0.860, from test_int16 0.295 to fir 1.081.
- (The first filing, lutval_61, stopped every task at board_rebuild.sh's refusal of the specs' FASM placeholders, before
  any GLS; it filled 57 of the md5s.)
- Not checked here: fullstack_dump.sh's PS_NO_RUN=1 path beyond spmv s1 (EQUIVALENT, same BENCHRES).
**Decision: lutvar lands as an exact change with the next flow version** -- when no flow that resumes on today's tree is in
flight (cells/gls and research/tools/eventgraph are memo keys): v20pr_r, suite13t_s5a_v20_tl1 and v18's 4b_r1 now.
**LANDED 2026-12-06 as part of flow v21** (with npnr's rule6, research/data/rulefast/README.md): lutvar.patch applied to
cells/gls/fid_core.vh, cells/gls/prims.v, cells/gls/ps/build_ps.sh, research/tools/eventgraph/fullstack_dump.sh and
research/tools/corner/fullstack_bands.sh; the patch file stays as the record. In flight then: only sobel s4's resume
(suite13t_s5a_v18_4b_r1_r2), on its own checkout at b211be156d.
