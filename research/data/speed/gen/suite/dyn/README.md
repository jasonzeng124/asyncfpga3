# suite/dyn: the generated simulator against vvp on the Dynamatic side (helper gen_dyn, 2026-12-22)

This is the body of the Dynamatic campaign that suite/REPORT.md's "The Dynamatic side" sketched in steps 1-5. The farm
request is ../requests_NOT_FILED/gendyn_{a,v}.sh. It is NOT filed, and its filing path would be
research/cluster/requests/.

## Files
- **dg_task.sh PART N OUTDIR:** one route, steps 1-5. Its header says what each step compares and what SAME, DIFFERS and
  NO-CHECK mean. It runs at the repo root of a checkout that has gen_s6.patch and gen_dyn_wide.patch applied. Knobs:
  DG_J (parallel runs), DG_OPT, DG_VVP, DG_TRACE, DG_TRACE_PS, and DG_NEG=1 (the negative control).
- **routes_dyn.tsv:** written by mkroutes_dyn.py. It has 226 routes:
  - part a: flow v30's Dynamatic front, research/data/headline38/dyn_v30best.tsv. 151 routes: 112 x2, 23 x4, 16 p8.
  - part v: the validation kernels, research/data/validation/table/dyn_all.tsv. 75 routes: 51 x2, 20 x4, 4 p8.

  The 22 rows with no route are listed as "# no route" lines at the end.
- **ref/K_sS_FORM.ref:** written by mkref_dyn.py, 226 files, 2.4 MB. Each is a byte-for-byte pack of the reference
  task's result, task, route, sta, edge, sweep_sorted, flip.judge, gls_provenance and rtl_judge files. The sources:
  - 206 from origin/claude/cluster at fe726f6ca8;
  - 16 from research/data/pred8v29/dyn_local, the local K = 8 runs;
  - 4 from research/data/headline38/dynedge38_st2.tsv (share_test_2), a result line only.
- **edge_sim.py:** replays edge38.sh's search on a reference's own verdicts to find the DYN38_J that reproduces its
  rows. The farm did not record J, and edge38's ladder batch decides which rows a search runs. Results:
  - J = 4 reproduces 213 references and J = 2 reproduces 4;
  - none for 5: collatz64 s1-s4 and iterative_division s1, local runs that were resumed;
  - 4 references have no rows (share_test_2).
- **local/:** the local runs, one text file each (result, log, rows, vvp_cmp, trace, cost).

## Local runs (bot node, load ~25-30 on 16 CPUs; nextpnr 6e5d224472232d5d; gcc 13.3.0 -O1; local/ has one file each)
Ran 24 routes plus 1 negative control. They cover every reference source (each dynedge38_* request, the K = 8 local
runs, the share_test_2 tsv, and every val_dyn_* request), every front, and every form (x2, x4, p8). "trace" is the number of net changes in the 3 us window; on every route except the
negative control, vvp and the binary agreed on every net. "vvp" counts fresh vvp runs at EDGE and FIRST_FAIL, each
byte-identical.

| task | route (reference) | status | rows | vvp | trace | wall s | GB |
|---|---|---|---|---|---|---|---|
| a 96 | image_resize s1 x2 (v22pb, WRAP38_PORTB, port B) | SAME | 26/26 | 2/2 | 1862566 | 319 | 1.1 |
| a 147 | mul_example s4 x2 (v22s, 12 DSP48E1) | SAME | 18/18 | 2/2 | 1195600 | 208 | 0.8 |
| a 81 | ipow s4 x2 (v20s_b, 24 DSP48E1) | SAME | 42/42 | 2/2 | 1110576 | 413 | 1.1 |
| a 132 | branchloop s1 x2 (v20s_a) | SAME | 27/27 | 2/2 | 426504 | 329 | 1.2 |
| a 136 | lfsrfind s1 x2 (v20s_c) | SAME | 30/30 | 2/2 | 515591 | 154 | 0.8 |
| a 124 | while_loop_3 s3 x2 (v20s_d) | SAME | 96/96 | 2/2 | 765078 | 207 | 1.0 |
| a 143 | gather s2 x2 (b1, DSP48E1) | SAME | 34/34 | 2/2 | 731120 | 171 | 0.8 |
| a 150 | loop_path s2 x2 (b2) | SAME * | 34/34 | 2/2 | 837626 | 120 | 0.8 |
| a 151 | memsum s1 x2 (b3, DSP48E1) | SAME | 35/35 | 2/2 | 430171 | 122 | 0.8 |
| a 108 | single_loop s4 x2 (b4, DSP48E1) | SAME | 31/31 | 2/2 | 856186 | 170 | 0.8 |
| a 127 | lfsrfind s2 x4 (u4b) | SAME | 36/36 | 2/2 | 863574 | 234 | 0.8 |
| a 109 | countloop s2 x4 (u4s) | SAME | 23/23 | 2/2 | 1200489 | 367 | 2.0 |
| a 113 | while_loop_3 s1 p8 (pred8v29/dyn_local, 24 DSP48E1) | SAME * | 54/54 | 2/2 | 801593 | 327 | 1.6 |
| a 22 | digitsum s2 x2 (dynedge38_c) | SAME | 33/33 | 2/2 | 3859432 | 2036 | 3.3 |
| a 1 | collatz64 s2 p8 (dyn_local, resumed: partial replay; the longest route) | NO-CHECK ** | 74/74 (+8 gen-only) | 2/2 | 1315510 | 2421 | 2.3 |
| a 105 | share_test_2 s1 x2 (dynedge38_st2.tsv, result line) | NO-CHECK (predicted) | - | 2/2 | 1428887 | 373 | 1.0 |
| v 50 | fibcall s1 x2 | SAME | 39/39 | 2/2 | 420588 | 218 | 1.1 |
| v 53 | crcu8 s1 x2 (narrow_args.patch) | SAME | 36/36 | 2/2 | 283485 | 91 | 0.8 |
| v 25 | xbingcd s1 x2 (wide_args.patch) | SAME | 29/29 | 2/2 | 3169583 | 765 | 2.4 |
| v 24 | xbingcd s4 x2 (wide_args.patch) | SAME | 28/28 | 2/2 | 2733426 | 1224 | 2.4 |
| v 71 | test_memory_12 s2 x2 (val_dyn_s2n) | SAME | 41/41 | 2/2 | 131251 | 66 | 0.8 |
| v 74 | test_memory_12 s3 x2 | SAME | 23/23 | 2/2 | 74756 | 69 | 0.8 |
| v 73 | test_memory_12 s3 x4 | SAME | 25/25 | 2/2 | 120734 | 68 | 0.8 |
| v 34 | bit_count s4 p8 | SAME | 76/76 | 2/2 | 756537 | 434 | 2.1 |
| v 50 + DG_NEG=1 | fibcall s1 x2, +1 ps on ICBUF #998 (w998) | **DIFFERS** | 39/39 | 2/2 | 1 net differs | 226 | 1.1 |

\*\* a 1 ran the revision before the partial-replay edge rule. It printed DIFFERS(edge), because column 12 of edge.txt
(passes below FIRST_FAIL) was 3 in the reference and 2 here. With the rule, checked on its outputs, edge is the same and
the status is NO-CHECK reference-search-not-replayable. It is the longest task of either part: 40 min wall at DG_J=2,
against the request's 360 min limit. The reference's vvp sweep took 162538 s; the generator's search took 2200 s of CPU.

**The build-path fix (\*).** dg_task.sh first built every route in OUTDIR/b. On a 150 and a 113 that gave NO-CHECK
REBUILD-DIFFERS(sta.txt):
- yosys keeps the source path in some cell names (".../dyn38/loop_path_s2/v/handshake_cmpi_0.v:33$2476...");
- sta.txt prints their last ~70 characters, so 4 hop names differed;
- every delay, arrival, kind and cell type was the same (local/*_beforefix.txt).

dg_task.sh now builds in OUTDIR/dyn38/K_sS, which is run38.sh's layout for the references. Both routes then pass the
route check byte for byte and come out SAME. Without the fix, every route with such a cell on its critical path would
have been NO-CHECK on the farm. A sta.txt that differs only in hop names now passes as route=ok-names, with a NOTE; no
local route needed that.

**Which dg_task.sh revision each run used.** The revisions differ only in the build-path fix, the ok-names fallback and
the partial-replay edge rule:
- the delivered dg_task.sh: a 150, a 113, a 143, a 151, a 108, a 109, a 136, a 124, a 81, a 22, v 34 and v 71. Its
  partial-replay rule was added after a 1 had started, and none of these runs used it: they are full replays;
- the revision before the fix (same steps, build dir OUTDIR/b): the others;
- an earlier revision from the same morning (before the DG_NEG option was added, at least for v 50): v 50 and v 53.

**Where the runs were made.** v 53, v 25 and v 24 ran in a second worktree, because dg_task.sh applies the VAL patches
to the checkout's research/tools.

**The route check.** Every route passed it: route.txt without the bit, sta.txt and gls provenance are identical to the
references'. That includes the validation references, which were built with 8acc13adfc's tools and rebuilt here.

**The negative control.** Its +1 ps is below the sweep's 25 ps grain, so rows, edge and the two fresh vvp runs stay
the same. Only the trace sees it, and that makes the task DIFFERS.

## Expected NO-CHECKs (before any farm run)
- share_test_2 s1-s4 (part a): the reference is a result line only. EDGE, FIRST_FAIL and runs are still compared.
- collatz64 s1-s4 and iterative_division s1 (part a, K = 8): no J reproduces their rows, because the reference
  searches were resumed.
  - Still compared: every reference row, one by one (a DIFF there is still DIFFERS), and edge.txt columns 1-11, 13, 14
    and 17 (EDGE, FIRST_FAIL, STA, the controls).
  - Not compared: the count of passes below FIRST_FAIL (column 12) and runs (column 15). Both depend on which rows the
    search ran.
  - Locally, a 1 = collatz64 s2 p8 (local/a1_collatz64_s2_p8.txt) gave 74/74 reference rows SAME, with 8 more rows. EDGE
    and FIRST_FAIL were equal; passes below FIRST_FAIL were 3 in the reference and 2 here. The run used the revision
    before this rule, so it says DIFFERS(edge); with the rule, checked on its outputs, edge is the same.
- REBUILD-DIFFERS is possible where the reference ran older tools (validation at 8acc13adfc, dynedge38_b*/c). It did not
  happen on fibcall, crcu8 or xbingcd.

## dg_task.sh v2 (helper gsx, 2026-12-22): audit T268 Q4's weaknesses, checked on the Dynamatic body
Found in v1 (e6eaf83335), each shown by a control below (tools: helpers/gsx/tools/cmpstep_dg.sh runs each version's OWN
compare code -- cut from dg_task.sh at 'erc=$?' to the end, plus its cmprun / logok / named / gclass / pfx -- on a copy
of a landed local run, only the two simulators stubbed and judge38.py itself judging every log; negctl_dg.sh; results
helpers/gsx/keep/negctl_dg/summary.tsv: 16 controls + 1 documented limit, all as expected on both versions):
- the generator's rc was never read (grun): a run that exits 139 after printing its whole log was SAME (gen_crash);
  an rc-4 exit without the named refusal, or rc 0 with a cut log, was DIFFERS (gen_rc4_unnamed, gen_rc0_short) -- a
  generator failure reported as a behaviour difference. v2: FAILED.
- edge38.sh's rc was read only when edge.txt was missing: rc 1 with a complete edge.txt was SAME (edge_rc). v2: FAILED.
- a refused period (edge38's "GENSIM-REFUSED period ...") ended the task as NO-CHECK before ANY row was compared
  (search_refused_rowdiff: an earlier row differs, v1 NO-CHECK); a GENSIM-FAILED (crash) period was NO-CHECK too
  (search_failed). v2: the rows the search ran are compared, the reference's other rows are run (ref-only), the
  refused period gets a fresh vvp whose first lines must equal the generator's (gen_refused_lines: DIFFERS); NO-CHECK
  only when nothing differs; GENSIM-FAILED = FAILED. gen_sim.py's python traceback and gcc failing were "GENSIM-REFUSED"
  NO-CHECKs: v2 FAILED (by code reading; not in the harness).
- a fresh vvp that failed counted as DIFFERS (vvp_fail). v2: TOOL-FAILED, and a trace comparator that does not finish
  is TOOL-FAILED (was NO-CHECK "trace-none"); the trace window is capped at DG_TRACE_MAXCH vvp-side changes (default
  40 M, as gs_task.sh v2; not in the harness).
- one-line perturbations: a sweep row column, a per-call line, the .judge, one memory-dump byte or the fresh vvp's own
  line at a vvp period: DIFFERS in v1 and v2 (srow, log_per, judge_per, mem_per, vvpline).
- the limit (both versions, now printed as level=rows+vvp@P_M,..): per-call lines, .judge files and memory dumps are
  compared only at the fresh-vvp periods (EDGE and FIRST_FAIL at META 0, the first differing row, a refused period).
  Elsewhere a row is judge38's columns 3-12: a DYNRES t= field changed at p10500_m0 leaves judge38's line unchanged, so
  the route stays SAME (limit_nonvvp). DG_VVP raises the count of vvp periods.
- cut-short / partial references: a resumed reference search whose rows no J reproduces is replay=partial = NO-CHECK
  (unchanged); a killed reference run leaves no row (sweep38 appends after judging), i.e. a row set edge_sim.py does not
  reproduce. Not exercised by a control here.
