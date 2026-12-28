# Stage 7 (helper gendport, 2026-12-22/23): DSP48E1 pre-adder (DPORT = 1) and multiplier register (MREG = 1); the census gap

Two generate-time refusals of the compiled simulator are lifted:
- **DPORT = 1** on our share_test_2 x2 routes s1-s4 (gensuite_x2r tasks 14, 12, 20 and 19). The generator said "DSP48E1
  c_0000xx: DPORT=1 is a configuration no checked route uses: refused".
- **MREG = 1** on Dynamatic's edn_fir validation routes (gendyn_v tasks 1, 2, 3, 8, 9, 10, 11 and 17). The coordinator
  asked for it at 22:5x.

Both are modelled functor for functor, as vvp 12 compiles cells/gls/prims.v. Both are judged to the generator's own
standard: the prim harness against vvp on prims.v alone, negative controls, and routes against a FRESH vvp.

The census that called share_test_2 OK is fixed (section 4).

Code:
- ext.py, gen_sim.py, rt_ext.c;
- prim/cases_s7.py (classes dspcomb_dport, dport_refused, dspreg_m, mreg_refused), prim/runall.py;
- stage7_dport/ (iverilog 12 toys, scripts/, checks/).

Patches, all against bae54b94a8:
- gen_dport.patch: the generator, the harness and stage7_dport/.
- census_s7.patch: the census scripts and data.

The bae54b94a8 patches apply, alone and on each other, at bae54b94a8 (the brief's HEAD) and at 351bcd89f8, where the
switch chain has landed. They also apply on bae54b94a8 plus the held chain's patches. See the keep's APPLY.txt.

At ed9b82cc92 the generator's ext.py has a new kwin block (a9a2960867), so the keep's gen_dport.patch is cut against
ed9b82cc92. gen_dport_bae54b94a8.patch is the same change against bae54b94a8.

With the patch, the full harness gives 253 SAME + 7 REFUSED, 0 DIFF at both 351bcd89f8 and ed9b82cc92
(checks/harness/full_at_head_351bcd89f8.txt, full_at_ed9b82cc92.txt).

## 1. DPORT = 1 (prims.v g_dport)

**What prims.v models.** `g_dport` is USE_DPORT = TRUE with INMODE = 00100, and only in a combinational cell:
- `a_pre = AGATE ? 0 : a_used[24:0]; ma = d_in + a_pre`: 25 bits, wrapping, a signed operand of the 25x18 multiply.
- g_reg never reads D.
- cells/gls/dsp_model.py (S8) refuses everything else, so gen.py never writes it and prims.v has no model of it: any
  other INMODE with USE_DPORT (including the subtract, INMODE[3] = 1), ADREG, DREG and INMODEREG, and USE_DPORT on a
  registered cell. The brief's "INMODE add / sub and the ADREG / DREG variants" therefore reduce to the one add
  configuration.
- ext.py therefore accepts DPORT in {0, 1} and refuses DPORT = 1 on a registered cell (class dport_refused).

**vvp's graph** (stage7_dport/dp_t1.v; checks/graphs.txt):
- The BUFZ a_used fans out to [acout BUFZ, `.part a_used[0:25]` (a_pre), the net a_used]. The part is deferred one ACTIVE
  event and coalesced.
- The d_in concat and a_pre are the two ports of `.arith/sum 25`. vvp_arith_sum propagates at once, and gives all x if any
  operand bit is x or z.
- The sum fans out to [ma, `extend/s 43` -> mult].

**The generator:**
- rt_ext.c: dsp_preadd(). D pins wake the sum at once. a_pre's deferred part event runs it.
- gen_sim.py: dsp_cfg bit 9. D becomes an operand group, so an open or tied D pin is refused like A / B. The structure
  hash gains the term 'dport' only on such cells, so no other hash moves.

## 2. MREG = 1 (prims.v g_reg with the M register)

**edn_fir's cells.** A flow-exact synthesis of $SHARED/dyn38/front_val/edn_fir (scripts/synth_dyn.sh) gives 2 DSP48E1:
- AREG = ACASCREG = BREG = BCASCREG = 1, MREG = 1, PREG = 1;
- OPMODE 0000101 (X = Y = M, ZMUX 0), ALUMODE 0, INMODE 0;
- CEA2, CEB2, CEM and CEP live; RSTM = 0.

ext.py accepts MREG = 1 only there: B registered and (ZMUX, PREG) = (0, 1), the set DSP_REG_OK_M. Anything else is refused
(class mreg_refused: PREG = 0, BREG = 0).

**vvp's graph** (stage7_dport/mreg_t1.v, against the same toy with MREG = 0; checks/graphs.txt):
- `mv = MREG ? mr : rm` folds to the var mr itself.
- With MREG = 1 the mult drives only the net rm (read by the edge). The var mr fans out to [x concat, `.part mv[42]`, mv]:
  the order the BUFZ mv has at MREG = 0.
- The edge thread assigns a1r a2r b1r b2r mr pr in that order.
- The initialiser thread stores a1r a2r b1r b2r cr pr mr.

**The generator:**
- rt_ext.c: rg_mv() and rg_set_mr() (the var propagates only on a change), and RN_NM. The mr NBA comes between b2r's and
  pr's (`if (RSTM) mr <= 0; else if (CEM) mr <= rm`). mr = 0 is the last initialiser.
- gen_sim.py: dsp_cfg bit 10. The hash term 'mreg' is added only on such cells.

## 3. Evidence

### Prim harness

The generator against vvp on prims.v. Every net is compared at every time step, plus the printed lines. Files:
checks/harness/.

**dspcomb_dport: 12/12 SAME.** 3 netlists, 536 nets, 42-48 k changes each:
- d1 ZMUX 0 + DPORT -> d2 ZMUX 5 ACASC BCASC DPORT -> d3 ZMUX 1 with D driven but DPORT 0;
- ZMUX 0 -> ZMUX 1 DPORT -> ZMUX 5 ACASC BCASC DPORT;
- share_test_2's own pair: ZMUX 5, A direct, BCASC, DPORT, twice in cascade.

Stimuli for dspcomb_dport:
- 4 random stimuli per netlist;
- operands from the pre-adder's sign cases: 0, +-1, +-2^24 edges, sums that wrap or change sign;
- 4 timing modes;
- x / z injected on D, A and B;
- every D arc has its own delay.

**dspreg_m: 8/8 SAME.** 2 netlists:
- two edn_fir cells and a ZMUX 5 PREG cell, 442 nets;
- an edn_fir cell -> a ZMUX 1 PREG cell, 316 nets.

dspreg_m runs 23-34 k changes. Its stimuli are cases_s5's (A / B skews around the clock, A[0] in the clock's ps, x on A
and B, x clocks), plus CE / RST pulses and x on every control pin, including CEM and RSTM.

**Refusal classes:** dport_refused and mreg_refused are REFUSED, as designed.

**Full harness with the final generator** (all 23 classes, checks/harness/full_final.txt): 253 SAME and 7 REFUSED, 0
DIFF. The 7 refusals are the refusal classes (dport_refused, mreg_refused, dsp48e1's ZMUX 3 / PREG-only, zpins), as
designed.

**Regression** (scripts/regen_s7.sh, checks/regen.txt): HEAD's and stage 7's gen_sim.py were run on the same netlists.
- 33 rung netlists of stage 6's local routes (ours, with combinational BCASC cells): 33/33 have net_gen.c and
  delays.bin byte-identical. digitdiv_s3's and digitsum_s3's rungs are the same files (one trimmed fasm, e6efbd18), so
  the distinct count is lower.
- 4 Dynamatic netlists with registered DSP48E1s (share_test_2 s3 / s4, mul_example s1 / s2, copied from sta's rebuilds,
  checks/regen_dyn_sources.txt): 4/4 byte-identical.
- edn_fir s4: HEAD refuses it (MREG = 1). Stage 7 accepts it with hash 569dc1dfadb1d878, the edn_fir run's.

Stage 5's Dynamatic netlists (gen_s5/dyn) are no longer on scratch, so those 5 could not be rerun.

**Negative controls** (checks/harness/controls.txt). Each is a generator copy with one defect:

| Defect | Result |
|---|---|
| pre-adder subtracts (D - A) | 12/12 DIFF, 191-287 nets |
| D ignored | 12/12 DIFF, 193-289 nets |
| D path one event late | 8/8 DIFF, 4-208 nets, first 2 netlists |
| MREG ignored | 8/8 DIFF, 193-289 nets |
| CEM ignored | 8/8 DIFF, 193-289 nets |

### share_test_2 s2 x2 (ours)

Toolchain: TC = $SHARED/research_tc/npnr_a18, nextpnr 8eb763d9512916cd, toolchain.sh ok. Files: checks/routes/s2_head,
checks/routes/s2_s7.

**HEAD's generator** (gen_md5 195dfdd5): gs_task v2 says NO-CHECK, with the farm's refusal (x2r/12): "DSP48E1 c_000010:
DPORT=1 ...". This run's rebuild gives sdf a81ebe28, trimmed fasm 63a08e6f.

**Stage 7's generator** (gen_md5 3f663724; GS_BQ = that same rebuild): gs_task v2 says **SAME**.
- runs 5/5 (verdict and benchres against ref2);
- edge same (ke, first fail ke1, lat 4032 / 3888);
- traces 2/2 IDENTICAL: ship and ke1 [0, 3 us], 17243 nets.

**Whole-run fresh vvp** (scripts/vvpfull.sh): 5/5 run.log byte-IDENTICAL.

| Run | Lines |
|---|---|
| ship_m0 | 12 |
| ke1_m0 | 2095 |
| ke_m0 | 12 |
| ke_m1 | 12 |
| ke_m2 | 12 |

vvp took 160-230 s user per run; the generator took 4 s.

**Route controls** (scripts/ncrun_dport.sh: the run's own code rebuilt with one defect, against vvp's whole-run log):
D - A and D ignored are DIFFERENT on ship_m0, ke1_m0 and ke_m0, while the clean rebuild is IDENTICAL.

### share_test_2 s3 x2 (gensuite_x2r task 20)

Toolchain and generator as for s2.

The rebuild's first run stopped at board_rebuild's placeholder FASM check: the spec has FASM=00000000, and I had not
set BQ_FASM_REPORT=1, which the farm sets. Its sdf check (b78570a8) had already passed, and every recorded trim had
applied. finish_s3.sh then reran board_rebuild.sh's own last lines with BQ_FASM_REPORT=1 on that build. The trimmed
fasm is 406ab7ba, the same as the farm's x2r/20 rebuild (checks/routes/s3_s7g).

gs_task v2 with GS_BQ = that rebuild says **SAME**:
- runs 5/5 (verdict and benchres against ref2);
- edge same (ke, first fail ke1, lat 3816 / 3732);
- traces 2/2 IDENTICAL (ship and ke1 [0, 3 us], 17253 nets).

The whole-run fresh vvp and the route controls were not run on s3: the coordinator's wrap-up came first.

### share_test_2 s4 / s1 x2

Not checked. Both full runs (rebuild + gs_task) were started and then stopped at the coordinator's 01:46Z wrap-up,
while still in the rebuild's sizer.

### edn_fir s4 x2 (Dynamatic, gendyn_v task 17)

Run with dg_task.sh v 17 from a tree with the patch. Files: checks/routes/edn_s4x2.

Toolchain: TC = ~/dev2/lib/fpgatoolchain, nextpnr 6e5d224472232d5d, toolchain.sh ok. gen_md5 20b0921e.

Result: **SAME**.
- The route is the reference's (route.txt, sta.txt, gls provenance; val_dyn_s4n/61).
- The generator accepts it (hash 569dc1dfadb1d878).
- Edge search replayed: rows 22/22, rowset same, edge same.
- Fresh vvp 2/2 identical (run log, judge, memory dumps): p5685_m0 PASS 8/8 calls; p5660_m0 hangs as in the reference.
- Trace p5660_m0 [0, 3 us] IDENTICAL: 13635 nets, 1,055,886 changes.

**Route controls** (scripts/ncrun_dyn.sh). The binaries were rebuilt from a hard-link snapshot of the run (sim/ and the
build). They were compared on the run log, on the memory dumps, and on the net-trace window as step 5 takes it:
- MREG ignored: the log and dumps are IDENTICAL, because the design's handshakes absorb the latency. The trace is
  **DIFFERENT** (1123 nets) at both periods; the clean rebuild is IDENTICAL on both.
- CEM ignored: IDENTICAL on log and trace. CEM is never low at an edge in this window, so this defect is caught only by
  the harness.

## 4. The census gap, and the fixed census

### Why census_s6 said share_test_2 x2 was OK

The census did not look at the route's netlist. Three faults, each enough on its own:

1. **The wrong kernel.** gen_cover's emit_all.sh (stage4/scripts/emit_all.sh, lines 9-12) passed only the BDC_* / FE_*
   keys of the spec's ENV, and no BDC_AUTO=1. The flow (research/tools/suite/board_rebuild.sh, lines 46-47) passes
   BDC_AUTO=1 BDC_AUTO_REWRITES=0 and the whole ENV.
   - BDC_AUTO's emit folds a constant into the multiply, and yosys packs that add into the pre-adder.
   - census.tsv's evidence for share_test_2 s2 x2 is "DSP48E1 24: 8xZMUX=0 8xZMUX=1 8xZMUX=5/ACASC=1": no USE_DPORT.
   - The flow-exact emit (scripts/emit_flow.sh + synth_k.sh) gives 22 DSP48E1, 2 with USE_DPORT = TRUE. The
     configurations are identical to those in the flow's own synthesis in the s2 rebuild, and the routed netlist
     has the same 22 (checks/census/share_test_2_s2_dsp.txt).
2. **A check that recorded too little.** dspcfg.py compared DSP_STRUCT_OK's per-parameter sets but wrote only ZMUX /
   ACASC / the registers into the evidence. census_s5 and census_s6 then rewrote the earlier verdict strings by keyword;
   they did not re-judge the cells.
3. **Not every route.** The Dynamatic side synthesised the export alone (-top K), not build38's wrapper top dynsil_top.
   The validation routes (suite/dyn/routes_dyn.tsv part v, gendyn_v's 75 routes on 19 fronts) were never in census.tsv's
   list, so edn_fir's MREG = 1 could not be seen.

### The fixed census (scripts/census_run.sh, census_s7.py, coverage.py)

Per route, the artefact is the flow's:
- ours: emit_flow.sh (BDC_AUTO=1 BDC_AUTO_REWRITES=0 + the whole ENV, as board_rebuild.sh) then synth_k.sh, on EVERY
  route, with or without a multiply;
- Dynamatic: synth_dyn.sh (build38's exp38 / wrap38 / dynsil_top), for census.tsv's 49 fronts and the 19 validation
  fronts (written beside it as census_val.tsv).

Each DSP48E1 is decoded by cells/gls/gen.py's own dsp_config and judged by the generator's own acceptance
(ext.dsp_cells) of HEAD's generator and of stage 7's. Every parameter of DSP_STRUCT_OK and every combination rule is
applied, with the pins as gen.py writes them. Every leaf cell type of the synthesis is checked against the types
gen.py turns into one the generator takes (another type gives CHECK).

coverage.py is the static half: every parameter of every prims.v module, against the generator's own tables
(checks/census/coverage_s7.tsv, coverage_head.tsv). DSP48E1 is the only module with value-restricted parameters. The
farm's own generate-time verdict on the routed netlist (gensuite_* / gendyn_*) is listed beside each prediction, with
any disagreement.

### Results (checks/census/summary.txt; census.tsv's new columns, census_val.tsv)

Artefacts: 175/175 of our routes' kernels and 68/68 Dynamatic fronts. The validation fronts crcu8 and xbingcd need
dg_task's VAL set-up (the wide / narrow_args patches and DYN38_WIDE_ARGS), which census_run.sh now applies.

| Routes | HEAD's generator | Stage 7's |
|---|---|---|
| ours, census.tsv (175) | 171 OK, 4 REFUSED: share_test_2 x2 s1-s4, 2 DSP48E1 with DPORT = 1 | 175 OK |
| Dynamatic, census.tsv (175) | 175 OK | 175 OK |
| Dynamatic validation, routes_dyn.tsv part v (75) | 67 OK, 8 REFUSED: edn_fir x2 / x4 s1-s4, MREG = 1 | 75 OK |

- No route has a leaf cell type outside the accepted set, and no route is without an artefact.
- 381 routes have a farm generate-time verdict (origin/claude/cluster 591b85dc2f). The prediction for HEAD agrees with
  all 381, including the 4 DPORT refusals (gensuite_x2r 14, 12, 20, 19) and the 8 MREG refusals (gendyn_v 1, 2, 3, 8,
  9, 10, 11, 17).
- **No other unmodelled configuration was found** on any current route.

The static table (coverage_s7.tsv) lists what the generator still refuses whenever it appears. None of these is on any
current route:
- the cell types BSCAN and IOB33_INBUF_EN;
- the GLS_FID-only FF / latch delay parameters (SLICE_FFX TCKI / TDI / TCEI / TSRI / TMPW / WMPW, SLICE_LATX TDQ / TCEQ /
  TSRQ), which gen.py does not write;
- DSP48E1 values outside DSP_STRUCT_OK and the combination rules.

## Not shown

- **No registered pre-adder.** prims.v defines no ADREG / DREG / INMODEREG variant: dsp_model.py refuses them, so a
  routed cell with one never reaches GLS. The generator accepts DPORT = 1 on combinational cells only and refuses it on a
  registered cell. Nothing here models or checks a registered pre-adder.
- **MREG = 1 in one configuration only.** It is accepted only as edn_fir uses it: A / B registered, ACASC 0, ZMUX 0,
  PREG 1. Any other MREG = 1 cell is refused (class mreg_refused), not modelled.
- **Routes.** share_test_2 s2 has the full check (gs_task SAME + whole-run fresh vvp 5/5 + route controls). s3 has
  gs_task SAME only (runs, edge, 2 trace windows), with no whole-run vvp and no controls. s1 and s4 were not checked on
  a route. The census and the farm agree that they refuse under HEAD only for DPORT.
- **edn_fir: one route.** Only s4 x2 was rerun (gendyn_v task 17). The other seven edn_fir routes (x2 s1-s3, x4 s1-s4)
  were not rerun with the patched generator. The CEM-ignored control is invisible on that route: CEM is never low at a
  clock edge in the window, so only the harness catches that defect. The MREG-ignored control shows in the net-trace
  window but not in the run log or memory dumps.
- **The switch chain.** At 351bcd89f8, where the chain has landed, the patch gives the full harness 253 SAME + 7
  REFUSED. On the held chain's patches the DSP harness classes give 32 SAME + 3 REFUSED, 0 DIFF (dspcomb_dport,
  dspreg_m, dspreg, dspcomb_bcasc and the two refusal classes; checks/harness/chain_dsp.txt).
  - No route was run with the chain.
  - The annotation gate (gen_annot) was not run on these routes.
- **The census is a prediction.** It judges synthesis at map_luts, not the routed netlist (for share_test_2 s2 the two
  agree: checks/census/share_test_2_s2_dsp.txt). The farm column is the exact verdict where a farm task ran the
  generator.
  - Our census synthesises the kernel only, so the bench wrapper's leaf cells are covered by the farm runs, not the
    census.
  - The Dynamatic census synthesises build38's whole dynsil_top: the kernel, the memories, PS7, BUFG and OBUF.
- **Simulation is not silicon.** Everything here compares the generator with vvp on cells/gls/prims.v. Nothing says the
  board behaves the same, and no timing claim is made beyond the SDF the routes carry.
