# genfast: where a draw's and a rung's CPU goes, and three changes that remove most of it

Helper genfast, 2026-12-23. PROGRAM.md 23:16 UTC, item 5 (Speed-ups), bullets 1-2. Bar: PROGRAM 22:25 UTC (the same
verdicts, cycle counts, latency sums and edges; the negative controls stay). Base f0de91b978. HEAD 351bcd89f8 changes
nothing under research/data/speed/gen, research/tools/eventgraph, research/tools/dyn38*, or cells/gls. Toolchain:
`TC=$SHARED/research_tc/npnr_a18 cells/verify/toolchain.sh` PASS (nextpnr 8eb763d9512916cd). Nothing was routed here.
Every route is an existing route from another helper's run (evidence/routes.tsv gives each one's source), so this README
reports no new nextpnr number. The node ran at load 60-90 on 16 CPUs throughout. CPU figures are user+sys from ONE sample
unless a median is given. Wall times cannot be compared between rows.

## 1. Where the CPU goes (measured before any change)

**One rung of an edge ladder.** Each rung gets new bits from mkrung.sh and so a fresh HW dir, which means gls_cache
misses. Steps as bench_gate.sh / build_ps.sh run them, CPU in seconds (evidence/profile/):

| step | digitsum s4 x2 (ship) | horner s2 u8 | Dynamatic varshift s3 x8 (gls38.sh, once per route) |
|---|---|---|---|
| xray_delay.py (prjxray SDF) | 46.7 | 24.9 | 14.2 (+ sanitize 1.7) |
| fasm2net.py (netlist from the bits) | 36.7 | 42.4 | 34.3 |
| fasm_equiv.py | 25.4 | 38.1 | 26.2 |
| gen.py at the meas band (margin_gate.sh) | 2.8 | 7.0 | 2.3 |
| gsplit.py | 2.1 | 2.9 | - (no cycle model) |
| gen_sim.py (C emit) | 1.1 | 2.0 | 1.9 (+ annot_gate 7.2, memmap 0.3) |
| gcc -O1, one unit | 33.7 | 39.9 | 2.4 |
| the run | 1.4-1.7 | 0.7 | per period |

**A suite draw.** This is bench_gate.sh column draw:K (suite_one.sh). On a route it has already seen, it hits gls_cache
(xray, fasm2net, equiv) and the binary cache (research/data/speed/gen/flow/draws_phases.tsv: gcc-cached on the second draw), but it still pays for
gen.py with wire scatter every time:

| gen.py, draw column | digitsum s4 (draw 10101) | horner s2 u8 (10101) | Dynamatic varshift x8 (gls38 DYNSIL_SCATTER_SEED=1) |
|---|---|---|---|
| CPU s | 94.1 | 132.9 | 84.6 |

A cProfile of that gen.py (digitsum, draw 10101) puts 387 of 398 s (cProfile-inflated) in `WireModel.factor`. For each of
the 58113 INTERCONNECT arcs it scanned every wire of the arc's net with `startswith` (811 M calls). For a non-LUT sink
whose pin name matched no site wire, it then scanned every wire again for each candidate wire (`not any(... for x in par)`,
47 M generator steps).

So the reviewers' "gen.py 45-135 s CPU per draw" is this wire model. It is not the netlist parse, the SDF read or the C
emit (gen_sim.py takes 1-2 s), and it is not gcc on a suite draw (cached).

gcc is the per-RUNG cost (~34 s):
- The cycle model (gsplit's bench harness, model_c) takes 33 of the 34 s at -O1. The same unit with the model's bodies
  emptied compiles in 1.7 s.
- The model's text is identical on all 7 rungs of digitsum s4, and on its meas and draw columns. The tables differ only
  in lut_init.

xray.sdf is byte-identical on all 7 digitsum rungs (and on 3 quadrec rungs), but it is keyed per rung by the md5 of the
trimmed JSON.

## 2. What changed: three patches plus the re-pin

The three code patches are independent; apply them in any order. `genfast_repin.patch` assumes C and A (see section 6).

**C. `genfast_wiremodel.patch` (cells/gls/gen.py, WireModel).**
- What it does: builds the same sink lists from a per-net index, built once per net. The index maps each site to its
  (wire, rest) pairs in the net's own order, plus the set of wires that some pip starts from. It also memoizes each
  pip's factor, which is a pure function of seed and pip.
- The old scans stay as comments beside the new lines.
- Why it is exact, by construction:
  - `w.startswith("SITEWIRE/<site>/")` holds exactly when the index's site key matches, and the order is kept.
  - "some pip of the net starts at w" holds exactly when w is in the driver set.
- Why it is exact, by test: section 3.

**A. `genfast_model.patch` (the cycle model compiled once per model text).**
- gen_sim.py: on a route with a gsplit model, it also writes the program as two units: model_gen.c (the model) and
  net_tab.c (net_gen.c without the model's bodies).
- gensim.sh:
  - Compiles model_gen.c once into CACHE/model_<MKEY>/model.o. MKEY = md5 of model_gen.c, rt.c, `gcc --version` and the
    options. The compile is flock'd and uses tmp + mv, like the binaries.
  - Per structure it compiles only net_tab.c plus the runtime (1.1-2.7 s) and links the cached object.
- rt.c:
  - `GS_MODEL_TU`: the model's unit, made of rt.c's 4-state helpers plus model_gen.c and nothing else.
  - `GS_MODEL_SPLIT`: gsx_set_sig / gsx_nba, the model's two calls into the runtime.
  - LM0's initializer holds the values lut_masks() computes, because the model's unit never runs lut_masks().
- net_gen.c is still written, unchanged:
  - VCD builds, Dynamatic's host (which has no model) and every other recipe (build.sh, dg_task.sh) compile it as before.
  - The structure hash is unchanged.
- compile_slot.sh: neither generator compile takes a machine-wide slot any more.
  - The per-structure compile is small.
  - The model compile peaked at 0.68-0.76 GB at -O1 on quadrec, digitsum and fold64, about what the one-unit compile
    needed.
  - iverilog's fallback still goes through compile_slot.sh, which is itself unchanged.

**B. `genfast_xray.patch` (reuse xray.sdf across the rungs of one route).**
- When it applies: only with GENSIM_CACHE set. edge_task.sh sets one cache per task, shared by its rungs.
- What it does: bench_gate.sh keeps xray.sdf there under the key from the new research/tools/eventgraph/route_key.py.
  The rungs after the first copy it. With GENSIM_CACHE unset, gls_cache.sh works alone, as before.
- The key is md5 of:
  - the routed JSON without SLICE_LUTX INIT and BD_TRIM_WAS, which are what a trim changes. xray_delay.py reads
    NEXTPNR_BEL, ROUTING and DSP / RAM parameters, never a LUT INIT.
  - the SDF
  - xray_delay.py
  - gls_key's environment
- Negative checks on the key: a PIP edit, an FF INIT flip, a NEXTPNR_BEL edit and a one-value SDF edit each give a new
  key. A LUT INIT flip gives the same key, by design.

**Cache keys.** The brief asked for rcache's scheme (toolchain plus the spec's sdf / fasm md5s). These caches use content
keys of what each step reads instead:
- The model object is keyed by its C text, rt.c, the gcc version and the options. A toolchain or route change that
  leaves the model text alone reuses it, which is correct. One that changes the text cannot hit.
- The xray SDF is keyed by gls_cache.sh's inputs minus the LUT INITs.

Neither key can go stale for any reason a route key would catch.

**Considered and not done (measured where stated):**
1. Delays as run-time data: they already are (delays.bin). gcc's time is the model's code, not constants.
2. -O0 for the model: it compiles in 2.1-2.9 s instead of 29-43 s, but the runs are 17-59% slower (section 5). Rejected,
   because the model is now compiled once per route.
3. -O2 for the model: a 76 s compile and a slower run.
4. A harness compiled per bench interface: what is left per structure is 1.1-2.7 s.
5. A structure / delay split of gen.py's other passes: at the meas band gen.py takes 2.7-7 s and gsplit 2-3 s.
6. A variant that keeps the runtime's val / DLY static (gs_bind): run times were inconclusive, so it was not adopted.

## 3. Bar

**Ours: 36 routes** (evidence/bar/ours_*.tsv; sources in evidence/routes.tsv).
- Each route was run with the baseline and the patched gensim.sh into separate caches, using the same env netlist,
  vectors and plusargs.
- 35 have a byte-identical run.log. The 36th, share_test_2 s2, gets the same refusal on both sides (DSP DPORT=1); only
  the work path in its log differs. Events, rc and stderr are equal on all 36.
- Verdicts come from bench_gate.sh's verdict code, with expected values compiled from the C
  (research/tools/suite/oracle.sh / oracle_mem.sh; kernel_oracle.sh for collatz64). They are SAME on 36/36:
  - 28 PASS and 8 FAIL
  - 4 mismatch FAILs, 3 GATE_STOP_FIRST stops, 5 array-checked kernels
  - cycles and latency sums equal on every route
- Rungs are cached as a ladder would cache them: digitsum's 6 later rungs, quadrec 034e d6/d7 and fold64 d5 hit the
  model object. varshift_dctl's max and min corners did not: gsplit kept different cells, so the model text differs.

**Which routes these are.** Kernels, seeds and forms of the generator bar's SAME list: digitsum s4 x2 (7 rungs: ship, ke,
ke1, d1-d4), lfsrfind s1 x2 / s2 x4, mul_example s1, test_memory_12, gather s4, branchloop s4, collatz64 s1 p8, varshift s1
x4 (and 8 dctl / ctl corner runs), quadrec s1 and 034e d6-d8, fold64 s1 x4 d4 / d5, horner s2 u8, countloop s1 x4, dot2 s4
x2, countnegative, ns_search, test_memory_10. The farm's route files are not on this node, so these are local routes of
those kernels.

**Edges.**
- digitsum s4 x2: ship..d2 PASS, d3 FAIL, so the edge is d2 on both sides. Also through the real judge (margin_gate.sh,
  GATE_STOP_FIRST, meas): d2 PASS 18/18 cycles 3064 and d3 FAIL stopped at batch 2, identical on both sides. On d3 the
  vvp shadow says SAME(log,verdict,benchres,trace) on both sides, so vvp independently agrees with the new binary on the
  failing rung.
- quadrec 034e: d6 PASS, d7 and d8 FAIL, so d6 on both sides.
- fold64 s1 x4: d4 PASS, d5 FAIL, so d4 on both sides.

**Dynamatic: 23 routes** (evidence/bar/dyn_ab.tsv).
- Each was run at the route's nextpnr period and at 0.6 of it, META 0, with run38's plusargs and judged by judge38.py.
- 22 routes x 2 periods are SAME on run log, memory dumps, judge line, rc and stderr. Among the rows: 38 all right,
  5 hangs, 1 wrong-result (xbingcd p7675).
- edn_fir_s4 gets the same refusal on both sides (DSP MREG=1); only the work path differs.
- Dynamatic has no cycle model, so patch A changes only LM0's initializer for it. Patch C was checked on its gen.py
  separately (next item).

**gen.py, patch C** (evidence/cpu/genpy_ab.tsv). The baseline and patched gen.py were run on the same env. All 8 output
files plus stdout and stderr are byte-identical on:
- digitsum draw:10101, draw:10102 and meas
- horner s2 u8 draw:10101 and max
- Dynamatic varshift s3 x8 with gls38's DYNSIL_SCATTER_SEED=1

End to end, suite draws through bench_gate.sh give byte-identical netlist_split.v, annot.sdf and netlist_baked.v, and a
run.log that differs only in the tree path.

## 4. Negative controls (evidence/neg/)

- **NEG1 (the brief's).** +1 ps on the ICBUF driving the busiest net of [0, 3 us], applied to the per-draw delay table
  with perturb.py (ICBUF #969 -> w9204: 441 -> 442 ps), digitsum ship.
  - The -trace over [0, 3 us] is DIFFERENT from the clean run on BOTH sides (1000 lines).
  - The old and new perturbed traces are IDENTICAL to each other.
  - run.log stays identical: the bench's outcome does not move at 1 ps on that net.
- **NEG2, the model unit's own.**
  - DB_OUTQ off by one (the model reads its out-queue delays one slot late): trace DIFFERENT (186 lines).
  - Every gs_outq output inverted: FAIL 0/18, "AXI plumbing not up" (clean: PASS 18/18).
  - Only the first output inverted: id_mismatch=309, but the verdict is still PASS 18/18. That output is an AXI ID bit,
    and bench_gate's verdict does not read the bench's id_mismatch count. This is a gap in the verdict, not something
    this patch introduced.
- **NEG for gen.py's byte compare.** The patched gen.py with its pip-factor memo keyed by the pip's source wire only:
  annot.sdf, netlist_baked.v and stderr DIFFER.

## 5. CPU before / after (user+sys, s; same routes, same machine)

Suite draws: bench_gate.sh draw:K on one copy of the digitsum s4 ship HW dir per side, draws in order
(evidence/cpu/suite_draws_*.tsv):

| | first draw of the route (10101) | second draw (10102) |
|---|---|---|
| before | 210.1 (gen.py 94, gcc 34, xray / fasm2net / equiv) | 98.1 (gen.py 94) |
| after | 128.1 (gen.py 6, model 37 once) | **11.7** |

gen.py alone per draw: digitsum 94.1 -> 5.8 / 5.3, horner s2 u8 132.9 -> 12.2, Dynamatic varshift (DYNSIL scatter)
84.6 -> 4.9.

Edge rungs: margin_gate.sh (edge_task.sh's judge, meas, GATE_STOP_FIRST) on fresh HW copies of digitsum s4's rungs, with
one GENSIM_CACHE per side shared across rungs (evidence/cpu/rungs_judge_*.tsv):

| rung | ship | ke | ke1 | d2 | d3 (FAIL; + vvp shadow ~110-125 s) |
|---|---|---|---|---|---|
| before | 119.3 | 123.0 | 117.9 | 118.2 | 321.6 |
| after | 113.2 | 71.2 | 70.6 | 70.2 | 251.5 |

Each rung after the first saves about 52 s: gcc ~36 s (patch A) and xray ~16 s (patch B). mkrung.sh (~34 s per rung,
from the farm's cost.tsv) is not in these numbers.

gcc over the bar (35 binaries):
- before: 30.1-43.1 s for every binary (mean 36.5)
- after: 29.2-43.0 s once per model text (24 compiles, 11 hits), plus 1.1-2.7 s per structure

**The run gets slower with patch A.** Medians of alternated runs, same delays.bin, all run.logs identical
(evidence/cpu/runtime_*.txt):

| route | one unit (before) | split, model -O1 (after) | model -O0 |
|---|---|---|---|
| quadrec 034e d7 (3 sessions) | 9.81 / 10.24 / 9.80 s | 10.54 / 10.98 / 10.82 (+7 / +7 / +10%) | 12.91 (+32%) |
| digitsum ship | 1.50 | 1.66 (+11%) | 1.75 (+17%) |
| fold64 d4, n=3, noisy | 35.8 (28.7-38.6) | 31.1 | 49.3 |

The cause was not identified; calls across the two units are the suspect. Two flag changes did not recover the loss
(third quadrec session): -fvisibility=hidden gave 10.53 s and -fno-pie / -no-pie gave 10.73 s. Patch A comes out ahead whenever a rung's run
is shorter than ~8 minutes (36 s saved against 7% of the run). The longest run in the bar is collatz64 at 88 s.

## 6. Re-pin values (genfast_repin.patch: research/tools/dyn38c/pin38.sh)

These are computed from the files: `git hash-object` for the blobs, and evidence/tools/tree_id.py for the tree id. That
script hashes the tree without writing objects; it reproduces HEAD's cells/gls 57c2c91a99 for an unchanged file.

| value | now | with C | with A | with C + A (the patch) |
|---|---|---|---|---|
| PIN38_GLS (cells/gls tree) | 57c2c91a99d3f5a46f7b4cfb76dcba3710b39343 | da920ceafb0f94607a4f908f14a360248a21d758 | unchanged | da920ceafb... |
| PIN38_GEN (pin38_gen) | 34aab061413e8665 | unchanged | edfbd79e701deb9c | edfbd79e701deb9c |
| PIN38_TAG | g0f0c8cdc | gc5f8c2d4 | g899fcc3a | gf1da1b22 |

- PIN38_DYN38 is unchanged (38b645ffcc). edge38.sh is unchanged, so edge38_cache_gensim.patch still holds.
- Patch B touches no pinned file.
- Other values that change with patch A:
  - gensim.sh stamp / dg_task gen_md5: 81c0ba4c -> cb21124e
  - gs_task.sh gen_md5: aadbb125 -> d4920281
- Memo keys: C changes cells/gls's tree id, and A and B change research/tools/eventgraph's (gensim.sh, bench_gate.sh,
  route_key.py). Land them when no AUTO_CKPT flow is in flight.

## 7. What this does not show

- **No board result.** The caches and the index change what is computed, not what is simulated. Equality is shown on
  36 + 23 routes and the cases above, not proved for every route.
- **Run time.** The split binary runs ~7-11% slower (3 routes, a loaded node), and the cause is not identified. A route
  whose rungs each run for more than ~8 min would lose. None in the bar does.
- **route_key's premise.** It assumes rungs differ only in LUT INIT and BD_TRIM_WAS. That was checked on digitsum (ship vs
  d4: 19 LUTs, nothing else) and through identical xray.sdf on 7 + 3 rungs. A rung produced any other way, for example a
  rebuild, gets a different key: PIP, BEL and FF INIT edits change it. Patch B was exercised through margin_gate.sh with
  GENSIM_CACHE set as edge_task.sh sets it, not through a whole edge_task.sh run.
- **Still paid per rung:** fasm2net + fasm_equiv (~60 s) and mkrung.sh (~34 s). These are the bitstream checks. Skipping
  them per rung would weaken the bits-equivalence guard, so they were left alone.
- **Per-corner models.** A corner whose delays change gsplit's split (varshift_dctl max vs min) gets its own model
  compile.
- **Dynamatic.** Its routes exercise only the unsplit path plus gen.py (one route with DYNSIL scatter). The sweep and
  edge38 cache were not rerun end to end.
- **Mixed stamps.** The stamp changes (cb21124e). A task that mixes rows from before and after landing shows two stamps.
