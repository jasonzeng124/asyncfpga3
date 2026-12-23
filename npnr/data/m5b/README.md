# M5b: the in-process sizing round follows research a3cb05fa07 (A115) + R1 1-3, and closes the review of npnr-v34

**The pin is research a3cb05fa07 plus R1's patches 1-3** (research's 14:50 UTC message: divack_recut_noknob,
racemc_sd0, a115_raw; `runs/m5b/resR1`). a3cb05fa07 is A115, landed 2026-12-23; origin/claude/research's tip at the
time, c3b4692e0c, has the same research/tools, cells/verify and cells/gls/fid. M5b began at f095e385ee (tool code =
0647ce6577's). A115 changed two of the round's files:
- tighten.py: hold_delta, Ch = best + delta;
- corner_audit.py: the Ch regex; credit_paths_ok and the tight credit are sign-off twin only, and DIP_CAPTURE = False
  in the sizing path.

R1 1 and 3 change corner_audit.py and tighten.py again; R1 2 changes race_mc.py (see "Research's R1" below).
Research's trees are `runs/m5b/resR1` (a3cb05fa07 + R1 1-3), `runs/m5b/resR1a` (+ R1 1-2), `runs/m5b/res115`
(a3cb05fa07) and `runs/m5b/res` (f095e385ee). Some checks ran at f095e385ee and were not re-run. Each of those is on a
design with no RAM (no clock-to-out line), where A115 and R1 3 change nothing: tighten's rule C has no line to bound,
so hold_delta never runs, and the sizing path never reaches the sign-off code. This was checked on cyc4_sel2_s1_r1:
corner_audit at a3cb05fa07 and at f095e385ee gives byte-identical files (see check 1). Every check on a memory design
(test_memory_10) and every negative control was re-run at a3cb05fa07, and again at R1.

**The branch** is `npnr-m5b` (local, in `runs/m5/npnr`; never pushed). It is made from `npnr-m5` (f5d7eda6, M5):
- `b30d05b1` "m5b: the in-process round follows research f095e385ee" ports research's changes from M5's pin
  08a7630309 up to f095e385ee.
- `61dc8b93` "m5b: follow research a3cb05fa07 (A115): Ch = best + delta" ports A115. This is the a3cb05fa07-only
  state; check 1, the A lanes and checks 2-4 at a3cb05fa07 ran on it.
- `b112a119` R1 item 1 (divack_recut_noknob): refuse an ack-cut design; hash a3cb05fa07 + R1 1.
- `c8c72d32` R1 item 2 (racemc_sd0): nothing to port (a comment).
- `906e3e2f` R1 item 3 (a115_raw): rule Ch's hold_delta walks the raw arcs; hash a3cb05fa07 + R1 1-3.
- `afa7593d` "m5b: close the fail-open items of the review of npnr-v34". The R1 and review lanes ran on its builds
  (tc/m5b 0f9db36fa46811ee..., tc/m5bc 8e705c0c5a54e60c..., toolchain.sh rc 0 with both scripts:
  `runs/m5b/toolchain_{m5b,m5bc}_rv_{repo,resR1}.txt`).
- `fa4b9d09` (HEAD) "m5b: rule J's NOT RESOLVED text for a KeyError as arb_fork.py prints it": found by the review's
  t2 input (see the review section); text only.
- The patch is `repo/npnr/patches/m5b/npnr-async-timing.patch` (`git diff e79c6b16 npnr-m5b` at fa4b9d09, 21202
  lines, sha256 `50b4b2d8ca52e00ab166840c5e94d5f717af0a4c884314333d44481d12fed11a`; untracked, scrub-grep empty).

**Toolchains** are made by `build_m5b.sh m5b|m5bc`, in M5's build dirs `build/m5` and `build/m5c` (build/dev's cmake
line, nice 10), from fa4b9d09's tree. The worktree is clean, and no source is newer than the binaries:
- `tc/m5b`, the flow build (full precision, canonical orders): nextpnr sha256
  `235ee7bf91a271f24438c5046fa31c81c29aa672aed0d91b966aedc0b1c095ba`.
- `tc/m5bc`, the harness build (`-DRULEC_PY_COMPAT=ON`): nextpnr sha256
  `93f1014ce806d7045beb4309af77d933e0c74786880d8cc551364199830359aa`.
- `TC=tc/m5b cells/verify/toolchain.sh` and `TC=tc/m5bc ...` pass, rc 0: all 10 patch fingerprints ok, with
  claude/npnr's toolchain.sh and with resR1's, which print the same (`runs/m5b/toolchain_{m5b,m5bc}_final_{repo,resR1}.txt`).
  tm_cR1f and tm_fR1f (check 3) ran on these builds.
- Earlier builds were replaced in place and their copies deleted under the storage rule (rebuildable from their
  commits): 61dc8b93 (a3cb05fa07; the A lanes) a7d1a04f574de20c... / 1f170a992c309448...
  (`runs/m5b/toolchain_{m5b,m5bc}_{repo,res115}.txt`), and f095e385ee's 95d31c01... / a46e3fcf... (tm_c / tm_f).
- The test tools `rulec_round_test` and `rulec_size_test` (`make rulec_round_test rulec_size_test` in xilinx/rulec;
  `-DRULEC_TEST_HOOKS`), `rulec_round`, `rulec_round_compat` and `rulec_size` are built from fa4b9d09.
  `runs/m5b/rulec_size.{v1,a115,r1}` are copies of the f095e385ee, 61dc8b93 and 906e3e2f rulec_size builds.

## What changed in research since M5's pin (08a7630309 -> f095e385ee), and what the port does

Research's diff over the round's files: corner_audit.py +549, station_row.py (new, 328), tighten.py 77, race_pad.py 49,
size_step.sh 11, xray_delay.py 19, skew.py 7, ca_fast.py 7. corner_sdf.py, size_io.py, merge_rules.py, arb_fork.py and
_walkc.c are unchanged.

| research change | in rulec |
|---|---|
| corner_audit: the audits' verdict. SIZED_RULES "AEFHIKLBCS", GATE_ONLY {J, Ch}, SUPERSEDED {D, a, j}; any other letter is U (fail-closed). An audit with rc not in {0, 1} gives an X row ("a gap, not a pass"), its last line as the why. Gate rows are appended to negative_sized.tsv with fix "unfixable"; verdict.tsv; the report's "audits exit" and verdict lines | `Sizer::verdict_rows` / `Sizer::write` (rulec_size.cc). The audits' exit codes are emulated from the rows (`Ctx::exit_codes`, rulec_verdict.cc). tighten: 1 if any A/H/I/F/B/C/D row has margin < 0, an F gap, a C ambiguous / cannot-pair gap, or a Ch short. skew: 2 on its abort, 1 if an E row has trunc(margin) <= 0. arb_fork: 2 if it raised, 1 if a client is violated, 2 if a client is NOT RESOLVED and none is violated |
| corner_audit: the gap triage. Every gap the audits print is COVERED, GATE or MEASURED (rule Ix: rule I across the request's storage crossings, `rule_i_cross`); dispositions by the latch captures A'j measured, own / kernel / outside, rule S's pairing, cell boundaries, the E parents | `Ctx::triage` and `Ctx::rule_i_cross` (rulec_verdict.cc), run in the base run only, as corner_audit does (spec["chains"]). rulec's gap rows map onto the Python's gap kinds. rulec's own notes, which have no Python line, are listed in report.txt's "rulec notes" section and are not gated |
| corner_audit: the residual-carrying line scale (scale_line_exact, 078d2d23c0). Per class (hop / lut / side) the rounding residual of w * f is carried to the next arc in chain order, half up, over every parsed arc including pruned ones | harness semantics only (`Options::py_round`): `Engine::weights` with the arcs per line in the Python's order (`xarcs`). The flow build keeps w * f unrounded, as before |
| tighten: rule C reads the RAM clock from the late table (A113); Ch, the RAM hold bound, is a row: 1x the clock-to-out line on a fast-fall uco line (A114), 2x otherwise | `rule_bc` reads `T.late(s)` for the clock. `Ctx::rule_ch` writes the Ch row; it is kept apart because A115 changes it |
| tighten / skew / ca_fast: arc_later and c_pair (identity / no-op outside the corner sign-off) | nothing to port in the sizing path (the identity) |
| station_row: rule S (rule C continued one stage, sized) | `Ctx::rule_s` (rulec_verdict.cc), after A'j in every run |
| size_step.sh: a race step that fails is an R! row (race_pad.py --failed; R! if race_pad.py fails) | `RACE_SCRIPT` (rulec_round.cc) = size_step.sh lines 38-56 at f095e385ee, byte for byte. race_pad.py is research's Python, run by bash as before |
| xray_delay.py: FAST_MAX as a block comment after each IOPATH / INTERCONNECT (and the RAM's CLKARDCLK IOPATH); the PROGRAM line | M1, xray_rc_core.cc |
| the hash check | `REV[]` = a3cb05fa07's 12 files (station_row.py added; tighten.py and corner_audit.py moved again with A115); messages name a3cb05fa07 |
| **A115 (a3cb05fa07)**: tighten.hold_delta(), the shortest walk (heap of (t, pin), 200000 pops, no storage stops, not through CLKARDCLK) from the ack to a payload pin (ADDRARDADDR / DIADI / WEA) of the line's RAM on tighten's graph (false arcs cut); Ch = best + delta vs 667; no path prints "<base>: hold not checked", which counts as one of tighten's problems and is a "?" gap in the triage (GATE). The 1x / 2x and ff_bases are gone | `Ctx::rule_ch` + `Ctx::hold_delta` (rulec_ctx.h): the same Dijkstra (ties by pin name rank, as shortest_to), the run's weights. "hold not checked" is a rule C gap row, triaged as "?" and counted in the exit codes. The graph is in one place, in case formal's Q-A115-1 moves delta to the raw arc set |

Also in b30d05b1:
- **find_chains' pin set**: `set(edges)` is built from a defaultdict, which takes CPython's generic iterator path (no
  presize). rulec emulated the exact-dict path. This was the cause of the lines.tsv tied-row order gap of M5 on
  test_memory_10 r2-r4. Checked with CPython itself on tm r3; that gap is now closed.
- **bd_link_dc refused**: rules L and K are not ported, so a design with a `.ctl.ub` controller raises
  `RoundUnsupported` and falls back to the Python step. bdc emits no bd_link_dc today. The rule is that a check that
  did not run gates the round, never passes it (PROGRAM 23:18).
- **Test hooks** for the negative controls: `RULEC_INJECT=<fault>`, compiled only with `-DRULEC_TEST_HOOKS` (the
  Makefile targets `rulec_round_test` and `rulec_size_test`); never in the nextpnr builds.

## Research's R1 (14:50 UTC): items 1-3, one commit each

Research's tree for these is `runs/m5b/resR1`: a3cb05fa07 plus R1's patches 1, 2 and 3 (`runs/m5b/r1/`, md5s equal to
research's), registered as a worktree of the research checkout. `runs/m5b/resR1a` is a3cb05fa07 plus 1 and 2 only (for
b112a119's own hash check). Items 4 (rulefast: nothing to port) and 5 (ixrow v2: PENDING) are not ported, as asked.

| item | research's change | in npnr-m5b | test |
|---|---|---|---|
| 1 divack_recut_noknob | corner_audit.py: the ACK CUT (ack_cut / install_ackcut) is always on, with no knob. It removes an acknowledge's branch into a masked-by-construction uhold half from the longest data walks from a link's C node (rules E, A', A'm, A'j), where rule H passes at the link and the routed JSON shows both halves in one site on one shared pin | **refused, not ported** (b112a119). The cut can act only where an arc enters an instance named `<unit>.uhold$LUT5` (RE_UHOLD5, R1's bdc divider uhold). With none, ack_cut() never cuts and the rows are a3cb05fa07's. With one, run_band raises RoundUnsupported, so the round falls back to the Python step. REV: corner_audit.py moves to R1's (0x2a57da7201cc5c69 at b112a119) | `runs/m5b/refuse_r1`: tm_r3's xray SDF with uload0.uhold renamed uhold$LUT5 on its 8 arcs gives rc 3, "UNSUPPORTED: ack-cut site bridge_i.udut.uload0.uhold$LUT5: corner_audit's ACK CUT (research R1 1) is not ported". Again at afa7593d in review_m5b.sh's `ackcut` case. `runs/m5b/negctlR1a` (b112a119 at resR1a): control clean 0, ch_short PASS, none_race clean 0; inproc.txt says "research files of a3cb05fa07 + R1 1 ... checked: yes" |
| 2 racemc_sd0 | race_mc.py: when sd = 0 the z text is "inf" only for a positive margin, else "degenerate", which race_pad.py does not parse, so the race is an R! row (it used to read z = 1e9) | **nothing to port** (c8c72d32, a comment). The round runs research's own race scripts from $SZ_R (race_find.py imports race_mc.py), which are not hashed. The C++ race code of v34 is not on this branch | compat rcR1 on tm_r1 / tm_r3 / tm_r3_sneg at resR1 (the races are not in that subset); check 3's tm_cR1 at resR1 (the races run in rounds 3-4) |
| 3 a115_raw | tighten.py: hold_delta (rule Ch, A115) walks the raw arcs, the false ones included (formal A116) | **ported** (906e3e2f). The graph keeps the false arcs as a CSR by source in edges.items() order (`Graph::doff / ddst / dead_w`). WeightConfig::dead_of gives their weights per run (`dptr`; scaled like the others in the flow semantics, rounded like the Python's in compat). hold_delta relaxes both arc sets. REV: corner_audit.py 0xb57d8ab60144182f (md5 b157e6d9), tighten.py 0x069859174ed6dfd1 (md5 23036668); RESEARCH_PIN "a3cb05fa07 + R1 1-3" | `tm_r1_dead` (`runs/m5b/in/tm_r1_dead`: one LUT's INIT made independent of I5, so the hold path's A6->O6 arc is false). The Python at R1 gives Ch +4505 (delta 2766), at a3cb05fa07 +4520 (delta 2781). rulec R1 against refR1x: EXACT, verify SAME. rulec a3cb (rulec_size.a115) against ref115x: EXACT. rulec R1 against ref115x: VERIFY=DIFF, so the test has teeth. Flow semantics: Ch +4635 / +4789 against the Python's +4634 / +4790. On the lanes' routes raw = pruned: no false arc lies on a hold path (`scratch/m5b/hd_dead.py RES SDF` on test_memory_10: delta on the raw arcs = on the pruned arcs, even with every false arc at 0 ps) |

The scaled false-arc path of the flow semantics (dcarcs, `XArc.dead`) is exercised by no hold path on these routes;
tm_r1_dead checks it only through the compat rounding and the flow totals above.

## The review of npnr-v34 (`scratch/review/REVIEW.md`): each finding on npnr-m5b, and the test that shows it

The review read npnr-v34, which carries M5's round. npnr-m5b's verdict port (b30d05b1, 61dc8b93) closed findings 1, 2
and 6 before the review was written. afa7593d "m5b: close the fail-open items of the review of npnr-v34" closes 3, 4,
8, 10, 12 and 13. fa4b9d09 fixes a text bug that the review's t2 input exposed (rule J's NOT RESOLVED KeyError
message; see the inputs table). The coordinator's numbering is in the first column, the review's in brackets.

| # | finding | on npnr-m5b | test and result |
|---|---|---|---|
| 1 [1] | gaps never gate | **closed** (b30d05b1): corner_audit's gap triage (GAP_KINDS / gap_triage: COVERED, MEASURED by rule Ix, or G) decides every gap. G rows go to negative_sized.tsv as "unfixable" and count in the status. A gap of an unknown kind is "?" (G, fail closed); rulec-only "did not settle" rows are "?" too | check 2 at R1 (`runs/m5b/negctlR1`, afa7593d's rulec_round_test): f_gap gives `G -1 G F-unmeasured ...`, j_unres `G J-unresolved`, c_cannot `G I-capture` (short 8), ch_nopath `G ? ...uco` (short 4); all PASS. gatesR1: the Python and rulec give byte-identical verdict.tsv and negative_sized.tsv for all 10 faults. Check 1: verdict.tsv byte-equal on all 16 jobs (compat). Check 3 (a3cb05fa07): on cl_cA, hn_cA and tm_cA the in-process round's verdict.tsv equals the Python step's on every round and band, 28 verdicts: 17 NOT CLEAN (cl and hn r1-r3, tm r1-r2, tm r3 at 0.31), 11 CLEAN. All gating rows there are sized rows below slack, except hn r2 0.31 `NOT CLEAN: 8, 1 (Ix 1)`, a MEASURED gap, in both. The review's own inputs (countloop s1 r4 of `runs/m5/cl_fk`: t0 base, t1 J +1500 ps, t2 the J arc removed, t3 a LUT self-loop; copies in `runs/m5b/in/rv_t*`): see the table after this one |
| 2 [2] | rule J never gates; X and U rows | **closed** (b30d05b1): J and Ch are GATE_ONLY in the verdict, as corner_audit's: a J row below 0 is a gate row whatever Options::target says (it stays off, as the Python's sizing path). An audit exit not in {0, 1} is an X row; an unknown letter is U | negctlR1: j_neg `J -5 J ...uarb1 c1 unfixable`, skew_rc2 / arb_raise `X ... exit 2`, unknown_rule `U -7 U Z Z ...`; all PASS, the same rows as research's (gatesR1). On the review's t1 (J +1500 ps), where v34 read clean 0, the round reads short 4 with research's 4 J rows (table below). A0-rise and stale-ack rows: research's Python has none at R1 either |
| 3 [3] | unresolved routing elements, a disconnected port | **closed** (afa7593d): SizerXray::write returns false when `res.unresolved > 0` or a single cell port read as no net (`XrayDesign::n_noconn`), before any file is written: no stamp, no in-memory SDF, so the round falls back and the step runs xray_delay.py, which fails as before. Test hooks `XRAY_RC_NEGCTL=unresolved` (one element of the first net with >= 4 sinks counted unresolved) and `=noconn` (the first connected single port read as no net, once) | Lanes at R1 with tc/m5bc (check 3's table): **tm_xuR1** (`XRAY_RC_NEGCTL=unresolved`): round 1 warns "xray in-process: 1 routing element(s) did not resolve against prjxray-db, 0 single cell port(s) with no net: xray_delay.py fails on this route, so nothing is written in-process and the step runs it", then "IN-PROCESS ROUND FAILED (not supported: no in-process xray SDF ...)", and size_step.sh runs round 1 (62.9 s); rounds 2-4 run in-process. **tm_xnR1** (`=noconn`): the same with "0 ... did not resolve, 1 single cell port(s) with no net". Both: 1 fallback, every round file and the final route SAME as tm_pR1 (0 differences). (Here xray_delay.py itself resolves every element, so the step goes on; on a route where it does not, it exits 2 and the round fails, as in the Python flow.) |
| 4 [6] | rules L / K not ported | **closed** (b30d05b1): a `.ctl.ub` instance (bd_link_dc) raises RoundUnsupported; the round falls back | `review_m5b.sh` (`runs/m5b/reviewR1`) case linkdc: uload0.uhold renamed `uhold.ctl.ub` gives rc 3 "bd_link_dc controller ...: rules L / K are not ported" |
| 5 [8] | the hash check covers $SZ_R's size_step.sh, never the NEXTPNR_SIZER command | **closed** (afa7593d): the round is refused unless the command, after an optional bash / sh, is one word whose realpath is $SZ_R's research/tools/inplace/size_step.sh | **tm_cmdR1** (tc/m5bc, `NEXTPNR_SIZER=scratch/m5b/size_step_wrap.sh`, which runs $SZ_R's size_step.sh from another path; via `rebuild_variant_ip_cmd.sh`): all 4 rounds "IN-PROCESS ROUND FAILED (not supported: NEXTPNR_SIZER '.../size_step_wrap.sh' is not $SZ_R's research/tools/inplace/size_step.sh (...): the in-process round replaces that step only)", the wrapper runs each round, and every round file and the route are SAME as tm_pR1. The control is tm_cR1 (the real command): 0 fallbacks |
| 6 [10] | XRAY_NEGCTL_WRONG_PIP=1, CA_FAST_SELFCHECK=1 ignored | **closed** (afa7593d): RoundConfig::from_env refuses both with the Python's own tests (== "1") | review_m5b.sh: wrongpip and selfcheck give rc 3 "environment: ...=1 (not ported)"; the control `ok` (both = 0) runs, status clean 0 |
| 7 [4] | CA_CELL_BAND=m36, CA_PAD_STALL_PS only in inproc.txt | **closed** (afa7593d): every round writes the config lines to pnr.log ("in-process config: ..."), and CA_CELL_BAND=m36, CA_PAD_STALL_PS and an empty AUTO_RACE_Z [12] are warnings | tm_cR1 / tm_fR1 pnr.log: every round has 3 "in-process config:" lines (guards, CA_CELL_BAND m36, PYTHONHASHSEED / BD_RAM_GUARD_PS / CA_PAD_STALL_PS 10 / AUTO_RACE_Z / AUTO_RACE_KAPPA) and the warnings "CA_CELL_BAND=m36: the corner SDFs use corner_sdf.py's m36 cell band" and "CA_PAD_STALL_PS=10: corner_audit's pad-stall rule is on (verify step)" (4 rounds, 4 of each); review_m5b.sh `noswitch`: inproc.txt carries "CA_CELL_BAND m36", "CA_PAD_STALL_PS 10" |
| 8 [13] | robustness: chains.tsv parse, "clean" prefix, race_lines.txt restore, thread start | **closed** (afa7593d): chains.tsv is read whole (a line that is not "<base> <count>" stops the sizer with the route as it is, as a failed step does); the status's first word must be "clean" or "short"; a failed race_lines.txt restore is a log_error before the step runs; a band thread that cannot start is caught, the started ones joined, and the error rethrown, so the round falls back | Lanes at R1 with tc/m5b, the Python step through `size_step_wrap.sh` (check 3's table): **tm_bcR1** (a line "garbage" appended to chains.tsv): round 1 warns "chains.tsv has a line that is not \"<chain base> <elements>\"; the route stays as it is", summary.txt "round 1 chains.tsv unreadable", no edit taken; **tm_bsR1** (status "cleanup 4"): "status 'cleanup 4' is neither clean nor short; the route stays as it is", summary.txt "round 1 status unreadable". The restore and the thread start have no test (a failing write / thread creation was not provoked); they were read |

**The review's own inputs, research against M5b** (`scratch/m5b/round_rv.sh` = the reviewer's `round_r4.sh` with
SZ_R = resR1 and fa4b9d09's `rulec_round`, the flow build's round, into `runs/m5b/rv_round`; research's corner_audit at
resR1 on the same xray SDFs into `runs/m5b/refRV`; rulec_size in compat on research's corner SDFs into `runs/m5b/rcRV`):

| input | v34 (the review) | research at R1 (both bands) | M5b in-process round | compat rulec_size vs research |
|---|---|---|---|---|
| t0 base | clean 0, with 92 H? / I? gaps per band in report.txt | CLEAN, CLEAN: the 92 gaps all COVERED by the triage | clean 0 | EXACT=SAME(8), verify SAME, verdict.tsv 2/2 |
| t1 J +1500 ps | clean 0, J rows only in report.txt | NOT CLEAN: J 2 per band (J -1043 / -934 at 0.20, -960 / -823 at 0.31) | short 4; negative_sized.tsv byte-equal to research's (the same 4 J rows) | EXACT, verify SAME, verdict 2/2 |
| t2 J arc removed | clean 0; the J? NOT RESOLVED gap only in report.txt | NOT CLEAN: G 1 (J-unresolved), X 1 (arb_fork exit 2) per band | short 4; negative_sized.tsv byte-equal | EXACT, verify SAME, verdict 2/2 (after fa4b9d09; before it the X row's why read "KeyError KeyError (...)") |
| t3 LUT self-loop | clean 0 (taken as latch feedback) | CLEAN, CLEAN | clean 0 | EXACT, verify SAME, verdict 2/2 |

In the flow round's verdict.tsv the head line and every row's status, rule and key equal research's on all 8 band files;
49-52 margins per file differ (full precision; check 1), and on t1 at 0.20 two SUPERSEDED D rows trade places.

Not on the coordinator's list: [5] (chains at band 0.20 at both rule corners) and [7] (race_find drops a steer whose
request pin it does not find) are what research's Python does too: the flow passes `--inst-rx '\.chain\.g\[\d+\]\.u$:0.20'`, and
the round runs research's race scripts. [9] (hold_fix) is not on this branch. [11] (vacuous rows decided from SDF arcs)
is open.

## Check 1: reference vs rulec on a fixed subset

The subset was fixed in `PREDICT.txt` before any result. It is `jobs.txt`: 12 countloop rounds of M4's 57 (7 of
M4's full-precision TRACE rounds and 5 SAME), horner x8 (M4's input), test_memory_10 s2 r1 and r3 (M5's tm_p lane),
and test_memory_10 r3 with every DO -> latch wire stretched x2.5 (`tm_r3_sneg`, made with icap's own
`stretch_do.py`). That is the memory round whose gates fire: research gives it 2 S rows below slack per band, NOT
CLEAN. The other memory gates (G I-capture, C-cannotpair, Ch, the "?" of hold-not-checked) are fired by the injected
faults of check 2.

The reference is research's corner_audit.py, both bands, plus merge_rules.py, with the flow's environment and
CA_JOBS=1 (`ref_m5b.sh` at f095e385ee into `runs/m5b/ref`, and `ref115_m5b.sh` at a3cb05fa07 into
`runs/m5b/ref115`). The xray SDF of each round is made again by xray_delay.py at the pin. Its arcs.tsv equals the
round's own on every job; the FAST_MAX comments change no value. rulec runs on the same inputs
(`cmp_m5b.sh BIN OUT compat|flow ID...`): compat is `--py-round`, CPython orders, `--mode check --check-every 8`;
flow is full precision, canonical orders, `--mode incr`. The comparison is M4's `rulec_cmp.py --exact` and `cmp4.py`,
plus a byte comparison of verdict.tsv.

A115 and the countloop / horner jobs: corner_audit at a3cb05fa07 on cyc4_sel2_s1_r1 gives all 22 files of rule/,
rule_0.20/ and rule_0.31/ byte-identical to f095e385ee's once the run directory's name is substituted (tighten.log,
report.txt and verdict.tsv included). rulec's A115 change touches only uco lines. So the countloop and horner
comparisons, which ran at f095e385ee, stand for a3cb05fa07. The memory rounds were re-run against a3cb05fa07
(`rcA`, `flA`).

R1 the same way: corner_audit at a3cb05fa07 + R1 1-3 (`REF_RES=runs/m5b/resR1 ref115_m5b.sh`, into `runs/m5b/refR1`) on
cyc4_sel2_s1_r1 gives all 22 files byte-identical to a3cb05fa07's once the run and research directories' names are
substituted (no uhold$LUT5 site, no uco line). On the memory rounds, 906e3e2f's rulec_size in compat against refR1:
tm_r1, tm_r3 and tm_r3_sneg EXACT=SAME(8), verify rows and dependencies SAME, verdict.tsv 2/2 (`runs/m5b/rcR1`).
R1 item 3's own route, tm_r1_dead, is in the R1 section.

| job | reference | run | outcome, exact files | verify rows | verdict.tsv byte-equal | rulec wall (both bands) |
|---|---|---|---|---|---|---|
| horner_x8 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 907 s |
| tm_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 7 s |
| tm_r1 | a3cb05fa07 | rcA | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 10 s |
| tm_r3 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 6 s |
| tm_r3 | a3cb05fa07 | rcA | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 8 s |
| cyc4_sel2_s1_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 136 s |
| cyc4_sel_s5_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 161 s |
| cyc_base_ip_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 172 s |
| tm_r3_sneg | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 11 s |
| tm_r3_sneg | a3cb05fa07 | rcA | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 8 s |
| cyc_base_ip_r3 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 91 s |
| cyc_base_s3_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 181 s |
| cyc_base_s4_r2 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 116 s |
| cyc_base_s5_r4 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 108 s |
| cyc_cw8_ip_r4 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 109 s |
| cyc_cw8_s2_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 142 s |
| cyc_cw8_s3_r3 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 95 s |
| cyc_cw8_s5_r1 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 132 s |
| cyc_cw8_s5_r3 | f095e385ee | rc | SAME EXACT=SAME(8) | 0.20 VERIFY=SAME, 0.31 VERIFY=SAME | 2/2 | 117 s |
| horner_x8 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 347 s |
| tm_r1 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 6 s |
| tm_r1 | a3cb05fa07 | flA | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 6 s |
| tm_r3 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 6 s |
| tm_r3 | a3cb05fa07 | flA | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 5 s |
| cyc4_sel2_s1_r1 | f095e385ee | fl | TRACE(NEAR 4,TRACE 2) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 59 s |
| cyc4_sel_s5_r1 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 69 s |
| cyc_base_ip_r1 | f095e385ee | fl | TRACE(TRACE 4) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 64 s |
| tm_r3_sneg | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 6 s |
| tm_r3_sneg | a3cb05fa07 | flA | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 6 s |
| cyc_base_ip_r3 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 39 s |
| cyc_base_s3_r1 | f095e385ee | fl | NEAR(NEAR 4) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 46 s |
| cyc_base_s4_r2 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 50 s |
| cyc_base_s5_r4 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 61 s |
| cyc_cw8_ip_r4 | f095e385ee | fl | SAME EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 50 s |
| cyc_cw8_s2_r1 | f095e385ee | fl | TRACE(TRACE 6) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 47 s |
| cyc_cw8_s3_r3 | f095e385ee | fl | TRACE(TRACE 1) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 39 s |
| cyc_cw8_s5_r1 | f095e385ee | fl | TRACE(TRACE 3) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 44 s |
| cyc_cw8_s5_r3 | f095e385ee | fl | TRACE(TRACE 2) EXACT=DIFF | 0.20 VERIFY=DIFF, 0.31 VERIFY=DIFF | 0/2 | 49 s |

**Harness semantics: EXACT on every job.** Sizes, negative_sized.tsv and lines.tsv in both bands and merged, the
verify / dependency rows, and verdict.tsv byte for byte. This includes test_memory_10 r3's lines.tsv: M5's tied-row
order gap is closed by the find_chains fix. On tm_r3_sneg the S rows below slack and the verdict NOT CLEAN are the
same. Ch's best + delta margins (verify.txt) are the same at a3cb05fa07.

**Flow build** (`flowdiff_m5b.py`): 16 jobs: 7 merged sizes differ on 5 jobs (6 LONGER, 1 SHORTER in the flow build), plus one band-only difference and flow-only negative rows at "+0" on 2 jobs. No verdict word (CLEAN / NOT CLEAN) differs in any band, and no
gating row differs. Every common verdict.tsv margin is the Python's or 1 ps below it, never above (flow - Python in
[-1, +0] on every band of every job): the Python's int() of guards and delays leaves its margins up to 1 ps above the
full-precision value. Each differing item, with its need vs budget
(`trace_m5b.sh`: RULEC_TRACE at --py-round and at full precision):

| job / band | line | Python -> flow | the binding row: need vs budget |
|---|---|---|---|
| cyc4_sel2_s1_r1 0.31 | ULINK_N59__5 | 6 -> 7 (LONGER) | E umux5.uj0/A3 at 6 elements: full precision -0.100 ps below slack (need 468.1, credit 468); the Python's int margin is 0 (passes), so verify trims to 6. Band 0.20 also gets 2 E rows (ucond_br6 A4) at margin "+0" (below slack by < 1 ps) in the flow build only |
| cyc_base_ip_r1 0.31 | ULINK_N_TRUERESULT_38 SDELAY / UACK | 1 / 2 -> 2 / 1 | M4's known case: the greedy step's budget at rule I trueResult_38 stage[1] is 607.04 at full precision (guard 0.03 t = 90.96) against SDELAY's drop of 608, so SDELAY stays and UACK shrinks. The Python's guard int(90.96) = 90 gives budget 608 >= 608, so SDELAY shrinks |
| cyc_cw8_s2_r1 0.20 / 0.31 | UMUX12; ULINK_N118__2 | 7 -> 8, 8 -> 9; 5 -> 6, 6 -> 7 (LONGER) | A'm umux12: need 390.79 vs the credit at 7 elements, 390 (-0.79 ps), so 8. The Python's int(need) = 390 gives 7. N118__2 follows in verify (its E row umux12.uj0 against the longer UMUX12) |
| cyc_cw8_s3_r3 0.20 | UCONTROL_MERGE4 | 1 -> 2 (LONGER, band only; merged unchanged) | rule A ucontrol_merge4 at 1 element: full precision margin **-1.1368683772161603e-13 ps** (printed by a scratch rulec_size with %.17g), so verify adds +1. In exact arithmetic the margin is 0, which passes. This is floating-point residue, not a deficit (see the note below the table); the Python's int margin is +1 |
| cyc_cw8_s5_r1 0.20 / 0.31; cyc_cw8_s5_r3 0.31 | UMUX5 (band 0.20 only); ULINK_N102__1 | 6 -> 7; 5 -> 6 (LONGER; merged N102__1 5 -> 6 on both rounds) | A'm umux5: need 260.71 vs the credit at 6 elements, 260. E umux6.uj0/A3: need 234.70 vs the credit at 5, 234 (233.99999999999997 at full precision). The Python's int(need) fits one element fewer in each case |
| cyc_base_s3_r1 0.31 | -- | sizes unchanged | 2 E rows (ucond_br21 A5) at margin "+0" in negative_sized.tsv in the flow build only (below slack by < 1 ps) |

In short: where they differ, the flow build is longer by one element, except in the one SDELAY / UACK swap. The
cause is always a full-precision value within 1 ps of a boundary that the Python's int() rounds across. The flow-only
E rows at "+0" are real sub-ps deficits: for example, skew's guarded 4307 x 0.9 - 3524 x 1.1 = -0.1 ps on ucond_br6
A4, and -0.3 ps on ucond_br21 A5. P3 predicted 1-4 of 15 items within ~6 ps of a boundary and no verdict change. The
outcome: 5 of 16 jobs moved a merged size, all within 1 ps, and no verdict changed.

**A flow-build finding: floating-point residue counts as a deficit.** cyc_cw8_s3_r3's +1 comes from a margin of
-1.1e-13 ps. The sums of scaled weights (w x f, unrounded) leave a residue near 1e-13, and rulec compares
`margin < slack` exactly. So a margin that is exactly 0 can come out a hair below 0 and cost an element. The same
residue shows in a credit, 233.99999999999997 for 234 (cyc_cw8_s5_r1; harmless there, because the need was 234.70).
This was not introduced by M5b: the flow build has done this since M3. Fixing it changes the flow semantics, and every
flow check would need re-running, so it is not changed here. A fix: compare sized margins and credits with a
tolerance (say, below slack only if margin < slack - 1e-6 ps), or snap the scaled weights' sums to 1e-9 ps. The
harness build (integers, the Python's roundings) is not affected.

## Check 2: negative controls (the gates mean in C++ what they mean in Python)

Run twice: at f095e385ee (`runs/m5b/negctl`, `runs/m5b/gates`) and again at a3cb05fa07 with the A115 port
(`runs/m5b/negctlA`, `runs/m5b/gatesA`; `RES_DIR=runs/m5b/res115`, research's inject_ca.py of a3cb05fa07, whose
ch_short reads the new hold line). The results are the same in both runs; at a3cb05fa07 one fault is added, ch_nopath
(A115's "hold not checked": hold_delta finds no path). The tables give the a3cb05fa07 run.

**At R1** (a3cb05fa07 + R1 1-3, `RES_DIR=runs/m5b/resR1`) both ran a third time: `runs/m5b/negctlR1` with afa7593d's
rulec_round_test (`negctlR1.txt`) and `runs/m5b/gatesR1` with 906e3e2f's rulec_size_test (`gatesR1.txt`; afa7593d
changes no rulec_size code). All 12 faults PASS with the same statuses and rows as in the table below (ch_short is still
`Ch -567`, c_cannot short 8, ch_nopath short 4), and for all 10 shared faults the Python's and rulec's verdict.tsv and
negative_sized.tsv are byte-identical.

**At the final commit** (fa4b9d09's rulec_round_test, R1) both control sets ran once more, on a new clean route, because
ref/tm_r3's routed.json was a link into M5's lane `runs/m5/tm_p`, which the desktop's storage sweep pruned at 17:07 UTC
(its xray SDF and arcs.tsv are still in ref/tm_r3). The new route is `runs/m5b/in/tm_r4`: tm_pR1's round 4 (research's
verdict CLEAN in both bands), its routed.json copied, its xray SDF made again by xray_delay.py at resR1 (arcs.tsv equal to
the round's). `TEST_R=runs/m5b/in/tm_r4 TEST_ROUND=4 negctl_m5b.sh` (`runs/m5b/negctlF.txt`): the three controls clean
0, all 12 faults PASS with the rows of the table below; `review_m5b.sh` (`runs/m5b/reviewF.txt`): all 6 cases PASS.
(ref/tm_r1's link now points at `runs/m5b/in/tm_r1`, tm_pR1's round 1: its xray SDF, arcs.tsv and sizes.vh are byte-equal
to the old input's, and rulec_size.v1 on it gives check 1's result again, EXACT=SAME(8), verdict 2/2.)

The faults are research's own (`research/data/signoff/tests/inject_ca.py`, `gates_test.sh`, `ch_test.sh`,
`race_pad_test.sh`; `icap/tests/s_inject.py c_cannot`, from `s_failclosed_test.sh`). They are injected into rulec by
`RULEC_INJECT=<fault>`, which is read only in the test builds (`-DRULEC_TEST_HOOKS`). The route is test_memory_10 s2
round 3 (`runs/m5b/ref/tm_r3`): research's verdict there is CLEAN in both bands.

**(a) The in-process round** (`negctl_m5b.sh`: `rulec_round_test`, which is the flow build's round with the hooks, on
that round's routed.json, arcs.tsv and f095e385ee's xray SDF, with the lane's environment). Each fault must turn the
control's CLEAN into NOT CLEAN, with the named row in `ca/rule/negative_sized.tsv` (gates_test.sh's regexes) and
status `short N`. Results are in `runs/m5b/negctl/summary.txt`:

| fault | status | row |
|---|---|---|
| none (control; the race step off) | clean 0 | verdict CLEAN, 0 rows |
| skew_rc2 | short 2 | `X -1 X skew exit 2 unfixable` |
| arb_raise | short 2 | `X -1 X arb_fork exit 2 unfixable` |
| j_neg | short 2 | `J -5 J bridge_i.udut.injected_merge.uarb1 c1 unfixable` |
| j_unres | short 2 | `G -1 G J-unresolved bridge_i.udut.injected_merge.uarb1 unfixable` |
| f_gap | short 2 | `G -1 G F-unmeasured bridge_i.udut.injected_fastfall.udly unfixable` |
| unknown_rule | short 2 | `U -7 U Z Z bridge_i.udut.injected_cell unfixable` |
| ch_short | short 2 | `Ch -567 Ch bridge_i.udut.umem_controller1_uport.umem0.uco unfixable` |
| c_cannot | short 8 | `G -1 G I-capture bridge_i.udut.ulink_n_dataResult.ctl.u.u unfixable` (and the C-cannotpair gates) |
| ch_nopath (a3cb05fa07 only) | short 4 | `G -1 G ? bridge_i.udut.umem_controller1_uport.umem0.uco unfixable` (one per uco line, both bands) |
| none_race (control: the race step on, kappa off) | clean 0 | -- |
| race_find (race_find.py exits 1) | short 2 | `R! -1 R! race_find failed (the race check did not run to the end) unfixable` |
| race_pad (race_pad.py exits 1) | short 1 | `R! -1 R! race_pad.py failed unfixable` |
| none_kappa (control: the route's own 6 split-kappa R rows) | short 6 | -- |
| race_kappa (race_kappa.py exits 1) | short 1 | `R! -1 R! race_kappa failed ... unfixable`; with the kappa file gone, the 6 R rows go with it |

All 12 faults PASS (11 at f095e385ee). The race faults are made by a copy of research's tree in which the one race script exits 1 (the
race scripts are not hashed). Faults for rule E, rule J, rule F, rule Z and Ch run with AUTO_RACE_Z unset: round 3 is
rule-clean, so the races would otherwise run, and that route's own split-kappa rows would hide the control.

**(b) The same faults in research's Python and in rulec, side by side** (`gates_cmp_m5b.sh`: inject_ca.py /
s_inject.py against `rulec_size_test` in the harness semantics, reading the corner SDF the Python wrote; band 0.20,
sizing on, the flow's environment). For all 10 (none, skew_rc2, arb_raise, j_neg, j_unres, f_gap, unknown_rule,
ch_short, c_cannot, and ch_nopath via `scratch/m5b/inject_nopath.py`, which makes tighten.hold_delta return (None,
None)), **verdict.tsv and negative_sized.tsv are byte-identical**. ch_nopath gives 2 `G ? <uco>` gates, "a gap line of
a kind this triage does not know (fail closed)", and tighten exit 1 in both. The report's "audits exit" lines are
the same too, for example arb_raise gives `tighten 1, skew 0, arb_fork 2` and skew_rc2 gives `tighten 1, skew 2,
arb_fork 0` (`runs/m5b/gates/`).

## Check 3: full in-place lanes, the harness build vs the Python step (same seed)

`queue_m5b.sh` runs each lane under `flock scratch/arm.lock` (`lane_m5b.sh SPEC NAME TC RESEARCH [NEXTPNR_SIZER_INPROC=1]`,
nice 10, NEXTPNR_SEED pinned by the spec), into `runs/m5b/<lane>`. The comparison is `cmp_round.py` (M5's, plus
verdict.tsv) with `final_md5.sh`. The Python lanes use tc/m5 (M5's flow build; its sizer drives research's
size_step.sh). The lanes named ...A ran at a3cb05fa07 (`runs/m5b/res115`) with 61dc8b93's builds, the lanes named ...R1 at a3cb05fa07 + R1 1-3 (`runs/m5b/resR1`) with afa7593d's builds, tm_cR1f / tm_fR1f with fa4b9d09's (`queue_m5b_r1.sh`), the others at f095e385ee (`runs/m5b/res`).
cl_p (f095e385ee) is the countloop base for the A lanes, because A115 does not touch countloop: it has no RAM, and
cl_uA confirms it.

By design, these are not compared byte for byte (M5's list): report.txt and verify.txt (rulec's own texts; their rows
are compared as "verify rows"), the seconds in summary.txt, the route dir named in sizes.vh headers, and nextpnr's
creator line in routed.untrimmed (the binary's version string; the route is compared without it).

| lane | design, seed | toolchain, step | research | rounds (status) | final sdf / fasm / route (w/o creator) | vs base | fallbacks | lane wall |
|---|---|---|---|---|---|---|---|---|
| tm_p | test_memory_10 s2 | tc/m5, Python step | f095e385ee | short 4 / 5 / 7 / clean 0 | 3c8dff51 / e6c198cc / 35e445d7 | (base) | -- | 419 s |
| tm_c | test_memory_10 s2 | tc/m5bc (f095e385ee port), in-process | f095e385ee | same | same | **SAME**: every round file, lines.tsv and verdict.tsv included | 0 (4 rounds in-process) | 160 s |
| tm_pA | test_memory_10 s2 | tc/m5, Python step | a3cb05fa07 | short 4 / 5 / 7 / clean 0 | 3c8dff51 / e6c198cc / 35e445d7 | (base) | -- | 547 s |
| tm_cA | test_memory_10 s2 | tc/m5bc, in-process | a3cb05fa07 | same | same | **SAME** (0 differences) | 0 (4 in-process, 30.1 s) | 250 s |
| tm_fA | test_memory_10 s2 | tc/m5b (flow), in-process | a3cb05fa07 | same | same | route SAME; only lines.tsv margins / order and verdict.tsv margins differ (8 + 8 files): keys and verdict heads the same, 9 margins per file at flow - Python in [-1, 0] | 0 (4 in-process) | 227 s |
| tm_uA | test_memory_10 s2 | tc/m5b, Python step (no NEXTPNR_SIZER_INPROC) | a3cb05fa07 | same as tm_pA | same | **SAME** as tm_pA (check 4; 0 differences) | -- (0 in-process rounds) | 349 s |
| cl_p | countloop s1 | tc/m5, Python step | f095e385ee | short 47 / 9 / 36 / 2 / clean 0 | 254909f6 / e4aa7797 / 1ca3114c (= M5's cl_a route) | (base) | -- | 1526 s |
| cl_cA | countloop s1 | tc/m5bc, in-process | a3cb05fa07 | same | same | **SAME** (0 differences) | 0 (5 in-process, 234.4 s) | 504 s |
| cl_fA | countloop s1 | tc/m5b (flow), in-process | a3cb05fa07 | short 47 / 9 / 15 / clean 0 | acb61192 / f0381de0 / b57cfe4e | differs from round 1: check 1's cyc_base_ip_r1 case (TRUERESULT_38 SDELAY 2 / UACK 1 vs the Python's 1 / 2, budget 607.04 vs need 608 at full precision), then the routes part. The final sdf / fasm equal M5's flow lane cl_f | 0 (4 in-process) | 318 s |
| cl_uA | countloop s1 | tc/m5b, Python step (no NEXTPNR_SIZER_INPROC) | a3cb05fa07 | same as cl_p | same | **SAME** as cl_p (check 4) | -- (0 in-process rounds) | 1421 s |
| hn_pA | horner x8 s2 | tc/m5, Python step | a3cb05fa07 | short 47 / 12 / 32 / 4 / clean 0 | 5378bc4f / d6e347d7 / 8192d1a4 (route file; the same final sdf / fasm as M5's flow lane hn_f) | (base) | -- | 4067 s |
| hn_cA | horner x8 s2 | tc/m5bc, in-process | a3cb05fa07 | same as hn_pA | same | **SAME** (0 differences) | 0 (5 in-process, 1175.6 s) | 1605 s |
| hn_fA | horner x8 s2 | tc/m5b (flow), in-process | a3cb05fa07 | same as hn_pA | same | route SAME; every chains.tsv, status, sizes.vh and negative_sized.tsv the same; only lines.tsv (order / margins) and verdict.tsv differ (10 + 10 files): verdict heads and every row's status, rule and key the same, 552 margins each exactly -1 (flow - Python) | 0 (5 in-process; rule 147-219 s, cpu 293-413) | 1533 s |
| tm_pR1 | test_memory_10 s2 | tc/m5, Python step | a3cb05fa07 + R1 1-3 | short 4 / 5 / 7 / clean 0 | 3c8dff51 / e6c198cc / 35e445d7 (= tm_pA's: R1 changes nothing on this route) | (base for the R1 lanes) | -- | 440 s |
| tm_cR1 | test_memory_10 s2 | tc/m5bc (afa7593d), in-process | R1 | same | same | **SAME** (0 differences) | 0 (4 in-process, 33.8 s) | 216 s |
| tm_fR1 | test_memory_10 s2 | tc/m5b (afa7593d, flow), in-process | R1 | same | same | route SAME; only lines.tsv (order / margins) and verdict.tsv differ (8 + 8 files): verdict heads and every row's status, rule and key the same, 72 margins each exactly -1 | 0 (4 in-process, 33.1 s) | 257 s |
| tm_cR1f | test_memory_10 s2 | tc/m5bc (fa4b9d09, final), in-process | R1 | same | same | **SAME** as tm_pR1 (0 differences) | 0 (4 in-process, 42.2 s) | 338 s |
| tm_fR1f | test_memory_10 s2 | tc/m5b (fa4b9d09, final, flow), in-process | R1 | same | same | as tm_fR1: route SAME; verdict heads, statuses, rules and keys the same, 72 margins each -1 | 0 (4 in-process, 25.3 s) | 223 s |
| tm_xuR1 | test_memory_10 s2 | tc/m5bc, in-process, `XRAY_RC_NEGCTL=unresolved` (review 3) | R1 | same | same | **SAME** as tm_pR1 | 1 (round 1: the in-process xray refuses, size_step.sh runs) | 318 s |
| tm_xnR1 | test_memory_10 s2 | tc/m5bc, in-process, `XRAY_RC_NEGCTL=noconn` (review 3) | R1 | same | same | **SAME** as tm_pR1 | 1 (round 1, as tm_xuR1) | 312 s |
| tm_cmdR1 | test_memory_10 s2 | tc/m5bc, in-process, NEXTPNR_SIZER = a wrapper of size_step.sh (review 5) | R1 | same | same | **SAME** as tm_pR1 | 4 (every round refused: the command is not $SZ_R's size_step.sh) | 489 s |
| tm_bcR1 | test_memory_10 s2 | tc/m5b, Python step through the wrapper, chains.tsv + "garbage" (review 13) | R1 | round 1 only: "chains.tsv unreadable" | 1f55094a / 28920755 / b9cd8971 (the unsized route) | stops at round 1 with the route as it is, as on a failed step | -- | 277 s |
| tm_bsR1 | test_memory_10 s2 | tc/m5b, Python step through the wrapper, status "cleanup ..." (review 13) | R1 | round 1 only: "status unreadable" | 1f55094a / 28920755 / b9cd8971 (the unsized route) | stops at round 1: "status 'cleanup 4' is neither clean nor short; the route stays as it is" (the old prefix match read it as clean) | -- | 257 s |

No lane fell back except the review's tests (tm_xuR1, tm_xnR1, tm_cmdR1), which must: grep "IN-PROCESS ROUND FAILED" finds 0 in every other pnr.log. The harness lanes reproduce the Python
step's rounds and routes exactly: every round file, lines.tsv and verdict.tsv included. M5's tm lines.tsv gap is
closed.

### Timings by stage (`scratch/m5/stage_times.py`, `lane_table.py`; per round, wall)

| design | Python step per round (tc/m5) | in-process round (tc/m5bc) |
|---|---|---|
| test_memory_10 s2 (4 rounds) | 60-65 s: xray_delay.py 11-17, size_io 2-3, rule (both bands in parallel) 33-49, races 9 (r3, r4), chains + status 0.3 | 3-13 s: rule 2.5-3.3 (cpu 4.8-6.1), races 7.6-10.1 (research's Python race scripts), the rest 0.1; plus M1's xray SDF 0.3-1.0 |
| countloop s1 (5 rounds) | 207-339 s: xray_delay.py 11-14, rule 193-326, races 18-28 (r3-r5) | 28-68 s: rule 26-45 (cpu 50-62), races 22-27, the rest 0.2; plus M1 0.5-1.7 |
| horner x8 s2 (5 rounds) | 591-1001 s: xray_delay.py 16-17, size_io 2, rule 569-982 (the slower band), races 42-56 (r3-r5), chains + status 0.3-0.7 | 167-275 s: rule 167-199 (cpu 332-364), races 66-93 (r3-r5), the rest 0.1-0.3; plus M1 2.1-3.2 |

The rule's CPU is lower than the Python's by 7-14x on countloop and test_memory (countloop r1: 62 s against 263 + 326 s
for the two Python bands), and by 3.4-4.8x on horner (r1: 364 s against 762 + 982 s). The races are now the largest part of an in-process round from round 3 on. They are research's
Python, unchanged, run by the same script.

## Check 4: tc/m5b without NEXTPNR_SIZER_INPROC gives the Python step's route

The flow build with the variable unset runs research's size_step.sh, as M5's tc/m5 does:
- **cl_uA:** every round file and the final route are the same as cl_p's (0 differences; 0 in-process rounds).
- **tm_uA** (test_memory_10 at a3cb05fa07, A115's design) against tm_pA: every round file, lines.tsv and verdict.tsv included, and the final route are the same (0 differences).

## M1: xray_delay.py's FAST_MAX comments (`m1_check.sh`)

nextpnr's in-memory xray model (M1, xray_rc_core.cc, now writing FAST_MAX as a block comment after each IOPATH /
INTERCONNECT and after the RAM's CLKARDCLK IOPATH) was compared with xray_delay.py at the pin. The comparison is
through `drv` (repo/npnr/data/rc/drv.cc), on the routes of three designs:

| route | arcs | xray SDF text | arcs.tsv (4 corners, unrounded) |
|---|---|---|---|
| countloop r2 | 96183 | IDENTICAL | IDENTICAL |
| horner x8 r2 | 460025 | IDENTICAL | IDENTICAL |
| test_memory_10 r1 | 53748 (38 CLKARDCLK FAST_MAX comments) | IDENTICAL | IDENTICAL |

xray_delay.py is unchanged in A115. The in-process corner SDF (`rulec_round --corner`) is byte-identical to
corner_sdf.py's rule_B/soak.sdf, comments included, for tm_r1 and cyc4_sel2_s1_r1 in both bands.

## Predictions (PREDICT.txt, written before any result) against the outcomes

| | predicted | outcome |
|---|---|---|
| P1 | countloop and horner: 0 gating rows of X / J / Ch / U / G / Ix; test_memory_10: S pairs, I-capture gaps COVERED by S, 0 G rows, Ch present and >= 0 (60 %) | **partly wrong.** 2 of the 12 countloop rounds carry a gating Ix row: cyc4_sel_s5_r1 (Ix -136 / -329) and cyc_base_s5_r4 (Ix -252 / -492), both on ulink_n40_folink. The other countloop rounds and horner have none. test_memory_10 as predicted: S +1072 / +1220, 11 G gaps COVERED, Ch +4505 / +4790 at a3cb05fa07 |
| P2 | compat EXACT on >= 14 of 15 items; the likely miss is tm r3's lines.tsv tied-row order | **EXACT on all 16 jobs** (19 runs with the a3cb05fa07 memory runs), verdict.tsv included. The predicted miss did happen first, and was fixed: find_chains' pin set follows CPython's generic path for a defaultdict |
| P3 | flow: 1-4 of 15 items differ, each by one element within ~6 ps of a boundary; no verdict differs | 5 of 16 jobs move a merged size (6 LONGER, 1 SHORTER), all within 1 ps of a boundary; no verdict differs. One of them is floating-point residue (-1.1e-13 ps; the flow-build finding in check 1) |
| P4 | every fault turns CLEAN into NOT CLEAN with the Python's row key | **as predicted**, 12 faults; Python and C++ verdict.tsv / negative_sized.tsv byte-identical for the 10 shared faults |
| P5 | harness lanes identical to the Python's (tm maybe the lines.tsv gap); 0 fallbacks; the flow countloop lane may differ from round 1, horner the same route | tm and countloop **identical**, with no lines.tsv gap; 0 fallbacks; the flow countloop lane differs from round 1 (the cyc_base_ip_r1 swap). Horner: the same route in both builds (hn_cA identical; hn_fA differs only in lines.tsv / verdict.tsv margins, -1) |
| P6 | rule S + the triage < 5 % of a countloop band, < 10 s per horner band; the round ~10x the Python step in rule CPU | rule S 0.44 % + the triage 1.73 % of cyc4_sel2_s1_r1's band 0.20 (26.1 s); horner band 0.20 (149.9 s): 0.24 % + 0.53 %, about 1.2 s (perf, `runs/m5b/prof/summary.txt`). Rule CPU 7-14x lower than the Python's |
| P7 | M1's xray SDF and arcs.tsv byte-identical to xray_delay.py's with FAST_MAX | **as predicted**, on countloop, horner x8 and test_memory_10 |

## Toward v34: what research's sign-off sizer (sosize, held) will need from this code

The coordinator's note of 2026-12-23: research's held change (`research/data/signoff/sosize/`, LANDING.txt "NPNR")
replaces the bands 0.20 / 0.31 with the corners SLOW and FAST under signoff_audit's twin walks, with b_value margins
in every run. M5b does not port any of it, and no time went into band-only code beyond what a3cb05fa07 needs. Where
the band-specific parts are, and what in this design helps or hinders that port:

**The band-specific parts, all in four places:**
1. *The weights.* `run_band` (rulec_round.cc ~930) makes the band's corner SDF text in memory (`corner_sdf_text`:
   lo + b (hi - lo), CA_CELL_BAND m36, the chain band 0.20 of `--inst-rx`). `build_graph` parses it, and the result is
   `wsets[0]`, one value per arc. `emulate_band` (rulec_graph.cc ~1010) is the same collapse from arcs.tsv's four
   values (a test tool only). This is the one interface to replace: a corner's graph would carry the corner's MIN and
   MAX as two weight sets, taken from M1's in-memory xray model (all four corners are already there, bit-exact with
   xray_delay.py). It would no longer go through SDF text.
2. *The guard constants.* `Options` (rulec.h: a_frac 0.03, a_min 50, ram_guard 400, t_co 2454, guard_lo / guard_hi)
   and their parsing from the environment in `RoundConfig` (rulec_round.cc ~410-480). "Guards 1/0, RAM guard 0" are
   settings. T_CO from the corner MAX's RAMB CLK -> DO arcs needs one small function in place of the constant.
3. *The run's scaled weights.* `Engine::weights` (rulec_engine.cc:143) scales one array, and `Engine::one` points
   both sides at it (`wc.ptr[EARLY] = wc.ptr[LATE] = w.data()`). The twin walks need two arrays per run, with MIN
   scaled by each arc's MIN/MAX ratio. The incremental machinery keyed on that one array (`make_view`'s value diff,
   `State::w`) must then diff and keep both.
4. *The compat semantics' band roundings* (`py_round`: the residual line scale, int() of the guards). These are
   harness-only and would need re-recording against a corner-rule Python. LANDING.txt already says the rulec corpus
   must be re-recorded.

**What helps.** Every weight read in the rules names its `Side` (EARLY = the must-be-later leg, LATE = the
must-be-earlier leg). `WeightConfig` maps each side to a weight set (or to a run's own array, `ptr[2]`), and the
timing tables are cached per (kind, start, region, side). This was built for SPEC 60.3's sign-off: twin weights
become a configuration (EARLY -> corner MIN, LATE -> corner MAX), not a change to the walks. A115's hold_delta
already walks on the EARLY side (= MIN under the twin config). The verdict (`verdict_rows`, the triage, the exit
codes), the sizing algorithm, the merge and the race step stay the same in sosize.

**What will be hard; notes for that port:**
- *b_value per row in every run.* Today each rule computes its margin where it measures (Ctx::rule_* in
  rulec_ctx.h / rulec_rules.cc / rulec_verdict.cc), against the band's guard. sosize gives every row a credit:
  - E's bridge credit (the divergence prefix, a per-arc bridge test, the in-net split precomputed per route);
  - A / B check() credit;
  - C / Ch / S per start.
  These belong in one margin function per row kind, called from the rules. They should not be spread through them.
- *INCR / CHECK reuse* is the real risk. Rules A / H / I are memoized units, reused when none of the arcs they read
  changed value. A credit that reads beyond the unit's recorded arcs would let INCR reuse a stale margin: the in-net
  split over a whole net, or the other corner's walk. So the dependency recording must cover everything b_value
  reads, or the unit must be keyed on it. CHECK mode (`--check-every`), which re-runs FULL and compares, is the
  guard here. It must stay on in the first corner-rule tests.
- *Rule J at MIN and MAX.* `rulec_arb.cc` reads one weight set with GUARD_LO / HI. Twin J means two
  arb_fork evaluations, or side-aware reads, with "unresolved = -1".
- *Rule E's GUARD_LO / HI* (skew) and A's req_guard are the band's guards. Under "guards 1/0" they become identities,
  but the code paths remain. Keep them as settings, and do not special-case them away, so compat can still
  reproduce today's band rule during the transition.
- *Cost.* LANDING.txt expects 2.0x-6.5x the band rule's CPU per step in Python. rulec's in-process round is now
  about 4-9x faster than the Python step per round (check 3). The twin walks double the tables per run; the memo cache
  per side already allows that.
- *The hash fallback* is safe in the meantime: size_step.sh is one of the 12 files the round hashes (REV[] in
  rulec_round.cc). Once sosize lands, its changed size_step.sh (and corner_audit.py, if that changes) makes the round
  fall back to the Python step, as LANDING.txt says. signoff_size.py is not in REV[], so the fallback rests on
  size_step.sh changing with it. The v34 port should add signoff_size.py (and signoff_audit.py, for b_value) to REV[].

## What is on disk

- **Source:** branch `npnr-m5b` in the worktree `runs/m5/npnr` (clean, HEAD fa4b9d09). Its build dirs are
  `build/m5` and `build/m5c` (M5's); the test tools are in `runs/m5/npnr/xilinx/rulec`.
- **Toolchains:** `tc/m5b` and `tc/m5bc` (fa4b9d09). tc/m5 (M5) is still used by the Python lanes.
- **The patch:** `repo/npnr/patches/m5b/npnr-async-timing.patch` (untracked: the main session commits it).
- **Scripts and small results:** `scratch/m5b/` (this README, PREDICT.txt, NOTES.txt, the scripts named above, the
  copies of research's f095e385ee files used while porting, `hd_dead.py` / `hd_path.py`, the review tests'
  `review_m5b.sh`, `round_rv.sh`, `size_step_wrap.sh`, `rebuild_variant_ip_cmd.sh`, and `bulk_deleted.md5`: md5 and size
  of every SDF / JSON / arcs.tsv deleted from runs/m5b). The job files use `~/` paths, which the reference scripts expand.
- **Bulk output:** `runs/m5b/`, 1.7 GB at the end (not backed up; it was 24 GB before the storage rule of 17:10 UTC),
  to be deleted when M5b lands or is dropped:
  - every lane (`tm_p tm_c tm_f`, the A lanes, `cl_p`, the R1 and review lanes, `tm_cR1f tm_fR1f`) is pruned by
    `npnr/tools/prune_lane.sh`: its vb_lane checkout removed, its .json / .sdf / .bit and rounds' arcs.tsv deleted, their
    md5s and sizes in `<lane>/outputs.md5`; TSVs, logs, status, fasm, info.txt, pnr.log and rounds.txt stay, with
    `<lane>.cmp` and `queue.log`;
  - research trees `res115` (a3cb05fa07) and `resR1` (a3cb05fa07 + R1 1-3), with R1's patches in `r1/` (`res` and
    `resR1a` were removed with `git worktree remove --force`);
  - the references `ref`, `ref115`, `refR1`, `refR1x`, `ref115x`, `refRV`: rule outputs; their corner and xray SDFs are
    deleted except ref/tm_r1 and ref/tm_r3 (the test inputs);
  - the check-1 rulec outputs `rc`, `rcA`, `fl`, `flA`, `rcR1`, `flR1`, `rcA115x`, `rcR1neg`, `rcRV`, `flRV`, plus
    `check1_table.md` and `flowdiff_all.txt`;
  - the controls `negctl`, `negctlA`, `negctlR1a`, `negctlR1`, `negctlF`, `gates`, `gatesA`, `gatesR1`, `refuse_r1`,
    `reviewR1`, `reviewF`, `rv_round` (rows, statuses and logs; their SDF / JSON / arcs copies deleted);
  - `in/`: tm_r3_sneg, tm_r1_dead, rv_t0-t3 (the review's inputs), tm_r1 and tm_r4 (test routes from tm_pR1);
  - `m1`, `trace`, `prof` (summaries), and `rulec_size.{v1,a115,r1}`.
- **Registered worktrees:** `res115` and `resR1` are registered with the asyncfpga3 repository (the lanes' checkouts
  are gone). Delete each with `git -C runs/m5b/resR1 worktree remove --force <path>` before removing its folder. Do not
  delete the folders by hand: that leaves stale entries, and `git worktree prune` is not allowed.
