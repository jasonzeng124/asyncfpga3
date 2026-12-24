# v34 refresh: every suite kernel re-routed and signed off under the corner rule (NOT FILED; drafted by helper v34flow, 2026-12-23)

The v34 rule set (research/data/signoff/v34/README.md) made every shipped route of ours NOT-CLEAN until it is re-routed and
re-signed off: the routes were sized to the bands, the sign-off is at the prjxray corners (PROGRAM 4.1: "what ships is what is
signed off"). This folder is that refresh: the routes of the static, kernel-only table (PROGRAM open work 3) on ONE flow, ONE
rule code, ONE nextpnr. It was drafted after the 19:32Z requeue (the first draft was lost with /tmp; journal "progress 19:23").

## 1. What one task does (v34_build.sh)
One (kernel, seed, form) line of tasks_v34.txt, on the checkout the request was picked up at:
1. **Refuses** (status=FLOW-FAILED, at once) unless the checkout is the code this refresh is pinned to: `v34_code.sh v34_check` =
   flow v30's code outside the candidates, research/data/v33/fingerprints.txt read in place (flow v33's emission / fixture /
   step lines; a landing that edits it, e.g. divack's lines, moves the flow code) and fingerprints.txt (the corner rule, the
   sign-off verdict, the bench at bench_sta's period, size_step.sh in the rule code, the controls), **the rule code** (rule_code.sh =
   `V34_RULE_CODE`, code_dirty=0) and **the flow code** (`v34_flow_code` over V34_FLOW_PATHS = `V34_FLOW_CODE`, flow_dirty=0:
   suite_one.sh, auto_size.sh, research/tools/verdict, bench_gate.sh, margin_gate.sh, route_ctl.sh, area.py, kwin_sum.py and the
   rest of cells/gls, the generator sources, build_bench.sh, flow.sh, lane2.sh, this body, tasks_v34.txt, both fingerprint files);
   the nextpnr must be npnr m11 2dc4edc13efbf58f since 2026-12-24 05:1xZ (m11switch/; wave 1 and v34w1s_* ran on npnr_a21 e5015ac1c00ecc25) (v34_tc, toolchain.sh into toolchain.txt); the form's fixture must emit the
   netlist the line expects (v32_emit).
2. **Sizes and judges** with suite_one.sh (flow v33's environment less AUTO_GUARD_E, which the corner rule does not read, and
   SUITE_CORNERS, whose P columns the kernel windows replace): auto_size.sh's in-place corner sizer (rule() at RULE_CORNERS="slow
   fast", size_step.sh in nextpnr), then the verdict: so_slow / so_fast (signoff_verdict.sh) CLEAN at both corners, rule clean,
   the two SLOW vertex runs PASS, the controls ok (route_ctl.sh: every line at 1 element must FAIL, one flipped word must fail
   exactly its call).
3. **rj/**: rejudge_rule.sh on the judged route (its own hw / r dirs, a spec of its sizes and trims): rule() + race_check() + the
   C-element return gate at both corners, no sizing step, **the same rule code** (rj_code).
4. **The kernel window** at SLOW_MAX and at the measured band, at bench_sta.py's period (margin_gate.sh smax / meas on the judged
   bits, the suite's vectors, expected values from the C, array read-back, GATE_NRUNS as the oracle used): kwin_*_ps, rtz_*_ps
   (kwin_sum.py), verdict_*, bench_p_*.
5. **Area** (owner 18:55): area.py on the routed JSON, kernel-only columns with delay-line LUTs apart (k_dline_lut); reported in
   the `area=` token and area.tsv, never gated. Run with PYTHONHASHSEED=0: area.py breaks a kernel / harness tie in its label
   propagation by set order, so one routed JSON gave k_lut 3926 or 3928 (bit_count p8 s1; hash seeds 0-5 vs 6).
6. One result line: `status= kernel= seed= form= set=f row= clean= why= rj= rj_rows= so_slow= so_fast= rule= it= classes=a:N,b:N,c:N
   kwin_smax_ps= kwin_smax_status= verdict_smax= rtz_smax_ps= bench_p_smax= kwin_meas_ps= ... area=... sdf= fasm= rule_code=
   code_dirty= rj_code= flow_code= flow_dirty= nextpnr= v34=1 wall_s= || suite: <suite_one.sh's line>`. FASM = md5 (8) of the
   trimmed fasm, the bits judged (T273 B4-5: specs made from these results record FASM=, never 00000000).
**CLEAN** = suite PASS and rj CLEAN under the same rule code and both kernel-window runs PASS with a whole window. NOT-CLEAN
classes: (a) gating rows the corner sizer would pad (rj/gating.tsv fix != unfixable), (b) unfixable rows (Ix / Q / G /
C-return ...), (c) a check that did not run (rj RULE-FAILED, a NO-CHECK sign-off, a kernel-window run without a verdict, a build
the flow did not finish).
**State for resume parts**: every 5 min the sizer loop's auto/ files go to `$SHARED/v34state/<rule code>/<row>`; a later task of
the same row under the same rule code goes on from them (AUTO_RESUME, or AUTO_TRIM_ONLY when the loop had finished). A task that
ends with a suite line removes its state.

## 2. Coverage (tasks_v34.txt, mk_tasks_v34.sh)
Set f: research/tools/headline38/suite_full.txt's 59 names less six with no route on either side today = **53 kernels** (the 37
incl. digitsum and digitdiv as two kernels, the 14 validation kernels with a ratio, modul64), every form committed in
cloud/fixtures (frontend, frontend_u4 / _u8 / _p8) = **88 kernel-forms** (30 one-form kernels; 23 several-form kernels with 58
forms: 9 x2+p8, 12 x2+u4+u8, 2 x2+u4). Out, each with its reason in tasks_v34.txt's header: expint (PNR-TIMEOUT 4 / 4 at v30),
matrix (the judge's 1.2 ms batch bound), test_constant_array and matvec (bdc features), complexdiv and external_integration
(Dynamatic's frontend refuses them). The 21 validation kernels are in the suite lists since suitejoin3 (run_suite 83, suite_full
59) and build from cloud/fixtures with cache_v11.tsv like the rest.
Seeds (PROGRAM 4.4: 4 per (kernel, form); 4.2: pick per kernel on routes other than the ones reported):
- one-form kernel: seeds 1-4, all reported (wave 1);
- several-form kernel: seed 1 of every form decides the pick (wave 1); seeds 2-5 of the PICKED form are reported (wave 2).
Wave 1 = 58 + 30 + 90 = **178 tasks** (every form's seed 1 = 88, plus seeds 2-4 of the 30 one-form kernels = 90: 4 seeds per
one-form kernel, not 5). Wave 2 = 23 kernels x 4 = **92 tasks**. Plan A (all 410 lines at once) was not chosen: it needs two
rounds of the 250-task farm anyway and ~775 core-h more.

## 3. Rule code and flow code (v34_code.sh, pin_codes.sh, checks/)
Pinned in ONE place, v34_code.sh. tasks_v34.txt's expect column is re-made from the landed tree (`mk_tasks_v34.sh --check`
exits 1 and lists the lines whose netlist moved, e.g. divack4's 16 lines of digitdiv / digitsum / prime / if_loop_3:
checks/mk_tasks_check_n7d.txt; `mk_tasks_v34.sh` rewrites them, line numbers fixed). `pin_codes.sh` sets both from the checkout it runs in (refuses a dirty tree); then commit
v34_code.sh (it is in neither path list, so pinning moves neither code). `checks/v34check_neg.sh` (record checks/v34check_neg_*.txt):
rc 0 at the pinned head; rc 1, each committed in a scratch clone, on a rule file edit, a size_step.sh edit, RULE_CORNERS="slow",
a suite_one.sh / area.py / kwin_sum.py edit, the bench_sta.py call replaced by a fixed 12 ns, research/data/v33/fingerprints.txt
edited, a v33 fixture changed, an uncommitted edit, and research/data/v34 on older commits (v34 8775aff33888 at dce89878b4, v34.1a 38b998c0e8d1).

## 4. Requests (requests_NOT_FILED/, mk_requests_v34.py, mk_wave2.sh) and cost (cost.txt)
- Wave 1 PICK part (decides the picks, so first): `v34w1p_x8` (the 12 u8 seed-1 lines, 32G, 720 min), `v34w1p_l` / `_m` / `_s`
  (the other 46 seed-1 lines of several-form kernels, 16G, by time class).
- Wave 1 SINGLE part: `v34w1s_l` / `_m` / `_s` (seeds 1-4 of the 30 one-form kernels, 120 lines, 16G).
- Wave 2: `mk_wave2.sh` after the PICK part is back: collect_v34.py --wave2 (only kernels whose every seed-1 form has a verdict),
  minus lines a filed request already names, then mk_requests_v34.py --wave 2 (x8 in its own 32G request).
- Time = 3 x the longest farm build of the same (kernel, form) on the in-place sizer's nextpnr (a18 / a21; hist/hist_a18a21.tsv
  from mk_hist.py) x the corner sizer's mean slowdown (start-tests), on a 15-min grid, 60..720; a request per class. Rows at the
  720 cap: a resume part `<name>_r1.sh` is written beside the request (array = the tasks that came back without result.txt).
- A rerun of lines that HAVE a result (e.g. FLOW-FAILED) must be declared: `mk_requests_v34.py --declare-rerun --rows ... --name
  ...` writes V34_RERUN=1; research/tools/static/mk_kernel_table.sh (patch mk_kernel_table_v34rerun.patch) then passes it to
  collect_v34.py --rerun.

## 5. Collecting (collect_v34.py; tests/)
`research/tools/static/mk_kernel_table.sh research/data/static/kernel_table_v34` in a clean checkout of the filing commit (rule
code = the refresh's, code_dirty=0) archives every v34 request's result.txt / task.txt and runs collect_v34.py, which refuses:
- a duplicate line (two result.txt for one tasks_v34.txt line) unless the later request is a declared rerun (`--rerun REQ`; a
  resume part replaces only a task that left no result.txt): exit 1, nothing written (audit T274 C1-11, table3 19:20);
- a pick while any form's seed 1 of that kernel is WAITING, FLOW-FAILED or judged under another rule code (pick WAITING;
  table3 18:55);
- a CLEAN that the tokens do not support: status PASS, clean=CLEAN, so_slow AND so_fast CLEAN(...) (audit T273 B2-8: never one
  corner alone), rj CLEAN with rj_code = rule_code, verdict_smax and verdict_meas PASS with kwin_status ok, nextpnr a21,
  code_dirty=0 and flow_dirty=0; else NOT-CLEAN (why collect:<what>).
tests/test_collect_v34.sh (18 checks) passes; tests/neg_collect_v34.sh runs it on five mutants, each with one guard removed
(pick guard, duplicate guard, fail-closed re-derivation, FLOW-FAILED as a verdict, stale rule code), and every mutant fails it
(checks/neg_collect_v34.txt). tests/test_collect_table.sh feeds collect_v34.py's --routes / --area to the landed
kernel_table.py --v34 --ours-area: a one-form kernel CLEAN with its area, a two-form kernel CLEAN at its picked form over seeds
2-5 (checks/test_collect_table.txt).

## 6. Start-tests (starttests/ in the helper's keep; summary in the journal)
Farm-like: a fresh clone at the stack, build/frontend from cloud/fixtures/frontend, the body as the request runs it, its own RUNS /
OUT / SHARED (research_tc linked), 2 logical CPUs (taskset; the node's CPUs, not one core + its sibling except where said).

## 7. Decision rule (what ships; written before any routed result: keep/PREDICTION.txt 17:26:44Z)
A kernel ships at a form only if that form's seed-1 route is CLEAN under the filing commit's rule code and it is the fastest CLEAN
seed-1 form at SLOW_MAX; its seeds 2-5 are reported, each CLEAN or not; a kernel with no CLEAN seed-1 form ships nothing and is
NOT-CLEAN in the table. One-form kernels: seeds 1-4. Area is reported, never gated.

## 8. Not in this refresh
BDC_SEL_INIT (dropped after the requeue: its own A/B against this refresh, like the owner's select line, open work 5); Dynamatic's
side (dynwave's re-STA wave, filed with this one: research/data/dynbuf/dynwave/); throughput with calls overlapped (open work 13);
energy.
