# validation: kernels the flow was never tuned on (PROGRAM, owner 2026-12-21 04:00 UTC)

**The question:** does the headline (ours / Dynamatic, both at the GLS edge; v30 0.829 form-matched over 37 kernels,
median 0.981) hold on kernels that no flow decision has measured? Every flow change since v16 was adopted on the same 37.

**Merged into the suite (owner 2026-12-22 02:05 UTC): see "Merged into the suite" near the end; the table is final.**

**State: LIST AND PREDICTION COMMITTED (cda31b6ec1) (2026-12-21, research session cluster-research-33829571-1). Nothing below has been
built.** The list was chosen from the sources by the rules below, by kind; no frontend, bdc, route or simulation was run on
any kernel added here before this commit. The flow-history check used only the journal, the farm requests and the
suite lists.

## Which flow (frozen)

The flow current at this commit is **v30** (x4 / p8 by measurement). u8m (x8 by measurement, research/data/unroll8) is a
proposal whose rule and PREDICTION were committed on 12-20, before this list; its verdict is pending on headline data only.
The owner put this item after that verdict, so the first validation build starts after it, on the flow the verdict leaves:
**v30 if u8m fails, v30 + u8m if it passes** (named with its commit in the journal entry that records the verdict, before
any validation build). In the second case that is the owner's "later flow version", run before any v30 validation result
exists, so there is one run and v30 rows are not built.

**Changed 2026-12-21, before any validation build (journal 07:54, stated there):** u8m adds only an x8 trial after x4;
nothing else in the flow differs between v30 and v30 + u8m. So the x2 / x4 / p8 builds are the same under either verdict
and are filed now on v30 (research/cluster/requests/val_build_a.sh, val_dyn_a.sh). If u8m passes, the x8 form is tried
on the kernels that have one (fibcall, usqrt, crcu8; fixtures/frontend_u8) as the adopted flow tries it, and those rows join
the same table; if it fails, there are no x8 rows. Either way there is one set of rows, and the table names the flow.
Either way:
- the per-kernel choices the flow makes by measurement at compile time (x2 / x4 / p8, and x8 if adopted) run as on any new
  kernel;
- nothing is adopted, tuned or changed because of a validation result; these kernels never join suite_x4.sh, an A/B or
  an adoption rule;
- a bug the set exposes is fixed like any bug, the affected rows are rerun on the fixed flow, and both results are reported.

## Sources and rules

**Pool A, Dynamatic's integration tests (dynamatic/integration-test, 95 tests + memory/ 23): taken mechanically, all that
qualify, no choice.** A test qualifies if it is
1. not among the 38 headline kernels and not in research/tools/suite/kernels.txt (the suite that run_suite.sh, the A/Bs
   and the flow-version parts run: every kernel there has been measured by some A/B);
2. integer (bdc lowers no float; 33 tests use float or double in the kernel function: admm, atax_float, bicg_float,
   cordic, correlation_float, covariance_float, dct, fixed, float_basic, gemm (float tmp), gemm_float, gemver_float,
   gesummv_float, get_tanh, gsum, gsumif, histogram, if_loop_add, if_loop_mul, kernel_2mm_float, kernel_3mm_float, lu,
   matching, matching_2, mvt_float, prediction, sparse, subdiag, subdiag_fast, symm_float, syr2k_float, test_double,
   test_fneg);
3. in the headline's memory class: the flow's frontend (cloud/fixtures/frontend, committed long before this item) gives it
   memory controllers only, no `lsq`. **All 37 headline kernels are in that class** (bdc lowers no LSQ), so LSQ kernels are
   a kind the headline has none of; a validation row of that kind would test coverage, not speed. They are listed below,
   not dropped. A test the frontend itself refuses is kept (its class cannot be read; it is a frontend refusal);
4. never measured by a flow decision (the journal and every farm request were searched for its name; coverage and
   correctness runs are not decisions, and are named).

**Pool B, public suites: chosen by kind to bring the set to the headline's proportions.** Pool A is all memory kernels
(Dynamatic's remaining integer tests have no scalar loop), so the tight single loops and the multi-block scalar kernel come
from public suites, plus four memory kernels. Integer kernels, one C function each, from: the Malardalen WCET benchmarks
(www.mrtc.mdh.se/projects/wcet/wcet_bench, fetched 2026-12-21), MiBench (github.com/embecosm/mibench 0f3cbcf6b3d5),
Embench-IoT (github.com/embench/embench-iot 09c2ed8c3b70), CoreMark (github.com/eembc/coremark 96a71e474305) and
TACLeBench (github.com/tacle/tacle-bench c6a0d73e47bb). PolyBench/C, MachSuite and CHStone were considered: PolyBench's
integer kernels are Dynamatic's own tests above (atax, bicg, gemver, 2mm, 3mm, jacobi_1d, trisolv, covariance: all LSQ);
MachSuite's integer kernels are LSQ-shaped (sort, nw, bfs, kmp, aes), over bdc's 1024-word memory (gemm 4096, stencil3d
16384) or the suite's (stencil2d is stencil_2d, crs is spmv); CHStone's programs are whole applications with global state.
A pool-B kernel is changed only as far as the frontend and the bench need (Dynamatic's test form: the function and a
main() with CALL_KERNEL; globals the function reads become arguments; results written to globals or through pointers
become one output array or the return value); each change is stated in its folder when it is built.

## The list (21 kernels)

Kinds as in the headline: **T** tight single scalar loop (headline 14 of 37), **S** scalar multi-block (2: branchloop,
twoloops), **M** memory (21). Here: T 7, S 1, M 12, plus one straight-line test the frontend refuses.

| # | kernel | source | kind | why in / history | known before building |
|---|---|---|---|---|---|
| 1 | test_constant_array | Dynamatic memory/ | M (2-D read + a constant global array, sum) | pool A; no journal mention, no request | a global constant array: new to bdc |
| 2 | test_memory_10 | Dynamatic memory/ | M (a[i] = a[i] + a[i+1] + 5, 3 accessors, tree) | pool A; tree_cov coverage routes (correctness), sc_v22s1 corner check, glsfast speed test of the simulator; no A/B | emits since the tree (12-06) |
| 3 | test_memory_12 | Dynamatic memory/ | M (4 stores per trip, one conditional; tree) | pool A; tree_cov coverage only | emits since the tree |
| 4 | test_memory_18 | Dynamatic memory/ | M (x[i] = x[i] * y[i] + x[0]) | pool A; tree_cov coverage only | emits since the tree |
| 5 | matrix | Dynamatic | M (matrix product, 3-deep nest, multiply) | pool A; 11-2x deadlock fix and RTL coverage; not put in the suite ("hours per call in the gate") | long calls: may not fit a farm task |
| 6 | matvec | Dynamatic | M (matrix-vector product, 2-deep nest) | pool A; no journal mention | N = 100: a 10000-word array, over bdc's 1024 words (11-18: mem>1024) |
| 7 | if_loop_3 | Dynamatic | M (sum /= dist under a branch: signed division on the loop-carried path) | pool A; 11-2x divsi coverage, "no vector" | |
| 8 | complexdiv | Dynamatic | M | pool A, integer | 11-18: the frontend refuses it |
| 9 | external_integration | Dynamatic | straight-line, calls an external function | pool A, integer | 11-18: the frontend refuses it |
| 10 | fibcall (`fib`) | Malardalen fibcall.c | T (counted, adds) | tight counted loop on a 2-value recurrence | |
| 11 | prime | Malardalen prime.c | T (data-dependent exit, unsigned remainder, i * i <= n) | tight loop with a divider on the exit test | |
| 12 | usqrt | MiBench basicmath/isqrt.c | T (counted 32 trips, shift / add / compare / subtract) | bit-serial square root | |
| 13 | bit_count | MiBench bitcount/bitcnt_1.c | T (data-dependent, x &= x - 1) | the cheapest possible trip | |
| 14 | modul64 | Embench aha-mont64/mont64.c | T (64-bit, counted 64 trips, shift-subtract) | 64-bit tight loop | needs x < z (its own precondition) |
| 15 | xbingcd (`xbinGCD`) | Embench aha-mont64/mont64.c | T (64-bit, data-dependent count, branch) | 64-bit tight loop with a two-way update | two results through pointers |
| 16 | crcu8 | CoreMark core_util.c | T (counted 8 trips, 8 / 16-bit, branches) | short calls: the call overhead counts | |
| 17 | expint | Malardalen expint.c | S (two loops in an if / else, 64-bit multiply and signed divide) | the multi-block scalar kind | |
| 18 | crc32buf | MiBench telecomm/CRC32/crc_32.c | M (table lookup on the loop-carried path) | a load inside the critical cycle | the 256-entry table is a global constant |
| 19 | edn_fir (`fir`) | Embench edn/libedn.c | M (2-deep nest, 16-bit multiply-accumulate, output array) | a nested memory kernel with a multiplier | |
| 20 | ns_search (`foo`) | Malardalen ns.c | M (4-deep nest over two 5x5x5x5 arrays, early exit) | nested search, multi-block memory | global arrays become arguments |
| 21 | countnegative (`countnegative_sum`) | TACLeBench kernel/countnegative | M (20 x 20 read, two accumulators under a branch) | branchy memory reduction | four results in globals |

Inputs: every call set is derived from the C (the C compiled on the host gives the expected values), with no degenerate
vector (an answer equal to a failure value such as 0 or the initial value), inside each kernel's own preconditions.

### Integer Dynamatic tests NOT in the set, and why (none dropped silently)

- **LSQ kind (rule 3), 39 tests:** atax, bicg, cnn, divergent_paths, gaussian, gemver, insertion_sort, jacobi_1d_imper,
  kernel_2mm, kernel_3mm, kmp, loop_array, matrix_power, nested_conditionals_1, nested_conditionals_2, path_profiling,
  pivot, polyn_mult, triangular, trisolv, while_loop_1, while_loop_2, wrap_if, test_memory_3 .. 9, 11, 13 .. 17,
  test_smallbound, test_unroll, test_internal_array. (Coverage of many of them through force-mc fixtures is
  research/data/memorder, research/data/tree and research/data/suite/board/xblock; the flow's frontend does not take that
  path on its own.)
- **Measured by a flow decision (rule 4), besides being LSQ:** covariance (srclit_u4r, the routed A/B of bdc's literal
  links), threshold (suite13t_s5g_g10, the AUTO_GUARD_E A/B; selneg2), matrix_power (a tree level's cost,
  levelcost.py, was measured on its routes in the unrollmem work).
- **In the suite (rule 1):** binary_search .. while_loop_3 of the headline, and factorial, gcd, simple_example_1, sobel,
  spmv, stencil_2d, test_bitint, test_bool_array, test_divui, test_flatten_array, test_int16, test_loop_free,
  test_memory_1, test_memory_2, test_stdint, unused_arg.

## Method (as the headline)

Both sides at the GLS edge (ours: research/tools/ouredge edge_task.sh; Dynamatic: research/tools/dyn38 edge38), the
measured band, placer seeds 1-4, the same input to both, plus the column against Dynamatic's faster form (x2 / x4 / K = 8
of the same input, as the headline's). Reported for the set and for the 37 side by side: geomean, median, faster /
slower count, the kernels above 1.5x, the geomean without the four biggest wins. A kernel either side refuses stays a row
with its reason. The table stands beside the headline, never merged into it.

## PREDICTION (before any build; ours / Dynamatic per call set, both at the GLS edge, form-matched, on v30)

The mechanism read from the 37: we win where a multiplier or divider sits on Dynamatic's clock or loop-carried path
(horner 0.30, ipow 0.38, digitdiv 0.46, mul_example 0.42) and lose on tight loops of cheap operations (countloop 1.56,
quadrec 1.64, varshift 1.75, fold64 1.71). Per kernel (point, range):

| kernel | predicted | why |
|---|---|---|
| fibcall | 1.55 (1.30-1.85) | counted add recurrence: countloop's kind |
| prime | 0.50 (0.35-0.75) | an unsigned remainder decides every trip's exit (digitdiv's kind) |
| usqrt | 1.30 (1.05-1.60) | counted, cheap ops, a compare-select chain (sqrtsub / quadrec between) |
| bit_count | 1.40 (1.15-1.70) | one AND and one add per trip, data-dependent exit |
| modul64 | 1.50 (1.25-1.80) | 64-bit counted cheap ops (fold64 / collatz64's kind) |
| xbinGCD | 1.50 (1.25-1.80) | the same, data-dependent |
| crcu8 | 1.40 (1.10-1.80) | 8 trips of cheap ops; the call overhead weighs more |
| expint | 0.40 (0.25-0.65) | 64-bit multiplies and signed divides in both loops |
| test_constant_array | 0.65 (0.45-0.95) | a small read-and-add nest (memsum 0.53) |
| test_memory_10 | 1.30 (1.00-1.60) | adds only on a 3-accessor tree port (fill 1.26, loop_path 1.50) |
| test_memory_12 | 1.30 (0.95-1.70) | stores only, 4-accessor tree |
| test_memory_18 | 0.50 (0.35-0.75) | a multiply per element (mul_example) |
| matrix | 0.55 (0.40-0.80) | multiply-accumulate nest (share_test_1 0.55) |
| matvec | 0.55 (0.40-0.80) | the same, if it builds (predicted: refused, mem>1024) |
| if_loop_3 | 0.35 (0.20-0.60) | a signed divide on the loop-carried path |
| crc32buf | 1.00 (0.70-1.30) | a load on the loop-carried path costs both sides (binary_search 1.27, gather 0.62) |
| edn_fir | 0.70 (0.50-0.90) | 16-bit MAC nest (fir 0.76) |
| ns | 1.10 (0.85-1.40) | a nest of compares with an early exit (nested_loop 1.02, image_resize 1.07) |
| countnegative_sum | 1.15 (0.90-1.45) | branchy read reduction (if_loop_1 1.16, single_loop 1.19) |
| complexdiv, external_integration | no row | the frontend refuses them (11-18) |

**Set level, over the 18 kernels predicted to have a row (not matvec, complexdiv, external_integration):** geomean
**0.90** (0.75-1.05), median **1.12** (0.95-1.25), faster / slower **7 / 10** (crc32buf at 1.00 either way); above 1.5x: **fibcall**, and modul64 / xbinGCD near the line (1 to 4 kernels in all; bit_count
the next). Without the four biggest wins (if_loop_3, expint, prime, test_memory_18): about 1.12. Against the 37's 0.829
(0.943 without its four), so **the prediction is that the headline does NOT fully hold:** the set has a larger share of
cheap-op tight loops relative to multiply / divide kernels than the 37's wins, and the 37's geomean leans on its four
biggest wins, as the owner's note says. With u8m adopted the T rows fall about 5-10 % (xorshift-like loops up to 35 %),
which moves the set's geomean down by about 0.03.
If matvec builds (predicted not), it joins the set; complexdiv / external_integration stay refusals.

## Port of the 12 public kernels (2026-12-21, after the list; port.md)

kernels/<name>/ for the names in rows 10-21 (final names: fibcall, prime, usqrt, bit_count, modul64, xbingcd, crcu8,
expint, crc32buf, edn_fir, ns_search, countnegative), each with its changes stated in the .c header and in port.md, vectors
from the C (oracle.sh / oracle_mem.sh, UB-checked), RTL only (no route). **All 12 pass the default frontend with no `lsq`,
bdc emits all 12, and the zero-delay RTL check passes on all 12** (prime on its 12 calls in four subsets). These kernels are
in kernels/ only because bdc/frontend.sh finds sources there; they are not in research/tools/suite/kernels.txt and never
join it, suite_x4.sh, an A/B or an adoption rule.

**expint: kept, with a stated change.** As written, Dynamatic's own frontend refuses it (its handshake divsi takes 32-bit
operands; expint's three divides are on `long`), so neither side could build it as written. The port casts the three
divides to 32 bits and keeps every 64-bit value, multiply and add. Its vectors are restricted to inputs where the port's
answers equal the as-written C's (checked on the host with 64-bit divides), so on the test inputs it computes the original
function. The row stays in the set with this change stated; its PREDICTION (0.40, written assuming 64-bit dividers) is
not revised.

## The 21 on today's flow, before any route (2026-12-21)

| kernels | frontend (HEAD's bdc/frontend.sh) | bdc | RTL |
|---|---|---|---|
| the 12 public kernels | ok, no lsq | emits | PASS (port.md) |
| test_memory_10, test_memory_18, if_loop_3 | ok, no lsq (= cloud/fixtures) | emits | test_memory_10 / 18: tree_cov's; if_loop_3: PASS 10 / 10 on new vectors (vec/) |
| test_memory_12 | ok, no lsq; HEAD unrolls it x2 (cloud/fixtures still holds the rolled form tree_cov built) | emits | - |
| matrix | ok, no lsq | emits | open: HANG at the default 400 us batch window (one 27000-MAC call); rerun with an 8 ms window |
| test_constant_array | ok, no lsq | **refused**: bdc's parser has no `handshake.ram` (the constant array as a ROM) | - |
| matvec | ok, no lsq | **refused**: m[100][100] is 16384 words of address space, one bd_mem is 1024 | - |
| complexdiv, external_integration | **refused** by Dynamatic's frontend ("Not implemented llvm intrinsic function handling"), so neither side builds them | - | - |

So 17 kernels go to the routed comparison, 4 are refusal rows. One asymmetry, stated: crc32buf's port passes its CRC table as
an argument (this README's rule for globals a pool-B function reads), which avoids the handshake.ram that refuses
test_constant_array as written; pool-A tests are never changed.

The forms the flow will try by measurement (fixtures/, genfx.sh; kept only where they differ from x2): x4 on fibcall,
usqrt, crcu8, edn_fir, test_memory_12, matrix; p8 on bit_count; x8 (if u8m is adopted) on fibcall, usqrt, crcu8 (edn_fir,
test_memory_12 and matrix's x8 are byte-identical to their x4).

## matrix: beyond the flow's GLS judge (2026-12-21 08:40, after the filing, before any matrix result)

matrix's bounds are constants (30 x 30 x 30): every call is 27000 multiply-adds. Its RTL bench (1 call, the suite vector)
PASSES 1 / 1 in **112570 FCLK cycles = 1.35 ms of circuit time** (RTL_TBATCH 8 ms; the default 400 us batch window calls it a
HANG). The flow's GLS judge (suite_one.sh's draws through bench_gate*.sh) bounds a batch (2 runs of a call) at 1.2 ms, and
GLS runs at ~0.1-0.2 us of circuit time per wall second, so each matrix draw ends as a HANG after hours. matrix's x2 / x4
tasks of seeds 1-3 (val_build_s1-s3, already submitted) run as the evidence; **PREDICTION: they end FAIL (HANG) or at the
time limit, not PASS.** Seed 4's matrix tasks and all of Dynamatic's matrix tasks were withdrawn before they started
(val_build_s4m, val_dyn_s1m-s4m). If the prediction holds, matrix is a row "not measurable by the headline's harness"
(like matvec's size refusal), not in a ratio; if a seed PASSES, the rest are filed.

## Our edge (2026-12-21 15:5x, before any validation edge)

As the headline (research/tools/headline38/assemble_v29.sh / v30.sh): ours is, per (kernel, seed), the GLS edge of the route
the flow **ships** there, by suite_x4.sh's rule applied to the builds' result lines (another form ships only if the x2 route
PASSes with rw=none and the form PASSes with a smaller lat_call_sum_ns, rule-clean where x2 is); Dynamatic is form-matched
(its x4 / p8 row where ours ships that form) and, separately, its faster form per (kernel, seed).
- vspecs.sh REQ...: board_rebuild.sh specs from the build requests' farm results (mk_board_specs.py --inplace --all --stagefix
  --part-env vbuild.sh --cache autorw/cache_val.tsv, one part per form), into specs/F/K_sS.spec (+ SIZES / TRIMS copied
  beside them); specs/routes.tsv is every build task's result line. Specs exist for every PASS route of every form.
- edge_tasks.txt: one line per (kernel, seed), the shipped route ("form kernel seed"), long kernels first.
- vedge.sh: tfedge_v28.sh's body (edge_task.sh, npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS) with the task form's
  fixture as build/frontend/K and if_loop_3's vectors supplied, as vbuild.sh supplied them to the build; it refuses to run
  on a tree that is not flow v30's code. The rebuild's sdf md5 must equal the spec's (edge_task.sh: else REBUILD-FAILED).
- Requests val_edge_a1 / a2 (lines 1-21, the six long kernels, cores 4, time 720) and val_edge_b1 / b2 (lines 22-57, cores
  2, time 420). Not built: x2 edges where another form ships (the headline has none either).

> **LABEL (audit T274 C1-14, 12-23 18:5x UTC; the arithmetic is CONFIRMED, the label was OVERSTATED):** every ratio in
> this section (and the full suite's 1.001 / 1.021) is a GLS-EDGE, bench-inclusive figure: the shortest period at which
> the routed design's GLS passes at the corner its edge_task run used (OE_CORNER, default meas), not a static sign-off at the
> prjxray corners. It is not a speed figure
> in PROGRAM's sense. Re-judge CLEAN fraction of the ratio routes (audit's count): 128 / 204 overall; the 37: 94 / 148;
> validation: 34 / 56; prime: 0 / 4; under the v34 corner rule: 0. Model error: not quantified on either side (the
> CARRY4 DI arcs, audit C3, are unmeasured). The static, corner-named table is open work 3 (helper table3).

## RESULT, complete (2026-12-23 18:10 UTC): prime's Dynamatic row is in; 14 kernels with a ratio, 4 seeds per side (test_memory_18: 3 on Dynamatic's)
- Command: `VAL_DYN="val_dyn_s1m val_dyn_s1r val_dyn_s2n val_dyn_s3n val_dyn_s4n val_dyn_pr val_dyn_pr2 val_dyn_pr4 val_dyn_pr5"
  bash research/data/validation/assemble_val.sh`. Output: table/, with ours 60 rows, 0 MISSING; Dynamatic 96 tasks, 0 MISSING.
- **Validation set: form-matched 1.643** (median 1.355; ours faster on 2 / slower on 12; 2.108 without the 4 biggest wins).
  At Dynamatic's faster form it is 1.709. Before prime (13 kernels) it was 1.741 / 1.817. The 37's are unchanged:
  0.830 / 0.841.
- **prime: 0.771** (0.688-0.967). Ours 435120 ns over the call set, against Dynamatic's 564601. The Dynamatic edges are
  s1 6700, s2 6745, s3 6770, s4 5875 ps.
  - s1 / s3 / s4 come from the old tool pin (8acc13adfc's vvp): val_dyn_pr2 / pr4.
  - **s2** comes from the current pin (ea374ddf62, the generator): val_dyn_pr5. prime_s2_xpin/ is the evidence that the
    two pipelines agree on that route: 61 / 61 vvp verdicts are equal, 69 / 69 rows are equal to another
    generator run, and it is the same route id.
  - The PREDICTION (12-22: prime 0.50, 0.35-0.75) is wrong, on the high side.
- ours_val.tsv changed only by three columns the current assembler adds (kwin / kwtail / kwin_edge, NA on these
  rows). The values are unchanged.
- Caveat found 12-23 (helper dyntool, carrydi measuring): xray.sdf has no CARRY4 DI -> CO / O arcs, so BOTH sides' GLS
  charge prims.v's 100 ps placeholder on DI. The effect on either side's edge is not measured.

## RESULT, partial (2026-12-22 00:59 UTC; table/ by assemble_val.sh; flow v30, ours on nextpnr 8eb763d9512916cd, Dynamatic on 6e5d224472232d5d)

**Update 2026-12-22 02:4x UTC: ns_search's s3 edge landed (val_edge_a1/10: EDGE d1, 0.902 of ship), so all 13 kernels with
a ratio have every row; ns_search is 1.413 (1.330-1.508) on 4 seeds and the set's geomean 1.741 (median 1.359; Dynamatic's
faster form 1.817). Only prime is left (Dynamatic's side, val_dyn_pr, queued; assemble_val.sh reads it).** As first written
(00:59): 12 of the 13 kernels with a ratio had every row; ns_search had 3 seeds on each side; prime has no Dynamatic row
yet, so it has no ratio. Ours and Dynamatic are both at the GLS edge, 4
placer seeds per side (test_memory_18: 3 on Dynamatic's side; its s2 is BUILD-FAILED, nextpnr's placer bug).

| column | set | kernels | geomean | median | ours faster / slower | above 1.5x | without the 4 biggest wins |
|---|---|---|---|---|---|---|---|
| form-matched (the headline's) | **validation** | 13 | **1.742** | 1.359 | **1 / 12** | 5 | 2.241 |
| form-matched | the 37 (v30) | 37 | 0.829 | 0.981 | 19 / 18 | 4 | 0.943 |
| Dynamatic's faster form | validation | 13 | 1.818 | 1.419 | 1 / 12 | 5 | 2.271 |
| Dynamatic's faster form | the 37 (v30) | 37 | 0.840 | 1.021 | 18 / 19 | 4 | 0.953 |

**The PREDICTION failed, in the wrong direction:**
- The prediction was set geomean 0.90 (0.75-1.05), median 1.12, faster / slower 7 / 10, 1-4 kernels above 1.5x, and about
  1.12 without the four biggest wins.
- The result so far is 1.742, 1.359, 1 / 12, 5 and 2.241.
- **On kernels no flow decision measured, the headline does not hold: ours is slower on 12 of 13.**

Per kernel (form-matched ratio, ours / Dynamatic):

| kernel | predicted (range) | measured (seed range) | |
|---|---|---|---|
| edn_fir | 0.70 (0.50-0.90) | 0.681 (0.492-0.986) | in |
| xbingcd | 1.50 (1.25-1.80) | 1.031 (0.977-1.125) | below |
| crcu8 | 1.40 (1.10-1.80) | 1.115 (1.101-1.146), ours at the floor | in |
| crc32buf | 1.00 (0.70-1.30) | 1.217 (0.983-1.470) | in |
| usqrt | 1.30 (1.05-1.60) | 1.236 (1.028-1.436) | in |
| countnegative | 1.15 (0.90-1.45) | 1.351 (1.256-1.409) | in |
| bit_count | 1.40 (1.15-1.70) | 1.359 (1.246-1.498) | in |
| ns_search | 1.10 (0.85-1.40) | 1.413 (1.330-1.508) | above |
| fibcall | 1.55 (1.30-1.85) | 1.923 (1.855-1.988) | above |
| test_memory_18 | 0.50 (0.35-0.75) | 2.730 (2.522-3.101) | **above** |
| test_memory_10 | 1.30 (1.00-1.60) | 3.233 (2.972-3.523) | **above** |
| test_memory_12 | 1.30 (0.95-1.70) | 3.632 (3.247-3.955) | **above** |
| if_loop_3 | 0.35 (0.20-0.60) | **7.187** (5.924-8.160) | **above** |
| prime | 0.50 (0.35-0.75) | pending (Dynamatic's side) | |
| modul64, expint, test_constant_array, matrix, matvec, complexdiv, external_integration | | no ratio (refusals.txt) | |

- 7 of 13 kernels fall in their predicted range. The prediction's mechanism (we win where a multiplier or divider sits on
  Dynamatic's loop-carried path) held only on edn_fir. Its two other picks with a ratio are the two largest misses:
  if_loop_3 and test_memory_18.
- The three test_memory kernels are tiny: 3-7 calls, Dynamatic at 21-80 cycles in all. The bench's fixed 36 ns per call
  does not explain them: less that, they are still 2.3-2.5x.

**if_loop_3, what the farm's files show:**
1. **Divides are rare.** Counted from vec/if_loop_3.hex, the sum is divided on 17 of the call set's 570 trips; the ten
   results equal vec/if_loop_3.exp.
2. **Ours costs about 249 ns a trip, divide or not.** Per call (g/ke_m0/benchres.txt, s1), the latency is 20.2-20.8
   bench cycles of 12 ns per trip.
   - Call 4 (100 trips, 0 divides) and call 0 (100 trips, 3 divides) both take 2078 cycles.
   - Dynamatic, which divides on a 36-cycle pipelined divider (dynamatic/data/verilog/arith/divsi.v), costs about 33 ns
     a trip (2325 cycles x ~8.2 ns).
3. **Two lines dominate our route** (ke/lines.tsv):
   - mux3's output delay: 441 elements, 119.6 ns. mux3 is bb3's mux between the no-divide sum and the quotient.
     bd_mux has one output delay for both inputs (cells/rtl/bd_mux.v, z_req = delta(j0 + j1)). The edge search cannot
     trim this line ("no entry can be set by bits"), and edge / ship is 0.9995-0.9997 on all 4 seeds.
   - The divider's own line: 339 elements, 92.3 ns.
   - Every other line is under 6 ns.
4. **Memory kernels get no fast fall.** Under BDC_AUTO, bdc sets BDC_LINK_FASTFALL = not has_memory (bdc/emit.py:1075),
   so a four-phase handshake through mux3 pays the line on both edges: 2 x 119.6 = 239 ns, close to the 249 ns measured.

**Traced (2026-12-22 01:5x UTC; trace/if_loop_3/REPORT.md).** A routed GLS of the rebuilt route (sdf b00a7679 = the
spec's; ANNOTATE_DONE, 0 SDF warnings) and the event graph both find the cycle.
- **The trip time is mux3's own handshake.** A trip that does not divide takes 249868 ps in the GLS and 244378 ps in the
  event graph. mux3's 441-element line, crossed on both edges, is 239912 ps of it (96 %).
- **A divide is nearly free.** The divider's 113 ns line runs inside mux3's 120 ns falling half, with 0.56-0.88 ns to
  spare; a divide trip costs +722 ps.
- **Rule A'm, not rule A, sizes the line.** Rule A alone would allow 1 element. A'm binds from link n30's C node,
  through the divider's z_ack, its enable chain and its datapath, into n30's latch.
- **That path looks false, but it is not proven:**
  - by the cells' logic, the datapath moves only after n30's latch has closed;
  - in the GLS the divider's output first moves >= 135 ns after n30_req+, after the C node's fall at +124.6 to
    +125.3 ns.
- **Estimates only, nothing shown safe:**
  - a fast fall on mux3 alone would give ~128 ns a trip, ~1.9x over the vector;
  - a mux3 line not sized by A'm would give ~37 ns a trip, ~6.2x.
  Neither change has been through rule F, a corner GLS, scatter or a re-route.
- **Formal has been called** on the false-path question (research/ONCALL/formal.md).

**These kernels are held out.** If this mechanism is acted on, the change would be adopted on the 37 by the usual A/B,
never on these kernels. Once a flow change follows from this diagnosis, if_loop_3 is no longer held out for that version.
That will be stated in any later validation.

Nothing here changes the flow: validation kernels never join suite_x4.sh, an A/B or an adoption rule.

**Changed by the owner, 2026-12-22 02:05 UTC (PROGRAM):** once this table is finished (prime's Dynamatic side,
val_dyn_pr; ns_search s3 ours, val_edge_a1/10) and recorded, the 21 join the suite beside the 37 and are treated like
them from then on (suite_x4.sh's choices, A/Bs, adoption measurements, Dynamatic's edges; the headline over the full
suite with the 37's figure beside it). This table is never re-scored after that merge. Its findings (if_loop_3's select
line sized for its rare arm; the memory kernels' missing fast fall; valslow's) become flow work, fixed in the compiler for
every kernel.

## Merged into the suite (owner, PROGRAM 2026-12-22 02:05 UTC; applied after prime's Dynamatic rows, val_dyn_pr / pr2 / pr3, were recorded above)

**The table above is final: the first held-out result, never re-scored.** From this commit on, the 21 are suite kernels,
treated like the 37: suite_x4.sh's per-kernel choices, the A/Bs, the adoption measurements and Dynamatic's edges include
them, and the headline is reported over the full suite with the 37's figure beside it. Per change, only the kernels whose
circuit changes are timed (owner 02:00 UTC); a sample by kind includes some of these.

What moved (byte copies; this directory keeps its own, as the record of how the table was built, except five kernels'
that later landings regenerated here after the table was built: countnegative's and xbingcd's (ifconv, 72f125bf83; the
table's rows were built from v30's 1a022382 / c8ae4398) and ns_search's, prime's and expint's (flow v33, a909b5f286; from
v30's c8f42261 / a15a9076 / e5a8c3bd); the old memo rows stay):
- **Fixtures** -> cloud/fixtures/frontend/K/comp (the six files the suite's fixtures have) for the 12 public kernels;
  if_loop_3, matrix, test_memory_10 and test_memory_18 were already there, identical. **test_memory_12 is replaced:**
  cloud/fixtures held fdd48ac9, which is HEAD's x4 form (= fixtures/frontend_u4/test_memory_12); the x2 fixture is now
  fe687f15, as built here, and fdd48ac9 is its x4 form. The x4 forms (crcu8, edn_fir, fibcall, matrix, test_memory_12,
  usqrt) -> cloud/fixtures/frontend_u4/K/comp, p8 (bit_count; xbingcd's since ifconv) -> cloud/fixtures/frontend_p8/K/comp,
  where suite_x4.sh looks. countnegative and xbingcd move as ifconv made them (92623676 / 7598a6cc; xbingcd p8
  4fd7f802); ns_search, prime and expint as flow v33 made them (eca61def / c35d32d4 / ee0d9663).
  The x8 forms (the x8 landing, 74fafd69f6, is in): fibcall's, usqrt's and crcu8's (the three whose x8 differs from x4:
  0a94ce4c / c01c5802 / 7d38e12d) -> cloud/fixtures/frontend_u8/K/comp, where suite_x4.sh looks; edn_fir's, matrix's and
  test_memory_12's x8 equal their x4 and stay here only. bdc's emission of all 28 moved fixtures (25 x2 / x4 / p8, 3 x8) is
  byte-identical on the old and the new path.
- **Proved-rewrite memo:** autorw/cache_val.tsv's 33 rows (v30's 27 + ifconv's 3 + v33's 3) appended to
  research/data/autorw/cache_v11.tsv (the headline's export line), which is now byte-identical to cache_val.tsv: every
  build here read the same rows. All are `none`; matrix's x4 md5 (16c8a5fa) was already a row (unrollmem), which stays
  first.
- **Vectors:** if_loop_3's vec/if_loop_3.hex -> research/data/suite/vec/if_loop_3.hex (where suite_one.sh reads a Dynamatic
  test's vectors); the 12 public kernels' are kernels/K/vec.hex, test_memory_10 / 12 / 18's and matrix's were in
  research/data/suite/vec already. vec/crcu8.dyn.hex (Dynamatic's layout) stays here, read by vstage.sh.
- **Lists:** research/tools/suite/kernels.txt (+21: 83 kernels; run_suite.sh's default). research/tools/headline38/
  suite_full.txt: the headline's 59 names / 58 rows with group (h37 / val) and row kind (ratio / ours-only / refused, with
  the reason). Version-part request bodies take their KS from it.
- **Guards removed:** vbuild.sh's and vedge.sh's "is a suite kernel" refusals; ffm_ab.sh's (research/data/ffmem),
  fofall_ab.sh's and divack3_ab.sh's, whose set-v tasks also accept a form fixture already in cloud/fixtures when it is
  byte-identical to this directory's. The finished A/B bodies em_ab.sh, em2_ab.sh, if_ab.sh, pf_ab.sh, so_ab.sh, mt_ab.sh,
  divack_ab.sh and gen/suite's launch_v*.sh keep theirs: a refile of their set-v tasks refuses.
- **Refusals stay rows** (suite_full.txt; routed detail in table/refusals.txt): expint (P&R), matrix (the harness's batch
  bound), matvec (over 1024 words), test_constant_array (no handshake.ram), complexdiv and external_integration (frontend);
  modul64 is ours-only (Dynamatic refuses it). They are in kernels.txt, so the flow states its own refusal and a general fix
  shows as a result. expint and matrix cost a task's time limit per seed when run.
- **Not moved:** Dynamatic's side of the 21 still runs through vdyn.sh / vstage.sh (exports staged at
  $SHARED/dyn38/front_val*, manifests in dyn/, the wide_args / narrow_args harness patches for xbingcd, expint and crcu8);
  research/tools/dyn38's front.sh does not know them (no research/data/suite/dynamatic/routed/K record). A Dynamatic edge
  request for them uses that path until dyn38 takes them.

**The headline over the full suite:** research/tools/headline38/assemble_full_v30.sh (after assemble_val.sh and
assemble_v30.sh) -> research/data/headline38/full_v30/. FLOW v30 DATA, no new route: the 37's rows (ours_v30.tsv,
dyn_v30s / best) and this table's (table/), each paired by its own assembler's rule, then one table38.py table. Its
checks: each group's own table is the committed one line for line (0.830 / 0.841 for the 37 since fold64's Dynamatic
seeds 2-4 landed, cdf71037ca; this table's figures for the 21). Before prime's row (2026-12-22 18:45 UTC, at 39765441b8's
data, and again 2026-12-23 at f82193bf0f's): full suite 1.006 form-matched (Dynamatic's faster form 1.027) over 50 kernels
with a ratio; the 37 0.830 / 0.841; the validation's 13 1.741 / 1.817. Since the kwin landing (a9a2960867) table38.py
prints a column "ours with the bench's handshake" that tables committed before it lack; the group checks compare through
research/tools/headline38/bodycmp.py, which drops that column only after checking it equals the headline ratio on every row.

## Reserved for a later validation: public sources and kernels still unused (2026-12-22, owner 02:05 UTC; NOT built)

So that nothing touches them meanwhile: no flow decision, A/B, coverage run or port may use these until a later
validation commits its own list and PREDICTION first (the method above, flow frozen). The names are listed from the
sources' directories only; nothing was compiled, ported or run. Whether each is integer in its kernel function, and
whether the frontend takes it, is checked when a later validation chooses from them.
- **Malardalen** (www.mrtc.mdh.se/projects/wcet/wcet_bench): cnt (fetched 12-21, not used), and from the full suite:
  bs, bsort100, compress, cover, crc, duff, edn, fac, fdct, fir, insertsort, janne_complex, jfdctint, lcdnum, matmult,
  ndes, nsichneu, recursion, ud. (fibcall, prime, expint and ns are in this set.)
- **TACLeBench kernel/** (c6a0d73e47bb): binarysearch, bitcount, bitonic, bsort, fac, insertsort, jfdctint, matrix1,
  md5, prime (a different prime from Malardalen's), recursion, sha; **sequential/**: adpcm_dec, adpcm_enc, anagram,
  dijkstra, huff_dec, huff_enc, ndes, petrinet, rijndael_dec, rijndael_enc, statemate. (countnegative is in this set;
  the kernels that use float are not listed.)
- **Embench-IoT** (09c2ed8c3b70): aha-mont64's mulul64 and montmul (modul64 and xbinGCD are in this set), crc32,
  edn's other functions (vec_mpy1, mac, latsynth, iir1, codebook, jpegdct; fir is in this set), huffbench, matmult-int,
  md5sum, nettle-aes, nettle-sha256, nsichneu, picojpeg, qrduino, sglib-combined, slre, tarfind, wikisort.
- **MiBench** (0f3cbcf6b3d5): bitcount's other counters (bitcnt_2, bitcnt_3, bitcnt_4, ntbl_bitcnt, ntbl_bitcount,
  btbl_bitcnt, bit_shifter; bitcnt_1 is in this set), network/dijkstra, office/stringsearch, security/sha,
  security/rijndael. (basicmath's isqrt as usqrt and telecomm/CRC32 as crc32buf are in this set.)
- **CoreMark** (96a71e474305): crcu16, crcu32, crc16 (crcu8 is in this set), core_state_transition, matrix_sum,
  matrix_mul_const, matrix_add_const, matrix_mul_vect, matrix_mul_matrix, matrix_mul_matrix_bitextract.
- **Dynamatic's own tests:** none left in the headline's memory class (pool A took all that qualified); the 39 LSQ-kind
  tests above are coverage, not validation candidates, while bdc lowers no LSQ.
- PolyBench/C, MachSuite and CHStone were considered and not used (see "Sources and rules"); that reasoning stands.

