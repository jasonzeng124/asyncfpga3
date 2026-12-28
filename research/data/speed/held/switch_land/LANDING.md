# switch_land: (a) vvp fallback + (b) simulator stamps + (c) the standing 1-in-20 shadow check

Helper genbar, 2026-12-23T00:08Z (final). Owner 2026-12-22 22:12 UTC (PROGRAM "switch to the compiled simulator NOW"). This is ONE patch,
the 7th commit on top of the six held chain patches. Nothing here was committed, pushed or filed.

## 1. Apply / commit order (kwin rebases onto commit 7)

On a clean checkout of claude/research, each step is `git apply --index research/data/speed/held/<patch>` and then its
own commit (switch_land.patch goes to research/data/speed/held/switch_land/ with this file). Checked with
tools/verify.sh (evidence/verify_cb76.txt, verify_head.txt) on fresh detached worktrees at cb76fb50be and at HEAD
ef576123a6 (2026-12-23T00:08Z): all 7 apply in this order, `bash -n` passes on the 57 changed scripts,
research/tools/dyn38c/edge38_cache_gensim.patch still applies with its sha256 check OK, and
research/tools/eventgraph/test_verdict_x.py passes (5 tests) in both trees. (The previous candidate also applied at
8c3d79f665.)

| # | patch (research/data/speed/held/) | md5 | sha256 (16) | whole tree after it, at cb76fb50be | at ef576123a6 |
|---|---|---|---|---|---|
| 1 | switch/gensim_switch.patch | 5b2ed403445e90984fb045a4b4e800c7 | ff3dfec5f4699a43 | 149f605d4af305307e71376016a4dbc649a9feb8 | 73f0b08d2d0a564eb0c00db9364130a035cc2710 |
| 2 | switch/repin/repin.patch | 2c83a8b40e70c72143c00fef39e23411 | 114f534794140cc4 | 0070046d67e8f0313da1049bf7dc3c0628bd0c1a | 97279a3f9c52c42baa8e9f67323cd6486123fdf4 |
| 3 | gen_vcd.patch | b83abb30260a4917c85a31a13deac814 | 32b6e1839db6f505 | 990c7a0e02208a785e4f0448ae8943ab4734324d | 602bbc4ea140ac6299b56dd4ef092f3bb3d3548a |
| 4 | gen_annot/gen_annot.patch | 9b76eebf1afb868aa1d401493b667145 | 8707ce0b21062bd4 | 56d492aa695249b887cb7b709f4d0427c6d86472 | d153fc01dc48ac43887a08d9a38ec31e79ed32b9 |
| 5 | gen_annot/gen_annot_repin.patch | 600a3245542f9f1b613f8f586650cfb6 | e1c65dd8b373b6cb | 56708f4fc99121f236b76527d95e7574cc03c63f | efcf346d7a5853b1a81389e37fb20a0acfb08884 |
| 6 | earlystop/earlystop.patch | 53f6e7c4f214c049b919a25fcd2a2788 | c4eaeeebfa3a2cfd | d0d6648ddd1eab96a2eee084c156864e486cedd1 | 6429c60d589cf263263d91fcfc1376d30de0497c |
| 7 | switch_land/switch_land.patch | b47bd7d304739500191de7de238089c6 | 87fe429e1c1eb3b8 | 5c11c125d1c5de85811e446acac265d866cffe35 | 54ebfe74496057254e0476c462a5e7569bd51bf8 |

The two columns differ only by files HEAD changed after cb76fb50be that no patch touches
(research/tools/eventgraph/eventgraph.py, research/tools/headline38/assemble_full_v32.sh, research/tools/suite/suite_x4.sh;
nothing under cells/, kernels/ or research/data/speed/gen): research/tools/dyn38 after 7 is
38b645ffcc225e9d87c28018ac3a77af3c3f81b6 at both, and pin38_gen is 34aab061413e8665 at both.
kwin: DRAFT3 (md5 ee413ccef29d6887e44782b873eb21a2, now removed) differs from the final patch in gensim.sh's `stamp`
(nosrc case), bench_gate.sh / sweep38.sh / vvp38.sh / simagg.sh (the 10 s shadow eligibility: owner 23:16 UTC),
pin38.sh's two values, and bench_gate.sh's verdict code (the x-field fix, section 2b, with the new
research/tools/eventgraph/test_verdict_x.py); nothing else. Rebase onto the final patch.

Patch 7 = `git diff --cached` against the tree after 6; 12 files, +745 / -65 lines:
research/tools/eventgraph/{bench_gate.sh, gensim.sh, simagg.sh (new), test_verdict_x.py (new)}, research/tools/ouredge/edge_task.sh,
research/tools/suite/suite_one.sh, research/tools/auto/trim_shrink.sh, research/tools/dyn38/{gls38.sh, sweep38.sh,
run38.sh, vvp38.sh (new)}, research/tools/dyn38c/pin38.sh. Not touched: cells/, the generator's files
(research/data/speed/gen/*), edge38.sh (research/tools/dyn38c/edge38_cache_gensim.patch still applies to it and its
sha256 check passes), gs_task.sh / dg_task.sh / cmp_trace.py (used as they are), corner_audit.py, rule() text.

Suggested message for commit 7 (house style: what was measured, what it does not show) is at the end of this file.

## 2. Field syntax (for kwin and every consumer)

Every new field is a blank-free token `key=value`; every stamped line gains the pair `sim=<SIM> shadow=<SHADOW>` at its
END (after `nextpnr=` where there is one). Values never contain blanks or tabs (blanks become `_`), so `(\w+)=(\S+)`
parsers (suite_table.py, edge_from.py, kwfield-style) read them, and an added `kwin=...` token beside them stays parseable
in any order. No existing field moved or changed; the verdict line bench_gate.sh prints (and every caller cuts/compares)
is byte-identical to before on every run with no x / z in a numeric field (section 2b).

SIM (one run):
- `gensim@<GM>/<MODE>/<C>`: `research/tools/eventgraph/gensim.sh stamp`, the generator's build stamp, as nextpnr's
  sha256 stamps a route. GM = first 8 hex of md5(cat gen_sim.py netparse.py ext.py rt.c *.c) in research/data/speed/gen
  (= dg_task.sh's gen_md5; gs_task.sh's gen_md5 omits netparse.py / ext.py, so it prints another number, e.g. aadbb125
  where this prints 81c0ba4c). MODE = `faithful` | `collapse` (rt.c's `static int faithful = 1`), with the gcc level
  appended when GENSIM_OPT is not -O1 (e.g. `faithful-O2`). C = `git log -1 --abbrev=10 %h` over the 7 generator files +
  gensim.sh (after landing: commit 7's hash, since it touches gensim.sh), `+dirty` when they differ from HEAD, `nogit`
  outside git. A copy of gensim.sh with no generator sources beside it (dg_task.sh's OUTDIR/gt) prints
  `gensim@nosrc/unknown/nogit` rather than a made-up md5 / mode.
- `.../NEGCTL(<perturb.py line, 80 chars>)` appended: GENSIM_SHADOW_NEG=1 negative control only.
- `vvp/fallback(<reason, 160 chars>)`: the generator refused by name; reason = `GENSIM-REFUSED_generate:_...` or
  `GENSIM-REFUSED_run:_...`; the verdict is vvp's (pre-switch run, never stopped).
- `vvp/shadow(<the gensim SIM>)`: the shadow check differed; the verdict, log and dumps are vvp's.
- `vvp/fallback-FAILED(<reason>)` (Dynamatic rows only): the fallback could not run (no vvp38.sh beside sweep38.sh, as in
  dg_task.sh's copy, or no vvp image); the row is the pre-switch GENSIM- row, not a verdict.
SHADOW (one run): `-` (not chosen) | `RUNNING(id_<8 hex>)` (only while running; left behind by a killed run) |
`skipped(long)` (hash-chosen, but the generator's run took >= 10 s: no vvp; owner 23:16 UTC) |
`SAME(log,verdict,benchres,trace[A,B]:IDENTICAL)` (Dynamatic: `SAME(log,judge,mem,trace[A,B]:IDENTICAL)`) |
`DIFFERS(<comma list>)` with parts `log_line_N`, `verdict`/`judge`, `benchres`/`mem`, `trace[A,B]:N_nets_differ,first_t=T_NET`,
`trace_bench_lines`, `stopped_run_not_the_whole_run's_prefix_(...)`, `vvp_cut_after_Ns,_its_log_line_N_differs` |
`CUT(vvp_..._after_Ns:_its_N_lines_=_the_generator's_first)` | `TOOL-FAILED(<why>)`.

Aggregate (task result lines; research/tools/eventgraph/simagg.sh over the runs, LABEL = rung_mMETA / draw_K / pPS_mSEED):
- `sim=<SIM>` when all runs share one SIM; `sim=<SIM1>:<n1>;<SIM2>:<n2>;...` otherwise (first-appearance order, counts);
  `sim=none` when no run left a stamp.
- `shadow=-` when no run was chosen; else `shadow=<CLASS>:<n>[<labels,>];...` in the order DIFFERS, TOOL-FAILED, CUT,
  RUNNING, SAME, skipped (SAME and skipped carry no labels), e.g. `shadow=DIFFERS:1[ke1_m0];SAME:2;skipped:1`. `grep shadow=DIFFERS` finds every task in
  which one disagreed.

Where each appears:
| file | line | new syntax |
|---|---|---|
| bench_gate.sh | WORK/COL.simstamp.txt (COL with `:` as `_`; margin_gate meas: WORK/env.simstamp.txt; a suite draw: d$K/draw_$K.simstamp.txt; m36/m36s/m50: d$K/env.simstamp.txt) | one line `sim=<SIM> shadow=<SHADOW>`; DIFFERS evidence in WORK/COL.shadow/ |
| edge_task.sh | result.txt | `status=... nextpnr=<16> sim=<agg> shadow=<agg>` |
| edge_task.sh | rows.tsv | column 6 (new, tab) = the run's `sim=<SIM> shadow=<SHADOW>` (`sim=none shadow=-` if none) |
| edge_task.sh | log.txt | `SHADOW DIFFERS: judge RUNG META M: <stamp> (kept in ...)` |
| suite_one.sh | draws.txt / draw_K.txt | each line ends ` || sim=<SIM> shadow=<SHADOW>` (after the verdict) |
| suite_one.sh | result.txt | `K S <fields> sim=<agg> shadow=<agg>` (every fin(), incl. GENSIM-REFUSED / NO-* statuses: `sim=none shadow=-`) |
| trim_shrink.sh | draw_KEY.txt | `draw KEY :: <verdict> || sim=<SIM> shadow=<SHADOW>` |
| trim_shrink.sh | the k= line | `k=K lines=N refused=N sim=<agg> shadow=<agg> | key:verdict ...` |
| sweep38.sh | sweep.tsv | columns 14 = `<SIM>` (no `sim=`), 15 = `<SHADOW>`; columns 1-13 as before (wall_s = the run's own, without the shadow) |
| run38.sh | result.txt | `status=... nextpnr=<16> sim=<agg> shadow=<agg>` (sweep.tsv + fliprun/sweep.tsv), on OK / NO-EDGE / GLS-FAILED |
| gls38.sh | provenance.txt | `sim:       gensim@...` or `sim:       vvp (fallback: GENSIM-REFUSED generate: ...)`; vvp_fallback.txt on fallback |
Unchanged: edge38.sh's edge.txt row (edge38.sh is untouched), the verdict line, the .judge files, columns 1-13.
Other bench_gate.sh callers (ssta_draws, dieshift, whole_rejudge, splitcorner, gsplit/judge, rejudge, eval_task,
regionmon, stagemon, preload_gate, rtl_bench, dynsil gls_build) get the stamp file but do not print it.

### 2b. The verdict line on a run that returned x (coordinator 2026-12-23, from helper perline64)

Before: bench_gate.sh's verdict code ran int(mism_st, 16) and raised `ValueError: invalid literal for int() with base 16:
'X'` (fold64 s1, UXORI7 at 30, meas: call 2 returned odata=xxxxXaXX sig=xxxxXXXX mism_st=X;
research/data/trace38/perline64). edge_task.sh's pass() still counted the run as a failure, but the line lost n/N and cycles.
Now: a BENCHRES `mism_st` or `cycles` holding x / X / z / Z makes that batch not a pass (it is not counted in n and it
fails the stop rule's check); the cycle sum skips an x `cycles`; BENCHMEMCHK `bad=x` and MEMPORTMON `overlaps=x` mark
the batch MEMORY wrong (memport sums count an x as 0). The line keeps its whole form and gains, after the SIG X note and
before the hold_fallback note, the blank-separated note ` | x field(s): batch J mism_st=x[ cycles=x][; batch K ...]`.
That run's own lines now give `FAIL 9/10 cycles 568 <equiv> | X in a run's result (SIG) in batch(es) 2 | x field(s): batch 2 mism_st=x`.
A line without x is unchanged (the note is added only when a field is x). Not handled: `batch=x` (the bench's own counter)
would still raise.

## 3. Memo keys and pins: what changes when commit 7 lands

- suite_one.sh's draw key (dck_key: `git rev-parse HEAD:research/tools/eventgraph` + `declare -f draw`) CHANGES: the
  research/tools/eventgraph tree changes (bench_gate.sh, gensim.sh, new simagg.sh, new test_verdict_x.py) and so does draw()'s text (the
  `$(simline ...)` suffix in all four variants). Every draw memo made before commit 7 misses after it (once). The chain's
  commit 1 already changes the same tree, so landing 1-7 together costs ONE miss, not two.
- auto_size.sh's full-stack key (stk_key: ck_tools research/tools/eventgraph ...) CHANGES for the same tree; rule()'s
  text and corner_audit.py are untouched, so the RULE keys do not change. cells/gls is untouched.
- Per the memo rule, nothing here was edited in a shared place: all edits are in /tmp/bot/tmp/genbar/wts. No quiet
  window is needed (coordinator 23:41: farm parts run their first part's commit); only a LOCAL AUTO_CKPT flow that reads
  the shared checkout itself (not its own worktree) would see the keys change mid-run.
- pin38 (research/tools/dyn38c/pin38.sh) is RE-PINNED in the patch: PIN38_DYN38 b2786ad715 -> 38b645ffcc225e9d87c28018ac3a77af3c3f81b6 (research/tools/dyn38
  changes: gls38.sh, sweep38.sh, run38.sh, new vvp38.sh), PIN38_GEN ec32884a1133f3f5 -> 34aab061413e8665 (PIN38_FILES gains the four
  files the shadow runs outside dyn38: research/tools/eventgraph/simagg.sh, research/data/speed/gen/cmp_trace.py,
  research/data/speed/gen/perturb.py, research/data/speed/gen/suite/zz_dump2.v; and gensim.sh, already in it, changed).
  PIN38_GLS 57c2c91a99d3f5a46f7b4cfb76dcba3710b39343 and PIN38_NEXTPNR 6e5d224472232d5d unchanged. PIN38_TAG g481dfbbf ->
  g0f0c8cdc; pin38_ok on the final tree: yes (on the chain tree: no, as it must),
  so (as at every re-pin) no edge38 search resumes across it. Old values reproduced from the chain tree first
  (d0d6648d: dyn38 b2786ad715ffbebdc71920098851a8f302e3764d, pin38_gen with the old file list ec32884a1133f3f5).
  RECOMPUTE both if anything else changes research/tools/dyn38 or a PIN38_FILES file before landing (kwin's layer does if
  it touches bench.c / bench_dyn.c / rt.c / rt_ext.c / gen_sim.py / ext.py / gensim.sh):
      T=$(git write-tree)   # in the checkout with everything staged
      git rev-parse $T:research/tools/dyn38                                   # -> PIN38_DYN38
      for f in $PIN38_FILES; do git rev-parse -q --verify "$T:$f" || echo "missing:$f"; done | sha1sum | cut -c1-16   # -> PIN38_GEN
  (PIN38_FILES = the new list in the patched pin38.sh; pin38.sh itself is in dyn38c, so filling the values in does not
  change either number.)
- edge38.sh is unchanged: research/tools/dyn38c/edge38_cache_gensim.patch applies to the final tree and its sha256 file
  checks OK (checked at cb76fb50be and at HEAD).
- dg_task.sh (the bar's Dynamatic comparer) copies edge38.sh / sweep38.sh / judge38.py into OUTDIR/gt and runs the copy:
  that copy has no vvp38.sh, so (by design of this patch) a period the generator refuses there gives the PRE-SWITCH row
  (VERDICT GENSIM-REFUSED run, the generator's log in place, which dg_task.sh v2 reads), never a vvp verdict to be counted
  as the generator's; a hash-chosen period's column 15 there is TOOL-FAILED(no_vvp38.sh_beside_this_sweep38.sh)
  (columns 1-13, which dg_task.sh compares, unchanged). gs_task.sh runs the generator itself (not bench_gate.sh) and
  refuses GS_LADDER=1 at a switched checkout already: unaffected.
- sweep.tsv: checked readers use columns 1-13 (edge38.sh: $1 $2 $3 $13; dg_task.sh: 3-12; run38.sh's new sa(): 14-15 on
  rows with NF >= 15, so rows an edge38 resume cache carries over from before the switch count as unstamped). Other
  readers (collect / table scripts that copy or sort the file) were not each checked; they see two more tab columns at
  the END. edge_task.sh rows.tsv: mkref.py (f[0], f[1], f[2], f[4]), edge_from.py, gs_task.sh read columns 1-5; column 6
  is at the end.

## 4. What it costs

- (a) costs nothing on a run the generator covers. A refused route/run pays vvp's pre-switch time (minutes to hours).
- (c) about 1 run in 20 (by hash, not by count) is chosen; owner 23:16 UTC: only a chosen run whose generator run took
  under 10 s of wall (SHADOW_MAX_S, a constant, not a knob; a stopped run: its unstopped rerun) is checked, the others
  say skipped(long) and start no vvp. A checked run pays one full vvp run, bounded at max(1800 s, 120 x the
  generator's wall), plus one vvp trace run of a 3 us window (<= 40 M changes) and its compile; cut at the bound = CUT
  (prefix compare), never SAME. A forced run (GENSIM_SHADOW=force) is checked whatever its wall. Measured here: lfsrfind s1 vvp 130 s beside gensim 1.9 s (forced shadow 325 s in all);
  xbingcd s1 (Dynamatic) vvp 476 s beside gensim ~4 s (8035 ps), 102 s at 4000 ps; Dynamatic lfsrfind s1 vvp 9 s. A farm request's time should allow one shadow per task where that task makes
  ~20 runs (edge_task ladders, sweeps); edge38's ladders make 20-60 rows, so most Dynamatic edge tasks will run 1-3.
- (b) one `git log` per bench_gate.sh / sweep38.sh call (< 0.1 s).

## 5. Checks (what each printed)

Toolchains: ours = $SHARED/research_tc/npnr_a18, nextpnr sha256 8eb763d9512916cd (cells/verify/toolchain.sh rc 0);
Dynamatic = $HOME/dev2/lib/fpgatoolchain (the image's), nextpnr 6e5d224472232d5d (toolchain.sh rc 0). The stamp's commit
reads a5168e0168+dirty in every check below: the worktree's patch was not committed (after landing: commit 7's hash).
Evidence: evidence/ (ours/, dyn/, verify_*.txt).

Ours: lfsrfind s1 (route copy of gen_vcd's lfsr_s1), margin_gate.sh meas -> bench_gate.sh, GATE_STOP_FIRST=1 (as
edge_task.sh), expected values kernels/lfsrfind/vec.exp (from the C; its first word 00000000 is degenerate, so the bad-EXP
control below flips that word to deadbeef).
| check | what it must show | printed |
|---|---|---|
| (c) forced | SAME on a passing run | `PASS 10/10 cycles 1034`; `sim=gensim@81c0ba4c/faithful/a5168e0168+dirty shadow=SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL)`; vvp 86-130 s vs gensim 1.9-4.4 s. Run twice: `force` (an earlier revision, stamp then in env/simstamp.txt) and `probe` (FINAL code, 108 s). |
| (c) negative control | +1 ps on one ICBUF (perturb.py, the busiest net of [0, 3 us]) must give DIFFERS | `PASS 10/10` (vvp's verdict), `sim=vvp/shadow(gensim@81c0ba4c/faithful/a5168e0168+dirty/NEGCTL(ICBUF_#2132_(->_w9997):_D_441_->_442_ps)) shadow=DIFFERS(trace[0,3000000]:...)`; cmp_trace: 9534 nets, 1 differs, first t=861 w9997 (vvp 861, gensim 862); log / verdict / benchres equal. (Ran before the DIFFERS text was shortened; the final text is `trace[0,3000000]:1_nets_differ,first_t=861_w9997`, as Dynamatic's NEG below prints.) |
| (c) stopped run | a run GATE_STOP_FIRST stopped is compared through the unstopped rerun | bad EXP (word 0 = deadbeef), forced: `FAIL 0/10 cycles 20 ... stopped at batch 0`; `shadow=SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL)` |
| (c) hash choice | a run chosen by its identity, no knob | `plain`: id 80574c18 (= 0 mod 20) chosen by hash; `PASS 10/10`, shadow SAME; the id reproduced offline from the formula |
| (c) 10 s rule, long run | owner 23:16: hash-chosen but >= 10 s -> skipped(long), NO vvp process | `long2` (NRUNS 52, TBATCH 2 ms; id c5ed5448 chosen): `PASS 10/10 cycles 26884`, generator run 18.4 s, `shadow=skipped(long)`, 0 vvp / iverilog processes seen (sampler every 0.5 s on the run's cwd), no shadow-vvp line in timing.tsv, no vvp image. `long` (NRUNS 66, stopped at batch 2 after 2.8 s): the unstopped rerun took 17.4 s -> `skipped(long)`, 0 processes. The sampler's positive control (`probe`, forced, same route) saw 2 iverilog, 2 ivl, 2 vvp. |
| (a) fallback, ours | share_test_2 x2 s2 (DPORT, refused at generate) must run vvp and PASS, stamped vvp | `st2a` (evidence/ours/st2a/): gendport's share_test_2 s2 ship route (fasm 63a08e6f, the reference's; nextpnr 8eb763d9512916cd), judged as edge_task.sh judges ship (margin_gate.sh meas, TBATCH 1.2 ms, GATE_STOP_FIRST=1, GATE_MEMEXP), final code but the x-fix: `PASS 3/3 cycles 702 VERDICT: EQUIVALENT  \| void: arrays only`, byte-identical to the farm vvp reference's ship row (ref2/share_test_2_s2_x2.ref); `sim=vvp/fallback(GENSIM-REFUSED_generate:_DSP48E1_c_000010:_DPORT=1_is_a_configuration_no_checked_route_uses:_refused) shadow=-`; 320 s. End to end: edge_task.sh share_test_2 2 x2 on the draft tree (the same ours code but the 10 s rule, the nosrc guard and the x-fix, none of which a refused route reaches): ship rebuilt OK (fasm 63a08e6f), the ke ladder still running at delivery: goes to the standing record (evidence/ours/e2e_st2/ if it ends before this job). |

x-field fix (section 2b; evidence/xfix/), on recorded BENCHRES lines, expected values kernels/fold64/vec.exp (the C's;
cmp-equal to perline64's exp.txt):
| check | printed |
|---|---|
| test_verdict_x.py, fixed code | 5/5 OK: x (UXORI7_30_m0's own lines) `FAIL 9/10 cycles 568 ... \| X in a run's result (SIG) in batch(es) 2 \| x field(s): batch 2 mism_st=x`; mism (a right batch 2 with only mism_st=X) `FAIL 9/10 cycles 572 ... \| x field(s): batch 2 mism_st=x`; cycx `FAIL 9/10 cycles 310 ... \| x field(s): batch 2 mism_st=x cycles=x`; stop (BENCHSTOP at batch 2) `FAIL 2/10 cycles 308 ... \| x field(s): batch 2 mism_st=x \| stopped at batch 2, ...`; control (UXORI7_31_m0's batch 2) `PASS 10/10 cycles 572`. n/N and cycles are computed by the test from the lines, not copied. |
| negative control: the chain's bench_gate.sh (tree d0d6648d, before the fix) | 4 FAILED with `ValueError: invalid literal for int() with base 16: 'X'`; control PASS 10/10 |
| mutant: the fix without `sj not in xf` in the stop rule | test_stop FAILS: `GENSIM-FAILED stop rule: the bench stopped the run at batch 2 (...)`; the other 4 OK |
| regression: old vs new verdict code on 300 committed BENCHRES files (of 1116 under research/data), each with 2 expected sets (its own odata; 2 wrong words) | 600 verdicts: 598 byte-identical; the 2 that differ are research/data/unroll8/farm/edge_iterative_sqrt_s2/g/ke_m0 (every batch x): old ValueError, new `FAIL 0/12 cycles 0 ... \| x field(s): batch 0 mism_st=x cycles=x; ...`. Also the 19 committed run.log files: 19/19 identical. |

Dynamatic: xbingcd s1 (a copy of earlystop's control route, built by the chain tree; the generator is unchanged by this
patch), sweep38.sh with DYN38_J=1, DYN38_STOP=1 (default).
| check | printed (sweep.tsv columns 1-15) |
|---|---|
| (c) forced, PASS + stopped FAIL | `8035 0 PASS 13 13 0 0 0 0 0 0 13 4 gensim@81c0ba4c/faithful/a5168e0168+dirty SAME(log,judge,mem,trace[0,3000000]:IDENTICAL)` (vvp 476 s; trace 37439 nets, 3162945 changes a side, 0 differ); `4000 0 FAIL 13 0 0 0 1 0 0 0 1 1 ... SAME(log,judge,mem,trace[0,3000000]:IDENTICAL)` (stopped run 1 s; compared through the unstopped rerun; vvp 102 s); result `sim=gensim@81c0ba4c/faithful/a5168e0168+dirty shadow=SAME:2` |
| (c) negative control | `8035 0 PASS ... 6 vvp/shadow(gensim@81c0ba4c/faithful/a5168e0168+dirty/NEGCTL(ICBUF_#9993_(->_w9993):_D_441_->_442_ps)) DIFFERS(trace[0,3000000]:1_nets_differ,first_t=861_w9993)`; result `shadow=DIFFERS:1[p8035_m0]`; evidence kept in shadow_p8035_m0/ (both logs, judges, dumps, the VCD and the trace) |
| (b) unchosen | 8035 / 8010 PASS, 7985 / 7960 FAIL (10 right, 1 wrong_result), all `gensim@... -`, 27 s for the four |
| (a) run-time refusal | no checked route refuses at run time, so a stub gensim.bin prints one line and exits 4 with `rt_ext: RAMB18 cascade at t=1234 not covered`: `8035 0 PASS 13 13 ... 466 vvp/fallback(GENSIM-REFUSED_run:_rt_ext:_RAMB18_cascade_at_t=1234_not_covered) -` (the generator's partial log kept as p8035_m0.gensim_refused.log) |
| (a) in dg_task.sh's copy | the same in a copy holding only edge38.sh / sweep38.sh / judge38.py / gensim.sh (as dg_task.sh builds OUTDIR/gt): `8035 0 GENSIM-REFUSED ... vvp/fallback-FAILED(GENSIM-REFUSED_run:...) -`, .judge `VERDICT GENSIM-REFUSED run: rt_ext: RAMB18 cascade at t=1234 not covered`, the generator's log back in place: the pre-switch row dg_task.sh v2 reads |
| (a) generate-time refusal | edn_fir s1 x2 (gendyn_v's second refusal class: `GENSIM-REFUSED generate: DSP48E1 c_000003: MREG=1 is a configuration no checked route uses: refused`), built by build38.sh from $SHARED/dyn38/front_val/edn_fir with the final dyn38 (nextpnr Fmax 111.98 MHz, 798 LUTs, 4 RAMB18, as val_dyn_s1m/10's route; bit md5 9088ff93 vs the reference's 7c43cced: that task ran 8acc13adfc's tools, not this tree). gls38.sh rc 0: `built .../gls/run_baked.vvp (vvp fallback: the generator refused this netlist)`, provenance `sim:       vvp (fallback: GENSIM-REFUSED generate: DSP48E1 c_000003: MREG=1 ...)`, no gensim.bin, vvp_fallback.txt written. sweep38.sh at the reference's EDGE 4795 ps, META 0 (vvp 2368 s): `4795 0 PASS 8 8 0 0 0 0 0 0 8 2368 vvp/fallback(GENSIM-REFUSED_generate:_DSP48E1_c_000003:_MREG=1_is_a_configuration_no_checked_route_uses:_refused) -`; columns 3-12 SAME as val_dyn_s1m/10's row (`4795 0 PASS 8 8 0 0 0 0 0 0 8 1971`); result fields `sim=vvp/fallback(GENSIM-REFUSED_generate:...) shadow=-`. |
| end to end | run38.sh lfsrfind 1 $SHARED/dyn38/front_v20 (build38, gls38, edge38 -> sweep38 with the hash-chosen shadow), final code, 200 s: `status=OK kernel=lfsrfind seed=1 nextpnr_ps=8919.0 sta_meas_ps=6892.0 sta_gls_ps=6929.3 edge_ps=5115 first_fail_ps=5090 ratio=0.738 calls=10 cycles=699 negctl_FAIL flip_ok runs=30 sim_wall_s=22 nextpnr=6e5d224472232d5d sim=gensim@81c0ba4c/faithful/a5168e0168+dirty shadow=SAME:1`; edge.txt row identical to dynedge38_v20s_c/5's in every column but 16 (sim wall 752 -> 22 s); 30 rows, all 15 columns; the hash chose p3460_m0 (id eb4553e4: the 0.5 x STA negative control, a stopped FAIL): SAME(log,judge,mem,trace[0,3000000]:IDENTICAL), vvp 9 s; provenance `sim:       gensim@81c0ba4c/faithful/a5168e0168+dirty`. |

Not re-run on the final revision: the Dynamatic forced / NEG arms ran before the 10 s eligibility edit (which touches
only hash-chosen periods) and before the `-x vvp38.sh` guard (force arm only); ours `neg` / `stopbad` / `plain` ran
before the eligibility edit (hash-chosen `plain` took 4.4 s: eligible either way). No route was re-judged after the
x-field fix: it changes only the verdict code's handling of x / z fields (evidence: the test, its pre-fix negative
control, the mutant and the 600-verdict regression above).

## 6. What is NOT shown

- No routed number is new here: every route was built before (lfsrfind s1, xbingcd s1, edn_fir s1, lfsrfind s1
  Dynamatic) or rebuilt with the toolchains above; no timing claim depends on this patch.
- The shadow's real rate: "about 1 in 20" is a hash property (0 mod 20 of an md5 prefix), not counted over a request;
  with the 10 s rule the share actually checked is lower on long kernels and unknown until the first farm request.
  A route where every run takes >= 10 s is NEVER shadow-checked unless forced (the owner's trade).
- No DIFFERS except the injected ones; the shadow has not yet seen a real disagreement.
- The run-time fallback ran on a STUB refusal (no checked route refuses at run time); exit 5 with "overflows" not
  exercised. The fallback-FAILED path was run in a dg_task.sh-like copy, not inside dg_task.sh itself.
- dg_task.sh / gs_task.sh were not re-run on the final tree; their compatibility rests on reading them (section 3) and
  on the copy test above.
- suite_one.sh / trim_shrink.sh / auto_size.sh flows were not run with the patch (draw lines and result fields by code
  reading and simagg.sh unit inputs only); the m36 / m36s / m50 draw variants were not run.
- The memo-key changes (section 3) are by reading the key functions, not by running a resumed flow across the landing.
- Cost on a farm task's time limit: not measured beyond the runs above.
- The x-field fix on a live run: only on recorded BENCHRES lines. gs_task.sh cuts the verdict code from bench_gate.sh at
  run time, so after landing a reference run whose stored verdict is the old ValueError line (e.g. unroll8's
  iterative_sqrt s2 ke_m0) compares as DIFFERENT from the fresh FAIL line: expected, not a generator disagreement.
- The ours end to end (edge_task.sh share_test_2 s2 x2, every rung a vvp fallback) had not finished at delivery.

## 7. Suggested message for commit 7

```
switch_land: vvp fallback for named refusals, a simulator stamp on every result line, the standing shadow check

Owner 2026-12-22 22:12 UTC (switch to the compiled simulator NOW) and 23:16 UTC (shadows only from runs under ~10 s).
(a) A route or run the generator refuses BY NAME runs vvp exactly as before the switch (bench_gate.sh; gls38.sh,
    sweep38.sh and the new vvp38.sh); its stamp says vvp/fallback(<refusal>). edn_fir s1 x2 (DSP48E1 MREG=1, refused at
    generate): vvp fallback, PASS at its reference EDGE 4795 ps with columns 3-12 = val_dyn_s1m/10's row; a stub run-time refusal on xbingcd s1: vvp PASS; in a dg_task.sh-like copy
    without vvp38.sh the row stays the pre-switch GENSIM-REFUSED row.
(b) `gensim.sh stamp` = gensim@<gen_md5>/<mode>/<commit>; `sim=... shadow=...` at the end of edge_task.sh, suite_one.sh,
    trim_shrink.sh and run38.sh result lines (research/tools/eventgraph/simagg.sh), rows.tsv column 6, sweep.tsv
    columns 14-15, bench_gate.sh WORK/COL.simstamp.txt, gls38.sh provenance "sim:".
(c) About 1 run in 20, chosen by the md5 of its identity, whose generator run took under 10 s, also runs vvp and is
    compared at full level (log, verdict / judge, benchres / dumps, one cmp_trace.py window). Forced: SAME on lfsrfind
    s1 (ours) and xbingcd s1 at 8035 and 4000 ps (Dynamatic); +1 ps on one ICBUF: DIFFERS on both sides; a hash-chosen
    18 s run: skipped(long), no vvp process. run38.sh lfsrfind s1 end to end: edge row = dynedge38_v20s_c/5's but the
    sim wall (752 -> 22 s), its one hash-chosen period SAME.
(d) bench_gate.sh's verdict code: a BENCHRES mism_st / cycles that is x (fold64 s1, UXORI7 at 30: mism_st=X) no longer
    raises ValueError: that batch fails, the line keeps n/N and cycles and says `x field(s): batch J mism_st=x`.
    research/tools/eventgraph/test_verdict_x.py: 5 cases OK; against the pre-fix code 4 fail with the ValueError;
    old vs new on 600 verdicts from 300 committed BENCHRES files: 598 identical, 2 = old crashes.
Re-pins pin38 (research/tools/dyn38 b2786ad715 -> 38b645ffcc, generator ec32884a1133f3f5 -> 34aab061413e8665, 4 files
added to PIN38_FILES). Changes the research/tools/eventgraph tree and draw(): draw and full-stack memos miss once.
nextpnr: ours 8eb763d9512916cd (npnr_a18), Dynamatic 6e5d224472232d5d.
Not shown: the shadow's rate over a real request; any real (non-injected) disagreement; a real run-time refusal (stub
only); suite_one / trim_shrink / auto_size flows with the patch; dg_task.sh / gs_task.sh on the final tree; the x fix
on a live run (recorded lines only); ours edge_task.sh end to end on a refused route (unfinished at delivery).
```

## 8. Next (not in this patch): owner 23:16 item 4, a must-FAIL point and a flipped word per judged route

Design note for the helper who builds it (owner: "every judged route gets one must-FAIL point (ours: every line at 1
element; Dynamatic: 0.5x STA) and one flipped expected word that must fail exactly that call. Seconds on the
generator."):
- Where: a NEW script (research/tools/ctl/route_ctl.sh, or similar), called once per judged route after its verdict by
  suite_one.sh (and edge_task.sh / run38.sh where they still judge). Not inside bench_gate.sh, draw() or rule(): those
  are memo keys; a new file keeps the draw / full-stack / rule keys unchanged.
- Ours, must-FAIL point: the route with every delay line at 1 element (ke_iter.sh / mkrung.sh already build an
  `all1`-style rung; edge_from.py knows the name `all1`), judged by bench_gate.sh with the route's own vectors and
  expected values. It must FAIL (any batch, any reason the verdict names). PASS = the judge cannot fail on this route:
  the route is NOT judged (status CONTROL-FAILED), never quietly SAME.
- Ours, flipped word: the ship route judged with ONE expected word changed, at a call J chosen by the route's identity
  (md5 mod the number of calls), skipping a call whose flipped value could equal a failure value (no 0 / all-ones
  results; flip = XOR with a constant that is neither, e.g. 0x5a5a...); expected values come from the C (kernels/),
  never from a run. It must fail EXACTLY call J: with GATE_STOP_FIRST=1 the verdict must say "stopped at batch J" and
  batches 0 .. J-1 must pass; a FAIL at any other batch, or a PASS, = CONTROL-FAILED.
- Dynamatic: the same pair already exists inside edge38.sh (negctl at 0.5 x STA, --flip on EDGE: "negctl_FAIL flip_ok");
  when edge searches are dropped for the static table, keep exactly these two sweep38.sh runs per route at the chosen
  operating point: 0.5 x STA must FAIL, and judge38.py --flip at the reported period must fail exactly the flipped call.
- Both controls run on the generator (seconds) and go through the stamps (sim= / shadow=) like any run; result fields
  e.g. `ctl_fail=ok|BAD(...)` `ctl_flip=ok|BAD(...)`, blank-free, beside sim= / shadow= / kwin=.
- A negative control for the controls themselves: on one route, a judge that ignores the expected values (verdict code
  patched to always PASS, in a copy) must make both report BAD.
