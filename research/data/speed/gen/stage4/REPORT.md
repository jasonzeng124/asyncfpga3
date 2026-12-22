# gen_cover REPORT (helpers of the research agent, 2026-12-21 20:3x - 2026-12-22 03:xx UTC; resumed 02:16 after the first helper stopped at 02:12)

## STATE (updated 03:04 UTC)
- DONE: census; Dynamatic memory kernels implemented; rt.c ICBUF event order fixed; 5 Dynamatic memory routes
  identical to vvp; 4 injected controls; stage 1-3 regression SAME; combination with gen_prim's patches checked
  (both stacks, plus bs1 / horner / fib with v2); keep/ complete (MANIFEST.txt); the README stage-4 section is in
  keep/gen/README.md.
- running: nothing.
- a successor: nothing required. To redo a check: scripts/final_check.sh [GEN_DIR TAG]; to rebuild keep/:
  scripts/make_keep.sh. Working data: $WD/dyn/*_s1 (routes), ref_*/, gen_*/, neg*_fill/ (controls), trace_*/ (big
  VCD / trace files deleted after comparison).

## Base (HEAD 4b05457955, also de3529bf7c: research/data/speed/gen/ identical to e4b2ad8af0's)
md5 of the base files: $WD/base_md5.txt (README.md 2c6ecc8e, bench_dyn.c 5349ce54, ext.py 54562980, gen_sim.py
61d348c0, rt.c 7cfdea30); new: keep/new_md5.txt (README.md 401e6fd2, bench_dyn.c 5ced7564, ext.py 1439065c,
gen_sim.py 1bfe9839, rt.c 6cc66feb). keep/gen_cover.patch applies to HEAD with `patch -p1` (checked on `git archive
HEAD`) and gives exactly keep/gen/*. New files: stage4/ord_toy.v (+ .out) and census.tsv. MANIFEST: keep/MANIFEST.txt.

## 1. Census (keep/gen/census.tsv -> research/data/speed/gen/census.tsv; 350 routes, 175 per side)
Routes: ours = research/data/headline38/ours_v30.tsv specs (x2/x4/p8) + research/data/unroll8/specs (x8);
Dynamatic = the form-matched dyn38 front of each kernel (front / front_v22 / front_u4 / front_u8 / front_u8b).
Method, cheapest artefact first: bdc/emit.py per spec (bd_mem / bd_mem_ff / bd_mem2p counts), yosys synth_xilinx
through DSP mapping (NOT routed) -> the DSP48E1 configurations via dsp_model.config + ext.DSP_STRUCT_OK, and the
Dynamatic memory inventory. Monitors: the runt monitor is covered (stage 2); PS_MON_GEN / PS_BUNDLE are refused but
used only by preload_gate / regionmon / bpcheck, not by suite draws or edges (README stage 2). Unknown cell types:
none in the 10 flow netlists on this node, or in the 5 routes built here; the census itself does not read routed
netlists.

| side | OK at HEAD | OK now | refused now (reason: routes) |
|---|---|---|---|
| ours | 139 | 139 | RAMB18 PORTB=1, i.e. bd_mem2p stores on port B: 28 (fill, iir, image_resize, mul_example, share_test_2, vector_rescale, video_filter; x2 s1-4). DSP48E1 BCASC=1: 8 (gather, memsum; x2 s1-4) |
| Dynamatic | 68 | 88 | DSP48E1 registered (mul_4_stage: AREG=BREG=ACASCREG=BCASCREG=1, PREG=1 on the ZMUX=1 cell; CEA2/CEB2/CEP driven by the pipeline enable, RST tied 0): 83, 60 of which also have memories. RAMB18 PORTB with host38's WRAP38_PORTB host (dynedge38_v22pb): 4 |

The 20 Dynamatic routes this work adds are binary_search, fill, if_loop_1, if_loop_2 and loop_path (x2, s1-4).

## 2. Implemented
- **Dynamatic memories.**
  - ext.dynmem_parse accepts a dyn38_mem.v whose skeleton (the file without its per-slice table lines) has the
    pinned sha256, and gen_sim.py emits the dm_* tables.
  - bench_dyn.c does fill(j) / dump(j) with iverilog's $readmemh / $writememh behaviour on the RAMs' 18-bit mem.
  - Refused at generate time: a changed skeleton, a target that is not a RAMB18E1, a RAM filled twice, fill / dump
    lists that differ.
  - Refused at run time (exit 4): x / z / ? / @ / _ in a hex word, words of more than 5 digits, an empty or overlong
    +MEMDIR / +MEMOUT.
  - Every refusal was checked on edited inputs (keep/checks/refusals.txt). The messages were checked against an
    iverilog 12 toy. '?' is an iverilog ERROR, which the first helper's code had mapped to z: now refused.
- **The ICBUF event order (rt.c net_run).** iverilog merges the `@(I)` of all ICBUFs on one net into one
  `.event`, and its wait list reverses after each wake: netlist order on odd wakes, reverse order on even wakes
  (keep/gen/stage4/ord_toy.v, six transitions). Stage 3 always used netlist order, and the first helper's interim
  fix always reversed it. Both are wrong half the time for order-sensitive readers (RAMB18 VIOLATION lines).

## 3. Checks (Dynamatic side: build38 + gls38 seed 1, nextpnr 6e5d224472232d5d, toolchain.check ok, ANNOTATE_DONE 0 warnings)
All of these are byte-identical to vvp in run.log, judge38 output and every memory dump (keep/checks/final_code_vs_vvp.txt):
- fill s1 (2 RAMB18): 9605 m0 PASS, 9580 m0 PASS, 9580 m2 FAIL (HANG). Whole-run net trace (-faithful): 18117
  nets, 3005608 changes, identical.
- loop_path s1 (6 RAMB18): 9930 m0 PASS, 9905 m0 FAIL (HANG), 9905 m1 PASS. Whole-run trace: 11076 nets,
  1218785 changes, identical.
- binary_search / if_loop_1 / if_loop_2 s1: a generator-only META-0 sweep gives lowest PASS / first FAIL at
  6375/6350, 7000/6975 and 7200/7175 ps. vvp at those 6 periods gives the same verdicts and identical files.
  binary_search's whole run at 6350 (FAIL) traces 15432 nets and 5581620 changes, identical.
- HEAD refuses fill and loop_path ("GENSIM_DYN_MEM: not the checked file").
- Injected controls on fill (netlist edited, vvp recompiled with gls38's iverilog line, generator from the edited
  netlist):

  | control | vvp | parity order | netlist order (stage 3) | always reverse |
  |---|---|---|---|---|
  | neg: c_000009 clock ICBUF 434 -> 4434 ps | FAIL right=1 wrong_array=4 | identical | identical | identical |
  | neg2: both RAM clock ICBUFs -> 4434 | FAIL (1388 VIOLATION lines) | identical | 153 lines misordered | identical |
  | neg3: neg2 + both clocks inverted | PASS | identical | identical | identical |
  | neg4: clocks inverted (falling edge = odd wakes) | FAIL (13806 lines) | identical with a RAM XOR-defer fix (18 lines differ without) | identical (with the fix) | 145 lines misordered |

- Regression against the stage 1-3 vvp references (keep/checks/regression_stage1to3.txt): fibcall s1 6880 m0 /
  6855 m0 / 6880 m1, binary_search s1 full judge, horner s2 x8 ship and quadrec s4 x8 full judge (1.88 G events)
  are all SAME.
- CPU, one period: fill vvp 26.0 s user against the generator's 0.30 s; loop_path 12.0 s against 0.43 s;
  binary_search 68-70 s against 0.42-0.63 s. The node was at load ~95: vvp wall times reached 505 s.

## 4. How my patch and gen_prim's combine
- gen_prim's patches: fix_ram_xor_defer + guard_ram_order_tie (stack v1), and fix_vvp_functor_order +
  fix_collapse_default_off (stack v2, their current one).
- Both stacks apply after gen_cover.patch with offsets only. I moved my `ic_par` declaration next to net_run so
  that fix_collapse_default_off's context (the `faithful` line) is untouched.
- Final code + v1: 16/16 identical. Final code + v2: 16/16 identical. Neither refuses a run.
- neg4 needs both fixes: mine for the ICBUF order (145 lines otherwise) and their RAM XOR defer (18 lines otherwise).
- Suggested order: gen_cover.patch, then fix_vvp_functor_order, then fix_collapse_default_off.
- With v2 on top, fibcall x3, the bs1 full judge and horner s2 x8 are also SAME against their stage 1-3 vvp references (keep/checks/regression_stage1to3_with_gen_prim_v2.txt; quadrec not run).

## NOT shown
- Census rows other than the 8 checked routes are predictions from emit + synth, not gen_sim.py on routed netlists.
- Seeds 2-4 of the memory kernels were not run. Edge38's full definition (META seeds, STA columns) was not run, only
  the deciding pair of a META-0 sweep. META seeds 0-2 only.
- Parity versus always-reverse order is discriminated on one route (fill neg2 / neg4) and the toy.
- DSP registered (83 Dynamatic routes), BCASC (8 ours) and RAMB18 port B (28 ours + 4 Dynamatic) are still refused,
  not implemented. For the next stage: the Dynamatic DSPs need CE-gated A/B/P registers with prims.v's clk_q
  clean-edge rule, CLK modpaths (TCLK_*), and vvp's functor order for g_reg. That is a stage-3-sized job.
- Our side is unchanged except for net_run's order. Its regression covers bs1, quadrec and horner only.
