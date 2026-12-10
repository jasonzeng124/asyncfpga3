# gsplit: the clocked bench harness out of the gate-level simulation (owner 2026-12-04 19:00, "this gls is so slow")

Helper run, 2026-12-04 20:14 - 21:22 UTC (times from `date -u`). Routes: glsval's rebuilds, nextpnr-xilinx
`research_tc/npnr_a16` (sha256 8ea1dd8ebae975ea, its build.log's 10 patch checks ok); nothing was routed here. Worktree `/tmp/bot/wt_gsplit` =
origin/claude/research (3d952e827c) + `git apply` of gls_rule_portb.patch, corner_audit_padstall.patch, glsfast.patch
(in that order). No route was built (no nextpnr run, no toolchain change): every route below is glsval's rebuilt
route (`/tmp/bot/runs/glsval/<k>/hw_new`, nextpnr as in glsval's local check) and every GLS env is glsval's `new2/env`
(glsfast path, same draw). Everything here is the decoded-netlist GLS with prjxray SDF delays (fid models, m50 draw).

## 1. The measurement: how much of a draw is the harness

Route collatz s1, glsval's draw (K 10101), the glsfast path (`new2/env`), one vvp per arm, `vvp -v` + `/usr/bin/time -v`.

**Method A, the A/B (the number to read).** The same draw run twice from the same env: (base) netlist_baked.v as the
flow runs it; (split) the same netlist with the harness interior replaced by the cycle-level model of section 2. The
kernel, its boundary, the PS7 model and the runt monitor are byte-identical gate-level instances in both arms, and the
run.log lines are identical, so the difference is the harness interior's gate-level cost minus the model's own cost.

| collatz s1, draw 10101 | vvp s | compile s | RSS GB | time steps | thread wake-ups | assign events | other events |
|---|---|---|---|---|---|---|---|
| base (glsfast) | 283 | 30 | 1.75 | 15.5 M | 90.7 M | 72.3 M | 43.7 M |
| split (levelized model) | 114 (first version, same work per edge) / 128 (final; load 8-10) | 6 | 0.48 | 13.5 M | 35.9 M | 17.2 M | 40.2 M |
| split (event mode) | 112 | 34 | 0.53 | 13.3 M | 35.8 M | 17.0 M | 43.9 M |
| split + 2 extra levelized passes per edge (model-cost probe) | 161 | 6 | 0.48 | 13.5 M | 35.9 M | 17.8 M | 40.2 M |

**Method A', what the split's time is made of** (collatz, same draw, two groups of runs each started together; node
load 15-21 on 16 cores, so absolute seconds are inflated, read the differences inside a group): 20:58, split with the
runt monitor 139 s / without it 88 s; 21:00, all without the monitor: levelized 80 s, levelized + 2 extra passes per
edge 114 s (17 s per pass), event mode 63 s. So, of a split draw: **runt monitor ~50 s (36 %), kernel + boundary + clock + PS7
~53 s (38 %), levelized model ~27 s (19 %; event mode ~10 s)**.

- **Harness share of the base draw's vvp time: ~65-70 %.** Scaling the 21:00 split to the 114 s run that ran beside the
  base's load: model ~22 s, monitor ~41 s, kernel + boundary + PS7 ~44 s; base 283 s = harness interior gate level
  ~191 s (283 - 114 + 22) + runt monitor ~41 s (~15 %) + kernel / boundary / PS7 ~44-50 s (~16-18 %).
- Thread wake-ups fall 60 %, assign events 76 %; "other" events barely move (they are the kernel's and the monitor's).

**Method B, value changes per class (what the events are).** `$dumpvars(1, top)` over 30-35 us (417 bench cycles,
inside call 5), each net's value changes attributed to the cell class that drives it (through its ICBUFs)
(`research/tools/gsplit/vcd_split.py`):

| class | base: changes | % | split: changes | % |
|---|---|---|---|---|
| clock tree (BUFG -> every flop's CK, 2 per cycle) | 1 606 540 | 70.9 | 103 540 (122 boundary flops + PS7) | 15.2 |
| kernel (bridge_i.udut.*, 1234 cells) | 539 764 | 23.8 | **539 764** (identical: 97 719 cell outputs + 442 045 wires) | 79.5 |
| harness interior (1800 FF, 3831 comb) | 98 090 | 4.3 | 27 309 model regs | 4.0 |
| constants, PS7, boundary cells, loops, latches | ~20 000 | 0.9 | ~8 000 | 1.2 |

So the harness's cost is the clock: 1924 flops x 2 clock-wire changes per cycle, each waking the fid flop model; the
interior logic itself changes ~65 cells per cycle. The kernel did exactly the same work in both arms.

**What these cannot show.** Value changes are not time: a flop's clock edge costs several thread wake-ups in the fid
model, a kernel LUT input change a transport assign plus a sample event; only method A gives time, and its split arm
includes the model's own cost (the probes' 17-23 s per pass come from runs under load). Walls are single runs
on a shared node (load 8-10 of 16; the main session's simulations ran beside these), so +-15 % per run; the base and
split arms of section 3's end-to-end check ran at the same time, which is the fair wall comparison. One route (collatz)
for the split of the kernel's share; xorshift and test_memory_1 below give the same direction.

**What is left for an engine:** after the split a collatz draw is ~115-140 s of vvp: the kernel + its boundary at
gate level ~45-55 s (80 % of the remaining value changes are the kernel's), the runt monitor (GATE_RUNTS=1,
gen_runt_mon.py, 161 watched nets) about as much, the model ~20-27 s levelized / ~10 s event mode. The monitor's cost
was its wiring, not its work, and is fixed in a separate patch (section 4a): with it a split collatz draw is ~90-100 s,
of which the kernel + boundary is over half. An engine for the kernel's ~1.2-1.4k cells and ~8-10k routed wires is what
remains; the harness is no longer the cost.

## 2. The prototype: what is split and how the boundary is chosen

`research/tools/gsplit/gsplit.py ENV ROUTED_JSON OUT.v [MONITOR.v ...]` reads gen.py's `netlist_baked.v`, `names.map`
and nextpnr's routed JSON (kernel names) and writes `netlist_split.v` (same `module top`, same instance names):

- **Gate level, unchanged instances, delays and ICBUFs:** the kernel (cells named `bridge_i.udut.*`); any harness
  combinational cell on a combinational loop (the bridge's own C-elements; 1 on collatz, 5 on test_memory_1);
  latches, RAMB18 / DSP48 (kept whole: a RAM's bench-side port registers become boundary); and **the boundary**:
  - the LAUNCH cone: the harness's combinational fan-in of every kernel input, back to and including the first flops;
  - the CAPTURE cone: the harness's combinational fan-out of every kernel output, up to and including the first flops
    (it also reaches PS7 RDATA directly: a status read mux; kept);
  - the launch cone of every boundary flop's asynchronous pins (an ASYNC SR, a clock that is not the bench clock).
  - PS7 model, BUFG, constants, pads.
- **Cycle level (the interior):** every other harness cell. All interior flops are on the bench clock (checked; the
  script stops otherwise), no interior cell reads a kernel or capture-cone net (asserted), no combinational loop in the
  interior (checked).
- **The model (default, levelized):** one process on the BUFG output's rising edge. It reads the gate-level nets it
  depends on at the edge (boundary flops, launch LUTs, PS7 outputs: all launched by this clock after the edge, so
  pre-edge values), evaluates the interior LUT / F7-F8 / CARRY4 functions in topological order at zero delay (LUT:
  INIT index, and on any x / z pin the gate's own `?:` tree, FID_LUT6's x behaviour), clocks every flop
  (`SR === 1 ? SRVAL : CE ? D : Q`), applies ASYNC clears after the edge and at t = 2 ns.
  - Outputs a gate-level cell or a monitor reads: a flop's Q **at its own clock arrival + TCKQ** (exactly when the
    gate's Q moves; 527-708 ps on collatz); a combinational net is evaluated again **half a measured bench period
    after the edge** and driven then (it may read gate nets that move after the edge: a boundary flop's Q, a PS7
    output). Its routed ICBUFs to the gate-level readers are kept.
- **Event mode (`GSPLIT_MODE=event`):** the same interior as zero-delay structural LUTs (the `?:` tree) / muxes /
  carries, flops in one edge process whose visible Q moves at clock arrival + TCKQ only when it changes, ASYNC SR acting
  on its net, outside-read comb nets as 2 ns transport copies.
- **Sizes (collatz / xorshift / test_memory_1):** gate level 1458 / 1738 / 1492 LUTs, 122 / 182 / 143 flops, 9538 /
  11444 / 9948 ICBUFs; model 3509 / 3469 / 3719 LUTs, 1800 / 1732 / 1807 flops, 29590 / 29174 / 31213 ICBUFs dropped.
  Boundary: launch comb 216 / 321 / 247, capture comb 86 / 123 / 114.

**The first version was wrong, and the comparison caught it:** test_memory_1 hung (no BENCHRES at all) when the
combinational outputs were driven right after the edge from the new interior state and the OLD value of a boundary
flop (a write-response path reads its own boundary flop's Q through an interior LUT); a per-edge flop-by-flop VCD diff
found it (first differing flop at 1.050 us). Evaluating those outputs half a period later fixed it; collatz and xorshift
had passed with the wrong version, so one route per kernel does not prove the model.

## 3. Results: IDENTICAL on all three routes

Compared exactly as glsval.sh: bench_gate.sh's verdict line (its own Python, cut out at run time) and every BENCH* /
RUNT* / MEMPORT* / RAMB18 line, against glsval's glsfast run (`new2`) on the same route and draw.

| route | draw | lines | levelized | event mode | vvp s base -> levelized -> event | compile s base / lev / ev |
|---|---|---|---|---|---|---|
| collatz s1 | 10101 | 172 | IDENTICAL | IDENTICAL | 283 -> 128 -> 112 | 30 / 6 / 34 |
| xorshift s1 | 10102 | 173 | IDENTICAL | IDENTICAL | 424 -> 164 -> 133 | 37 / 7 / 39 |
| test_memory_1 s4 (arrays, 2 RAMB18) | 10403 | 74 (incl. BENCHMEM arrays) | IDENTICAL | IDENTICAL | 92 -> 17 -> 10 | 32 / 6 / 39 |

(base vvp of xorshift ran under the heaviest load; read the end-to-end walls below for before / after.)

**End to end, the flow's draw path** (`research/tools/gsplit/gsplit_val.sh`: bench_gate_m50.sh twice AT THE SAME TIME
on the same route, glsfast vs `GLS_SPLIT=1` (levelized), K = 10000 + 100 seed + 1, GATE_RUNTS=1, GATE_MEMEXP; whole
wall incl. gen.py, the cached decode / SDF, compile, vvp, verdict):

| route | draw | base vs split | wall s base -> split |
|---|---|---|---|
| collatz s1 | 10101 | IDENTICAL | 400 -> 153 |
| collatz s1 | 10102 | IDENTICAL | 390 -> 162 |
| test_memory_1 s4 | 10401 | IDENTICAL | 164 -> 80 |
| xorshift s1 | 10101 | IDENTICAL | 452 -> 210 |

**ANNOTATE_DONE** (`research/tools/gsplit/annotate_split.sh`: gsplit.py on `netlist.v`, `annot.sdf` cut to the CELLs
kept at gate level, cells/gls/tb_gate.v through iverilog's annotator): all three print ANNOTATE_DONE with **0 SDF
warnings / errors** (11163 / 13395 / 11610 CELLs kept). The check can fail: the same split netlist with the UNCUT
annot.sdf gives 35129 / 34637 / 37051 SDF warnings.

**Negative controls (collatz s1, draw 10101), each must come out DIFFERENT:**
- `GSPLIT_NEG=cap_early`, a harness model that captures one cycle early (the interior reads what each capture flop is
  about to sample, its D, instead of its Q): **DIFFERENT**, both modes. Every call's latency is one bench cycle shorter
  (call 0: cycles 258 -> 254, latmin 124 -> 123; call 1: 6 -> 5 ...; total cycles 3790 -> 3722) and FSMST differs,
  while the verdict still says PASS 17/17: only the per-call lines catch it, which is why glsval compares them.
- `GSPLIT_NEG=early`, the model's flop outputs 1 ps after the clock buffer's edge (inside the boundary flops' hold
  window) and its comb outputs 1 ps later: **DIFFERENT** from call 0 (odata 0x81 where the C says 0x6f, the bench's
  illegal-transition sticky set (ill=1d), runs of one call disagreeing (mism_st=3 in call 2)); the full run: **FAIL 8/17, cycles 203021, MISMATCH in calls 2, 4,
  13** (902 s of vvp: the hold violations it causes are slow to simulate).
- (The first, wrong version of the model, section 2, is a third: it hung test_memory_1.)

## 4. What is left

- **The bar is 61 routes** (owner: glsval-style, one route of every kernel, before it replaces the old path, no switch
  after). This is 3. A farm request: glsval_61's script with `GLS_SPLIT=1` as the new arm (gsplit_val.sh is that per
  route). Kernels with DSP48 or more RAM ports, and the two-port / padstall kernels, are untested.
- **Unchecked assumptions** (the 61-route bar is the empirical check): the interior closes timing at the bench clock
  (the model has no setup / hold check on interior flops); a PS7 output or boundary flop
  read by the interior has settled by the edge after it moved; comb outputs settle and reach their readers within
  half a period + wire (12 ns clock: 6 ns + <= ~3.5 ns ICBUF); an ASYNC SR from the PS7 only asserts at t = 0 (true in
  ps7_bench.v) - an interior-driven one is applied after the edge.
- **Not integrated:** `GLS_SPLIT=1` is a switch in build_ps.sh (the owner wants none after landing); GATE_ANNOTATE=1
  in bench_gate.sh still compiles the whole netlist.v (annotate_split.sh is the split's check); gsplit.py lives in
  research/tools/gsplit and would move into cells/gls (a memo key of every flow in flight: lands with a flow version).
- **Speed next:** with the monitor fix below, the kernel + boundary is over half of a split draw's vvp time. Event
  mode cuts the levelized model's ~20-27 s to ~10 s but compiles ~30 s slower (3.5k GS_LUT6 instances), so it pays only
  on long draws (sobel / video_filter) until a lighter LUT primitive gets both. Then the engine (20:35 section) for the
  kernel only.

## 4a. A side finding: the runt monitor's 161-bit vector (runt_scalar.patch, separate)

gen_runt_mon.py assigned every watched net into one `wire [NN-1:0] s` and watched `s[g]` in a generate loop, so each
change of any watched kernel net was sent to all 161 bit-selects. `runt_scalar.patch` (cells/gls/ps/gen_runt_mon.py)
emits one scalar `always @(tb_ps.dut.nX)` sampler per net instead (same code inside, same `edge_` calls); the
generated file differs from today's only in those lines (checked on all three routes).

| run (same draw as section 3) | lines vs glsfast's new2 | vvp s |
|---|---|---|
| collatz split, vector monitor / scalar monitor (paired, 21:06, load ~22; the scalar one hand-made, the patch's output up to reg names) | IDENTICAL / IDENTICAL | 141 / 90 |
| collatz split, no monitor at all (20:58 group) | (no RUNT lines) | 88 |
| collatz split / xorshift split / test_memory_1 split, scalar monitor (21:09, load ~23) | IDENTICAL x 3 | 100 / 118 / 19 |
| collatz BASE (glsfast, full harness), vector / scalar monitor (paired, 21:15, load ~22) | IDENTICAL / IDENTICAL | 341 / 271 |

It touches cells/gls (a memo key of the flows in flight), so it lands like glsfast: with a flow version, after the
same glsval-style check.

## 5. Reproduce

```
W=/tmp/bot/wt_gsplit; G=/tmp/bot/runs/glsval
git -C /tmp/bot/repo worktree add $W origin/claude/research      # 3d952e827c
cd $W && for p in twoport/gls_rule_portb padstall/corner_audit_padstall glsfast/glsfast; do git apply research/data/$p.patch; done
git apply /tmp/bot/runs/gsplit/gsplit.patch
# direct A/B on glsval's env (same route, same draw as glsval's new2):
mkdir -p /tmp/x/split/fid && cp $G/collatz/new2/env/fid/equiv.txt /tmp/x/split/fid/ && cd /tmp/x/split
python3 $W/research/tools/gsplit/gsplit.py $G/collatz/new2/env $G/collatz/hw_new/collatz_bench_gen_routed.json netlist_split.v $G/collatz/new2/env/runt_mon.v
$W/research/tools/gsplit/run_env.sh $PWD netlist_split.v $G/collatz/new2/env/runt_mon.v          # VEC=..., MEMEXP=1 for arrays
(cd $W && research/tools/fifteen/kernel_oracle.sh collatz < research/data/eventgraph/gate/col18.hex) > /tmp/x/exp.txt
$W/research/tools/gsplit/judge.sh $PWD /tmp/x/exp.txt $G/collatz/new2/env/run.log $G/collatz/new2.verdict
#   GSPLIT_MODE=event: event mode; GSPLIT_NEG=cap_early | early: the negative controls
# end to end, the flow's draw (base and split at the same time):
cd $W && research/tools/gsplit/gsplit_val.sh $G/collatz/hw_new collatz_bench_gen 1 research/data/eventgraph/gate/col18.hex /tmp/x/exp.txt /tmp/x/val
#   test_memory_1: oracle by ORACLE_RUNS=2 ORACLE_MEMOUT=memexp.txt research/tools/suite/oracle_mem.sh test_memory_1 research/data/suite/vec/test_memory_1.hex,
#   then gsplit_val.sh ... test_memory_1_bench_gen 4 research/data/suite/vec/test_memory_1.hex exp.txt OUT memexp.txt
# annotation check:
research/tools/gsplit/annotate_split.sh $G/collatz/new2/env $G/collatz/hw_new/collatz_bench_gen_routed.json /tmp/x/annot $G/collatz/new2/env/runt_mon.v
# the event split (method B): dump_mon.v as in /tmp/bot/runs/gsplit/collatz/vcd_base, then
python3 $W/research/tools/gsplit/vcd_split.py NETLIST netlist_split.v.class.tsv win.vcd
```

Run dirs: `/tmp/bot/runs/gsplit/<k>/{base,split,ev,val,annot,mon_new_split}`, collatz also `val_j2`, `vcd_base`,
`vcd_split`, `prof2`, `prof_nomon`, `prof_split2`, `pn_*`, `mon_*`, `pair_base_*`, `neg_*`, `ev_neg_cap_early`.
Patches (relative to the worktree's base, origin/claude/research + the three patches): `/tmp/bot/runs/gsplit/gsplit.patch`
(new files listed in `gsplit.files`, plus the GLS_SPLIT hook in build_ps.sh) and, separately,
`/tmp/bot/runs/gsplit/runt_scalar.patch` (cells/gls/ps/gen_runt_mon.py only).

## 4. The farm check, gsplitval_61 (2026-12-05, request at 65f2207445): 61 / 61 IDENTICAL, both runs
- One route per kernel (glsval_61's 61 specs, rebuilt byte for byte). One m50 draw per route three times: old = the branch
  + the task patches + glsfast; new1 / new2 = + gsplit.patch + runt_scalar.patch with GLS_SPLIT=1 (new1 makes the route's GLS
  cache, new2 reads it). Compared: the verdict line and every BENCH / RUNT / MEMPORT / RAMB18 line of run.log.
- **Result: IDENTICAL / IDENTICAL on all 61** (rows: gsplitval_61_rows.tsv; K, seed, same1, same2, t_old, t_new1, t_new2).
- **Draw wall:** summed 89339 -> 20826 / 20674 s (0.233 / 0.231 of the glsfast path). Per route, new2 / old: median 0.253,
  0.140 (simple_example_1) to 0.370 (collatz64). Sequential runs on shared farm nodes.
- This meets the owner's bar (12-04 19:00: the same verdict and the same per-call times on one route of every kernel).
  It lands with v19 as the only path: GLS_SPLIT's switch goes, and the annotate check (ANNOTATE_DONE, SDF warnings) joins the
  draw path.

## 5. Landed with flow v19 (2026-12-05), as the only path
- gsplit.py / gsplit_lib.py moved to cells/gls/ps/. build_ps.sh splits every gen_bench.py bench (PS_HOST=ps7_bench.v); there is
  no GLS_SPLIT switch. Other hosts (ps7_master.v's gcd_ps) and Dynamatic's GLS (research/tools/dyn38/gls38.sh, its own build)
  simulate the whole netlist.
- bench_gate.sh's GATE_ANNOTATE=1 now annotates the netlist the run simulates: gsplit.py on netlist.v, annot.sdf cut to the CELLs
  kept at gate level (cells/gls/ps/gsplit_sdf.py; annotate_split.sh uses it too).
- GSPLIT_MODE=event (the levelized model's alternative, section 4 "Speed next") stays an experiment, unused by the flow.
- Local check before landing (wt_v19, the v19 request bodies): collatz s1 and test_memory_1 s1 gave v18's result lines field for
  field, sdf= included.

## 6. Before / after on the farm, per task (owner 12-04 19:00: "measure the harness split first: it decides how much is left for an engine")
suite13t_s5a_v19x (flow v19: v18 + the rule patches + glsfast + gsplit + runt_scalar, unrolling not touching these kernels)
against flow v18's same (kernel, seed 1), from scratch on both sides; phase_prof wall seconds, v19 / v18 (results:
suite13t_s5a_v19x and suite13t_s5a_v18_1a / _1b on claude/cluster). Every v19 result line equals v18's field for field,
sdf= included (6 of 6).

| kernel | task wall | rule | gls-sim | gls-compile | gls-gen | nextpnr |
|---|---|---|---|---|---|---|
| collatz | 1864 / 3769 = **0.49** | 337 / 755 | 489 / 1570 | 247 / 342 | 84 / 113 | 115 / 133 |
| gcd | 5459 / 6507 = **0.84** | 3431 / 4241 | 289 / 880 | 921 / 570 | 224 / 136 | 107 / 88 |
| test_memory_1 | 1593 / 1369 = **1.16** | 186 / 180 | 457 / 409 | 286 / 267 | 166 / 63 | 65 / 48 |
| spmv | 5386 / 5566 = **0.97** | 1578 / 2356 | 1315 / 1755 | 1440 / 492 | 202 / 130 | 114 / 89 |
| digitsum | 11277 / 30027 = **0.38** | 5353 / 25246 | 2410 / 2800 | 1957 / 732 | 188 / 116 | 219 / 166 |
| binary_search | 8987 / 12602 = **0.71** | 1349 / 1943 | 5263 / 8088 | 617 / 589 | 133 / 177 | 232 / 198 |

Not paired: sobel s1 (v18 never finished it: TIMEOUT at 720 min, its trim-only resume 81 % gls-sim) PASS on v19 from scratch
in 440 min, gls-sim 16580 s (63 %), rule 5407 s; video_filter s1 (v18's line is from a trim-only resume, 13955 s) 24441 s
from scratch on v19, gls-sim 12295 s (50 %).

- **Task wall median 0.775** (0.38-1.16); predicted 0.30-0.60: **missed**. Per phase: the rule 0.21-1.03 (the rule patches);
  **gls-sim only 0.31-1.12**, against the single draw's 0.23 in gsplitval_61; gls-compile UP 1.07-3.0x (glsfast's FID_LUT6
  generate scopes: fixed by research/data/glsfast/lutvar.patch, 61 / 61 identical, draw wall 0.765, lands with the next
  flow); gls-gen up 1.3-2.6x (gsplit.py runs per build).
- **Why gls-sim fell so much less than a draw (a hypothesis, not measured):** the split covers the draw path (build_ps.sh
  with ps7_bench.v). research/tools/eventgraph/fullstack_dump.sh compiles and runs its own run.vvp of the WHOLE baked netlist
  (harness included) on the suite's vectors, and fullstack_bands.sh likewise; both are in gls-sim, and the memory kernels'
  draws keep their RAMs and memory-port boundary at gate level. phase_prof.py now names gls-sim / gls-compile time by
  file (run.vvp = the dump, run_baked.vvp = a draw, gate.vvp = the annotate check), so the next flow tasks say how much of
  gls-sim is the dump.
- **What is left for an engine:** after lutvar, gls-sim is 5-63 % of a task (gcd 5 %, collatz 26 %, spmv 24 %, binary_search
  59 %, sobel 63 %), and the rule 20-63 %. If most of gls-sim is the dump's whole-netlist run, splitting the dump the way
  the draws are split (the kernel is gate-level in both) is the next lever, before a new engine.

## 7. The event-graph dump on the split netlist (2026-12-05: exact on 4 routes locally; dumpval_61 next)
**Why:** section 6's open question, now measured. phase_prof.py names gls-sim by file: on suite13t_s5a_v20sz's tasks
(flow v20) the dump's vvp (run.vvp: research/tools/eventgraph/fullstack_dump.sh compiles and runs the WHOLE baked
netlist, harness included, with `$dumpvars(1, tb_ps.dut)`) is ~80 % of gls-sim (iterative_sqrt s1: 892 s, against the
draws' run_baked.vvp 184 s). The draws have run the harness at the cycle level since flow v19; the dump never did.

**What:** the same dump on gsplit.py's netlist. The dump's readers (eventgraph.py, hold_trace.py, hold_bits.py,
select_arrival.py, mux_settle.py, trace.py) read nets named under `bridge_i.udut.` (the kernel, gate level in both) and
ONE harness net, `bridge_i.mem_busy` (eventgraph.py's host memory windows), an interior flop of the harness that the split
would not drive (spmv, first try: no windows). A keep monitor (`keep.v`: `wire k_mem_busy = tb_ps.dut.<net>;`) makes
gsplit.py drive it, as it drives every interior net a monitor reads. Scripts: research/tools/gsplit/dump_split_ab.sh
(one route: the whole-netlist dump, then the split one from the same build, eventgraph.py on both, dump_cmp.py, times),
research/tools/gsplit/dump_cmp.py (the waveform compare).

**dump_cmp.py:** every net's value changes (time and value), attributed to the gsplit class of the cell that drives it
(through ICBUFs). EXACT = every kernel-named net identical; bridge_i.mem_busy identical from 2 ns on (the split drives
interior nets from its 2 ns settle, x before; the gate's async clear made it 0 at time 0); every net a gate-level cell
drives identical, except the capture cone's combinational cells (they read interior nets the split drives half a bench
period after the edge: their transients move by design, the capture flops' Q must not and do not). Negative control:
one value change of one kernel net dropped from the split dump (xorshift s1 n7372 = bridge_i.udut.n100_req, its 10th of 22)
-> DIFFERENT, the net named. (A first control dropped the net's 100th change, which does not exist: it changed nothing and
the compare said EXACT, correctly.)

**Results, flow v20's seed-1 routes rebuilt by board_rebuild.sh (npnr_a18), the tree HEAD + lutvar.patch, the flow's band
column, the suite's vector file:**

| route | BENCHRES | eventgraph | dump_cmp: kernel nets / gate-level nets differing / capture-cone nets differing | whole netlist compile + vvp | split: gsplit + compile + vvp | split / whole |
|---|---|---|---|---|---|---|
| xorshift s1 (sdf 762e1a7a) | identical (19 lines) | P 14672 ps, 372 nodes, 538 arcs; nodes.tsv / arcs.tsv identical | 2876 identical / 0 of 22716 / 35 of 99 | 25 + 233 = 258 s | 0.7 + 10 + 78 = 89 s | 0.34 |
| fill s1 (d8b78b62, memories) | identical (5) | P 17689 ps, 588 / 829; files identical; 161 mem_busy windows both | 2189 / 0 of 18902 / 39 of 167 | 25 + 132 = 157 s | 0.7 + 9 + 34 = 43 s | 0.27 |
| spmv s1 (ef4ac9a1, memories) | identical (4) | NO STEADY STATE on both, the same marker and intervals; 205 windows both | 4316 / 0 of 32743 / 164 of 228 | 35 + 148 = 183 s | 0.9 + 14 + 36 = 51 s | 0.28 |
| gcd s1 (e6fce7db) | identical (8) | P 36436 ps, 796 / 1219; files identical | 10984 / 0 of 78928 / 36 of 100 | 68 + 100 = 168 s | 1.4 + 42 + 41 = 85 s | 0.51 |
| **sum** | | | | **766 s** | **268 s** | **0.35** |

- Every row: DUMP-SPLIT-EXACT. eventgraph.log differs only in its work-dir line and the aperiodic-net count (381 -> 298,
  919 -> 802, 797 -> 666: harness nets that no longer toggle); check.txt likewise.
- Times are wall seconds on the cluster node, two runs at a time (load 4-10): the split side from a scratch form of dump_split_ab.sh's
  form, the whole side rerun alone (compile + vvp only) in a copy of the same build, so the shared prefix (xray_delay.py,
  gen.py) is in neither column. The rerun's dump body is byte-identical to the first run's on all four (only the VCD's
  $date differs): the whole-netlist run is deterministic, so a difference in the A/B is the split's.
- What is left is the kernel: gate-level cells kernel / interior harness = 2731 / 5485 (xorshift), 2032 / 5984 (fill),
  3900 / 6280 (spmv), 10596 / 5645 (gcd), so gcd gains least (split compile still 42 s); the dump's vvp falls 2.4-4.1x, its
  VCD 2.4x on xorshift (207 -> 86 MB).
- Per files: research/data/gsplit/dumpsplit_local/ (dump_cmp.py outputs, both eventgraph logs, summaries).

**The change:** research/data/gsplit/dumpsplit.patch, on HEAD + research/data/glsfast/lutvar.patch (it edits the lines
lutvar's PS_NO_RUN touches): fullstack_dump.sh and fullstack_bands.sh write keep.v, run gsplit.py, compile
netlist_split.v + keep.v instead of netlist_baked.v, and delete netlist_split.v after the compile (netlist_baked.v stays:
the graph tools read it). No switch. Both files are in memo-key trees (research/tools/eventgraph; corner is not, but goes
with it), so it lands with lutvar as the next flow version, when no resumable flow is in flight.

**Its check, research/cluster/requests/dumpval_61.sh:** research/tools/gsplit/dumpval.sh on the 61 seed-1 routes of
research/data/glsfast/routes_v18s1.txt: old = HEAD (flow v20's dump), new = HEAD + lutvar + dumpsplit (what lands), the
band column and DUMP_FIELD=min (eval_task.sh's hold and tmin dumps), the suite's vectors; BENCHRES, eventgraph (log,
check.txt, nodes.tsv, arcs.tsv) and dump_cmp.py per row. Pass = 122 / 122 rows.
- **Local end-to-end run of dumpval.sh** (a1154751d3, fill s1 rebuilt by board_rebuild.sh, npnr_a18): band IDENTICAL(5) /
  SAME / EXACT, dump wall (fullstack_dump.sh + eventgraph.py) 238 -> 67 s; min IDENTICAL(5) / SAME / EXACT, 206 -> 67 s.
  dump_split_ab.sh on the same route in HEAD's tree (no lutvar: its whole-netlist compile 43 s, the split 11 s): EXACT.
  **dumpval_61 FILED** 2026-12-05 18:2x UTC; prediction in its header (122 / 122; wall new / old summed 0.30-0.55).

**dumpval_61 RESULT (61 of 61 tasks; the last, image_resize s1, at 23:38 UTC 2026-12-05): NOT exact -- 117 of 122 rows
pass all three checks; the prediction (122 / 122) is missed.** Rows: dumpval_61_rows.tsv.
- BENCHRES identical 121 / 122, dump_cmp EXACT 121 / 122, eventgraph SAME 117 / 122.  image_resize s1 (task 24, preempted
  once, 2 h 15 min on its second start): band and min IDENTICAL(2) / SAME / EXACT, 2357 / 2650 -> 762 / 762 s.
- **divmods s1, divmodu s1 (both columns, 4 rows):** BENCHRES identical and the dumps EXACT, but eventgraph.py crashes on the
  split dump (evaluate(): an input net with no value): their graphs (no steady state; CHECK FAIL in the old run too) reach
  harness nets (trace.py's cycle ends at bridge_i.p_end_req1 / fclk0_bufg1) that the split no longer drives.
- **cmpchain s1, min column (1 row):** one call 5 -> 6 bench cycles (results identical), then 905 kernel nets differ; the first
  must-match divergence is bridge_i.bench_o_ack, a boundary flop whose D is the bench FSM's st[2:0], interior (cycle-level in
  the split). At the min column an FSM transition that samples the kernel's output handshake lands a cycle later in the
  split. This section's model does not cover an interior flop's own setup / hold (above); which way silicon goes is not
  shown. Its band column is EXACT.
- Wall (fullstack_dump.sh + eventgraph.py, old + new over the 122 rows): 94432 -> 25462 s, **0.270** (predicted 0.30-0.55;
  at 60 tasks 89425 -> 23938 s, 0.268).
- **Decision:** the dump split does not land as an exact (no-switch) change. lutvar lands alone (lutval_61: 61 / 61). A
  split dump could still be an opt-in for periodic kernels' eventgraph, with the two failure kinds above as its known
  limits; not done. The draws' gsplit (in the flow since v19) shares the cycle model of the interior: the cmpchain row is a
  mechanism by which a draw's per-call cycle count can move by one (results unaffected).

## 8. dumpval_61's five failing rows: two causes, two fixes (2026-12-06)
**cmpchain s1, min column (+1 bench cycle in one call).** The split's interior samples, at each bench clock edge, what its
sources launched at the previous edge. The gate does that only where the interior meets its own setup / hold at the bench
clock. At the min SDF column it does not everywhere: sync_o_reql[1] (c_007455, THD 262 ps)
gets its D 9 ps inside its hold window, so the whole netlist's fid flop goes metastable and resolves (seeded noise) to
the new value, a cycle before the split's. Whole netlist 5 bench cycles for that call, split 6.
**Fix (gsplit.py):** a static check on the baked delays: min / max arrival at every interior flop's D / CE / SR (through
the harness's combinational cells and ICBUFs, from bench-clocked flops at clock arrival + TCKQ and the PS7's outputs at its
clock pin + 100 ps), against [clock arrival + THD, GSPLIT_PERIOD + clock arrival - TSU] (TSU / THD 25 ps where the cell has
0). A flop that fails is kept at gate level (class "timing" in class.tsv) with the whole comb fan-in cone of those pins, so
it samples what the gate samples with the same model, delays and seed. A pin whose cone reaches an asynchronous source is
counted, not moved (those cones are the launch / capture boundary's already). split.txt prints the count and each failing
pin with its slacks. On cmpchain s1: min column 1 flop fails (hold slack -9 ps), 5 cells move (1 FF, 4 LUTs); band column
none. dump_cmp.py compares the timing cells' nets from 5 ns on (their model-driven inputs start at the 2 ns settle).
The draws (bench_gate.sh, +FCLK_PS=12000) run the same gsplit.py: where an interior flop fails at a draw's delays, the
draw's split now keeps it at gate level too; gsplitval_61 (61 / 61 identical at m50) did not test that case.
**Checked 2026-12-06 (build only, no simulation):** the check on 4 judge draws of each of gsplitval_61's 61 routes
(research/data/glsfast/routes.txt, as rebuilt for rule6's check; bench_gate.sh draw:K bands and within-die scatter, K =
10000 + 100 x seed + 1..4; gen.py's baked netlist, then gsplit.py): **0 of 244 draws has a failing pin**, so no draw's
split changes. With nothing flagged, the new gsplit.py's netlist_split.v and class.tsv are byte-identical to HEAD's
(xorshift s1 draw 10101; split.txt gains its one count line). Script: /tmp's drawsta.sh (scratch; its loop is
bench_gate.sh's draw case plus `PS_NO_RUN=1 build_ps.sh` and gsplit.py). So the check only acts at the prjxray min column
(and band, in principle): the dumps that eval_task.sh's hold / tmin steps run, which dumpval covers.

**divmods s1, divmodu s1 (both columns).** Their auto marker rises once per call (P = 1284000 ps = 107 bench clocks, stride
2): a period that is a whole number of bench clocks lets harness nets repeat with it, so the whole netlist's graph has
harness nodes and its walks read harness interior nets, which the split dump does not carry (eventgraph.py crashed on a
pin with no value). Section 7's premise that the dump's readers read only kernel nets (and mem_busy) holds for the other
readers (hold_trace.py, hold_bits.py: bd_link / bd_pipe nets and kernel latches, whose sources are kernel or launch-cone
nets, gate level in the split) but not for eventgraph.py on such a period. Of dumpval_61's 122 rows these 4 are the only
periods that are bench clock multiples.
**Fix (fullstack_dump.sh, fullstack_bands.sh, eventgraph.py):** the split dump leaves dump_split.flag (the bench clock
period) and whole_dump.sh (the pre-split dump of the same run: netlist_baked.v, the same plusargs; the whole run's log is
run_whole.log, the reason whole.log; it removes the flag once BENCHRES is in run_whole.log). On a flagged dump
eventgraph.py holds its stdout back; if the period is a multiple of the bench clock, or any read of another net's edges
(a pin's source, trace.py's cause / val_at / chain) is of a net an interior cell drives, it runs whole_dump.sh and execs
itself again with the same arguments -- so its output is the whole netlist's, byte for byte. The callers (lane2_run.sh,
eval_task.sh, p_corner.sh, lane.sh, storage_pass.sh) remove netlist_baked.v only after eventgraph.py.
research/tools/gsplit/dumpval.sh now runs dump_cmp.py before eventgraph.py (so DUMP is the split dump's) and marks a
redump EVENTGRAPH ...+WHOLE.

**Local results (2026-12-06, the v18s1 routes rebuilt on npnr_a18; old = HEAD's whole-netlist dump, new = + lutvar +
dumpsplit2.patch, which is what dumpval_61_r1 runs on top of flow v21):**

| route | column | BENCHRES | EVENTGRAPH | DUMP | timing check | wall old -> new (s) |
|---|---|---|---|---|---|---|
| cmpchain s1 | band | IDENTICAL(17) | SAME | EXACT | none | 244 -> 63 |
| cmpchain s1 | min | IDENTICAL(17) | SAME | EXACT | 1 pin (hold -9 ps), 5 cells | 207 -> 64 |
| divmods s1 | band | IDENTICAL(24) | SAME+WHOLE | EXACT | none | 383 -> 325 |
| divmods s1 | min | IDENTICAL(24) | SAME+WHOLE | EXACT | none | 344 -> 321 |
| divmodu s1 (the request's body, task 11) | band | IDENTICAL(20) | SAME+WHOLE | EXACT | none | 270 -> 244 |
| divmodu s1 (the request's body, task 11) | min | IDENTICAL(20) | SAME+WHOLE | EXACT | none | 238 -> 241 |
| binary_search s1 | band | IDENTICAL(7) | SAME | EXACT | none | 579 -> 123 |
| binary_search s1 | min | IDENTICAL(7) | SAME | EXACT | 1 pin, 4 cells | 512 -> 119 |
| fill s1 | band / min | IDENTICAL(5) | SAME | EXACT | none | 257 / 236 -> 72 / 68 |

- Negative controls: dumpval_61's rows are the unfixed split on the same routes (cmpchain min DIFFERENT, divmods / divmodu
  crash). A redumped row costs about the split plus the whole dump (divmods ~0.9 of the old wall, not 0.27).
- One run before PYTHONHASHSEED was pinned: divmodu band / min and divmods min were +WHOLE with nodes.tsv / arcs.tsv
  identical and eventgraph.log / check.txt differing only in the order of the failed CHECK's "in trace only" / "in graph
  only" lists (set order per process; the old tree's two runs of one dump differ the same way).
- **dumpval_61_r1 FILED** (research/cluster/requests/dumpval_61_r1.sh, on flow v21): 61 routes x 2 columns; prediction in
  its header (122 / 122; +WHOLE on the 4 divmods / divmodu rows only; wall 0.27-0.32). On a pass the split dump lands as
  the next flow version's code (v22), no switch.
