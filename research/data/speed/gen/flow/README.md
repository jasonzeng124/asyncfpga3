# The generator in the flow's call sites (helper gen_flow, 2026-12-22): prepared, NOT applied

Two patches (gensim_flow_ours.patch, gensim_flow_dyn.patch; sha256 in patches.sha256; base a2c78c3d83, both apply at
1843cf46e5+) replace vvp in every judge on both sides: research/tools/eventgraph/gensim.sh (new: generate, compile once
per structure hash + code md5, run each draw with its own delay table), bench_gate.sh (no iverilog / vvp), edge_task.sh,
suite_one.sh (+ m36 / m50), trim_shrink.sh; dyn38's gls38 / sweep38 / edge38 / run38. A refused netlist or run prints
`GENSIM-REFUSED <reason>`, exits 3, is never a verdict and never falls back to vvp; the callers stop on it. The
generator is used from HEAD (no pinned copy). The SDF annotation gate is kept.

They change MEMO KEYS of running flows (research/tools/eventgraph, suite_one.sh's draw key): applied only in the switch
commit, when no AUTO_CKPT flow that should resume is in flight.

## The switch commit waits for (the owner's bar, PROGRAM 21:20 / 22:37: same verdicts, per-call lines and edges as vvp
on every suite kernel, both sides; then vvp leaves the path with no switch)
1. gen_prim's combined order fixes (research/data/speed/gen/prim/), re-validated on HEAD's stage 4;
2. gen_s5's coverage (RAMB18 port B, registered / BCASC DSPs: refused today, ~half of Dynamatic's routes);
3. gen_suite's farm campaign (every v30 route's judged rungs, generator vs the farm's stored vvp outputs) coming back
   SAME, and the Dynamatic side's equivalent;
4. decisions recorded below.

## Checks (byte compares; Dynamatic logs normalized only for the build dir's path)
- bench_gate draws (suite_one style): run.log, verdict, runts.txt, draw file identical: lfsrfind s1 (2 draws), horner s2
  x8 with DSP48E1 (2), binary_search s1 (1; a second generator-only draw shows the binary reused).
- edge_task ladder: test_memory_12 s4 x2 in full = the farm's vvp task val_edge_b2/45 (result line, rows, the 5 runs'
  verdict and BENCHRES md5s, ladder, rung bits).
- Dynamatic sweep38: binary_search s1, fill s1 at 3 PASS + 2 FAIL periods: logs, judge38, memory dumps, sweep.tsv rows.
- Negative control: draw 10101 with draw 10102's delay table: DIFFERENT (206 run.log lines). Refusal (PS_MON_GEN):
  GENSIM-REFUSED, exit 3, no run.log.

## Cost (farm phases.txt per campaign kind; estimate_core_h.txt)
Simulation CPU per draw 96-125x less (binary_search 393 -> 4.1 s); a Dynamatic period 65-130x. Per draw total CPU
110 -> 48 s (lfsr), 267 -> 139 s (horner); build_ps.sh (gen.py) is then the largest phase. Core-h: our edges -38 to
-81 %, builds -12 to -34 % (fullstack_dump.sh, about half of a build's vvp, stays on vvp: the generator writes no VCD),
Dynamatic edges' simulation -96 % or more. gcc -O2 costs ~70 s per structure on our side (the harness model): on small
kernels more than vvp did (tm12's edge judges 42 s CPU on vvp, ~216 s patched). -O1 runs as fast as -O2 at half the
compile; -O0 compiles in ~3 s and runs ~1.6x slower; outputs identical at all three (gcc_opt.txt).

## Decisions (research agent, 2026-12-22 04:1x UTC)
- gcc: -O1 at the switch commit (same run speed as -O2, half the compile, identical outputs). Revisit with a per-size
  choice only if a measured campaign says so.
- edgesave's bench_gate_stop / sweep38_stop patches (stop a GLS run at its first wrong call): dropped at the switch --
  a run takes seconds on the generator, and they conflict with these patches. edge38_scan (the top-down walk) and
  edge38_cache stay; edge38_cache's sw() gets this patch's refusal check merged by hand in the switch commit.

## Not covered
fullstack_dump.sh and other scripts outside the judging path still run vvp (callsites.txt); RAMB18 port B, registered /
BCASC DSPs refused; no end-to-end run-time refusal exercised (stubs only); one route per kind, one edge ladder, META
seeds <= 2.
