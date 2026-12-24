# v33: flow v32 + step 4g (loop-load prefetch) + step 4h (exitmerge v2 + formal A110's fallback), no knob -- LANDING PATCH

Prepared by helper land4gh (2026-12-23, times from date -u). Decision: research/JOURNAL.md, session 2026-12-23 05:42,
"DECIDED: adopt step 4g (prefetch) and step 4h (exitmerge v2 + A110 fallback (d)), no knob, as flow v33" (pf_ab ns_search
0.934 bench-inclusive, kernel-only bound <= 0.939; loopexit2_ab prime 0.913, ns_search 4-seed 0.857, binary_search 0.831;
formal A109 sound for 4g, A110 sound for 4h's IR, gate (a) landed at 261599b51f, fallback (d) sound as a refusal).

**Flow v33 = flow v32** (v30 + the x8 form + M3 + ifconv + storeonly, nextpnr npnr_a21 e5015ac1c00ecc25) **+ 4g + 4h.** It
changes the circuit of exactly 4 kernels: binary_search (a headline kernel), ns_search, prime and expint (validation).

## 1. The code (bdc/; no change under dynamatic/, circt/, cells/, or any memo-key file)
- `bdc/fe_prefetch.py` = research/data/prefetch/fe_prefetch.patch (md5 e91ca190, the pf_ab arm's) with the landing fixes
  formal A109 asked for: the L3 / B docstring now says C0 < N is REQUIRED (the code always refused C0 >= N); a CSRC
  without a directory part no longer calls os.listdir(''); and the candidate's scan-only knob FE_PREFETCH_DIAG is gone.
  None of these changes what is emitted (the rewrite and the refusals are byte-identical code).
- `bdc/fe_exitmerge.py`, `bdc/test_exitmerge.py`, `bdc/testdata/{a110_gv1,a110_gy7,exitmerge_q5_*.ll}` = emland's
  research/data/exitmerge/landing/landing_v2_code.patch (md5 c38c4bc6: v2 + the A110 fallback (d), knob removed), plus one
  change: the rewritten IR keeps the input's `; ModuleID` line (opt printed its temporary file's path there), as 4g does,
  so clang.opt.ll is deterministic. The handshake is unchanged by it (scan/rerun_final_code.txt: all 16 rewritten
  (kernel, form) pairs, every comp file identical but clang.opt.ll's line 1).
- `bdc/frontend.sh`: step 4g after 4e (before 4c), step 4h after 4c (last IR step), the A110 fallback before
  lower-cf-to-handshake (emland's). Both steps always run. FE_PREFETCH / FE_EXITMERGE (the candidates' opt-ins) are
  removed: unset or 1 (the A/B arms' value) passes, any other value exits 2, so a "no 4g / no 4h" control cannot build
  v33 silently (as audit T265 for v29's knobs). Negative controls kept: FE_PREFETCH_NEG=1 / noguard, FE_EXITMERGE_NEG=exit /
  nexti / pol (wrong on purpose).
- `bdc/test_prefetch.py` (new, 10 cases) + `bdc/testdata/prefetch_ns_search.ll`: the rewrite on ns_search's IR (needs
  Dynamatic's opt), its NEG controls, the refusals A109 relies on (C0 >= N, N < 1, N > the row's extent, a store), the
  CSRC-without-directory case, the removed knob.

## 2. What it changes: emission first (scan/; PROGRAM 4.4)
125 kernels (research/data/ifconv/scan_out.txt's list = every committed fixture's kernel + complexdiv,
external_integration) x {x2, u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8), u8 (FE_UNROLL_N=8)}, two lanes in scratch trees:
base = 5636d4ccfe's bdc + kernels, v33 = the same + this patch (scan/tools/fe1.sh, compare.py; scan/cmp_v33.tsv one row per
pair, scan/lines_fe.txt every run's line).
- **Changed: exactly 4 kernels, in every form: binary_search, ns_search, prime, expint.** In every form their output equals
  their x2 (as in base), so no form directory is added or removed. 4h gives one loop one exit in each (16 pairs); 4g
  prefetches ns_search's inner loop (4 pairs; 4h then accepts the same loop). The A110 fallback fired 0 times.
- **Unchanged: the other 484 pairs**, every comp file byte-identical between the lanes (clang.opt.ll less line 1).
  complexdiv / external_integration fail at translate-llvm-to-std in both lanes; threshold u8 times out (900 s) in step 8
  in both lanes with byte-identical step-8 input (handshake.mlir).
- The committed fixtures equal the base lane everywhere except sum3 x2 and test_memory_12 x2 (both lanes agree, the
  committed file differs: older than HEAD's frontend, known since emland's scan; not touched here).

| kernel | where | v32 fixture -> v33 | v32 netlist -> v33 (scan/emission.txt: v32_emit) | made by | same fixture built before |
|---|---|---|---|---|---|
| binary_search | cloud/fixtures (headline) | 65bbea74 -> 8bd857b7 | b32eb14c -> b59c170f | 4h | loopexit_ab arms (a18) |
| ns_search | validation | c8f42261 -> eca61def | 6236330d -> 8a7257cc | 4g + 4h | **none** (pf_ab built e278385d, loopexit*_ab 61e2ac30) |
| prime | validation | a15a9076 -> c35d32d4 | 507bf94b -> 07860c10 | 4h | loopexit2_ab arms (a18) |
| expint | validation | e5a8c3bd -> ee0d9663 | b8c17da2 -> 7b95961c | 4h | none (no v30 route: PNR-TIMEOUT / BUILD-FAILED) |

ns_search's v33 fixture is the v32 README's "empf" combination (eca61def, netlist 8a7257cc then and now). changed.tsv has
these rows in research/data/v32/changed.tsv's columns (research/tools/static/kernel_table.py reads that file by default).

## 3. Fixtures and memo rows
- cloud/fixtures/frontend/binary_search/comp/ (the 6 files it holds) from the v33 lane; the validation fixtures of
  ns_search / prime / expint as research/data/validation/genfx.sh lays them out (scan/tools/vfx.sh: its scratch path, so
  frontend.log names the same source path as before): the whole comp/ (now with ifconv.txt, prefetch.txt, exitmerge.txt)
  and frontend.log. No u4 / p8 / u8 directory for any of the 4.
- Memo rows "MD5 K none - - TAG" (no proved rewrite, as each kernel's v32 row and as ifconv's landing did; the rewrite
  passes were NOT re-run on the new fixtures): cache_v11 + binary_search (exitmerge); cache_val = cache_v11 + its own rows
  + ns_search (prefetch+exitmerge), prime, expint (exitmerge). Re-based as before: ifconv/cache_if.tsv = cache_val;
  exitmerge/cache_em.tsv, exitmerge/v2/cache_em.tsv, prefetch/cache_pf.tsv = the new cache_val + their own rows not in it
  (em_ab.sh / em2_ab.sh / pf_ab.sh's starts-with checks keep holding).

## 4. Tests (tests/)
pytest bdc/ at the landing tree: **145 passed** (build/frontend = cloud/fixtures/frontend, as on the farm; without it 144 +
1 skip, test_slack's single_loop). The step tests can fail: on the candidate's code test_prefetch.py fails 3 / 10; each
refusal mutant adds failures; test_exitmerge.py with v32's frontend.sh fails 4 / 8 (tests/README.txt).

## 5. RTL against the C (rtl/)
Zero-delay RTL of each v33 fixture against the C (research/data/exitmerge/v2/rtl/rtl_run.sh: rtl_bench.sh, BDC_AUTO=1),
and of NEG fixtures (bdc/frontend.sh with FE_EXITMERGE_NEG=exit or FE_PREFETCH_NEG=1, wrong on purpose; neg_fixtures.txt)
on the same vectors. Expected values from the C (rtl/mkexp.sh: oracle.sh / oracle_mem.sh), each equal to the copy committed
beside its vectors (exp_from_c.txt). The ext vectors are the earlier helpers' (research/data/exitmerge/rtl, v2/rtl,
prefetch/rtl): prime 0, 1, 2, 0xffffffff, 0x80000001, other negatives, primes and squares; expint the calls that return on
trip 1 / trip 2 at the extremes of n and x, and the else leg; ns_search the key at element 0, 624 (last), a row edge
(4 / 5), twice, nowhere, everywhere; binary_search the key at index 0, 1, 99, 100, absent, duplicated at both ends.
Records: jobs_as_run.txt, rtl_out.txt.

| kernel | v33 fixture | NEG fixture (must FAIL) |
|---|---|---|
| binary_search | default PASS 7/7 (1710 cycles), ext PASS 12/12 | negexit ext FAIL 0/12 |
| ns_search | default PASS 13/13 (27426 cycles = the v32 README's empf), ext PASS 10/10, pfext PASS 15/15 | negexit ext FAIL 0/10; negpf1 default FAIL 8/13, pfext FAIL 7/15 |
| prime | default PASS 12/12 (29276 cycles = the v2 arm's), ext PASS 30/30 | negexit ext FAIL 8/30 |
| expint | default PASS 15/15 (7368 = the v2 arm's), ext PASS 24/24 | negexit ext FAIL 2/24 |

9 / 9 PASS, 6 / 6 NEG FAIL.

## 6. v33_check (v33_code.sh, fingerprints.txt; checks/)
`v33_check` = v32_check's code with research/data/v33/fingerprints.txt: v32's 29 lines that v33 does not change (copied),
then v33's: 4g / 4h / the A110 fallback / gate (a) present, the candidates' opt-in tests and FE_PREFETCH_DIAG absent, each
changed fixture's md5, its u4 / p8 / u8 absent, its netlist (v32_emit), its memo row. v32_emit and v32_tc (a21) come from
research/data/v32/v32_code.sh unchanged. checks/v33check_neg.sh (record v33check_neg.txt): rc 0 on the v33 tree; rc 1 on
v32's head, on v32's frontend with v33's fixtures, on v33's code with v32's fixtures, on each of the 4 v32 fixtures alone,
with a memo row missing, with a form directory added, and with the FE_PREFETCH opt-in back. v32_check on the v33 tree:
rc 1 ("bdc/frontend.sh has 'fe_exitmerge.py'"), as it should.

## 7. Dynamatic, same input (dyn/; PROGRAM 4.2)
4g and 4h rewrite the LLVM IR before Dynamatic's own lowering, so Dynamatic can take v33's input as it is: nothing in either
step is async-specific. v33_dynstage.sh (v32_dynstage.sh for v33) staged all 4 at $SHARED/dyn38/front_v33 with
research/tools/dynsame/front_same.sh from the committed v33 fixtures: **4 ok of 4**, answers = the C (estimator) and the
exported Verilog 0 differing calls (dyn/front_v33.txt, manifest dyn/front_v33_manifest.sha256, 222 files). The same tool
on v32's 4 fixtures (dyn/v32input/) for comparison -- Dynamatic's estimator, NOT a route (dyn/same_input_cmp.txt):

| kernel | Dynamatic cycles v32 -> v33 input | its estimated period (ns) v32 -> v33 |
|---|---|---|
| binary_search | 1653 -> 1116 (x0.675) | 2.74 -> 3.37 |
| ns_search | 15425 -> 11043 (x0.716) | 3.50 -> 3.50 |
| prime | 86562 -> 76968 (x0.889) | 3.09 -> 4.35 |
| expint | 37084 -> 37096 (x1.000) | 4.50 -> 5.59 |

Dynamatic's cycles gain as much as ours or more on binary_search / ns_search (our A/Bs: 0.831 / 0.857), and its period
estimate (calibration rms error 27.5 %) gets longer on three of them. Only its routed STA on the same nextpnr can say which
input is its better form; the "same menu of forms" rule lets each side take its best. dyn_tasks.txt lists the 16
(kernel, seed) for a Dynamatic build on the v33 input (no request drafted for it here).

## 8. The builds (requests_NOT_FILED/v33b.sh, v33_build.sh, tasks_build.txt) and the start-test (starttest/)
v33b: 16 tasks (4 kernels x seeds 1-4), cores 2, mem 16G, time 720 (cap; 3x history exceeds it for ns_search and prime);
body v33_build.sh = v32_build.sh (as at 93dea84821, whose task.txt reads the nextpnr from $TC) with v33_check and v32 ->
v33. PREDICTION: <research, before filing>.
**Start-test** (starttest/RESULT.txt; PREDICTION.txt written before the run): task 5 = ns_search s1, run farm-like on the
patched tree (local commit 5fb13dab6a, npnr_a21 e5015ac1c00ecc25, toolchain check in the task all ok), 82 min, exit 0.
task.txt names e5015ac1c00ecc25 and "emits x2:8a7257cc"; draws 4/4 (PASS 13/13 each), bits EQUIVALENT, ffmux-clean;
lat_call_sum_ns 143082 (predicted 140000-180000, centre 158000), LUTs 3767 (pf arm s1 3653). **status=NOT-CLEAN**
(rule=not-clean-unfixable, it=1): the only rows left are 3 G I-capture rows at both bands, the kind v32b's two start-tests
showed (JOURNAL 07:13: no memory kernel is CLEAN under the v32 gates until the I-capture row lands). The prediction said
clean and 3-6 h: both wrong for that reason. For v33b's PREDICTION: binary_search and ns_search have memory ports (expect
NOT-CLEAN on I-capture rows unless helper icap's row lands first); prime and expint have none.

## 9. What the landing does to other work
- **v32_check fails at a v33 head** (by design: v33 is not v32). Every body that calls it FLOW-FAILs on a later checkout:
  research/data/v32/v32_{build,route,edge,dyn,dynroute}.sh, divack3/divack3_ab.sh, pmarker/pm_ab.sh, fofall/fofall_ab.sh,
  ffmem/v2/ffm2_ab.sh (draft), storeonly/landing/scripts/v32check_var.sh. A refile of any of them needs a re-cut on
  v33_check. (pf_ab.sh, em_ab.sh, em2_ab.sh, if_ab.sh, so_ab.sh already refuse later heads.)
- v32's (and v30's) ship specs of binary_search, ns_search, prime and expint no longer rebuild at a v33 head (their fixtures
  changed): a re-time / board / rebuild of those routes must use a pre-v33 checkout.
- research/data/validation/merge/suitejoin2_after_x8.patch carries v32's ns_search / prime / expint fixtures into
  cloud/fixtures and no longer applies (cache_v11.tsv): re-cut it after v33.
- prime is also changed by divack (divack3's A/B, in flight; it builds prime without 4h). Adopting it after v33 makes prime
  a two-candidate kernel: rescan and RTL-check it then. (fofall also changed prime; not adopted, b8c5b8baaf.)
- Farm requests at 08:55Z (origin/claude/cluster; v32b ran and was read at 7e547fdb8b): running divack3_ab / abp,
  fofall_a2 / a8 / a8l, gensuite_x2c, kwin_ship_cmp, kwin_ship_x8, pm_ab, sm_u8s1; submitted val_dyn_pr3, dynbuf_milp
  (3be9f8fd2e). They checked out their commits and are not affected; those whose kernels include the 4 report v32-input
  results for them. **Waiting: dynbuf_oma / omb / omc** (filed at 3be9f8fd2e): omb's rows 36-40, 126-130, 266-275 are the 4
  kernels. Their body routes Dynamatic fronts staged on $SHARED (dyn38/front, front_val: v32's input, sha256-checked
  against research/data/dynbuf/m/), calls no v32_check, and for a VAL row copies research/data/validation/fixtures/
  frontend/K into build/frontend, whose function signature v33 does not change (dyn/: same data / ctrl / memory ports). So a
  v33 checkout gives them the same inputs; their Dynamatic rows for the 4 are on v32's input, not v33's. A request filed after the landing checks out v33: one whose body calls v32_check FLOW-FAILs
  (the list above).

## 10. Not shown
- **No speed number for v33.** The decision's ratios come from A/B arms built at other trees: binary_search and prime with
  these same fixtures but npnr_a18 (loopexit_ab / loopexit2_ab); ns_search's v33 fixture (4g + 4h together, eca61def) was
  never routed, never A/B'd (pf_ab built 4g alone, loopexit*_ab 4h alone); expint was never routed at all (no v30 route).
  v33b builds all 4 at a21, 4 seeds each; until it reads out, v33's numbers for them are not known.
- **One start-test route** (ns_search seed 1, section 8): it shows the body runs farm-like on the patched tree with
  e5015ac1c00ecc25 and what that one route gave. One route is a sample; it is not a speed or margin result.
- **RTL is zero-delay** (section 5): the emitted circuits compute the C's answers on the vectors listed, and the NEG
  fixtures fail on the same vectors. No GLS, no corner, no board here; those are v33b's (the judge).
- **Memo rows are "none" without a re-run** of the proved-rewrite passes on the 4 new fixtures (each kernel's v32 row was
  "none" after a run). A loop-test rewrite that would now match is not looked for.
- **Formal A109 / A110 are formal's** (research/data/prefetch, research/data/exitmerge): not re-proved here. The tests here
  check the refusals A109 relies on are present and can fail, not that the proof is right.
- **Dynamatic** (section 7): its own cycle and period estimates only; no Dynamatic route of the v33 input (dyn_tasks.txt is
  a list, not a request), so ours / Dynamatic's at v33 is not known.
- **The scan** compared 5636d4ccfe's bdc + kernels with and without this patch. The landing head 7e547fdb8b changes no
  file under bdc/, kernels/, cloud/fixtures/ or research/data/validation/, so the list of changed kernels holds there; a
  later head that touches them needs the scan again. Not checked: complexdiv / external_integration (rc 1 in both lanes),
  threshold u8 (900 s timeout in both lanes, same step-8 input); the stale committed sum3 / test_memory_12 x2 fixtures are
  left as they are.
- The start-test ran at the local commit 5fb13dab6a; the patch differs from that tree in comments and text only (frontend.sh's
  step 4h comment, v33_build.sh's header, this README, the records added after the run: starttest/, rtl/).
