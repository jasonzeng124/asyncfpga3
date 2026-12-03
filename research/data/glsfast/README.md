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
