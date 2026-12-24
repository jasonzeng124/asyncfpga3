# OSS CVC on our GLS bench (owner 2026-12-21 21:20 / 22:37 UTC: "a faster existing simulator first"; "compiling to code and running it")

A helper of the research agent made this, 2026-12-21 21:3x-00:0x UTC. Working data (sources, builds, runs) is in
/tmp/bot/speed/cvc/ and was not kept; the built binary is /tmp/bot/speed/cvc/cvc_sr/build64/cvc64. Here:
cvc_bench.patch, scripts/, times/. Nothing in the tree was changed; cells/gls/ is untouched, and the patch was applied
to copies only.

## Build
- cambridgehackers/open-src-cvc at 1c5e043ec33e (2026-03-13, OSS_CVC_7.00b), gcc 13.3,
  `make cvc64 ARCHFLGS=-mstackrealign`.
- Without that flag every compiled simulation segfaults: the generated code calls the runtime on a misaligned stack.
- CVC calls gcc at compile time, so farm nodes need it.

## What CVC rejects or treats differently (scripts/cvc_prep.py rewrites copies; cvc_bench.patch = the source changes, cells/gls/prims.v, fid_core.vh, ps/tb_ps.v, ps/ps7_bench.v)
1. **Generate blocks chosen by instance parameters** (SLICE_LUTX's OUSE, FID_LUT6*'s FB6 / FB5): CVC makes a module
   copy per instance and memory explodes.
   - Capped at 14 GB, it died at 13 GB; the first, uncapped compile was OOM-killed at 22.6 GB (the job cgroup's
     oom_kill 1).
   - Fix: a generate-free variant picked by module name, 0.8 GB. Hierarchical paths change from c_N.g_lut.u to c_N.u.
2. A `task automatic` that waits on an event and calls another task hangs, compiled or interpreted. The three PS7 tasks
   are made static: exact here, since one initial block is their only caller.
3. $sdf_annotate runs at compile time whatever `if` surrounds it, so it is ifdef'd out of the baked run.
4. Specify path delays given by module parameters, and module-level specparams, are rejected (error 777).
5. **DSP48E1 is a blocker:** CVC segfaults copying the DSP module on horner s2 (27 DSPs). DSP kernels need model work
   first.
6. Unchanged and working: $dist_normal (the same IEEE reference code), $ln / $rtoi / real, $value$plusargs (including
   %s), $fopen / $fgets / $sscanf / $readmemh, 1'bx initializers, transport NBAs, 64-bit delays.

## Check (quadrec s4 x8 ship: the same netlist_split.v and plusargs; route by nextpnr 8eb763d9512916cd, edge flow e4d77653bd)
- Full 10 calls: vvp gives `PASS 10/10 cycles 546 VERDICT: EQUIVALENT`.
  - CVC's verdict line and all 11 BENCH lines are identical; the whole logs differ only in simulator banners and
    warnings; $finish lands at the same simulated time.
  - Also identical to the edge flow's own vvp ship run (same input md5s), to a CVC repeat, and to a CVC -O build.
- Negative control: +FID_LEVEL_PS=2 comes out DIFFERENT (batch 3 latency 98 -> 97).
- SDF: the annotated build, compiled with +sdf_log_file / +sdfverbose, set 106381 of 106381 IOPATHs. The only warning
  was a harmless DIVIDER notice. An unknown instance, a wrong port and an unmatched path are each reported as errors
  (CVC's equivalent of ANNOTATE_DONE). iverilog's gate check was not rerun beside it.

## CPU (user s; node load 60-95)
| | iverilog / vvp | CVC |
|---|---|---|
| compile | 49.6 s, 5.2 GB (77 s on a second compile) | 12.6 s, 0.8 GB (+0.16 s cvc_prep.py) |
| run | 7933 s, 2.8 GB | 749 / 855 s (two runs), 0.6 GB |
| whole draw, CPU | 8067 s | ~850-950 s |
| whole draw, wall | 2 h 26 min | ~17-20 min |

So **~9.3-10.6x on the simulation and ~8.5-9.5x per draw**. -O costs 316 s of compile and gains nothing (785 s).

## The owner's two questions (22:37)
1. **Compile once, load each draw's delays at run time: no.**
   - Compiled CVC bakes the SDF in at compile time: editing the file afterwards changed nothing.
   - A variable SDF file name crashes the compiler; the +sdf_during_sim check is inverted.
   - Our baked models take delays as parameters anyway, which SDF cannot reach.
   - A recompile per draw costs 12.6 s (~1.6 % of the run). A $readmemh delay table would avoid it but means rewriting
     every timing parameter: not worth it.
2. **Per draw, compile included:** CVC 13-38 s + 895-1081 s wall, against vvp 54-98 s + 8599 s.

## Not shown / next
- Untested: GATE_RUNTS, PS_MON_GEN, GATE_MEMEXP, RAMB18 kernels, DSP kernels (a known crash), Dynamatic's side.
- One route: the bar is every suite kernel on both sides (glsval_61's).
- Separate bug found: with GATE_ANNOTATE=1, bench_gate.sh exits on an unset $J under `set -u`.
- The storm (research/data/speed/vvp/) costs the same events in any engine; CVC is ~10x faster per event here.
