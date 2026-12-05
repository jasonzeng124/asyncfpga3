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
