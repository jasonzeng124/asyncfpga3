# sc_v22s1r task 18 (video_filter s1, flow v22): the farm's fast-point FAIL, rerun locally

The corner sanity check (research/tools/corner/splitcorner.sh, "not a gate"; a failure is reported before anything
changes) gave, on the farm (sc_v22s1r task 18, commit 9370088e20, npnr_a18 8eb763d9512916cd), `farm_rows_18.tsv`:

    slow (x 1.0, lines 0.854)  PASS 1/1 cycles 7234 ... x 2 on 2 of 1355 nets
    fast (x 0.046, lines 0.0)  FAIL 0/1 cycles 0 | MEMORY wrong in batch(es) 0 | runts: NO MONITOR OUTPUT

The farm's run dir was deleted with the job. Rerun locally, 2026-12-07 09:55-11:45 UTC: worktree at 53a1a8222d (its
code = 9370088e20's; they differ in cells/hw/mock_xsdb_vec.tcl, a mock-bench test file, and docs), the same TC
(npnr_a18, cells/verify/toolchain.sh OK), sc_v22s1r's body (BQ_FASM_REPORT=1, PNR_TIMEOUT=21600), and the run dirs
kept.

| file | what |
|---|---|
| rebuild.txt | board_rebuild: video_filter seed 1 OK, sdf 93cd3db0, trimmed fasm dbf5004a: the farm's (its rebuild.txt said the same) |
| rows_18.tsv | the local row: **slow PASS 1/1 cycles 7234, fast PASS 1/1 cycles 2988**, both EQUIVALENT, arrays = the C's, runts 0/0/0 |
| benchres.txt | both points' BENCHRES / RUNTSUM lines |
| slow_runts.txt, fast_runts.txt | the per-net monitor table: the only entries are x pulses |
| fast_rerun_gate.out, fast_time.txt | the fast point's gate run a second time, alone, under GNU time: the same verdict and cycles; the largest process peaked at 8.23 GB RSS in a 17.5 min run |

What it shows:
- The fast-point FAIL is not a property of the route. The verdict line is bench_gate.sh's reading of a run.log that
  holds no BENCHRES, no BENCHMEM and no RUNTSUM line: memexp has call 0's arrays and memgot has nothing, so "MEMORY
  wrong"; no RUNTSUM, so "NO MONITOR OUTPUT". The fast vvp produced no output. It did not produce wrong data. The GLS is
  deterministic on the same netlist, SDF and vectors. The same route passes here twice, with identical output both
  times.
- The x's are start-up x's under reset. Slow: n83__2_u_ack at 9980 ps and n86__2_u_ack at 11149 ps. Fast:
  n80__2 / n83__2 / n86__10 _u_ack at 4637-5019 ps. All are uack.chain.g[1] of a constant source's links: three free-running
  sources (bd_src -> constant -> a 12-way bd_fork), n80 = constant 4 (MLIR lines 87-88), n83 = 3 (90-91, into ushli38),
  n86 = 2 (93-94). All of them come before ps7_bench.v raises aresetn (16
  AXI clocks of 12 ns), and long before the kernel's reset is released.

What it does not show: why the farm's fast run died. A plausible cause, not checked: memory. The task had 12 GB.
splitcorner runs both points' gates at once, and the farm serializes only the compiles (compile_slot.sh with one
slot). One point's largest process alone reaches 8.23 GB here. The other sc_v22s1 / sc_v22s1r routes all ran
in the same 12 GB. Their peak memory was not measured.
For a future splitcorner request with video_filter-sized kernels: mem >= 24G.

## image_resize s1 (sc_v22s1r task 8), run locally as a hedge

The farm's task 8 had no result after 6.5 h (started 2026-12-07 06:07 UTC, no rc). The same body was run locally,
12:06-12:35 UTC (same worktree, TC and settings as above). `rebuild_image_resize.txt`: sdf 47f513fa, trimmed fasm
2ca918e2, the spec's. `rows_8_image_resize.tsv`: slow PASS 2/2 cycles 6756, fast PASS 2/2 cycles 2784, both
EQUIVALENT with arrays = the C's, runts 0/0/0, no x, narrowest 5623 / 2315 ps.

With this, all 70 seed-1 routes of sc_v22s1 + sc_v22s1r pass at both points (flow v22's 62 suite routes, 49 of them v20's spec, plus
the arbiter tree's 8; no runt).
Two of them were judged here, not on the farm: video_filter s1 and image_resize s1.
The farm's task 8 finished later (rc 0 after 25985 s): `farm_rows_8_image_resize.tsv` is the local row exactly (the same
rebuild md5s, PASS 2/2 at both points, cycles 6756 / 2784, narrowest 5623 / 2315 ps). So image_resize s1 has been judged
on the farm too.
